# AGENTS.md

## 项目目标

Minecraft-TPA-Datapack 是一个原版 Minecraft 数据包。它面向非 OP 玩家提供
TPA / TPAHere 请求传送，并扩展了接受、拒绝、取消、自动接受、Back、Home、
Warp、坐标传送、位置广播、语言选择、传送书、菜单、Dialog 和 Carpet 假人兼容。

本项目同时维护完整版本和 Light 版本，以及多个 Minecraft 版本的实现。当前完整包
的实际构建源是 `src/extra`，目标游戏环境为 **Minecraft 1.20.2 到 26.3**。
`src/+mc1.13`、`src/+mc1.15` 和 `src/+mc1.20.2` 是历史源码目录；当前
`scripts/build.py` 不读取这些目录，而是从 `src/extra` 和其中的版本 overlay
生成构建产物。除非任务明确要求，**不要修改其它版本目录**。

状态基线：`main` 分支，当前 HEAD 为 `2d5a2908`（`append_coordinate_components
1.17 compatible`），2026-11-01。

## 当前架构

### 源码版本布局

```text
src/
  extra/
    data/            # 主包源码，目标为 26.3
    1.20.1/data/     # 1.15-1.20.1 的手写兼容 overlay
    1.21.8/data/     # 特定小版本的手写 overlay
    1.21.10/data/    # 特定小版本的手写 overlay
  +mc1.13/           # 历史源码，不是当前 build.py 输入
  +mc1.15/           # 历史源码，不是当前 build.py 输入
  +mc1.20.2/         # 历史源码，不是当前 build.py 输入
  light/             # Light 版本源码
  light+mc1.*/       # Light 版本历史目录
scripts/
  lang/              # 语言 YAML 源文件与同步实现
  build.py           # 从 src/extra 生成 build/ 构建产物
  build_rules/       # 自动版本转换规则
  deploy.py          # 构建并向本地 servers/ 部署数据包
servers/             # 本地测试服务器目录
```

`src/extra/data` 是最高版本的基础源码。`src/extra/<version>/data` 只存该版本
需要手写覆盖的内容；由 Minecraft 语法变化引起的通用转换应写入
`scripts/build_rules/`，不要复制到每个 overlay。`build.py` 会按版本从高到低
生成 `format_*` overlay、应用路径转换和语法降级规则，并在 `build/` 中生成
最终数据包根目录及 `pack.mcmeta`。发布元数据位于 `scripts/release_meta.yml`，
不要把构建产物当作源码编辑。

README 仍有 `v2.0.6`、`26.1` 等旧版本描述，和当前构建的 v2.1 / 26.3
状态不完全一致。文档更新是发布阻塞项，不能仅凭 README 判断当前实现状态。

### 数据包启动与运行流

```text
data/minecraft/tags/function/load.json  -> tpa:load
data/minecraft/tags/function/tick.json  -> tpa:tick

tpa:load
  -> 建立计分板、初始化 storage、加载语言、显示加载信息
  -> 版本不一致时调用 tpa:initialize
  -> 可按配置调度 tpa:tick

tpa:tick
  -> 分批处理未初始化在线玩家（tpa:on_join）
  -> enable trigger 计分项
  -> 更新请求、死亡 Back 记录与个人设置
  -> 分发 TPA / TPAHere / 接受 / 拒绝 / Home / Warp 等输入
```

新版命名空间目录使用 `data/.../function/`（单数）；旧版本目录通常使用
`data/.../functions/`（复数）。这是跨版本修改时最常见的路径错误之一。

### 主要模块

主实现位于 `src/extra/data/tpa/function/`：

- 请求：`tpa/`、`tpahere/`、`requests/`、`request_menu/`、`tpaccept/`、
  `tpadeny/`、`cancel_req/`
- 菜单与输出：`tpa_menu.mcfunction`、`tpahere_menu.mcfunction`、`menu/`、
  `output/`、`dialog/`
- 玩家与身份：`initialize.mcfunction`、`on_join.mcfunction`、
  `first_join.mcfunction`、`get_name.mcfunction`、`fake_player_fix/`
- 传送功能：`back/`、`home/`、`warp/`、`here/`、`tp_pos/`、`teleport/`
- 支撑设施：`language/`、`dimension/`、`book/`、`sounds/`、`load/`、
  `options/`

