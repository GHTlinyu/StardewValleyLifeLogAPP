# 架构说明

## 当前状态

- 工程由 `flutter create`（Flutter 3.47.9）生成，仅包含 Android / iOS 平台目录。
- 应用入口与基础骨架已搭建：
  - `lib/main.dart`：启动 `App`；
  - `lib/app/app.dart`：应用根 Widget（`MaterialApp.router`）；
  - `lib/app/router/app_router.dart`：基于 `go_router` 的路由表；
  - `lib/features/`：按功能划分的页面，当前包含 `home`、`user` 两个页面；
  - `lib/l10n/`：本地化资源（ARB）与 `gen-l10n` 生成代码；
  - `lib/app/theme/`：浅色/深色主题与主题模式状态管理（Riverpod demo）；
  - `lib/core/storage/`：Drift 数据库管理，分为 `local_database/`（本地数据库）与 `life_log_database/`（上传的 `life_log.db` 只读数据库），模块说明见 [../lib/core/storage/README.md](../lib/core/storage/README.md)；
  - `lib/features/home/`：首页游戏日志功能（导入 `life_log.db` + 日志列表展示）。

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
  - 共享状态使用 `NotifierProvider` + `Notifier` 或 `AsyncNotifierProvider` + `AsyncNotifier` 定义在所属模块目录；
  - Riverpod 状态管理文件统一以 `_provider.dart` 结尾命名（如 `theme_mode_provider.dart`、`life_log_controller_provider.dart`）；
  - Widget 使用 `ConsumerWidget`（或 `Consumer`）获取 `WidgetRef`，通过 `ref.watch` 读取状态、`ref.read(provider.notifier)` 调用方法修改状态；
  - 状态类命名使用 `XxxNotifier` / `XxxController`，Provider 使用 `xxxProvider`。
- 当前实现：
  - **主题模式**：`lib/app/theme/theme_mode_provider.dart`（`themeModeProvider`）、`app_theme.dart`、`theme_mode_selector.dart`；
  - **首页日志**：`lib/features/home/presentation/providers/life_log_controller_provider.dart` 中的 `lifeLogControllerProvider`（`AsyncNotifierProvider<LifeLogController, LifeLogHomeState>`），负责导入文件、打开只读数据库、加载日志与错误状态。
- 测试：单元测试使用 `ProviderContainer`；Widget 测试使用 `ProviderScope` 或 `UncontrolledProviderScope` 提供作用域。

## 游戏日志（life_log.db）

- 数据来源：由 `StardewValleyLifeLog` Mod 生成的 `life_log.db`，由外部导入 App 后只读展示。
- 数据库结构：见 [event-database-schema.md](event-database-schema.md)。
  - `game_events` 公共事件表 + 27 张事件详情表（1:1，`game_event_id` 唯一）+ 11 张子表（1:N）。
  - 无 SQLite 外键，关联均通过 `game_event_id = game_events.id` 逻辑关联；详情缺失时兼容为空。
  - `occurred_at` 按 ISO 8601 文本读取；布尔值 `0/1`；品质为 `0/1/2/4`。
- 读取方案：通过 `lib/core/storage/life_log_database/life_log_database_connection.dart` 的入口 `openLifeLogDatabase(path)`，内部由 `sqlite3` 以 `OpenMode.readOnly` 打开文件，经 `NativeDatabase.opened(..., enableMigrations: false)` 包装为 Drift 数据库 `LifeLogDatabase`，并通过 `closeLifeLogDatabase(database)` 关闭；表定义位于 `lib/core/storage/life_log_database/tables/`（每个事件一个文件），用于强类型查询。
- 导入流程：
  1. `file_picker` 系统文件选择器选择 `life_log.db`；同时支持其他应用“分享/打开 .db”（Android：`AndroidManifest.xml` intent-filter + `MainActivity` MethodChannel；iOS：`Info.plist` 文档类型 + `AppDelegate`/`SceneDelegate` 处理传入 URL）。
  2. `LifeLogFileValidator` 校验：SQLite 可只读打开且包含 `game_events` 表。
  3. `LifeLogImportService` 先复制到应用私有目录临时文件并再次校验，成功后替换为 `<应用文档目录>/life_log.db`；再次导入直接覆盖。
  4. 不保存导入元信息，仅根据应用私有目录中该文件是否存在判断是否已导入。
