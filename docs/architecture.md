# 架构说明

## 路由

- 路由方案：`go_router`。
- 路由表位于 `lib/app/router/app_router.dart`，使用 `StatefulShellRoute.indexedStack` 承载底部导航，路径常量见 `AppRoutePaths`：

| 页面     | 路径               | 常量                         | 页面文件                                                           | 底部导航       |
| -------- | ------------------ | ---------------------------- | ------------------------------------------------------------------ | -------------- |
| 首页     | `/`                | `AppRoutePaths.home`         | `lib/features/home/presentation/home_page.dart`                    | 日记           |
| 用户页   | `/user`            | `AppRoutePaths.user`         | `lib/features/user/presentation/user_page.dart`                    | 老乡           |
| 每日记忆 | `/memory/:saveId`  | `AppRoutePaths.dailyMemory`  | `lib/features/daily_memory/presentation/daily_memory_page.dart`    | 无（全屏页面） |
| 季节回忆 | `/season/:saveId`  | `AppRoutePaths.seasonMemory` | `lib/features/season_memory/presentation/season_memory_page.dart`  | 无（全屏页面） |

- 底部导航壳位于 `lib/app/router/app_shell.dart`（`AppShell`），使用 Material `NavigationBar` 在「日记」与「老乡」两个 Tab 间切换，并保留各分支页面状态。
- 每日记忆与季节回忆路由位于底部导航壳之外（全屏页面，带返回按钮）。首页点击存档卡片弹出选择面板，选择「每日记忆」进入 `/memory/:saveId`（路由名 `dailyMemory`），选择「季节回忆」进入 `/season/:saveId`（路由名 `seasonMemory`）；路径参数均为 `saveId`。
- 页面统一放在 `lib/features/<feature>/presentation/` 下；新增页面时同步在 `app_router.dart` 注册路由。

## 状态管理（Riverpod）

详细约定与实现见 [state-management.md](state-management.md)。

- 主题模式：`themeModeProvider`（`lib/app/theme/theme_mode_provider.dart`）
- 语言状态：`localeProvider`（`lib/app/localization/locale_provider.dart`）
- 首页日志：`lifeLogControllerProvider`（`lib/features/home/presentation/providers/life_log_controller_provider.dart`）
- 每日记忆：`dailyMemoryControllerProvider`（`lib/features/daily_memory/presentation/providers/daily_memory_controller_provider.dart`）
- 季节回忆：`seasonMemoryControllerProvider`（`lib/features/season_memory/presentation/providers/season_memory_controller_provider.dart`）

## 本地化

- 方案：Flutter 官方 `flutter_localizations` + `intl` + `gen-l10n`，配置见根目录 `l10n.yaml`。
- 资源目录：`lib/l10n/`
  - `app_en.arb`：英文模板文件；
  - `app_zh.arb`：中文翻译；
- 支持语言：中文（`zh`，默认/回退语言）、英文（`en`）；应用默认显示中文。
- 新增文案流程：
  1. 在 `lib/l10n/app_en.arb` 增加 key；
  2. 在 `lib/l10n/app_zh.arb` 补充中文翻译；
  3. 执行 `fvm flutter gen-l10n` 重新生成；
  4. 代码中使用 `AppLocalizations.of(context).<key>`。
- iOS 已在 `ios/Runner/Info.plist` 的 `CFBundleLocalizations` 中声明 `en`、`zh`。

## 数据库

项目数据库基础设施位于 `lib/core/storage/`，使用 `drift` 访问 SQLite，按用途拆分为两个相互独立的数据库管理模块。目录、入口方法和命名约定详见 [lib/core/storage/README.md](../lib/core/storage/README.md)。

- **本地数据库（`local_database/`）**：负责应用自身业务数据的本地持久化，与上传的 `life_log.db` 完全分离；通过独立的 Drift 入口与关闭方法管理连接生命周期。
- **上传的 `life_log.db` 数据库（`life_log_database/`）**：对应外部 `StardewValleyLifeLog` Mod 生成的数据文件，仅用于只读强类型查询，不执行写入或 Drift 迁移；表定义与外部文件结构保持一致，结构说明见 [event-database-schema.md](event-database-schema.md)。应用私有目录中已导入文件的位置统一由 `life_log_database_file.dart` 提供。

## 目录结构

