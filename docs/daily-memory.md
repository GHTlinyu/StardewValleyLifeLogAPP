# 每日记忆模块

每日记忆模块按存档与游戏日期回顾一天的星露谷生活，页面自上而下分为三部分：

1. **每日概览**：用自然语言给出活动概述、活动细节、重要时刻三段总结；
2. **生活时间轴**：通过事件聚合层把重复、零散的底层事件合并为少量的时间轴节点；
3. **当日收获**：区分直接获得的物品、出售获得的金币、其他金币收入与购买支出。

## 入口与日期

- 入口：在首页点击存档卡片弹出选择面板，选择「每日记忆」进入 `/memory/:saveId`（路由名 `dailyMemory`）；同一弹窗也可选择「季节回忆」进入季节回忆页面。
- 默认展示该存档最近一天的游戏日期，可通过日期条切换到前一天 / 后一天，或从下拉列表选择任意有记录的日期。
- 日期列表取自 `game_events.game_day`，按事件发生时间倒序排列；展示时使用 `lib/core/utils/stardew_calendar.dart` 尝试将 `1 Spring, Year 1`、`第1年春季第1天` 等中英文游戏日期文本解析并本地化，无法识别时原样展示。

## 分层设计

模块按「数据库查询 → 规则引擎 → 文案模板」三层拆分，避免新增事件类型或调整文案时改动查询逻辑：

| 层  | 位置 | 职责 |
| --- | ---- | ---- |

| 数据访问层 | `data/repositories/daily_memory_repository.dart` | 按存档与游戏日期只读查询 `game_events`，并按事件类型批量读取所需详情表 / 子表，转换为中性的 `DailyEvent` 与详情对象；不包含活动分类、时间轴分组、收获口径或文案规则 |
| 规则引擎层 | `domain/rules/`、`domain/services/` | 活动分类、时间轴聚合、活动特征提取、收获分类、重要时刻识别，输出不含任何文本的 `DailyMemoryReport` |
| 文案模板层 | `utils/daily_memory_copy.dart`、`lib/l10n/app_*.arb` | 只把结构化结果渲染为本地化文本，不读取数据库，也不判断活动规则 |

- 数据访问层只加载每日记忆需要的详情字段；详情缺失时按空详情兼容，不抛异常（符合 `life_log.db` 可能缺少详情记录的约定）。
- 数据库通过 `lib/core/storage/life_log_database/life_log_database_file.dart` 定位应用私有目录中已导入的 `life_log.db`，由控制器使用 `openLifeLogDatabase` 只读打开并在页面释放时关闭。
- 新增事件类型时：
  - 活动分类：在 `domain/rules/activity_rules.dart` 登记；
  - 时间轴分组：在 `domain/rules/timeline_rules.dart` 登记（不展示则设为 `null`，未登记默认进入「生活记录」）；
  - 收获 / 重要时刻：在 `domain/services/` 对应规则中补充；若需要新的详情字段，再在数据访问层补充对应详情查询与模型；
  - 文案：在 `lib/l10n/app_en.arb` 与 `app_zh.arb` 中调整，并执行 `fvm flutter gen-l10n`。

## 活动分类规则

规则位于 `domain/rules/activity_rules.dart`，按顺序匹配第一条命中的规则；可通过数据库 `category` 细分同一事件类型（例如锄头挖掘）：

| 活动分类         | 包含事件                                                                                                                                        |
| ---------------- | ----------------------------------------------------------------------------------------------------------------------------------------------- |
| 农场经营         | 农作物种植、浇水、施肥、树苗种植、草籽种植、农作物收获、伐木、家畜/宠物摸摸、家畜产物收集、手工制品收获；锄头挖掘中 `category = tillage` 的翻耕 |
| 矿洞探险         | 挖矿、怪物击败、炸弹爆炸                                                                                                                        |
| 社交生活         | NPC 对话、NPC 送礼、NPC 红心事件、NPC 通电话、NPC 好感度变化                                                                                    |
| 商业活动         | 物品购买、物品出售                                                                                                                              |
| 探索收集         | 采集、钓鱼、清理垃圾桶；锄头挖掘中除 `tillage` 外的挖掘                                                                                         |
| 成长进步         | 技能升级、任务事件、博物馆捐赠、里程碑事件                                                                                                      |
| 生活制作（补充） | 手工制作、烹饪                                                                                                                                  |
| 休闲生活（补充） | 玩家穿搭、看电视、装修、看日历                                                                                                                  |

补充说明：