版本专用手写实现位于 `src/extra/<version>/data`；例如 `src/extra/1.20.1` 使用
复数 `functions/`，而主包使用单数 `function/`。当前构建由 `scripts/build.py`
从 `src/extra` 统一生成，不要把历史 `src/+mc1.*` 目录当作构建输入。

核心状态分布在三个地方：

- 计分板：玩家触发器、`tpa.uid`、在线状态和临时数值；
- `storage tpa:tpa`：请求、菜单缓存、语言、配置镜像与临时对象；
- 玩家 tag / 谓词：可用性、假人检测、临时选择器上下文。

`storage tpa:tpa temp` 是共享临时空间。调用链必须保留正确的 `execute as @s`
上下文并在同步流程内使用它；不要把同一临时路径留给下一名玩家异步消费。

### 请求与菜单模型

玩家长期身份以 `tpa.uid` 为主，不能重新引入仅依赖旧玩家编号的关联方式。
请求数据和多请求选择器保存在 storage 中；接收者相关选择器使用
`request_selector.recv`。

请求菜单在打开、翻页和刷新传送菜单/传送书时重建缓存：

- 候选玩家列表：`temp.request_menu.players`
- 当前菜单快照：`temp.current_request_menu`
- 显示列表：`temp.request_menu.display_list`

显示列表固定为 39 个元素：偶数索引 `0, 2, ..., 38` 是最多 20 个玩家名，
奇数索引是灰色 `|` 分隔符。菜单槽位的触发值为：

```text
-2       上一页
-3..-22  当前页 20 个候选槽位
-23      下一页
```

在 Minecraft range 语法中必须写 `-22..-3`，不能写 `-3..-22`。

`tpa` / `tpa.tpa` 与 `tpa.tpahere` 的正数仍表示解析后的目标编号；负数只用于
请求菜单导航和槽位选择。改动其中任一项时必须同步检查
`tpa:tick`、`tpa:request_menu/tpa`、`tpa:request_menu/tpahere` 及其分发函数。

### Home 与 Warp 数据模型

Home 主存储是带 `uid`、`id`、坐标和小写 `dimension` 键的复合标签列表；
Home 的 `get`、`set`、`remove` 接口通过 `home/scan` 使用哨兵旋转。菜单读取
可通过同一套扫描逻辑收集当前 UID 的多个 Home。`home/capture` 只构造候选
数据，`home/upsert` 负责替换或追加，`home/set` 负责组合二者。

Home 菜单不依赖 `home[]` 物理列表的顺序来生成页面：
`home/menu/has_home` 从当前页的起始 ID 开始，按递增 ID 多次调用精确的
`tpa:home/get`，只将找到的 Home 追加到 `temp.home_page_entries`。因此传给
`home/menu/prepare_output` 的输入是按 ID 升序排列、且只包含已存在 Home 的列表，
长度可以小于 5；缺失槽位由输出准备阶段根据 `#home.max_id` 补成可设置的槽位，
超过最大 ID 的槽位则保持为空。

Home 页码在 `home_pages` 中按 UID 持久化。`home/page/set_max_id` 会更新该玩家
记录中的最大 Home ID，但它本身不负责把当前页码限制到新的总页数；删除高位 Home
或旧页码超过新页数时，必须在菜单流程中显式验证并处理页码回退。

Warp 主存储也是列表：`warp[0]` 是元数据，真正的公共传送点从 `warp[1]` 开始；
Warp 没有独立的 index 键，列表位置就是索引。Warp 条目使用小写 `dimension`。
`tpa:update/from_206/warp` 会保留 `warp[0]`，并将旧 `dim`/`Dimension` 转换为
`dimension`。实体原生 NBT `Dimension` 不能改名。

版本迁移入口按来源版本组织：`tpa:update/from_205` 处理旧版本通用兼容状态，
`tpa:update/from_206/home` 和 `tpa:update/from_206/warp` 处理 2.0.6 结构迁移。
新增迁移不要再创建裸的 `tpa:update/home` 或 `tpa:update/warp` 路径；同一来源
版本的多个模块应放在对应的 `from_<version>` 目录下。

### Warp 菜单与页码模型

新版 Warp 存储仍是一份列表：`warp[0]` 是元数据位置，真正的公共传送点从
`warp[1]` 开始；Warp 没有独立的 `index` 键，列表位置就是它的索引。`warp[0]`
中的其它元数据必须保留，不能为了清理临时按钮而把整个复合标签重设为 `{}`。

