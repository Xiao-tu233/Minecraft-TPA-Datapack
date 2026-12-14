Project To-do lists:

 TESTS:
- [ ] mc1.13 on 1.13
- [ ] mc1.15 on 1.15
- [ ] mc1.15 on 1.20.1
- [ ] mc1.20.2 on 1.20.2
- [ ] mc1.20.2 on 1.20.4
- [ ] mc1.20.2 on 1.20.5
- [ ] mc1.20.2 on 1.21
- [ ] mc1.20.2 on 1.21.5
- [ ] mc1.20.2 on 1.21.6
- [ ] mc1.20.2 on lastest release

# v2.1 TO DO

## Critical Bugs　(“现在有什么坏掉了？”)
- [x] BUG ENCOUTNED: 1.20.10 get name gets nothing
- [ ] 传送过程有可能会触发Caves & Cliffs成就
- [x] Warps 菜单中 补全指令的tooltip 缺省了数字作为指令的一部分: warp菜单不再使用需要补全的按钮
- [x] Dialog 在远离出生点的地方不工作
- [x] 测试1.21.6+ 版本中 tpa:get_name 是不是因为text_display实体未生成而导致的获取失败
- [x] 语言选择菜单中的数字丢失了
- [x] tpa:uninstall 不显示了
- [x] 需要更多测试: component_parser 似乎不工作 REMOVED
- [x] File name: TPA_datapack-{VERSION}{-LIGHT}{MC_VERSION} -> TPA_Datapack-{VERSION}{-LIGHT}{MC_VERSION} 
                     ^　　　　　　　　　　　　　　　　　　　　　　 ^
- [x] 三种原版维度不应该允许更改数字和命名空间ID
- [x] TPA菜单对话框菜单应该和Manhunt一样 通过esc同样可以启动
- [x] Fixed grammar exceptions in predicates
- [x] 对话框菜单不显示玩家
- [x] trigger warp 不显示语言
- [x] Back不再会在离线时移除 在设置菜单中增加移除所有玩家上一位置按钮 玩家同样可以通过/trigger back set -1 移除自己的上一位置

## Release blockers (“什么问题会阻止发版？”)
- [ ] edit docs
- [ ] main entries of book, search_id, tp_pos
- [x] back, home 的数据存储格式

## Architecture Refactor (“什么结构已经撑不住了？”)

- [x] ID 改革
     id译名： 编号
     uid译名：用户编号
     玩家id译名：玩家名称
     对于每个玩家（uid）建立他们自己的名单显示列表 记录上一次呼出菜单时每个玩家的顺序 在每次呼出任何TPA菜单或刷新传送菜单书时的时候更新列表
     建立公共存储 Compound Array 格式为 每个Compound包括 reqer uid, recver uid, req direction(bool), time out(int, 单位tick)
     建立两个新的触发器准则记分项（分别用来控制两个方向的请求）
      玩家发送请求后 循环遍历名单显示列表查找所申请的玩家uid 然后将新触发器的请求转化为tpa.tpa/tpa.tpahere + 接受者uid的对应请求（或者跳过这一步但做兼容） 最后将其记录到 公共存储中
     菜单调用方面 在每次调用菜单时在temp建立空列表 遍历所有玩家将允许被发送请求的玩家加入temp 
     最后用模板tellraw来显示固定人数的菜单（伪代码形似tellraw @s [{nbt: tempList[0]}, ... {nbt:tempList[20]}] 
     需要考虑一点 是否应该允许玩家同时像两名玩家发送请求 基于新的方式似乎是可以实现的 但是不知道有没有必要
     使用modrinth上数据包的方案 loottable获得玩家头颅从而获得玩家游戏名
     考虑是否有开销影响：在每个玩家进游戏的时候计算他们的游戏名 然后仅仅在构建菜单是调用他们而不是对于每个玩家都重新计算 （此处有优化空间 可以复制一份uid和玩家游戏名的数组 在每查找到一名玩家后移除一个）
     新的id管理方案可以直接移除id修复（或者保守一点将其移入设置界面）

- [x] 移除了simple menu
- [x] 区分对应所需权限的按钮 with 不同的按钮边框颜色
  无点击事件 灰色
  无需op 白色
  需op 金色