```text
.
├── lib/                                 # 应用代码
│   ├── app/                             # 应用级配置与装配
│   │   ├── config/                      # 应用配置（待补充）
│   │   ├── localization/                # 语言状态管理
│   │   ├── router/                      # 路由表与底部导航壳
│   │   └── theme/                       # 主题定义与主题模式状态
│   ├── core/                            # 基础设施
│   │   ├── storage/                     # 数据库管理（详见 core/storage/README.md）
│   │   │   ├── local_database/          # 本地数据库管理
│   │   │   └── life_log_database/       # 上传的 life_log.db 只读数据库管理（含表定义）
│   │   └── utils/                       # 跨模块通用工具（星露谷日历解析等）
│   ├── shared/                          # 跨功能复用的 UI 组件与扩展
│   │   └── widgets/                     # 区块标题栏、提示视图等
│   ├── l10n/                            # 本地化资源与生成代码
│   └── features/                        # 业务功能模块（功能间不直接互相引用）
│       ├── home/                        # 首页（日记）：存档书架展示、life_log.db 导入与校验
│       │   ├── data/
│       │   │   ├── repositories/        # 首页数据仓库
│       │   │   └── services/            # life_log.db 导入、校验、接收服务
│       │   ├── domain/
│       │   │   └── errors/              # 业务异常
│       │   ├── presentation/
│       │   │   ├── providers/           # Riverpod 状态管理
│       │   │   └── widgets/             # 页面组件（含存档回忆选择弹窗）
│       │   └── utils/                   # 模块内工具：文件选择、错误提示本地化等
│       ├── daily_memory/                # 每日记忆：每日概览、生活时间轴、当日收获（详见 docs/daily-memory.md）
│       │   ├── data/
│       │   │   └── repositories/        # 单日事件与详情只读查询
│       │   ├── domain/
│       │   │   ├── errors/              # 业务异常
│       │   │   ├── models/              # 事件、详情、特征、亮点、时间轴、收获、报告
│       │   │   ├── rules/               # 活动分类与时间轴分组规则
│       │   │   └── services/            # 规则引擎：特征提取、时间轴聚合、收获与亮点识别
│       │   ├── presentation/
│       │   │   ├── providers/           # Riverpod 状态管理
│       │   │   └── widgets/             # 日期条、概览卡片、时间轴、收获卡片等
│       │   └── utils/                   # 文案模板渲染、本地化辅助
│       ├── season_memory/               # 季节回忆：季节总览、领域统计、重要时刻、NPC 关系回顾（详见 docs/season-memory.md）
│       │   ├── data/
│       │   │   └── repositories/        # 季节日期、单季事件、首次事件日期查询
│       │   ├── domain/
│       │   │   ├── errors/              # 业务异常
│       │   │   ├── models/              # 事件、详情、领域统计、NPC 回顾、亮点、报告
│       │   │   └── services/            # 规则引擎：领域统计、亮点识别、报告组装
│       │   ├── presentation/
│       │   │   ├── providers/           # Riverpod 状态管理
│       │   │   └── widgets/             # 赛季选择、总览卡片、领域统计、重要时刻、NPC 回顾
│       │   └── utils/                   # 文案模板渲染、本地化辅助
│       └── user/                        # 老乡（用户）模块
│           ├── data/                    # 数据层（按需建立）
│           ├── domain/                  # 领域层（按需建立）
│           └── presentation/
│               └── widgets/             # 语言/主题切换组件
├── test/                                # 测试代码（与 lib/ 镜像，当前仅保留 app 相关测试）
├── android/                             # Android 平台工程
├── ios/                                 # iOS 平台工程
└── docs/                                # 项目文档
```

根目录配置文件涵盖 Flutter/FVM 版本固定、依赖与锁定、本地化生成、静态检查及格式配置。

功能模块内按需组织为 `features/<feature>/{data,domain,presentation}`，功能间不直接互相 import。

## 测试结构

- 当前阶段不进行测试：`test/` 仅保留 `test/app`，`core`、`features`、`helpers`、`l10n` 相关测试已移除；待开发者确定后再加入测试步骤与用例。
- 后续恢复测试时，测试目录采用与 `lib/` 镜像的结构：`lib/<path>/<name>.dart` 对应 `test/<path>/<name>_test.dart`。
- `lib/app/config/app_config.dart` 目前尚无实现，待实现后补充对应测试。
