# 季节回忆模块

季节回忆从存档的 `game_events` 数据中按「年份 + 季节」聚合，回顾一个 28 天季节里的生活变化，回答「过去 28 天，我的生活发生了什么变化？」。页面自上而下分为四部分：

1. **季节数据总览**：自然语言总结季节概述、成长变化与季节印象；
2. **这个季节做了什么**：按生活领域统计，不展示原始时间轴；
3. **季节重要时刻**：能引起情感共鸣的关键时刻，按日期先后排列；
4. **NPC 关系回顾**：互动人数、送礼数量、好感度增长最多与关系下降的村民。

## 入口与季节划分

- 入口：首页点击存档卡片弹出选择面板，选择「季节回忆」进入 `/season/:saveId`（路由名 `seasonMemory`）；选择「每日记忆」进入 `/memory/:saveId`。弹窗当前使用图标占位，后续可替换为游戏图片资源。
- 季节解析：`lib/core/utils/stardew_calendar.dart` 中的星露谷日历解析工具将 `game_events.game_day` 文本解析为 `StardewSeasonId(year, season)` 与季节内第几天（1 ~ 28）。`game_day` 来自 `Game1.Date.ToString()`，会随游戏语言本地化，解析工具兼容英文（如 `1 Spring, Year 1`、`01 spring Y1`、`Spring 1, Year 1`）与中文（如 `第1年春季第1天`、`第1年 春季 1日`、`春季 1日 第1年`）等语序，不依赖固定标点。每日记忆与季节回忆共用该解析工具。
- 无法解析格式的日期不会进入季节分组；季节列表只包含有事件记录的日期所属的季节。
- 默认展示最近一个有记录的季节，可通过赛季切换条切换到上一季 / 下一季，或从下拉列表选择任意季节。
- 当季有事件记录的游戏天数少于 28 天时，总览文案按「这个季节已记录 N 天」表述；满 28 天时使用「过去 28 天」表述。

## 分层设计

与每日记忆保持一致的三层拆分，数据库查询、规则引擎与文案模板互不耦合：

| 层 | 位置 | 职责 |
| --- | --- | --- |
| 数据访问层 | `data/repositories/season_memory_repository.dart` | 按存档查询季节日期分组、单季原始事件及所需详情，并查询全存档各类「首次事件」的发生日期；不包含领域统计、亮点规则或总结文案 |
| 规则引擎层 | `domain/services/` | 生活领域统计、领域排序、NPC 关系回顾、首次事件与季节亮点识别，输出不含文本的 `SeasonMemoryReport` |
| 文案模板层 | `utils/season_memory_copy.dart`、`lib/l10n/app_*.arb` | 只把结构化结果渲染为本地化文本，不读取数据库，也不判断规则 |

- 仓库层只读取季节统计 / 亮点 / NPC 回顾需要的详情字段；详情缺失时按空详情兼容。
- 数据库通过 `importedLifeLogDatabaseFile` 定位已导入的 `life_log.db`，由控制器只读打开并在页面释放时关闭。
- 跨功能复用的区块标题栏与提示视图位于 `lib/shared/widgets/`。

## 季节数据总览

总览由文案层渲染为三部分：

1. **季节概述**：按领域活跃次数确定主要领域与次要领域（规则与每日记忆一致：次要领域次数不少于 2 且达到主要领域的 60%）。满 28 天时使用「过去 28 天，你的生活重心在 X 和 Y 之间」；不足 28 天时使用「这个季节已记录 N 天……」；没有任何领域活动时展示平静度过的兜底文案。
2. **成长变化**：按领域活跃次数取前 3 个生活领域，用自然语言描述各领域的主要统计变化。
3. **季节印象**：当季存在重要时刻时展示「这个季节留下了 N 个值得珍藏的重要时刻」；否则展示「没有特别的波澜，但每一步都算数」的兜底文案。

## 这个季节做了什么（生活领域统计）

领域活跃次数只统计玩家主动行为事件；被动 / 衍生事件与晕倒不计入活跃次数。各领域统计字段与展示内容如下：