- [x] 请求重复的检测似乎没有工作
- [x] 超时/请求失效时不会提示玩家
- [x] TPAHERE
- [x] condition of cancel multiple requests and accept multiple requests
- [x]  避免leftpart 和rightpart 使用列表
  对于2个插入元素及以上 使用顺序数字来表示 
  0 for ABC
  1 for ACB
  2 for BAC
  and ...3 more
  Consider more flexible way for language extras: containing indexes checking when language is loaded
   在yml中只需要用%1$s, %2$s来表示参数的位置 并由python脚本进行解析
   对于含一个参数的语言键 将两部分分开打包成列表
   对于含两个及以上的参数的语言键, 分开打包成列表之后用添加"_format"的键另建一个上述的表示顺序的数字
   并根据参数数量在调用时使用output文件夹下的函数解析输出
- [x] sync_lang.py 可能没有在其他的format版本中生效
- [ ] 语言的index键应该在reload的时候被添加而不是语言的yml里
- [x] tpa.lang_temp -> tpa.selected_language(tpa.slct_lang)
- [ ] 需要比较两个子版本并移除两者不同的计分板并移除 同时计分板计分项重命名需要迁移
- [x] 考虑使用调试模组 Sniffer BV14TmrB1EhA
- [x] 将主版本改为26.3
- [x] 增加更多脚本 在增加新功能的时候同步更改
- [ ] 单独的update函数来更新命令存储(关于home)
      ```text
            ## UID 缺失时的处理

            不要把没有 UID 的玩家写成 `uid: 0`。建议：

            ```text
            uid = 0       保留给无效/未识别身份
            uid = -1      仅用于临时迁移状态
            ```

            处理规则：

            1. 玩家在线：直接使用当前执行者的 `tpa.uid`。
            2. 玩家离线但 `users[uid]` 存在：使用 users 映射。
            3. 名字和 UID 都无法确认：保留原始数据，不删除，并放入待处理区域。
            4. `migrate_specific` 提供 name 和 uid 时：
               - UID 能找到对应名字且与 name 不一致，应警告，不要静默覆盖；
               - UID 查不到时，才允许采用用户提供的 name；
               - 缺少 UID 时，先通过 users 反查；
               - 仍找不到时，再进入两次确认的“创建 UID”流程。

            最重要的是：手动创建 UID 后，玩家下次加入时必须先按名字或别名查找已有 UID，不能再次执行普通的新玩家 UID 分配。

            ## `users` 当前结构是否需要马上改

            当前：

            ```snbt
            users: ["", "PictureIsHere", "OtherPlayer"]
            ```

            作为：

            ```text
            UID -> 玩家名
            ```

            的索引是合理的，尤其适合当前兼容旧版本的实现。暂时不建议为了 Home 迁移同时重构它。

            但它不适合作为完整用户数据库，因为无法记录：

            - 玩家改名前的名字；
            - 首次加入时间；
            - 最后在线时间；
            - UID 是否为手动保留；
            - 用户设置或管理状态。

            长期可以升级成：

            ```snbt
            users: [
               {},
               {
                  uid: 1,
                  name: "PictureIsHere",
                  aliases: ["OldName"],
                  reserved: 0b
               }
            ]
            ```

            不过这会影响大量旧代码。更稳妥的过渡方案是保留现有：

            ```snbt
            users: ["", "PictureIsHere"]
            ```

            再增加：

            ```snbt
            user_meta: [
               {
                  uid: 1,
                  aliases: ["OldName"],
                  reserved: 0b
               }
            ]
            ```

            这样现有 `users[uid]` 访问方式不变，同时可以支持未来的用户管理。

            ## 一个必须提前考虑的问题

            旧 Home 是按玩家名存储的：

            ```text
            option.home_legacy.<name>
            ```

            如果玩家改过名字，仅依赖当前 `users[uid]` 可能找不到旧节点。因此建议保留别名，或者允许：

            ```mcfunction
            /function tpa:update/home/migrate_specific {with: {name: "OldName", uid: 1, index: 3}}
            ```

            总体上，你的字符串解析方案适合作为一次性的完整迁移器。关键是：

            - 不用空槽位判断结束；
            - 只在完整解析并成功写入后删除旧槽位；
            - UID 无法确认时保留数据；
            - `users` 先作为索引使用，用户资料以后再独立扩展。
            ```
            - [x] 当对应用户的所有home已经被迁移 option.home_legacy.<name> 路径并没有被移除
            - 对未知用户名的储存尚未测试并有待商榷

- [ ] 建立List(名字可以再斟酌一下)的class 用来处理所有 列表里放复合标签 且用复合标签的特定键来辩识是否匹配的所有对象
       - 了解到新的语法特性: [{...}] 可以作为列表索引
