# 架构说明

## 当前状态

- 工程由 `flutter create`（Flutter 3.47.9）生成，仅包含 Android / iOS 平台目录。
- 应用入口与基础骨架已搭建：
  - `lib/main.dart`：启动 `App`；
  - `lib/app/app.dart`：应用根 Widget（`MaterialApp.router`）；
  - `lib/app/router/app_router.dart`：基于 `go_router` 的路由表；
  - `lib/features/`：按功能划分的页面，当前包含 `home`、`user` 两个页面；
  - `lib/l10n/`：本地化资源（ARB）与 `gen-l10n` 生成代码，应用标题与页面文案已接入本地化 demo；
  - `lib/app/theme/`：浅色/深色主题与主题模式状态管理（Riverpod demo）；
  - `lib/core/storage/`：Drift 数据库底座（`AppDatabase`、连接与 Provider），当前暂无业务表；
  - `lib/features/home/data/repositories/`：首页数据仓库占位（`HomeRepository`），暂未实现查询逻辑。

## 路由

- 路由方案：`go_router`。
- 路由表位于 `lib/app/router/app_router.dart`，路径常量见 `AppRoutePaths`：

| 页面   | 路径    | 常量                | 页面文件                                               |
| ------ | ------- | ------------------- | ------------------------------------------------------ |
| 首页   | `/`     | `AppRoutePaths.home` | `lib/features/home/presentation/home_page.dart`        |
| 用户页 | `/user` | `AppRoutePaths.user` | `lib/features/user/presentation/user_page.dart`        |

- 页面统一放在 `lib/features/<feature>/presentation/` 下；新增页面时同步在 `app_router.dart` 注册路由。

## 状态管理（Riverpod）

- 方案：`flutter_riverpod`。
- 入口：`lib/main.dart` 使用 `ProviderScope` 包裹 `App`。
- 约定：
  - 共享状态使用 `NotifierProvider` + `Notifier` 定义在所属模块目录（如 `lib/app/theme/theme_mode_provider.dart`）；
  - Widget 使用 `ConsumerWidget`（或 `Consumer`）获取 `WidgetRef`，通过 `ref.watch` 读取状态、`ref.read(provider.notifier)` 调用方法修改状态；
  - 状态类命名使用 `XxxNotifier`，Provider 使用 `xxxProvider`。
- 当前 demo（主题模式状态管理）：
  - `lib/app/theme/theme_mode_provider.dart`：`themeModeProvider`（`NotifierProvider<ThemeModeNotifier, ThemeMode>`），默认 `ThemeMode.system`，通过 `setThemeMode` 切换 `system` / `light` / `dark`；
  - `lib/app/theme/app_theme.dart`：`AppTheme.light` / `AppTheme.dark`（`ColorScheme.fromSeed`，种子色 `#2E7D32`）；
  - `lib/app/theme/theme_mode_selector.dart`：`ThemeModeSelector`（`ConsumerWidget` + `PopupMenuButton`），显示在首页 AppBar，用于切换主题模式；
  - `lib/app/app.dart`：`App` 为 `ConsumerWidget`，根据 `themeModeProvider` 设置 `MaterialApp.router` 的 `theme`、`darkTheme` 与 `themeMode`。
- 测试：单元测试使用 `ProviderContainer`；Widget 测试使用 `ProviderScope` 或 `UncontrolledProviderScope` 提供作用域。

## 本地化

- 方案：Flutter 官方 `flutter_localizations` + `intl` + `gen-l10n`，配置见根目录 `l10n.yaml`。
- 资源目录：`lib/l10n/`
  - `app_en.arb`：英文模板文件（新增文案先加在此文件，并填写 `@key` 的 `description`）
  - `app_zh.arb`：中文翻译
  - `app_localizations.dart`、`app_localizations_en.dart`、`app_localizations_zh.dart`：由 `fvm flutter gen-l10n` 生成的文件（需提交到 git，不要手改）
- 支持语言：中文（`zh`，默认/回退语言）、英文（`en`）。
- 使用方式：
  - `App` 中配置 `localizationsDelegates: AppLocalizations.localizationsDelegates`、`supportedLocales: AppLocalizations.supportedLocales` 与 `onGenerateTitle`；
  - 页面通过 `AppLocalizations.of(context).<key>` 获取文案（`nullable-getter: false`，无需判空）。
- 当前 demo：应用标题、首页（首页 / 星露谷生活日志 / 进入用户页）、用户页（用户 / 用户信息）与主题模式菜单文案均已改为本地化资源。
- 新增文案流程：
  1. 在 `lib/l10n/app_en.arb` 增加 key 与 `@key.description`；
  2. 在 `lib/l10n/app_zh.arb` 补充中文翻译；
  3. 执行 `fvm flutter gen-l10n` 重新生成；
  4. 代码中使用 `AppLocalizations.of(context).<key>`。
- iOS 已在 `ios/Runner/Info.plist` 的 `CFBundleLocalizations` 中声明 `en`、`zh`。

## 数据持久化（Drift）