当前主版本的菜单每页显示 5 个 Warp，槽位使用相对触发值：

```text
-2       上一页
-3..-7   当前页的 5 个相对槽位
-8       下一页
-1       打开 Warp 菜单
1..      直接访问绝对 Warp 索引
```

`warp[0].pages` 是按 UID 保存玩家页码的复合标签列表，例如
`[{uid: 12, page: 2}, ...]`。页码读写通过 `warp/page/get`、`warp/page/set` 和
哨兵旋转扫描完成，不能改成一个全局页码或只按在线玩家保存。翻页后必须让后续
`warp/menu` 使用 `page.result`，而不是遗留的触发值或局部槽位值。

当前 Warp 仍有这些需要验证或修复的边界：

- `warp/page/set` 必须重置 `#warp.page.store_result`，不能误写成
  `#warp.store_result`；扫描完成后再将 `#warp.page.result` 设置为候选页码。
- 普通 `/reload` 不应清空已有的 `warp[0].pages`；初始化新存储和重载清理必须
  区分处理。
- `prepare_output` 对外声明 `List[5]` 时，最后一页不足 5 个槽位也必须提供完整的
  空槽结构，或者输出层必须显式判断槽位存在。空槽不能遗留可点击事件。
- 修改主版本 Warp 后必须检查所有 `format_*` overlay。尤其要搜索旧的
  `data modify storage tpa:tpa warp[0] set value {}`；26.3 的格式由当前
  `pack.mcmeta` 的格式范围决定，不能仅凭目录名判断实际生效文件。

### 在线玩家初始化与同步

`tick` 的在线初始化是一个节流闸门，而不是普通的状态刷新：每次调用最多通过
一个 `@p[scores={tpa.is_online=0}]` 执行 `tpa:on_join`；处理后若仍有
`tpa.is_online=0` 的玩家，必须立即 `return`，暂停请求、菜单、触发器分发等主逻辑，
下一次 tick 再处理下一名玩家。这样同一 tick 加入多名玩家时也会逐个完成 UID、用户
索引、个人设置、Back 清理和 Home 迁移。

`on_join` 是以当前执行者为单位的函数：其中标记在线状态的命令必须使用 `@s`，不能
使用 `@a` 把其它尚未初始化的玩家提前标记为已处理。`sync_online_state` 应放在
“不存在未初始化玩家”的检查之后；它负责重置旧在线快照、将当前 `@a` 标记为在线，
并把当前人数写入 `#total_players`。把它放在 `on_join` 闸门之前会掩盖尚未处理的玩家。

当前实现已经在 `tick` 中逐 tick 处理最多一名
`@p[scores={tpa.is_online=0}]`，未初始化玩家仍存在时立即 `return`；
`sync_online_state` 在闸门通过后重置旧快照、标记当前 `@a` 并更新人数，
`on_join` 以 `@s` 完成当前玩家初始化。仍需通过多人同 tick 加入、离开、重连和
`/reload` 场景进行游戏内回归，不要把“已有实现”误认为“已完成测试”。

### Back 接口约定

Back 长期数据是带 `uid` 的复合标签列表，扫描使用哨兵旋转。接口职责保持清晰：
`get` 读取匹配项，`remove` 删除匹配项，`extract` 读取并删除匹配项，
`capture` 将当前坐标放入临时结果，`set` 负责组合 `capture` 与 `upsert`，
而 `upsert` 替换已有匹配项或追加新项。普通 `/trigger back` 当前走
`back/get -> back/teleport -> back/capture -> back/upsert`，因此先保存旧位置，
传送后再把当前位置写回 Back。

新版共享传送缓存使用：

```text
temp.teleport.Pos
temp.teleport.Rotation
temp.teleport.Dimension
```

其中 `Dimension` 是本项目临时传送结构的约定；`back`、`home`、`warp` 和
`tp_pos` 的调用方必须与 `teleport/main` 保持一致。传送目标的持久数据字段仍是
小写 `dimension`。
临时 storage 在下一次访问相关数据前清理即可；扫描函数负责移除哨兵，不需要在每个
接口结束时重复清理。匹配状态沿用 `back_scan` 等既有语义，不要无目的改名为
`matched`。