- [x] 数据包第一次被加载时服务器里玩家的id不会正确的被加入users列表
   - [ ] 应包含更新程序: 添加玩家id到users 对于空位置使用占位符 在玩家上线时加入 而不是直接append 否则会导致index和uid不对齐
- [ ] 核心功能仍需重新测试：有时请求无法正确发送

## Experimental Ideas (“哪些东西很酷但还不确定？”)
- [ ] Head gestures (Functions are at zhencangthings/datapacks/head_gestures)
   - Sneak + Head up/down: Agree/Deny
   - Sneak + Turn around: open menu
   - Sneak + left/right turn > 30 degs, left/right option
   - Sneak + Head up for 5 secs: temply disable hg
   - And then without sneak, down for 3 secs: enable
   - every gestures should be interface-ized
   - Tutorial for new players
   - 使用粒子效果来引导手势
- [ ] Add Signed Binary TP(to avoid numbers like 1023 takes too long)
- [ ] For 1.13-1.15 添加虚拟物品实体储存1.15+的 storage tpa:tpa 物品储存位置需要被加载到(玩家位置上空 或 出生点常加载区块) 或者考虑边界潜影盒 里面存放带有数据备份的物品
- [ ] Considering use `execute positioned over <heightmap> -> execute: 将执行位置设置为符合特定高度图的一纵列方块的最高的位置。`
- [ ] Add Search ID Book back, by crafting TPA menu book to get one
- [ ] 增加数据包设置项管理
- [ ] Add [APPLY] button in options menu
- [ ] trigger记分板显示名最好可以带颜色
- [ ] 尝试execute at, execute position子指令能不能把二分法的approach缩减到一个1tick
- [ ] uid管理设置项
- [ ] 作为高级选项设置项 
      对 1.21.5- 的版本增加非宏函数检测的get_name方式(边界潜影盒用战利品表获取头颅获取头颅数据) 
      并在1.20.1- 版本事实默认开启, 
      1.20.2+ 默认关闭
      对于1.20.2-1.21.5版本 get_name 本身需要宏函数在大量使用的场景会导致卡顿 所以保留选项作为性能优化的推荐选项
- [ ] 对于传送的目标坐标应该存在判定 如果目标位置不合法则返回这次传送 如果back不合法应该不储存这次back
- [ ] 传送前摇 落地空气检测
- [ ] Consider about the color of actionbar
- [ ] 加入服务器预设配置 方便不同体量服务器
- [ ] Show specific player amount in TPA menu according to the currently server player and even server settings
- [ ] 将输出调整整合成单独的输出菜单 包括 聊天栏显示开关 动作栏显示开关 对话框显示开关 头部手势开关
   - 当动作栏显示为关时 强制聊天栏为开 
   - 当聊天栏显示为关和动作栏显示为开时 自动开启头部手势并配提示 在该情况下强制关闭头部手势会带警告
   - 当对话框显示为开时 对应菜单仅在对话框显示 不再在聊天栏/动作栏显示  同时在通知输出位置提示对话框已打开 附按钮作为fallback输出聊天栏/动作栏 如果对话框菜单没有被正确渲染
- [ ] back, home, warp, tp_pos 等调用teleport模块接口的功能需要向接口传入完成时的输出以及其他额外数据
- [ ] Update TPA book format, including buttons in TPA menu
- [ ] 被显示的通知的语言应该基于看到这个通知的玩家是谁 而不是触发事件的玩家: 具体来说 玩家被不同语言玩家发送请求 收到请求的通知应该为recver的lang而不是reqer
      - [ ] 考虑将load_lang函数在一般的流程里面都移动到呼出output函数以前而不是函数的一开始
- [ ] 重构输出体系，区分输出类型与输出位置
   - 输出类型分为 notification（通知）、menu（菜单）、announcement（广播）
   - 输出位置分为动作栏、聊天栏、对话框；对话框不用于普通通知
   - 统一对外接口，调用方通过 temp.output 提供已准备好的输出参数：
      - output/standard：无参数通知
      - output/one_arg：一个参数的通知
      - output/two_args：两个参数的通知
      - output/one_arg_with_buttons：一个参数且附带按钮的通知
      - output/two_args_with_buttons：两个参数且附带按钮的通知
      - output/menu：菜单
      - output/anouncement：广播，暂沿用现有接口拼写
   - 两参数输出根据语言键的 _format 调整参数顺序；参数对应的悬停信息也应一起调整
   - 一个参数可以表示预先组合好的内容，例如坐标、维度等信息组成的完整文本
   - 输出语言以接收者为准；广播需要按各接收者的语言和输出设置分别准备内容
   - 普通通知不得覆盖玩家当前菜单的操作映射
   - 菜单定义以 dialog 格式为基础，保留聊天栏使用的扩展字段：
      - space：当前按钮之前的间隔
      - brackets：聊天栏按钮的外部装饰括号
      - slot_key：按钮的语义标识，不依赖 action.command 是否存在
   - 支持对话框的版本默认优先使用对话框菜单；保留聊天栏/动作栏 fallback
   - 输出设置与现有聊天栏、动作栏、对话框、HG 开关设计合并处理

