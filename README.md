# StardewValleyLifeLogAPP

星露谷生活日志 App（Flutter 移动端，平台目录：`android/`、`ios/`）。

## 技术栈与固定版本

| 组件   | 版本            | 固定方式                                                      |
| ------ | --------------- | ------------------------------------------------------------- |
| Flutter| 3.47.9 (stable) | `.fvmrc`（FVM 项目级固定）+ `.fvm/`（本机缓存，不提交）       |
| Dart   | 3.13.7          | 由 Flutter 3.47.9 自带；`pubspec.yaml` 约束 `>=3.13.7 <3.14.0` |
| FVM    | 4.4.0           | `dart pub global activate fvm` 全局安装                        |

> 约定：项目内一律通过 `fvm flutter` / `fvm dart` 执行命令，**不要**直接使用系统全局安装的 `flutter` / `dart`，避免 SDK 版本不一致。

## 环境搭建 / 快速开始

```bash
# 1. 安装 FVM（全局只需一次）
dart pub global activate fvm

# 2. 按 .fvmrc 安装项目固定的 Flutter 3.47.9
fvm install

# 3. 获取依赖（按已提交的 pubspec.lock 还原锁定版本）
fvm flutter pub get

# 4. 运行（连接 Android 设备/模拟器；iOS 需在 macOS 上执行）
fvm flutter run
```

VS Code 已通过 `.vscode/settings.json` 指定 `dart.flutterSdkPath` 指向 FVM 管理的 SDK，打开项目即可直接使用 3.47.9。

### Windows 提示：FVM 符号链接权限

FVM 4 会在 `.fvm/` 下创建符号链接（`.fvm/flutter_sdk`、`.fvm/versions/<版本>`）。Windows 非管理员/未开启“开发者模式”时创建符号链接会报 `errno = 1314`。两种解决方式：

1. 开启 Windows“开发者模式”（设置 → 系统 → 开发者选项）后重新运行 `fvm use 3.47.9`；
2. 或手动创建目录联接（Junction，无需管理员权限）：

   ```powershell
   New-Item -ItemType Junction -Path .fvm\flutter_sdk -Target "$env:USERPROFILE\fvm\versions\3.47.9"
   New-Item -ItemType Junction -Path .fvm\versions\3.47.9 -Target "$env:USERPROFILE\fvm\versions\3.47.9"
   ```

   （本工作区已按此方式创建。`fvm flutter` 命令会根据 `.fvmrc` 直接定位全局缓存中的 SDK，不依赖这两个链接；链接主要供 IDE 使用。）

## 版本固定策略（不随意升级 Flutter / Dart）

- Flutter 版本写入 `.fvmrc`：`{"flutter": "3.47.9"}`，该文件**必须提交**；FVM 3/4 读取它来定位 SDK。
- `pubspec.yaml` 中 Dart SDK 约束为 `>=3.13.7 <3.14.0`：当前 Dart 3.13.7 可满足；若有人误用更高 Flutter（自带更高 Dart）执行 `pub get`，约束会直接报错，从而强制走显式升级流程。
- 确需升级时，按顺序一次性修改并提交：
  1. 修改 `.fvmrc` 中的版本并执行 `fvm use <新版本>`；
  2. 同步修改 `pubspec.yaml` 的 `environment.sdk` 约束；
  3. 执行 `fvm flutter pub get` 更新 `pubspec.lock`；
  4. 运行 `fvm flutter analyze`、`fvm flutter test`，通过后一并提交。

## 依赖管理

- **选型原则（成熟、维护活跃优先）**：
  - 优先 Flutter/Dart 官方包（`flutter.dev` / `dart.dev` 发布）或社区成熟、维护活跃的包；
  - 新增前在 pub.dev 检查：最近发布日期、维护者数量与活跃度、使用量与点赞数、issue 响应情况、是否声明支持当前 Flutter/Dart 版本、是否有持续测试与稳定版本；
  - 避免长期停更、单人维护、来源不明或无测试的包；
  - 从官方模板引入的 `cupertino_icons`、`flutter_lints` 均为 Flutter 官方维护，符合上述原则。
- **锁版本**：`pubspec.lock` 已生成并**必须提交到 git**（`.gitignore` 中明确不忽略它）。
- 日常只使用 `fvm flutter pub get`（按 lock 还原）；**不要**随意执行 `fvm flutter pub upgrade` / `--major-versions`，如需升级依赖须单独评估并提交 `pubspec.yaml` + `pubspec.lock` 的变更。

## 代码格式

- Dart/Flutter 代码：使用 `fvm dart format .`（Dart 官方格式化器，不使用 Prettier）。
- Prettier：仓库通过 `.prettierignore` 忽略 `.md`，即 **Prettier 不会修改任何 Markdown 文件**（README.md 等文档保持手工维护）。如需用 Prettier 处理其他支持的文件：

```bash
# 需要本机有 Node.js；只检查
npx prettier --check .
# 格式化
npx prettier --write .
```

如将来确实需要 Prettier 格式化 Markdown，请先确认会产生哪些改动（标题/列表/表格空白规范化、删除行尾空白、统一 LF 与末尾换行等），再显式移除 `.prettierignore` 中的 `.md`。

## 目录与忽略规则

- `.gitignore`：Flutter 模板默认规则 + FVM（忽略本机 `.fvm/`，保留 `.fvmrc`）+ 明确说明不忽略 `pubspec.lock`。
- `.prettierignore`：忽略 `.md`（Prettier 不修改 Markdown 文件）。
- `.metadata`、`.fvmrc`、`.vscode/settings.json`、`pubspec.lock` 均应纳入版本控制。
