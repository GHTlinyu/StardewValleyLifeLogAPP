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
      - `saveIds`：`List<String>`，归类后的存档 ID 列表；无文件或无数据时为 `[]`