- [ ] 统一菜单与通知按钮的服务器操作入口，避免为各业务按钮生成不同点击命令
   - 普通按钮统一使用 /trigger tpa set <value>，固定数值协议：
      - 0：待机，不执行操作
      - 1：全局打开 TPA 菜单，保留 /trigger tpa 的裸指令用法
      - 2..51：当前菜单的按钮槽位 1..50
      - 52..71：循环通知按钮槽位 1..20
      - 其余数值暂不分配，按无效输入处理
   - 数学对应关系：
      - 菜单槽位 = tpa - 1
      - 通知槽位 = tpa - 51
   - tpa 待机值改为 0；输入被取走后恢复为 0，保证裸 /trigger tpa 始终得到 1
   - 原先通过 tpa 正数直接指定目标 UID 的行为由菜单替代
   - 50 个菜单槽位包含内容按钮、翻页、返回、确认、取消等全部服务器操作
   - 每个玩家只保存一份当前菜单按钮映射；打开其他菜单或翻页时重建
   - 点击命令只表示槽位，具体操作与参数从当前执行玩家的映射中读取
   - 固定点击命令不携带历史菜单来源；旧聊天菜单按钮会按当前菜单的同号槽位解释
   - 纯客户端动作，例如复制剪贴板、suggest command，保留对应原生动作类型
   - 需要权限的菜单按钮使用固定函数入口：
      - /function tpa:menu/buttons/1
      - ...
      - /function tpa:menu/buttons/50
   - 权限入口与普通入口共用按钮映射，但区分调用来源与操作权限
   - 普通 trigger 入口不得执行标记为需要权限的操作
   - 按钮映射保存 slot、slot_key、operation、access、enabled、args
   - operation 使用已知操作类型，由固定分发函数执行，不保存并执行任意命令字符串
   - 逐步移除原有菜单专用的 tpa.* trigger，并同步修改 load、tick、菜单、传送书和兼容路径
   - 只移除对应 trigger；tpa.uid 等非 trigger 计分项不属于本次移除范围

- [ ] 保留四个无参数核心快捷指令
   - /trigger tpaccept：执行正常的接受请求行为
   - /trigger back：返回上一位置
   - /trigger home：传送当前玩家的 Home 1
   - /trigger warp：传送公开顺序中的 Warp 1
   - 后续携带 set 的任何数值都不作为业务参数，统一按调用一次快捷指令处理
   - 包括 set 0、负数等输入；不能只依赖分数非 0 判断是否发生调用
   - 验证跨版本的 trigger 调用检测、分数清理与重新 enable 顺序
   - Home 1 未设置时提示未设置，不自动寻找其他 Home
   - Warp 公开顺序变化后，新的第一个 Warp 成为快捷传送点
   - 原有通过这些指令特征值进入的其他操作迁移到菜单

- [ ] 按玩家建立统一菜单会话，供聊天栏、对话框和 HG 共用
   - 保存操作者 UID、菜单类型、菜单上下文、菜单修订号
   - 保存逻辑条目指针 cursor、当前按钮焦点 focus_slot、每页条数
   - 根据逻辑条目指针计算页码，不让页码与指针分别变化后互相冲突
   - Home/users 的未设置槽位也属于逻辑槽位，不能因缺少记录而压缩位置
   - 条目选择与条目上的操作按钮选择分开处理
   - 保存显示所需的轻量快照、目标引用及当前最多 50 个按钮映射
   - 不为每名玩家完整复制所有业务 storage
   - 保存返回上一级所需的菜单类型、上下文和焦点；返回时重新构建显示与按钮映射
   - requests 继续表示真实请求，不与候选名单、显示快照或按钮映射混合
   - request_menu、request_selector 中属于显示和选择状态的部分逐步接入统一会话
   - 菜单快照用于保持显示对象与操作目标的对应关系，执行前仍需检查目标当前状态
   - HG 沿用已有手势设计，通过当前菜单焦点执行相同的操作分发
   - 高频手势检测优先使用玩家计分板；不每 tick 扫描完整业务列表或重建菜单
   - 切换条目、切换操作、确认、返回等事件发生时再更新对应缓存
   - 同一次手势只提交一个动作；长按禁用 HG 不得同时触发普通同意操作

