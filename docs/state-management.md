# 状态管理说明

## 方案

- 使用 `flutter_riverpod`。
- 入口：`lib/main.dart` 使用 `ProviderScope` 包裹 `App`。

## 约定

- 共享状态使用 `NotifierProvider` + `Notifier` 或 `AsyncNotifierProvider` + `AsyncNotifier` 定义在所属模块目录；
- Riverpod 状态管理文件统一以 `_provider.dart` 结尾命名（如 `theme_mode_provider.dart`）；
- Widget 使用 `ConsumerWidget`（或 `Consumer`）获取 `WidgetRef`，通过 `ref.watch` 读取状态、`ref.read(provider.notifier)` 调用方法修改状态；
- 状态类命名使用 `XxxNotifier` / `XxxController`，Provider 使用 `xxxProvider`。

## 当前实现

- **主题模式**：`lib/app/theme/theme_mode_provider.dart`（`themeModeProvider`）、`lib/app/theme/app_theme.dart`；切换入口位于用户模块 `lib/features/user/presentation/widgets/theme_mode_selector.dart`。
- **语言状态**：`lib/app/localization/locale_provider.dart`（`localeProvider`，默认中文 `zh`，支持简体中文 / English 切换）；切换入口位于用户模块 `lib/features/user/presentation/widgets/language_selector.dart`。
- **首页日志**：`lib/features/home/presentation/providers/life_log_controller_provider.dart` 中的 `lifeLogControllerProvider`（`AsyncNotifierProvider<LifeLogController, LifeLogHomeState>`），负责导入文件、打开只读数据库、加载存档列表（`saveIds`）与错误状态。

## 测试

- 单元测试使用 `ProviderContainer`；
- Widget 测试使用 `ProviderScope` 或 `UncontrolledProviderScope` 提供作用域。