- **NPC 红心事件**（`npc_heart_event`）：按底层事件计 1 次活动，不按 `npc_heart_event_details` 的 NPC 条数重复计；`heart_level_event = 0` 的事件仍计入活动与时间轴，但不作为重要时刻亮点。
- **通电话**（`phone_call`）：外拨与来电均计入社交生活，每次通话按底层事件计 1 次。
- **休闲生活**：`player_outfit_changed`、`tv_watched`、`home_decoration`、`calendar_viewed` 均按底层事件计 1 次活动；一次换装产生多个部位事件时分别计数，时间轴相邻同类事件会合并展示。这些事件不进入重要时刻。
- **被动 / 衍生事件不计入活动次数**：`npc_friendship_changed` 归类为社交生活，但 `countsAsActivity = false`，避免每日未对话衰减等事件在玩家没有社交行为时影响主要活动判断；它仍参与好感度升心等亮点识别。
- **玩家晕倒 / 击倒**不归入六类活动，仅进入时间轴与重要时刻。
- **数据口径**：`crop_harvest` 只包含作物 / 果树 / 蘑菇（`category` 为 `crop`、`fruit`、`mushroom`）；干草、纤维与野果等归入 `forage_collected`（采集）；地面过夜产物、松露与自动采集器产物归入 `animal_produce_collected`（家畜产物）。
- **主要 / 次要活动**：按各分类命中的活动事件次数从高到低排序（次数相同按分类枚举顺序）。次要活动需同时满足命中次数不少于 2 且达到主要活动次数的 60%，才会在活动概述中一并提及。
- **活动细节范围**：取排名前 3 的活动分类，按统计字段拼出具体描述；若当天没有任何活动统计，展示兜底文案。

## 每日概览生成

概览由规则引擎与文案层协作生成，拆成三部分：

1. **活动概述**：根据主要活动分类选择对应短语（如「今天忙于农场经营」）；存在次要活动时追加次要活动描述；当天没有活动分类时展示平静度过的兜底文案（若当天有晕倒 / 击倒记录则使用「今天过得有些波折」的文案）。
2. **活动细节**：按活动分类统计结果补充具体内容，例如「与 2 位村民进行了互动，送出了 1 份礼物。」「为 12 块农田浇水、收获作物 3 次。」社交生活存在红心事件时追加「经历了 N 次红心事件。」，存在通话时追加「通话 N 次。」；休闲生活展示「更换穿搭、观看电视、布置家居、查看日历」次数。最多展示排名前 3 的活动分类描述，没有细节时展示兜底文案。
3. **重要时刻**：由 `domain/services/highlight_detector.dart` 识别，按优先级从高到低最多展示 3 条；没有亮点时展示兜底文案。

重要时刻识别规则与优先级：

| 优先级 | 类型         | 说明                                                                                                                                                                               |
| ------ | ------------ | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| 100    | 里程碑事件   | 社区中心贡献包 / 区域完成、社区中心整体完成、Joja 里程碑                                                                                                                           |
| 90     | 技能升级     | 展示技能、等级，若解锁职业一并展示                                                                                                                                                 |
| 88     | NPC 红心事件 | 仅 `heart_level_event >= 1` 的 NPC 进入亮点；多 NPC 事件合并为一条，例如「红心事件：罗宾（4 心）、刘易斯（2 心）」；单 NPC 展示为「与罗宾经历了 3 心事件」；0 心事件不计入重要时刻 |
| 85     | 特别订单完成 | 任务完成且 `category = special_order` 或 `quest_id` 以 `special_order_` 开头                                                                                                       |
| 80     | 任务完成     | 普通 / 每日任务完成；失败任务不进入重要时刻                                                                                                                                        |
| 70     | 博物馆捐赠   | 展示捐赠物品                                                                                                                                                                       |
| 65     | 好感度升心   | 正向好感度变化跨过整颗心（每颗心 250 点）                                                                                                                                          |
| 60     | 完美钓鱼     | 钓鱼成功且 `is_perfect = true`                                                                                                                                                     |
| 40     | 晕倒 / 击倒  | 展示原因、怪物与层数（可获取时）                                                                                                                                                   |

`player_outfit_changed`、`tv_watched`、`home_decoration`、`phone_call`、`calendar_viewed` 不进入每日重要时刻。电视节目名称按 `program_id` 映射本地化文案（无法识别时回退 `program_name`）；通话事项名称按 `action_id` 映射本地化文案（无法识别时回退 `action_name`）。

## 生活时间轴聚合

聚合规则位于 `domain/rules/timeline_rules.dart`，聚合算法位于 `domain/services/timeline_aggregator.dart`：

- 事件先按 `game_events` 的发生时间排序，再映射到时间轴分组；
- **相邻**事件属于同一分组，且相邻两条事件的游戏内时间间隔不超过 60 分钟时，合并到同一个时间轴节点；否则开启新节点。这样既能合并「多次 NPC 对话 → 村民交流」这类重复活动，也保留一天中的先后顺序；
- 无法解析时间或发生跨午夜时间回绕时，按事件顺序视为连续；
- `npc_friendship_changed` 不单独生成时间轴节点；未登记的新事件类型默认归入「生活记录」分组。

时间轴分组与底层事件的对应关系：