- [ ] 为需要稳定身份的业务记录引入 rid（记录 ID）
   - 原有 id/index 继续用于显示编号、排序和快捷访问；rid 用于标识记录本身
   - rid 在所属存储内唯一，记录创建后不因列表移动或显示编号变化而改变
   - 记录删除后不复用其 rid
   - rid 分配计数持久化，reload 不重置
   - 不通过“现存记录最大 rid + 1”重建计数，避免复用已删除记录的编号
   - 为现有记录补充分配 rid，并保留原有数据、顺序和元数据
   - 缓存按钮行为时保存目标 rid，不只保存物理列表位置
   - 例如 Warp#3 因前面的记录被删除而变成 Warp#2，旧按钮仍按原 rid 找到它
   - 执行时重新按 rid 读取当前记录；目标不存在则提示失效，不回退到原 index
   - rid 解决记录重排后的身份定位，不用于辨别同一固定命令来自哪个历史菜单
   - rid 与内容版本不是同一概念；本次不额外引入编辑版本冲突检查

- [ ] 带按钮通知使用每玩家独立的 20 槽循环操作缓存
   - 使用 tpa 的 52..71，对应通知按钮槽位 1..20 (暂时规定 考虑预留通用槽位如翻页)
   - 按按钮数量分配，不按通知条数分配；无按钮通知不占槽位
   - 每条带两个按钮的通知占用两个槽位
   - 保存下一分配槽位 next_slot 和各槽位的操作类型、参数、目标身份
   - 每次分配后 next_slot 循环到下一个槽位，超过 20 后回到 1
   - 新操作覆盖最早的槽位绑定，历史操作直接舍弃
   - 不建立通知中心菜单，也不保留专用通知中心入口
   - 接受旧聊天按钮可能触发下一循环同号槽位操作的风险
   - 通知映射与当前菜单映射独立；新通知不替换当前菜单
   - 请求按钮仍检查真实请求是否存在、是否超时、是否已经处理
   - 接受或拒绝成功后，同一请求的其他操作也应失效
   - 被覆盖操作的真实业务数据不因缓存淘汰而自动删除