- 目录与职责：
  - `lib/core/storage/life_log_database/life_log_database.dart`：`LifeLogDatabase`（39 张表）、生成的 `life_log_database.g.dart` 与 `tables/`（每个事件类型一个表定义文件）；
  - `lib/core/storage/life_log_database/life_log_database_connection.dart`：上传的 `life_log.db` 的 Drift 入口 `openLifeLogDatabase(path)`（sqlite3 只读打开并包装为 Drift 数据库）与关闭方法 `closeLifeLogDatabase(database)`；
  - `lib/features/home/domain/errors/life_log_exception.dart`：`life_log.db` 导入/读取错误码与异常；
  - `lib/features/home/data/services/`：`life_log.db` 上传/导入相关服务：
    - `life_log_import_service.dart`：`LifeLogImportService`，封装文件选择、校验、复制/覆盖、查询与删除；
    - `life_log_file_validator.dart`：`LifeLogFileValidator`，校验 SQLite 文件是否可读且包含 `game_events` 表；
    - `life_log_incoming_file_service.dart`：接收原生端转交的分享/打开文件路径；
  - `lib/features/home/utils/`：工具：
    - `life_log_file_picker.dart`：`file_picker` 封装（可替换接口 `LifeLogFilePicker` / `NativeLifeLogFilePicker`）；
  - `lib/features/home/domain/entities/`：`LifeLogEvent`、`LifeLogEventDetail`（27 种事件详情强类型模型及子条目模型）；
  - `lib/features/home/data/repositories/life_log_repository.dart`：读取 `game_events` 并按事件类型批量加载详情/子表，转换为领域模型；
  - `lib/features/home/presentation/`：首页状态视图、`LifeLogEventCard` 事件卡片、`life_log_localization.dart` 事件类型/分类/枚举显示名映射（中文优先，未知值回退原始英文标识）。
- 当前范围（第一版）：仅支持“导入 + 列表展示”；不包含分页/筛选/独立详情页/多份数据库管理/导入元信息持久化。
- 已知约束：文件校验仅要求 SQLite 可只读打开且包含 `game_events` 表；若 Mod 后续变更表结构需同步更新 `tables/`、`life_log_database.dart` 并执行 `fvm dart run build_runner build`。

## 本地化

- 方案：Flutter 官方 `flutter_localizations` + `intl` + `gen-l10n`，配置见根目录 `l10n.yaml`。
- 资源目录：`lib/l10n/`
  - `app_en.arb`：英文模板文件；
  - `app_zh.arb`：中文翻译；
  - `app_localizations.dart`、`app_localizations_en.dart`、`app_localizations_zh.dart`：由 `fvm flutter gen-l10n` 生成的文件（需提交到 git，不要手改）。
- 支持语言：中文（`zh`，默认/回退语言）、英文（`en`）。
- 使用方式：
  - `App` 中配置 `localizationsDelegates`、`supportedLocales` 与 `onGenerateTitle`；
  - 页面通过 `AppLocalizations.of(context).<key>` 获取文案（`nullable-getter: false`，无需判空）。
- 当前覆盖：应用标题、首页/用户页文案、主题菜单、导入/空状态/错误提示，以及 27 种事件名称、分类/枚举显示名与详情字段标签；未映射的未知枚举值回退显示原始英文标识。
- 新增文案流程：
  1. 在 `lib/l10n/app_en.arb` 增加 key；
  2. 在 `lib/l10n/app_zh.arb` 补充中文翻译；
  3. 执行 `fvm flutter gen-l10n` 重新生成；
  4. 代码中使用 `AppLocalizations.of(context).<key>`。
- iOS 已在 `ios/Runner/Info.plist` 的 `CFBundleLocalizations` 中声明 `en`、`zh`。

## 本地数据库管理（lib/core/storage/local_database）

- 方案：`drift` + `drift_flutter`（SQLite），代码生成使用 `drift_dev` + `build_runner`。
- 目录与职责：
  - `lib/core/storage/local_database/local_database.dart`：本地数据库定义 `AppDatabase`（`@DriftDatabase()`），当前暂无数据表，`schemaVersion = 1`；生成的 `local_database.g.dart` 需提交且不要手改。
  - `lib/core/storage/local_database/local_database_connection.dart`：本地数据库 Drift 入口 `openLocalDatabase({QueryExecutor? connection})`（默认通过 `driftDatabase(name: localDatabaseName)` 打开）与关闭方法 `closeLocalDatabase(database)`。