| 时间轴节点   | 底层事件                                          |
| ------------ | ------------------------------------------------- |
| 照料农田     | 锄头挖掘（`tillage`）、农作物浇水、农作物施肥     |
| 播种栽种     | 农作物种植、树苗种植、草籽种植                    |
| 收获作物     | 农作物收获                                        |
| 砍伐树木     | 伐木                                              |
| 照顾动物     | 家畜/宠物摸摸、家畜产物收集                       |
| 收取手工制品 | 手工制品收获                                      |
| 矿洞探险     | 挖矿、怪物击败、炸弹爆炸                          |
| 村民交流     | NPC 对话、NPC 送礼                                |
| 红心事件     | NPC 红心事件（多 NPC 合并展示；0 心事件同样展示） |
| 更换穿搭     | 玩家穿搭（相邻事件合并为 1 个节点）               |
| 观看电视     | 看电视（展示观看次数与节目名称）                  |
| 布置家居     | 装修（展示布置次数与装饰品名称）                  |
| 通电话       | 通电话（展示外拨 / 来电、对象与事项）             |
| 查看日历     | 看日历                                            |
| 商店采购     | 物品购买                                          |
| 出售物品     | 物品出售                                          |
| 探索收集     | 采集、钓鱼、翻垃圾桶、锄头挖掘（非 `tillage`）    |
| 手工制作     | 手工制作                                          |
| 烹饪料理     | 烹饪                                              |
| 博物馆捐赠   | 博物馆捐赠                                        |
| 任务进展     | 任务事件                                          |
| 社区里程碑   | 里程碑事件                                        |
| 技能升级     | 技能升级                                          |
| 意外晕倒     | 玩家晕倒 / 击倒                                   |
| 生活记录     | 未登记的事件类型（兜底）                          |

节点描述由文案层根据节点内的底层事件动态生成，节点展示起始时间；事件时间不同时展示起止时间范围。

## 当日收获统计口径

规则位于 `domain/services/daily_gains_extractor.dart`，只做分类统计，不生成文案：

- **直接获得物品**（按物品名称合并数量）：
  - 农作物收获、采集、动物产物收集、手工制品收获；
  - 钓鱼成功获得的鱼及宝箱物品；
  - 锄头挖掘、伐木、挖矿、击败怪物、炸弹爆炸的掉落物；
  - 翻垃圾桶找到的物品；
  - 手工制作产物、烹饪产物；
  - 任务完成奖励的物品、博物馆捐赠奖励的物品、里程碑事件奖励的物品。
- **出售获得金币**：`item_sold` 的 `total_price` 之和，同时记录出售次数与出售物品数量；出售的物品不再重复计入直接获得物品。
- **其他金币收入**：当前为已完成任务的金币奖励（`reward_type = money`）。
- **今日支出（不计入收获）**：`item_purchased` 的 `total_price` 之和与购买数量，单独在界面底部展示，不进入任何收获统计。
- **不计入收获**：购买物品、送给 NPC 的礼物、博物馆捐赠品、种植消耗的种子 / 树苗 / 草籽、钓鱼失败或逃脱。

## 状态管理

- 文件：`lib/features/daily_memory/presentation/providers/daily_memory_controller_provider.dart`
- Provider：`dailyMemoryControllerProvider`（`AsyncNotifierProvider.autoDispose.family<DailyMemoryController, DailyMemoryState, String>`，参数为 `saveId`）
- 状态：`AsyncValue<DailyMemoryState>`
  - `AsyncLoading`：打开数据库或切换日期加载中
  - `AsyncError`：错误类型为 `DailyMemoryException`
    - `databaseUnavailable`：本地不存在已导入的 `life_log.db`
    - `readFailed`：读取数据库内容失败
  - `AsyncData<DailyMemoryState>`：
    - `saveId`：当前存档 ID
    - `gameDays`：有记录的游戏日期列表（最近的日期在前）
    - `selectedGameDay`：当前查看的游戏日期
    - `report`：`DailyMemoryReport` 规则引擎报告；无记录时为 `DailyMemoryReport.empty()`

## 目录结构

```text
lib/features/daily_memory/
├── data/
│   └── repositories/
│       └── daily_memory_repository.dart       # 只读查询单日事件与详情
├── domain/
│   ├── errors/
│   │   └── daily_memory_exception.dart
│   ├── models/                                # 事件、详情、特征、亮点、时间轴、收获、报告
│   ├── rules/
│   │   ├── activity_rules.dart                # 活动分类规则
│   │   └── timeline_rules.dart                # 时间轴分组与聚合窗口
│   └── services/
│       ├── daily_memory_engine.dart           # 规则引擎入口
│       ├── daily_activity_feature_extractor.dart
│       ├── timeline_aggregator.dart
│       ├── daily_gains_extractor.dart
│       └── highlight_detector.dart
├── presentation/
│   ├── daily_memory_page.dart
│   ├── providers/
│   │   └── daily_memory_controller_provider.dart
│   └── widgets/                               # 日期条、概览卡片、时间轴、收获卡片、提示视图
└── utils/
    ├── daily_memory_copy.dart                 # 概览与时间轴文案模板渲染
    └── daily_memory_localization.dart         # 错误提示、日期与天气本地化
```
