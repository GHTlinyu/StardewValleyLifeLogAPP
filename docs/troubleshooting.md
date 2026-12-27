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

## 季节回忆显示「暂无季节记录」

### 现象

- 存档中已有 `game_events` 数据（例如只有一天的数据），每日记忆可以正常打开，但季节回忆页面显示「暂无季节记录」。
- 季节日期分组结果为空，控制器返回空季节列表。

### 原因

- `game_events.game_day` 存储的是 `Game1.Date.ToString()` 的文本，会随游戏语言本地化（中文客户端下类似 `第1年春季第1天`、`春季 1日 第1年`），不一定符合英文 `1 Spring, Year 1` 的固定格式。
- 日历解析最初只匹配英文 `日 季节, Year 年` 格式，中文日期文本解析失败后被忽略，导致没有任何可用季节。

## Drift 多数据库实例警告

### 现象

- 打开每日记忆或季节回忆页面时，控制台输出 `WARNING (drift): It looks like you've created the database class LifeLogDatabase multiple times...`。

### 原因

- 首页日志控制器常驻持有一个只读 `LifeLogDatabase`，每日记忆与季节回忆页面在进入时各自再打开一个独立的只读 `LifeLogDatabase`。
- Drift 默认对同一进程创建多个数据库实例发出通用警告，用于提示可能存在的写入竞争；本应用对 `life_log.db` 的所有连接均为只读、不执行写入或迁移，多个只读连接并存不会产生写竞争。