### 语言同步工作流

`scripts/lang/zh_cn.yml` 是基准语言；`scripts/todo_translate.yml` 是翻译待办和
输入文件，不是每次运行都应被完全重写的临时输出。未翻译键使用 `null`，译者直接在
该 YAML 中填写内容后再运行同步脚本；脚本应保留尚未处理的条目、按基准语言顺序同步
其它语言，并避免内容未变化时改写生成文件。生成的 `init_storage_lang.mcfunction`
仍然属于构建产物，不要手工维护。

`build.py` 会调用语言同步实现生成内存中的语言目标；默认使用检查模式，不应因
纯构建而修改 YAML。只有显式传入 `--sync-languages` 才会写回同步语言和待办文件。
构建产物输出到 `build/`，`deploy.py` 默认先运行 `build.py`，再根据
`build/manifest.json` 将适配版本部署到 `servers/<version>/world/datapacks/`。

## 已完成任务

以下为近期提交和 TODO 已勾选项反映的完成状态：

- 在线玩家初始化已经采用 UID 关联和逐人处理的设计；多人并发、重连和 reload
  的游戏内回归仍待完成。
- 请求系统已支持多请求场景的接受、取消和拒绝；拒绝按钮、声音和输出已加入。
- 请求菜单已改为缓存列表加固定 20 槽位渲染，并支持空列表 `0/0` 状态、
  翻页与不可用翻页按钮。
- TPA / TPAHere 菜单、Home、Back、Here 和部分输出流程已进行结构化拆分；
  常用输出统一趋向 `tpa:output/one_arg` 和 `tpa:output/standard`。
- 菜单按钮权限边框规则已定义并已在部分菜单落地：
  无点击事件为灰色、无需 OP 为白色、需要 OP 为金色。
- `tpa:available` 等谓词、Carpet 假人兼容、书容器相关谓词和
  1.21.5 以前的兼容路径已进行过修复。
- `simple_menu` 的旧功能已从主要流程中移除；仍保留同名 trigger 的兼容痕迹时，
  不应擅自把它当作新功能入口。
- 语言格式化已支持 `%s` / `%1$s` 形式的参数顺序，并生成参数拆分及
  `_format` 信息。
- `sync_lang.py` 生成的语言 `_format` 键是参数排列的机器元数据，不是待翻译文本。
  例如 `Some language %1$s other languages %2$s more languages` 会被拆成三个
  文本片段，并生成 `_format: 0`；`0` 表示参数仍按 `1, 2` 的自然顺序排列。
  翻译者应编辑原始字符串，不要手动翻译、删除或重命名这些 `_format` 键。
- `sync_lang.py` 会把带一个 `%s` 占位符的语言字符串生成为两个字符串片段；
  运行时可将参数组件插入片段列表的索引 `1`，得到“前缀、参数、后缀”的顺序。
  多参数字符串同样按占位符拆成片段，插入位置应依据占位符顺序和生成的 `_format`
  元数据处理，不能把生成结果当作单一字符串直接替换。
- 主包已迁移到 `src/extra` 构建架构；版本特有手写内容放在
  `src/extra/<version>/data`，通用语法转换放在 `scripts/build_rules/`。
- Home 的列表式 `get`、`set`、`remove` 接口和 Warp 的 `dimension` 字段迁移流程
  已加入主包。

## 未完成任务

### 近期应优先处理

- 请求菜单 `tpa:request_menu/display/tpahere` 需要复查：当前文件存在重复的
  候选列表 `tellraw`，且分隔符奇数索引的 storage 组件缺少 `interpret: true`。
  先修复并在游戏内确认 TPAHere 菜单只输出一次。
- 修复并回归在线玩家初始化：确认同一 tick 加入多名玩家时每 tick 只执行一名
  `on_join`，并确认玩家离开、重连和 `/reload` 后 `tpa.is_online` 快照都能恢复。
- 完成 Warp 菜单翻页回归：确认 `warp[0].pages` 不会在重载或菜单结束时被清空，
  第二页槽位不会回到第一页，最后一页的空槽不会读取缺失数据或携带点击事件。
- 为主版本建立并实际执行测试矩阵：1.20.2、1.20.4、1.20.5、1.21、1.21.5、
  1.21.6、26.2 和 26.3；旧版本矩阵也尚未完成。
