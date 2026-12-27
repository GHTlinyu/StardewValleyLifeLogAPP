# AGENTS.md

本文件是本仓库面向 AI 编码代理（Claude Code、Codex 等）的统一协作指南。在本仓库执行任何任务前，请先阅读本文件及文末列出的相关文档。

## 项目概览

- **项目**：StardewValleyLifeLogAPP（星露谷生活日志 App）
- **形态**：Flutter 移动端应用，目标平台为 Android 与 iOS
- **标识**：Dart 包名 `stardew_valley_life_log_app`；Android `applicationId` / `namespace` 为 `com.stardewvalleylifelog.stardewvalleylifelogapp`，iOS Bundle ID 为 `com.stardewvalleylifelog.stardewvalleylifelogapp`

开始前请先阅读docs/architecture.md理解项目结构

## 技术栈

| 组件    | 版本            |
| ------- | --------------- |
| Flutter | 3.47.9 (stable) |
| Dart    | 3.13.7          |
| FVM     | 4.4.0           |

- **禁止随意升级 Flutter 或 Dart**。
- 所有 Flutter/Dart 命令一律使用 `fvm flutter ...` / `fvm dart ...`，**禁止直接调用系统全局的 `flutter` / `dart`**。

## 常用命令

| 目的             | 命令                                                    |
| ---------------- | ------------------------------------------------------- |
| 安装项目固定 SDK | `fvm install`                                           |
| 安装依赖         | `fvm flutter pub add`                                   |
| 运行应用         | `fvm flutter run`                                       |
| 静态检查         | `fvm flutter analyze`                                   |
| 格式化 Dart      | `fvm dart format .`                                     |
| 检查 Dart 格式   | `fvm dart format --output=none --set-exit-if-changed .` |
| 生成本地化代码   | `fvm flutter gen-l10n`                                  |
| 生成 Drift 代码  | `fvm dart run build_runner build`                       |

提交代码前至少保证 `fvm flutter analyze`、`fvm dart format --output=none --set-exit-if-changed .` 全部通过。

当前阶段不进行测试：`test/` 仅保留 `test/app`，暂不执行 `fvm flutter test`，待开发者确定后再加入测试步骤。

## 依赖规则

- 开发前先阅读 `pubspec.yaml`，了解项目已有依赖与能力边界，优先复用现有依赖和项目已有封装。
- 不要引入功能重复的依赖包，也不要重复实现已有依赖已覆盖的能力；确需替换现有依赖时先与开发者确认，并同步清理旧依赖与封装，避免代码组织混乱。
- 新增第三方依赖前须评估是否为**成熟、维护活跃**的包：优先官方（flutter.dev / dart.dev）或社区广泛使用、近期持续发布、有持续测试、issue 响应活跃的包；避免长期停更、来源不明或单人维护的小众包。
- 不要随意执行 `fvm flutter pub upgrade` / `--major-versions`；依赖升级需单独评估影响并在提交中说明。
- 新增依赖时在提交说明中记录选择理由（为何成熟、维护活跃），并同步更新本文件中的核心依赖清单。

## 编码约定

- Dart 代码遵循 `analysis_options.yaml` 中的 `flutter_lints` 规则与 `fvm dart format` 输出；不要无故禁用 lint（确需禁用时在代码中注释说明原因）。
- 代码标识符与提交信息使用英文。
- Git 提交：代码修改完成后不要自行`git add`或者`git commit`。
- 使用 `flutter_riverpod` 的状态管理文件统一以 `_provider.dart` 结尾命名（如 `theme_mode_provider.dart`），文件内定义对应的 `xxxProvider` 及 Notifier/Controller。
- 测试目录采用与 `lib/` 镜像的结构：`lib/<path>/<name>.dart` 对应 `test/<path>/<name>_test.dart`。
- 本地持久化使用 Drift：`lib/core/storage/` 分为 `local_database/`（应用本地数据库）与 `life_log_database/`（上传的 `life_log.db` 只读数据库），模块说明见 `lib/core/storage/README.md`。
- 功能内的服务类统一放在 `features/<feature>/data/services/`（如文件导入与校验服务），工具与常量放在 `features/<feature>/utils/`。
- 用户可见文案统一通过 `AppLocalizations.of(context)` 从 `lib/l10n` 获取，不硬编码；新增或修改文案时同步更新 `lib/l10n/app_en.arb`（模板）与 `app_zh.arb`，并执行 `fvm flutter gen-l10n`。
- 不要修改生成物或本机文件：`build/`、`.dart_tool/`、`.fvm/`、`android/local.properties`、签名文件（keystore/jks/key.properties）等。平台模板文件（`android/`、`ios/`）仅在确有需要时做最小改动。

## 方法复用规则

- 方法优先在所属模块内部实现，不要随意跨模块直接复用其他功能或服务内部的方法，避免模块耦合与组织结构混乱。
- 单个模块专用的工具方法保留在所属模块的 `utils/` 下（如 `features/<feature>/utils/`），不要提前下沉。
- 如果一个工具类方法被多处（跨模块）使用，应转移到 `lib/core/utils/` 下统一维护，并保持与具体业务解耦。
- 新增工具方法前先检查 `lib/core/utils/` 与所属模块的 `utils/`，避免重复实现相同能力。

## 文档维护

- 文档与面向用户的文案使用简体中文。
- 文档中不要写入具体的数据表数量等可能随扩展变化的数值，表结构以 `docs/event-database-schema.md` 与代码为准。
- 命令、约定、目录结构变化 → 更新本文件
- 若发现代码与细则不一致，先指出并向用户确认，不要默默选择一方。
- 开发中发生故障异常：记录在[docs/troubleshooting.md](docs/troubleshooting.md) 中，只记录现象与原因。

## 目录结构

```text
.
├── lib/                  # 应用代码
├── test/                 # 测试代码
├── android/  ios/        # 平台工程
├── docs/                 # 项目文档
├── l10n.yaml             # 本地化生成配置
├── .fvmrc                # FVM 固定的 Flutter 版本
├── .fvm/                 # FVM 本机缓存与链接
├── pubspec.yaml          # 依赖与 Dart 约束
├── pubspec.lock          # 锁定依赖
├── analysis_options.yaml # 静态检查规则
└── .prettierignore       # Prettier
```

## 相关文档

- [docs/architecture.md](docs/architecture.md)：项目架构、路由、状态管理、目录结构与分层说明。
- [docs/state-management.md](docs/state-management.md)：状态管理约定与当前实现说明。
- [docs/daily-memory.md](docs/daily-memory.md)：每日记忆模块的分层设计、活动分类、时间轴聚合、概览与收获统计口径。
- [docs/season-memory.md](docs/season-memory.md)：季节回忆模块的分层设计、季节划分、生活领域统计、重要时刻与 NPC 关系回顾口径。
- [docs/troubleshooting.md](docs/troubleshooting.md)：开发故障现象与原因记录。