| 生活领域 | 计入活跃次数的事件 | 展示内容与统计口径 |
| --- | --- | --- |
| 农场经营 | 农作物种植、草籽种植、树苗种植、浇水、施肥、翻耕（`hoe_digging` 且 `category = tillage`）、农作物收获、伐木、家畜/宠物摸摸、家畜产物收集、手工制品收获、手工制作、烹饪 | 种植（农作物 + 草籽）；收获（次数 + 件数）；树木（树苗种植 + 伐木）；家畜（抚摸 + 收集产物）；农田照料（耕地 + 浇水 + 施肥，存在时展示）；手工与烹饪（手工制品 + 制作 + 烹饪，存在时展示） |
| 矿洞探险 | 挖矿、怪物击败、炸弹爆炸 | 挖矿次数；击败怪物数量；矿洞层数（当季 `monster_defeated` / `player_fainted` 详情中最大的 `floor_level`，展示为最远到达第 N 层）；使用炸弹次数（存在时展示）。`player_fainted` 计入统计与层数，不计入活跃次数 |
| 社交生活 | NPC 对话、NPC 送礼、NPC 红心事件、NPC 通电话 | 对话次数；送礼份数；红心事件次数（按底层事件计 1 次，不按 NPC 条数重复计）；通话次数（外拨与来电均计入）；好感度变化（全来源 `npc_friendship_changed` 的正向 / 负向合计）。`npc_friendship_changed` 不计入活跃次数 |
| 经济生活 | 物品购买、物品出售 | 购买（次数 + 支出金币）；出售（次数 + 收入金币）；金币收支（出售收入 + 任务金币奖励合计 − 购买支出，展示净收入 / 净支出 / 收支平衡）；任务金币奖励（存在时展示） |
| 收集探索 | 钓鱼（含失败 / 逃脱尝试）、采集、博物馆捐赠、非翻耕锄头挖掘、翻垃圾桶 | 钓鱼（钓到鱼数量，无成功记录时展示尝试次数）；采集次数；博物馆捐赠件数；挖掘与翻找（存在时展示） |
| 成长进步 | 技能升级、任务完成、里程碑事件 | 技能升级次数；任务完成数量（任务失败计数单独记录并展示）；里程碑数量。任务失败不计入活跃次数 |
| 休闲生活 | 玩家穿搭、看电视、装修、看日历 | 更换穿搭次数；观看电视次数；布置家居次数；查看日历次数（均按底层事件计 1 次） |

- 主要 / 次要领域：领域活跃次数从高到低排序，次数相同时按领域枚举顺序；次要领域需满足次数不少于 2 且达到主要领域的 60%。
- 每个领域展示为一张卡片，无任何指标时展示「这个季节暂无记录」。
- 数据口径：`crop_harvest` 只包含作物 / 果树 / 蘑菇（`category` 为 `crop`、`fruit`、`mushroom`）；干草、纤维与野果等归入 `forage_collected`（收集探索 / 采集）；地面过夜产物、松露与自动采集器产物归入 `animal_produce_collected`（农场经营 / 家畜）。

## 季节重要时刻

规则位于 `domain/services/season_highlight_detector.dart`，按季节内日期先后排序展示：

1. **全存档首次事件**：仓库层查询全存档最早发生日期，只有发生在当前季节时才展示：
   - 第一次收获农作物：首次 `crop_harvest` 且 `category = crop`（含巨型作物，不含果树 / 茶树 / 蘑菇），展示作物名称（可获取时）；
   - 第一次进入矿洞：首次挖矿 / 怪物击败 / 炸弹爆炸事件（现有数据没有单独的「进入矿洞」事件，使用最早的矿洞行为近似）；
   - 第一次钓到鱼：首次 `fish_caught` 且 `category = success`，展示鱼名（可获取时）；
   - 第一次向博物馆捐赠：首次 `museum_donation_event`，展示捐赠物品（可获取时）；
   - 完成第一个任务：首次 `quest_event` 且详情 `status = completed`；
   - 第一次触发红心事件：首次 `npc_heart_event` 且对应详情中存在 `heart_level_event >= 1` 的 NPC，展示为「第一次触发红心事件：与罗宾经历了 3 心事件」（多 NPC 合并展示）。
