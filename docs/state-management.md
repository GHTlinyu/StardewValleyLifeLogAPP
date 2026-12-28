# 状态管理说明

## 主题模式

- **主要功能**：管理应用主题模式，控制 `MaterialApp` 使用跟随系统、浅色或深色主题，可通过 `setThemeMode` 切换。
- **文件位置**：`lib/app/theme/theme_mode_provider.dart`
- **包含的状态以及值**：
  - Provider：`themeModeProvider`（`NotifierProvider<ThemeModeNotifier, ThemeMode>`）
  - 状态值：`ThemeMode`
    - 默认值：`ThemeMode.system`（跟随系统）
    - 可选值：`ThemeMode.system`（跟随系统）、`ThemeMode.light`（浅色）、`ThemeMode.dark`（深色）

## 语言状态

- **主要功能**：管理应用当前语言，控制 `MaterialApp.locale`，可通过 `setLocale` 切换支持的语言。
- **文件位置**：`lib/app/localization/locale_provider.dart`
- **包含的状态以及值**：
  - Provider：`localeProvider`（`NotifierProvider<LocaleNotifier, Locale>`）
  - 状态值：`Locale`
    - 默认值：`Locale('zh')`（简体中文）
    - 可选值：`Locale('zh')`（简体中文）、`Locale('en')`（English）

## 首页日志

- **主要功能**：负责导入 `life_log.db`、打开只读数据库、加载存档列表、接收分享/打开的文件，并管理加载中与错误状态。
- **文件位置**：`lib/features/home/presentation/providers/life_log_controller_provider.dart`
- **包含的状态以及值**：
  - Provider：`lifeLogControllerProvider`（`AsyncNotifierProvider<LifeLogController, LifeLogHomeState>`）
  - 状态值：`AsyncValue<LifeLogHomeState>`
    - `AsyncLoading`：加载中
    - `AsyncError`：导入或读取失败，错误类型为 `LifeLogException`
    - `AsyncData<LifeLogHomeState>`：加载完成
      - `hasFile`：`bool`，是否已导入 `life_log.db`；未导入时为 `false`，加载成功后为 `true`
      - `saves`：`List<LifeLogSaveSummary>`，归类后的存档摘要列表（去重、忽略空 `save_id`，按最近事件时间倒序）；无文件或无数据时为 `[]`
        - `saveId`：`String`，存档 ID
        - `firstGameDay` / `firstGameTime`：`String`，该存档第一条事件（按 `occurred_at`、`id` 升序）的游戏日期与游戏内时间
        - `firstOccurredAt`：`String`，该存档第一条事件的现实发生时间原始文本（`occurred_at`）

## 每日记忆

- **主要功能**：按存档与游戏日期加载单日事件，运行每日记忆规则引擎，生成每日概览、生活时间轴与当日收获；负责只读打开/关闭 `life_log.db` 与切换游戏日期。
- **文件位置**：`lib/features/daily_memory/presentation/providers/daily_memory_controller_provider.dart`
- **包含的状态以及值**：
  - Provider：`dailyMemoryControllerProvider`（`AsyncNotifierProvider.autoDispose.family<DailyMemoryController, DailyMemoryState, String>`，参数为 `saveId`，离开页面后自动释放）
  - 状态值：`AsyncValue<DailyMemoryState>`
    - `AsyncLoading`：打开数据库或切换日期加载中
    - `AsyncError`：打开或读取失败，错误类型为 `DailyMemoryException`
      - `databaseUnavailable`：本地不存在已导入的 `life_log.db`
      - `readFailed`：读取数据库内容失败
    - `AsyncData<DailyMemoryState>`：加载完成
      - `saveId`：`String`，当前存档 ID
      - `gameDays`：`List<String>`，存档下有事件记录的游戏日期列表（最近日期在前）；无记录时为 `[]`
      - `selectedGameDay`：`String`，当前查看的游戏日期；无记录时为 `''`
      - `report`：`DailyMemoryReport`，规则引擎生成的结构化每日报告；无记录时为 `DailyMemoryReport.empty()`
  - 交互方法：
    - `selectDay(String gameDay)`：切换到指定游戏日期并重新生成报告

## 季节回忆

- **主要功能**：按存档加载季节列表与单季事件，运行季节回忆规则引擎，生成季节数据总览、生活领域统计、季节重要时刻与 NPC 关系回顾；负责只读打开/关闭 `life_log.db` 与切换季节。
- **文件位置**：`lib/features/season_memory/presentation/providers/season_memory_controller_provider.dart`
- **包含的状态以及值**：
  - Provider：`seasonMemoryControllerProvider`（`AsyncNotifierProvider.autoDispose.family<SeasonMemoryController, SeasonMemoryState, String>`，参数为 `saveId`，离开页面后自动释放）
  - 状态值：`AsyncValue<SeasonMemoryState>`
    - `AsyncLoading`：打开数据库或切换季节加载中
    - `AsyncError`：打开或读取失败，错误类型为 `SeasonMemoryException`
      - `databaseUnavailable`：本地不存在已导入的 `life_log.db`
      - `readFailed`：读取数据库内容失败
    - `AsyncData<SeasonMemoryState>`：加载完成
      - `saveId`：`String`，当前存档 ID
      - `seasons`：`List<StardewSeasonId>`，存档下有事件记录的季节列表（最近季节在前）；无记录时为 `[]`
      - `selectedSeason`：`StardewSeasonId?`，当前查看的季节；无记录时为 `null`
      - `report`：`SeasonMemoryReport?`，规则引擎生成的结构化季节报告；无记录时为 `null`
  - 交互方法：
    - `selectSeason(StardewSeasonId season)`：切换到指定季节并重新生成报告