- 更新 README / 发布文档，使 v2.1、支持范围和实际功能一致。
- 继续检查 Home、Warp、菜单按钮状态和请求流程在重载、多人并发、假人开启时的
  回归。
- 验证 `tpa:update/from_206/home` 与 `tpa:update/from_206/warp` 在真实旧数据上的
  幂等性，尤其是 Warp 元数据 `warp[0]`、旧维度键和 Home 冲突槽位。

### 架构与体验待办

- 完成 ID / UID / 玩家显示列表的整体重构，明确所有持久数据的身份键。
- 为“复合标签列表按特定键查找”的重复逻辑建立通用 `List` 抽象或统一函数组。
- 将 Home / Warp 的命令存储更新逻辑提取为独立更新函数。
- 继续完善 Home 的列表扫描、菜单读取和旧格式迁移边界；当前不要在未测试时重新
  引入动态路径或大规模改变长期数据结构。
- 重写 Dialog；在明确开始此任务前不要顺手调整 `dialog/`。
- 改进传送安全性和体验：安全落点、延迟/移动中断、传送锚点或二分传送方案。
- 继续处理日语语序、维度本地化、菜单书格式、Warp 菜单与动态按钮体验。

## 关键设计决定

### 版本与兼容性

- 当前任务默认修改 `src/extra/data` 或对应的 `src/extra/<version>/data` overlay。
- 若任务同时影响 `1.15-1.20.1`，优先维持旧版可执行的列表加哨兵遍历方案；
  不要把宏函数、`return` 或新版 NBT 文本组件格式直接复制进旧版路径。
- 主版本可以使用其目标格式支持的机制，但应把版本特有实现隔离在适当 overlay，
  并保留清晰的调用边界。
- 不要把 JSON 文本组件和 1.21.5 之后的 NBT 文本组件格式混用。兼容旧版的
  路径仍应输出旧格式。

### 语言与输出

- `scripts/lang/zh_cn.yml` 是基础语言源；`en_us.yml`、`ja_jp.yml`、
  `zh_tw.yml` 等通过 `scripts/lang/sync_lang.py` 补齐并同步。
- `tpa:init_storage_lang` 和 `tpa_extra:init_storage_lang` 是生成文件。修改语言键
  时编辑 YAML 后运行同步脚本，**不要手写这些生成的 `.mcfunction` 文件**。
- 新输出优先调用 `tpa:output/standard` 或 `tpa:output/one_arg`。使用
  `one_arg` 且参数来自计分板时，先把分数存入 `temp.output.arg`，再转换为字符串：

```mcfunction
execute store storage tpa:tpa temp.output.arg int 1 run scoreboard players get #value tpa.variables
data modify storage tpa:tpa temp.output.arg set string storage tpa:tpa temp.output.arg
```

- 从 `loaded_lang` 或 storage 读取可解释文本时，保留 `interpret: true`；
  省略它会显示原始 JSON/SNBT，而不是预期文本。

### 菜单交互

- 禁用按钮没有点击事件，hover 直接说明不可用原因；不要依赖“点击后才报错”。
- Home 菜单允许使用“有点击事件”和“无点击事件”的并排文本组件来切换按钮状态：
  通过让其中一个分支的 label 为空来控制实际显示的分支，同时控制颜色和是否带有
  click event。未显示分支的空 label、缺少按钮数据或静态模板中的点击事件不应直接
  判定为 bug；审查时应检查最终渲染出的文本和可点击区域。
- 按钮外侧方括号由调用处硬编码，语言键只保存按钮正文，避免各语言重复定义边框。
- 按钮边框色统一为：无点击事件灰色；普通可用白色；需要 OP 金色。
- 翻页按钮边框白色、正文青色；翻页后仍显示相应的菜单标题。
- 请求列表只显示游戏名并以灰色 `|` 分隔，不在名称前额外显示 trigger 数字。
- `home/menu/has_home` 在构造 Home 输出前负责重置 `temp.output`；Home 输出函数
  可以假定输入缓存已经是本次菜单的新数据，不需要重复清理或复用上一次菜单的
  `temp.output`。
