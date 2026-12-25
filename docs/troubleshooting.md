# 故障排查记录

## flutter test 卡住：sqlite3 原生构建钩子下载预编译库

### 现象

- 执行 `fvm flutter test` 后长时间没有测试输出（实测超过 7 分钟仍未进入测试用例）。
- `.dart_tool/hooks_runner/shared/sqlite3/build/download-*/sqlite3.dll.tmp` 为 0 字节。
- `.dart_tool/hooks_runner/sqlite3/<hash>/stdout.txt` 显示正在运行 `hook.dill --config=.../input.json`，`output.json` 尚未生成。

### 原因

- `drift` / `drift_flutter` 传递依赖 `sqlite3` 包（当前锁定 `3.9.4`）。该包通过 Dart native assets hooks 打包 SQLite 原生库，默认从 GitHub Releases 下载预编译二进制：
  `https://github.com/simolus3/sqlite3.dart/releases/download/$RELEASE_TAG/$FILENAME`
  （Windows x64 对应 `sqlite3-3.9.4/sqlite3.x64.windows.dll`）。
- 当前网络访问 GitHub / GitHub Release 资源不稳定，可能超时、极慢或时通时断；hook 下载期间没有输出等待，表现为 `flutter test` 一直卡住（测试尚未开始）。
- **不是 pub 镜像源的问题**：`PUB_HOSTED_URL=https://pub.flutter-io.cn` 正常，依赖包已拉取到 `D:\Pub-cache`。
- 下载成功后 hook 会把文件缓存到 `.dart_tool/hooks_runner/shared/sqlite3/build/download-<hash>/sqlite3.dll`（对应 `output.json` 中 `status` 为 `success`），之后的 `fvm flutter test` 直接复用缓存，测试本身约 4 秒即可通过。