- 约定：
  - 应用本地数据库与上传的只读 `life_log.db` 分离，不混用；
  - 本模块不提供 Riverpod Provider，下游通过 `openLocalDatabase` / `closeLocalDatabase` 成对调用接入本地数据库，不直接构造底层连接；
  - 后续新增表：在 `lib/core/storage/local_database/` 下定义 Table 并加入 `@DriftDatabase(tables: [...])`，提升 `schemaVersion`，补充 `MigrationStrategy` 迁移，然后执行 `fvm dart run build_runner build` 生成代码；
  - `analysis_options.yaml` 已排除 `**/*.g.dart`，生成代码不参与静态检查。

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
│   └── storage/
│       ├── local_database/            # 本地数据库管理
│       │   ├── local_database.dart             # AppDatabase 定义（@DriftDatabase）
│       │   ├── local_database.g.dart           # 生成文件
│       │   └── local_database_connection.dart  # 入口 openLocalDatabase / 关闭 closeLocalDatabase
│       ├── life_log_database/         # 上传的 life_log.db 数据库管理
│       │   ├── life_log_database.dart          # LifeLogDatabase（39 张表）
│       │   ├── life_log_database.g.dart        # 生成文件
│       │   ├── life_log_database_connection.dart # 入口 openLifeLogDatabase / 关闭 closeLifeLogDatabase
│       │   └── tables/                         # 每个事件一个表定义文件
│       └── README.md                  # storage 模块说明（两个数据库管理模块）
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
    │   │   ├── repositories/life_log_repository.dart
    │   │   └── services/              # life_log.db 上传/导入与校验服务
    │   │       ├── life_log_file_validator.dart
    │   │       ├── life_log_import_service.dart
    │   │       └── life_log_incoming_file_service.dart
    │   ├── domain/
    │   │   ├── entities/
    │   │   │   ├── life_log_event.dart
    │   │   │   └── life_log_event_detail.dart
    │   │   └── errors/life_log_exception.dart
    │   ├── presentation/
    │   │   ├── home_page.dart
    │   │   ├── life_log_localization.dart
    │   │   ├── providers/life_log_controller_provider.dart
    │   │   └── widgets/life_log_event_card.dart
    │   └── utils/                     # 文件选择工具
    │       └── life_log_file_picker.dart
    └── user/
        └── presentation/user_page.dart

test/                                  # 测试目录（当前仅保留 test/app，暂不执行测试）
└── app/
    ├── app_test.dart
    ├── life_log_controller_fakes.dart
    ├── router/app_router_test.dart
    └── theme/
        ├── app_theme_test.dart
        ├── theme_mode_provider_test.dart
        └── theme_mode_selector_test.dart
```

根目录 `l10n.yaml` 为 `gen-l10n` 配置文件。

功能模块内按需组织为 `features/<feature>/{data,domain,presentation}`，功能间不直接互相 import。

## 测试结构

- 当前阶段不进行测试：`test/` 仅保留 `test/app`，`core`、`features`、`helpers`、`l10n` 相关测试已移除；待开发者确定后再加入测试步骤与用例。
- 后续恢复测试时，测试目录采用与 `lib/` 镜像的结构：`lib/<path>/<name>.dart` 对应 `test/<path>/<name>_test.dart`。
- `lib/app/config/app_config.dart` 目前尚无实现，待实现后补充对应测试。

## 分层约束

- 依赖方向：`presentation` → `domain` ← `data`；`domain` 只包含纯业务逻辑，不依赖具体实现。
- `features/` 之间禁止直接互相引用；确需复用的代码下沉到 `core/` 或 `shared/`（或抽取为独立 feature）。
- 平台相关代码集中在平台目录或必要的插件封装中，业务层不直接调用平台 API（除非经 `core/` 封装）。
- 数据模型与界面模型分离：数据层 DTO（Drift 生成的行类）不直接暴露给页面，由 Repository 转换为领域模型。

## 待完善事项

- 配置：`lib/app/config/app_config.dart` 待补充。
- 依赖注入、网络层与 CI 方案待确定。
- 游戏日志功能后续可能的增强：分页/筛选、按存档切换、独立详情页、`life_log.db` 结构版本兼容提示（当前第一版仅导入 + 列表展示及全表校验）。