- Home 页面没有有效条目时不要伪造 `start_index-end_index`（例如 `0-0`）。
  这种情况应使用独立语言键，例如
  `home_selector_page_empty: "共 %s 个传送点槽位，本页暂无已设置的传送点"`；
  “已设置”比“有效”更准确，因为这里表达的是槽位为空，而不是数据校验失败。
  `home_selector_index` 或页面范围文本只应在确实存在条目时显示真实 ID 范围；
  空页使用 `home_selector_page_empty`，不要复用范围格式。
  当前 `output/home/menu` 会消费这些摘要字段，并通过 `output/selector/append_indexes`
  组装非空页的 ID 范围；空页使用独立的 `index_format: 2`，只插入
  `total_slots`，不能让格式解析器去读取不存在的 `start_index`、`en_dash` 或
  `end_index`。

### 玩家、假人与文本解析

- `tpa:on_join` 的逐人处理不可改回批量“只重置分数”的模式：批量赋 UID 不会保证
  玩家被追加到 users / 身份列表。
- `tpa:get_name` 依赖带 `tpa.text_display` tag 的 `text_display` 实体和共享
  `temp.name`；调用时必须保证 `@s` 是目标玩家。加载函数会尝试生成该实体。
- Carpet 假人修复通过 `tpa:fake_player_fix/tag` 的宏参数调用；修改该流程时必须同时
  验证开启和关闭配置时普通玩家都满足 `tpa:available`。
- `users/set_name` 的输入监听和确认菜单通过玩家 UID 对应的菜单快照关联：
  `menu[{marked:1b}].buttons[{input:1b}].operation` 记录目标操作，快照中的
  `input` 保存待写入的玩家名。应用时必须重新通过 UID 读取用户记录，并确认
  `users/get` 与 `users/set` 的 `#users.result` 均为 `1` 后才能删除快照或输出成功；
  失败时保留确认快照，避免报告未发生的更改。

## 下一步计划

1. 修复并手工测试 `request_menu/display/tpahere` 的重复渲染与 `interpret` 问题。
2. 以两名以上玩家、超过 20 名候选、无候选、跨页、多个待接收请求、自动接受、
   拒绝和取消为场景，回归请求系统。
3. 在 1.20.2 和 26.3 先跑基础测试，再扩展到完整版本矩阵。
4. 在行为稳定后更新 README、发布说明和 TODO 的版本状态。
5. 再开始 List 抽象、Home/Warp 存储策略和 Dialog 重写等较大重构，避免与请求系统
   回归混在同一个改动中。

## 容易踩坑的地方

- `scripts/deploy.py` 默认先运行 `build.py`，再删除目标服务器中的旧构建数据包并
  复制对应的 `build/` artifact。它是部署操作，不是普通的验证命令；调试已有构建
  时可使用 `--no-build`。
- `load.mcfunction` 会重置部分计分板、storage 和 tag；重载刷屏或状态丢失时先检查
  这里以及 `on_join`，不要只看菜单函数。
- tick 会先处理一名尚未初始化的玩家并暂停常规流程一个 tick。这个节流是为了让
  用户列表写入按玩家完成，不能在不了解副作用时删掉。
- trigger 计分项需要在 tick 中不断 `enable`。新增 `/trigger` 命令若没有对应 enable
  和分发逻辑，按钮会表现为“只能点一次”或完全无效。
- `storage tpa:tpa temp`、`request_selector.req`、`request_selector.recv` 的写入顺序
  很重要。循环列表时先确认哨兵、移除当前元素、再决定是否 append，避免死循环或
  丢失请求。
- Minecraft 的 range 写法要求由小到大，例如 `-22..-3`；反写会导致数据包解析错误。
- `text_display` 不只用于视觉显示，也被用作文本组件/名字解析桥梁。不要因“看似多余”
  而删除、改 tag 或在加载时无条件重复生成。
- `format_*` overlay 会覆盖基础路径的同名资源。修改后若游戏行为没有变化，先检查
  `build/pack.mcmeta` 的 overlay 顺序，以及目标资源是否被更高版本层覆盖。
- 不要直接编辑 `build/`；它是可删除、可重建的生成目录。版本转换规则写在
  `scripts/build_rules/`，手写版本差异写在 `src/extra/<version>/data`。
- 语言源文件是 UTF-8。PowerShell 输出偶有乱码，不代表文件编码损坏；不要据此重写
  全部语言文件。
- 工作区可能包含用户尚未提交的改动。只改与任务直接相关的文件，不要 reset、revert
  或顺手格式化无关内容。
