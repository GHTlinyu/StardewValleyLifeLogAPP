# AGENTS.md

本文件是本仓库面向 AI 编码代理（Claude Code、Codex 等）的统一协作指南。在本仓库执行任何任务前，请先阅读本文件及文末列出的相关文档。

## 项目概览

- **项目**：StardewValleyLifeLogAPP（星露谷生活日志 App）
- **形态**：Flutter 移动端应用，目标平台为 Android 与 iOS
- **标识**：Dart 包名 `stardew_valley_life_log_app`；Android `applicationId` / `namespace` 为 `com.stardewvalleylifelog.stardewvalleylifelogapp`，iOS Bundle ID 为 `com.stardewvalleylifelog.stardewvalleylifelogapp`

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
| 安装锁定依赖     | `fvm flutter pub get`                                   |
| 运行应用         | `fvm flutter run`                                       |
| 静态检查         | `fvm flutter analyze`                                   |
| 运行测试         | `fvm flutter test`                                      |
| 格式化 Dart      | `fvm dart format .`                                     |
| 检查 Dart 格式   | `fvm dart format --output=none --set-exit-if-changed .` |
| 生成本地化代码   | `fvm flutter gen-l10n`                                  |
| 生成 Drift 代码  | `fvm dart run build_runner build`                       |

提交代码前至少保证 `fvm flutter analyze`、`fvm flutter test`、`fvm dart format --output=none --set-exit-if-changed .` 全部通过。

## 依赖规则

- 新增第三方依赖前须评估是否为**成熟、维护活跃**的包：优先官方（flutter.dev / dart.dev）或社区广泛使用、近期持续发布、有持续测试、issue 响应活跃的包；避免长期停更、来源不明或单人维护的小众包。
- 修改 `pubspec.yaml` 后必须执行 `fvm flutter pub get` 并一并提交 `pubspec.lock`；`pubspec.lock` 必须纳入版本控制，不得加入 `.gitignore`。
- 不要随意执行 `fvm flutter pub upgrade` / `--major-versions`；依赖升级需单独评估影响并在提交中说明。
- 新增依赖时在提交说明中记录选择理由（为何成熟、维护活跃）。

## 编码约定

- Dart 代码遵循 `analysis_options.yaml` 中的 `flutter_lints` 规则与 `fvm dart format` 输出；不要无故禁用 lint（确需禁用时在代码中注释说明原因）。
- 代码标识符与提交信息使用英文。
- 测试目录采用与 `lib/` 镜像的结构：`lib/<path>/<name>.dart` 对应 `test/<path>/<name>_test.dart`。
- 状态管理统一使用 `flutter_riverpod`：共享状态使用 `NotifierProvider` + `Notifier` 定义在所属模块（如 `lib/app/theme/theme_mode_provider.dart`），`main.dart` 用 `ProviderScope` 包裹 `App`，组件使用 `ConsumerWidget` 并通过 `ref.watch` / `ref.read` 读写状态。
- 本地持久化使用 Drift：数据库定义、连接与 Provider 位于 `lib/core/storage/`，业务查询封装在 `features/<feature>/data/repositories/`；修改表结构后执行 `fvm dart run build_runner build` 生成 `*.g.dart`（生成文件需提交，不手改）。
- 用户可见文案统一通过 `AppLocalizations.of(context)` 从 `lib/l10n` 获取，不硬编码；新增或修改文案时同步更新 `lib/l10n/app_en.arb`（模板）与 `app_zh.arb`，并执行 `fvm flutter gen-l10n`。
- 不要修改生成物或本机文件：`build/`、`.dart_tool/`、`.fvm/`、`android/local.properties`、签名文件（keystore/jks/key.properties）等。平台模板文件（`android/`、`ios/`）仅在确有需要时做最小改动。

## 文档维护

- 文档与面向用户的文案使用简体中文。
- 命令、约定、目录结构变化 → 更新本文件
- 若发现代码与细则不一致，先指出并向用户确认，不要默默选择一方。
- 开发中发生故障异常：记录在[docs/troubleshooting.md](docs/troubleshooting.md) 中，只记录现象与原因。

## 目录结构

```text
.
├── lib/                  # 应用代码
├── test/                 # 测试代码（与 lib/ 镜像结构）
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