- 方案：`drift` + `drift_flutter`（SQLite），代码生成使用 `drift_dev` + `build_runner`。
- 目录与职责：
  - `lib/core/storage/app_database.dart`：`AppDatabase`（`@DriftDatabase()`），当前暂无数据表，`schemaVersion = 1`，`beforeOpen` 开启 `PRAGMA foreign_keys = ON`；生成的 `app_database.g.dart` 需提交且不要手改。
  - `lib/core/storage/database_connection.dart`：`openAppDatabaseConnection()` 通过 `driftDatabase(name: defaultDatabaseName)` 打开默认连接，数据库文件为应用文档目录下的 `stardew_valley_life_log.sqlite`。
  - `lib/core/storage/database_provider.dart`：`databaseConnectionProvider`（默认打开连接，测试时可 override 为 `NativeDatabase.memory()`）与 `appDatabaseProvider`（懒加载创建 `AppDatabase`，Provider 销毁时自动 `close`）。
  - `lib/features/home/data/repositories/home_repository.dart`：`HomeRepository` 占位，持有 `AppDatabase`，通过 `homeRepositoryProvider` 注入；具体查询/监听逻辑后续实现。
- 约定：
  - 数据库初始化、连接与 Provider 统一放在 `lib/core/storage/`；业务查询封装在 `features/<feature>/data/repositories/`，页面与状态层不直接使用 `AppDatabase`。
  - 后续新增表：在 `lib/core/storage/` 下定义 Table 并加入 `@DriftDatabase(tables: [...])`，提升 `schemaVersion`，补充 `MigrationStrategy` 迁移，然后执行 `fvm dart run build_runner build` 生成代码。
  - `analysis_options.yaml` 已排除 `**/*.g.dart`，生成代码不参与静态检查。
- 测试：使用 `NativeDatabase.memory()` 构造 `AppDatabase` 或 override `databaseConnectionProvider`；测试文件与 `lib/` 镜像。

## 设计目标

- 纯移动端（Android / iOS）；后续是否扩展其他平台按需评估。
- 业务代码按功能（feature-first）组织，功能之间低耦合，公共能力下沉到 `core/` 与 `shared/`。
- 依赖保持精简：每引入一个能力都要满足“成熟、维护活跃”的依赖原则（见 [../AGENTS.md](../AGENTS.md)）。

## 目录结构（随开发逐步落地）

```text
lib/
├── main.dart                          # 入口：启动 App
├── app/                               # 应用级配置与装配
│   ├── app.dart                       # 应用根 Widget（ConsumerWidget + MaterialApp.router）
│   ├── config/app_config.dart         # 应用配置（待补充）
│   ├── router/app_router.dart         # go_router 路由表
│   └── theme/
│       ├── app_theme.dart             # 浅色/深色主题定义
│       ├── theme_mode_provider.dart   # 主题模式状态（Riverpod）
│       └── theme_mode_selector.dart   # 主题模式选择按钮
├── core/                              # 基础设施
│   └── storage/                       # 数据持久化（Drift）
│       ├── app_database.dart          # AppDatabase（Drift 数据库定义）
│       ├── app_database.g.dart        # 生成文件
│       ├── database_connection.dart   # 数据库连接打开
│       └── database_provider.dart     # 数据库相关 Riverpod Provider
├── shared/                            # 跨功能复用的 UI 组件与扩展（待建立）
├── l10n/                              # 本地化资源与生成代码
│   ├── app_en.arb                     # 英文模板
│   ├── app_zh.arb                     # 中文翻译
│   ├── app_localizations.dart         # 生成文件
│   ├── app_localizations_en.dart      # 生成文件
│   └── app_localizations_zh.dart      # 生成文件
└── features/
    ├── home/
    │   ├── data/
    │   │   └── repositories/home_repository.dart
    │   └── presentation/home_page.dart
    └── user/
        └── presentation/user_page.dart

test/                                  # 测试目录：与 lib/ 镜像结构
├── app/
│   ├── app_test.dart
│   ├── router/app_router_test.dart
│   └── theme/
│       ├── app_theme_test.dart
│       ├── theme_mode_provider_test.dart
│       └── theme_mode_selector_test.dart
├── core/
│   └── storage/
│       ├── app_database_test.dart
│       ├── database_connection_test.dart
│       └── database_provider_test.dart
├── features/
│   ├── home/
│   │   ├── data/repositories/home_repository_test.dart
│   │   └── presentation/home_page_test.dart
│   └── user/presentation/user_page_test.dart
└── l10n/
    └── app_localizations_test.dart
```

根目录 `l10n.yaml` 为 `gen-l10n` 配置文件。

功能模块内按需组织为 `features/<feature>/{data,domain,presentation}`，功能间不直接互相 import。

## 测试结构

- 测试目录采用与 `lib/` 镜像的结构：`lib/<path>/<name>.dart` 对应 `test/<path>/<name>_test.dart`。
- `lib/app/config/app_config.dart` 目前尚无实现，待实现后补充对应测试。

## 分层约束

- 依赖方向：`presentation` → `domain` ← `data`；`domain` 只包含纯业务逻辑，不依赖具体实现。
- `features/` 之间禁止直接互相引用；确需复用的代码下沉到 `core/` 或 `shared/`（或抽取为独立 feature）。
- 平台相关代码集中在平台目录或必要的插件封装中，业务层不直接调用平台 API（除非经 `core/` 封装）。
- 数据模型与界面模型分离：数据层 DTO 不直接暴露给页面（视后续选型细化）。

## 待完善事项

- 数据表结构与仓储逻辑：当前仅有 Drift 底座与 `HomeRepository` 占位，待业务需求明确后补充。
- 配置：`lib/app/config/app_config.dart` 待补充。
- 依赖注入、网络层与 CI 方案待确定。