- [ ] 统一权限编辑输入，保留“写入缓存 + 确认写入”双按钮结构
   - 对话框通过 inputs + dynamic_action 写入缓存
   - 聊天栏通过 suggest command 提示写入相同的公共输入邮箱 temp.input.value
   - 写入缓存不直接修改 Warp 等业务数据；确认写入才应用修改
   - 使用一个共享输入邮箱，以及按玩家独立保存的当前菜单按钮快照
   - temp.input 只保存三个值：
      - value：待捕获的输入值
      - editor：当前预期接收输入的玩家 UID
      - locked：是否已经捕获过输入；上锁后不再监听 value
   - 每名玩家的菜单快照保存 uid 和最多 50 个 buttons；按钮记录操作类型及其参数
   - 需要输入的按钮在自身记录中保存 value、has_draft 等草稿状态，不另建输入会话编号
   - 按钮参数可以保存目标类型、目标 rid 和编辑字段；rid 是业务记录定位值，不属于输入邮箱
   - 例如 users 名称编辑菜单可保存：
      - menu: [{uid: 12, buttons: [{}, {users: {name: {uid: 14, value: "", has_draft: 0b}}}, {users: {abort: {}}}]}]
   - 触发按钮后先取得当前玩家对应的 buttons[slot]，再按已知的按钮路径匹配操作；不执行动态拼接的命令字符串
   - 打开编辑菜单时：
      - 重建该玩家的当前菜单按钮快照，放弃其上一份未确认草稿
      - 固定本次按钮的目标 rid、字段和输入写入路径
      - 清理公共邮箱中的残留值
      - 如果 editor 已指向其他玩家，提示原输入者输入入口已被接管
      - 将 editor 切换为当前玩家 UID，并将 locked 设为 0b
   - 检查到有效输入后：
      - 根据 editor 找到该玩家当前菜单中等待输入的按钮
      - 将 value 移入该按钮的草稿字段并设置 has_draft: 1b
      - 冻结该按钮草稿，只允许捕获一次有效输入
      - 通知该玩家目标、字段和具体草稿内容，提示确认或放弃
      - 将 locked 设为 1b 并清理公共 value
      - 清理公共邮箱；后续写入不改变已经冻结的草稿
   - “第一次有效输入”指第一次被处理函数检查并接受的输入
      - 不承诺捕获实际发生的第一条写入命令
      - 多次写入发生在检查之前时，只能观察到最后留下的值
      - 公共邮箱不提供真实写入者身份，编辑者需要核对生成的草稿
   - 确认写入时：
      - 校验当前执行者是否为按钮快照的 uid
      - 校验按钮仍存在、has_draft 已设置、内容合法、目标 rid 仍存在
      - 只从按钮的冻结草稿读取值，不读取公共邮箱中的实时 value
      - 不要求当前执行者仍是 editor，避免其他玩家接管输入后阻止原玩家确认
   - 其他玩家打开编辑菜单可以接管公共输入入口
      - 未生成草稿的旧菜单输入按钮停止接收，需要原玩家重新打开编辑菜单
      - 已冻结的其他玩家按钮草稿继续保留，允许各自独立确认
   - 确认或放弃只清理自己的按钮草稿和当前菜单快照
      - 只有 editor 仍指向自己时，才同时清理公共 value、editor 和 locked
      - 不得清掉其他玩家当前正在接收的输入
   - 修改同一条记录时采用后确认者生效，不额外加入 revision 冲突拦截
   - reload 可作为清理 temp.input 和玩家当前菜单快照的兜底，但不得重置 rid 分配计数
   - 输入菜单应在公共邮箱被正确填入之前之后都渲染不同的菜单:
      填入前的菜单:
      - [填入xxx] [应用(不携带点击事件)] [取消] [重新输入(取消+重新打开该菜单)]
      填入后的菜单:
      - body.contents: loaded_lang.input_captured
      - [填入xxx(不携带点击事件)] [应用] [取消] [重新输入(取消+重新打开该菜单)]


- [ ] copy_to_clipboard操作类型根据版本如此操作:
   - 1.13-1.20.1 不提供动态的copy_to_clipboard操作
   - 1.20.2-1.21.4 菜单中的操作则给出二级菜单 该菜单使用宏函数填入数值
   - 1.21.5 使用 {text: ..., click_event: {action: "copy_to_clipboard", value: 预期复制值}} 传入menu接口中原有用于字符串的数据存储路径 注意避免菜单接口定义中需要避免外部仍存在click_event字段覆盖被解析的原copy_to_clipboard字段
     ex. 预期效果为标签文本是 temp.test.input 剪切板文本为 temp.test.clipboard
     ```mcfunction
     #> (function) tpa:test/input_handler
     data modify storage tpa:tpa temp.output.menu.actions[{slot_key:"test"}].chatbar_clickevent.click_event.action set value "copy_to_clipboard"
     data modify storage tpa:tpa temp.output.menu.actions[{slot_key:"test"}].chatbar_clickevent.text set value ""
     data modify storage tpa:tpa temp.output.menu.actions[{slot_key:"test"}].chatbar_clickevent.click_event.value set from storage tpa:tpa temp.test.input
     # ... 其他字段定义
     ```

     ```mcfunction
     #> (function) tpa:output/menu
     ...
     # 省略了其他的无关组件, 注意外部不允许定义其他click_event否则会覆盖原有动态click_event
     tellraw @s [..., {interpret: true, storage: 'tpa:tpa', nbt: 'temp.output.menu.actions[{slot_key:"test"}].chatbar_chatbar', hover_event: {...}, extra: [...]}, ...]
     ...
     ```
   - 1.21.6- 聊天栏行为与1.21.5一致 对话框菜单则直接将 actions[].action.value 赋值需要复制的内容
   - 通知输出类型若存在该操作类型则使用新定义的output接口对变量部分携带copy_to_clipboard的点击事件内容使用宏参数填入(1.20.2+, 用于类似广播坐标等场景)

- [ ] 普通玩家数值输入改为菜单数字键盘
   - 数字键盘本身是普通菜单，复用 tpa 的 2..51，不新增 trigger 或专用数值区间
   - 数字区采用 3×4，包含 0..9、小数点和减号
   - 另设退格、清空、确认、取消控制按钮
   - 按玩家保存输入缓冲、符号、小数点状态及精度限制
   - 根据字段校验输入，不能提交只有减号或小数点等不完整数值
   - 进入键盘前保存上级菜单上下文与焦点
   - 确认或取消后重建上级菜单，恢复对应焦点
   - 坐标等输入不再依赖 tpa.pos.x/y/z 等专用 trigger
   - search_id 暂时移除入口；玩家名补全、软键盘等输入方案留待后续研究
   - 原生 Tab 补全的可行性单独验证，不仅取决于玩家查找算法性能