2. **当季事件型亮点**：
   - 所有技能升级事件：展示技能、等级，解锁职业时一并展示；
   - 所有里程碑事件：展示贡献包 / 社区中心区域 / Joja 里程碑名称，缺失时使用通用文案；
   - 特别订单完成：`quest_event` 完成且 `category = special_order` 或 `quest_id` 以 `special_order_` 开头；
   - NPC 红心事件：仅 `heart_level_event >= 1` 的 NPC 进入亮点，0 心事件仍计入社交统计但不进入重要时刻；单 NPC 展示为「与罗宾经历了 3 心事件」，多 NPC 合并为一条，例如「红心事件：罗宾（4 心）、刘易斯（2 心）」。

- 同一底层事件同时命中首次亮点与事件型亮点时只保留首次亮点（避免重复）。
- 当季识别到的全部重要时刻按日期先后与事件顺序排列，不做数量截断。
- `player_outfit_changed`、`tv_watched`、`home_decoration`、`phone_call`、`calendar_viewed` 不进入季节重要时刻，也不作为季节首次里程碑。

## NPC 关系回顾

规则位于 `domain/services/season_stats_extractor.dart`，展示内容：

- **互动过的 NPC 数量**：当季 `npc_dialogue` 与 `npc_gift` 详情中的 NPC 显示名称去重计数；`npc_heart_event` 与 `phone_call` 不计入互动过 NPC 数量；
- **送礼份数**：当季 `npc_gift` 事件次数；
- **好感度增长最多**：按 NPC 汇总当季全部 `npc_friendship_changed` 的 `friendship_change`（包含每日衰减、任务奖励、节日等全部来源）得到净变化，取净增长大于 0 的前 3 名（按净增长从高到低）；
- **关系出现下降**：取净变化小于 0 的前 3 名（按净下降从多到少），展示负向净变化绝对值；
- 没有对应数据时展示各分组兜底文案；详情缺失时只统计可获取的部分。
- 榜单中的 NPC 头像优先按内部名（`npc_id`）匹配 `assets/images/npc/<内部名>.png`，其次按中英文显示名匹配；没有对应素材时使用默认头像。

## 状态管理

- 文件：`lib/features/season_memory/presentation/providers/season_memory_controller_provider.dart`
- Provider：`seasonMemoryControllerProvider`（`AsyncNotifierProvider.autoDispose.family<SeasonMemoryController, SeasonMemoryState, String>`，参数为 `saveId`）
- 状态：`AsyncValue<SeasonMemoryState>`
  - `AsyncLoading`：打开数据库或切换季节加载中
  - `AsyncError`：错误类型为 `SeasonMemoryException`
    - `databaseUnavailable`：本地不存在已导入的 `life_log.db`
    - `readFailed`：读取数据库内容失败
  - `AsyncData<SeasonMemoryState>`：
    - `saveId`：当前存档 ID
    - `seasons`：有记录的季节列表（最近的季节在前）；无记录时为空
    - `selectedSeason`：当前查看的季节；无记录时为 null
    - `report`：`SeasonMemoryReport` 规则引擎报告；无记录时为 null
- 交互方法：`selectSeason(StardewSeasonId season)` 切换季节并重新生成报告。

## 目录结构

```text
lib/features/season_memory/
├── data/
│   └── repositories/
│       └── season_memory_repository.dart      # 季节日期、单季事件、首次事件日期查询
├── domain/
│   ├── errors/
│   │   └── season_memory_exception.dart
│   ├── models/                                # 事件、详情、领域统计、NPC 回顾、亮点、报告
│   └── services/
│       ├── season_memory_engine.dart          # 规则引擎入口
│       ├── season_stats_extractor.dart        # 领域统计、领域排序与 NPC 关系回顾
│       └── season_highlight_detector.dart     # 季节重要时刻识别
├── presentation/
│   ├── season_memory_page.dart
│   ├── providers/
│   │   └── season_memory_controller_provider.dart
│   └── widgets/                               # 赛季切换条、总览卡片、领域统计、重要时刻、NPC 回顾
└── utils/
    ├── season_memory_copy.dart                # 总览、领域指标、亮点与 NPC 回顾文案渲染
    └── season_memory_localization.dart        # 错误提示与季节名称本地化
```