- [ ] 建立本次重构的回归场景
   - 裸 /trigger tpa 连续使用始终打开 TPA 菜单
   - 菜单 50 槽与通知 20 槽边界正确，没有编号重叠
   - 四个快捷 trigger 携带 0、负数、正数时均只执行正常快捷行为
   - 通知按钮循环覆盖、双按钮跨尾部回绕、请求过期及已处理状态
   - 菜单翻页、切换菜单、返回上级与 HG 焦点恢复
   - 普通 trigger 无法执行权限按钮对应的管理操作
   - Warp 删除前项、移动排序后，缓存操作仍定位到原 rid
   - 目标已删除及新记录创建后，旧 rid 不会命中新记录
   - 多人分别写入、接管输入入口、持有草稿并确认
   - 草稿冻结后重复写入不会改变确认内容
   - 一人确认/放弃不会清理另一人的输入与草稿
   - 同一记录由多人确认时，符合后确认者生效的约定
   - reload 后 UI/输入状态清理与长期 rid 计数保留
   - 在各目标版本检查 trigger、文本组件、dialog 及输入兼容性

- [ ] 对于部分语言 会对人物添加前/后缀 例如日语中的「さん」后缀 应当在输出时同样携带原本用户名中带有的点击事件和悬停事件

- [ ] 将文本展示实体(1.17+)移到自定义技术性维度(1.16+)里面

## Long-term Research (“哪些东西需要长期探索？”)
- [ ] Chest menu
- [ ] Add a snowball menu
- [ ] If the above one is possible, make Actionbar a screen and player and turn their rotations to control the 光标 in a GUI-like way
- [ ] 增加不同玩家对不同功能使用的可能性调整（权限组系统？）

## Performance Optimization (“哪里还能更快？” )

- [ ] Use more predicts instead of conditions "execute if"
- [x] Consider use tag instead of item customdata to select Visual Items
- [ ] 触发保护及延迟机制要基于请求是否是被接收者拖了很久才接 如果发了马上接则不应该触发这些 或者这里的threshold应该允许设置 
   {
         "teleport_delay": 3,            // 请求被接受后延迟秒数（设置为0即与原来一致）
      "interrupt_by_moving": boolean  // 可以禁止透过移动中断传送避免误判 考虑使用视角转向以及按钮 或者使用实体子谓词{type:player, input: *}
      "may_skip_delay": boolean,      // 允许跳过延迟
      "safe_mode": "strict",          // 安全检查
         off	不检测	直接传送（风险最大）
         basic	检查脚下是否为空气/液体	若不安全则取消传送
         strict	检查脚下方块可站立、头顶空间可容纳、周围无岩浆/虚空
   }
- [ ] Use binary format to achieve tp instead of anchors:
     E.g. Our target x/z is 1000
      1000 = 0b11 1110 1000
      So, we run tp ~0b(1*0b10**n) ~ ~ whenever n is 1
      Real command: ...more larger detects 
                    execute as @a[scores={...=2..}] run tp @s ~2 ~ ~
                    execute as @a[scores={...=2..}] run scoreboard players remove @s ... 2
                    execute as @a[scores={...=1..}] run tp @s ~1 ~ ~
                    execute as @a[scores={...=1..}] run scoreboard players remove @s ... 1
      The reason why it can't be a must because we must have the maxinum distance when using binary format.
- [ ] output/ 文件夹的接口应该更明确使用temp.output存储内的内容作为参数来源 不应该使用loaded_lang
　　　　考虑进一步整合 output 中的接口 分离 通知(notification) 和 菜单(Menu), 菜单更多的直接利用已有的dialog定义格式
- [ ] 考虑减少item作为锚点 而是盔甲架 例子如下
  summon armor_stand ~ ~ ~ {Tags:["tpa.teleport_anchor"],Invisible:1b,Marker:1b,NoGravity:1b,Invulnerable:1b,Silent:1b}
- [ ] For 1.17+ consider use entity mark to replace most of the visual items
- [ ] 后续添加output/standard/with_actions, output/one_arg/with_actions接口 用于在普通通知语句后面添加按钮
　　　 - [ ] menu 统一使用 tpa:output/menu接口
　　　 - [ ] 考虑统一翻页控件 同时玩家同时只可以操作一个菜单 
- [ ] Rename: tpa.is_online, tpa.if_death -> tpa.online, tpa.died


## UX Improvements (“玩家体验哪里不好？”)
- [x] make objective tpa default -1 so that /trigger tpa will make tpa 0
- [x] 上述问题解决之后 id就可以从1开始了
- [x] 应该有2个启用按钮对应两种文件名在tpa:uninstall
- [ ] Lang contains author key to specify the source of the translations
- [x] Make menus like home and warp page switchable to make every button directly commands accessible without index adding in the end 比方说传送点，第一页比如我放5个位置 那就会存在玩家分数储存为页码比如是2 那我就会在触发记分项的时候比方说触发的8 那就会是 传送点#6的第二个操作
- [x] 在编辑公共传送点时
   - 检测比如name, desc这些字符串的变化
   - 考虑直接应用更改 或者在更改后更改对应按钮的外观 或者直接将更改结果拟显示在目标槽位
   - 增加这些更改之后的提示就像选择槽位时一样
- [x] 精简 load 函数中的提示   将部分提示改到调试模式 然后在数据包完全加载之后再关调试模式同时提示它被关掉
- [x] 特别是日语 很多语序坏掉了
- [ ] 维度的名称总会是简体中文. 
      变成别的语言的复现: 
      1. function tpa:initialize
      2. 选择任何非简体中文语言
      3. 任何形式触碰维度相关内容（调用function tpa:dimension/get）
      4. 维度名称从空(name键不存在) 变为当前语言的指定维度名
      期望的效果: name 键 在被取名之前 默认不存在或者特殊值 如果被命名则显示该命名名称
- [x] Dialog 没有玩家名被显示 （考虑读一遍request_menu相关逻辑）
- [x] warp 尚未分离条件和使用新的output接口
   - [x] 重构所有warp rm, set, move
   - [x] warp的新增按钮
   - [x] moveup move down
      - [x] buttons should have static check if available to move up or down
   - [x] Dialog
      - Hide buttons and inputs if not neccessary   
   - [x] 1.17- slot color display compatitibility: temp.output.color will be the number id of the dimension 
- [x] 实现release_meta.yml
- [x] 新的back接口尚未测试
- [x] 上一位置没有在上线的时候移除 问题持续
- [ ] 菜单中的按钮静态检测可以通过堆叠enabled(带指令)按钮和disabled按钮显示并动态调整两者按钮文本来动态调整按钮是否存在点击事件 e.g, [返回上一位置][返回上一位置] 前者括号为白色且带点击命令 后者反之 选择显示何者来决定是否存在点击事件
- [x] 广播位置和家菜单悬停文本错位了
- [x] coords in here copiable
      - compatible with other dimensions
- [x] 在warp设置菜单被调用的时候，应该显示是否有未保存的编辑。
- [x] 考虑把 Quick Action of Dialog 用emoji表情或者其他字符而不是语言来写label (或者translate语言键)
- [ ] Rewrite tp_pos with data storage
- [x] home current bugs:
      - [x] 没有home时触发home时的语言没有正常显示
      - [x] 新建按钮会超出服务器限制 "[新建: 传送点#4/3]"
      - [x] 移除时会响传送音效而不是点击音效
      - [x] 移除和设置时菜单音效错误地响起
      - [x] 传送点# 这几个字的颜色错误地为青色
      - [x] missing槽位的新建按钮前面多了一个空格 并考虑悬停文本显示新建会好一点
      - [x] #home tpa.config = -1 时 home直接罢工
      - [x] home_selector_page_empty 没有正常地被套用 
      - [x] 玩家页码错误时 不会自动设置回去 (页码没有被正确的检查)
- [x] 语言优化
      - [x] 日语 英语核心功能措辞优化
      - [x] 
- [x] 大部分对话框包含了可以关闭的Done按钮而不是必须用esc退出

## Cross-version Compat (“不同版本哪里不一致？”)
- [x] 1.20.2+的情况下 公共传送点的默认名称应该为 warp_number + 槽位index
- [x] Main version 26.3
- [x] 考虑将 mc1.15 和 +mc1.13 分别改为 format_1_20_1 和 format_1_14_4 并 通过脚本做原版mc中pack.mcmeta中会做的事情



- [x] warp
- [ ] users
- [ ] updates: online

exmaple edits
