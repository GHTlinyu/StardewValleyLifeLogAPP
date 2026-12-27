# storage 模块说明

`lib/core/storage/` 负责数据库基础设施，分为两个相互独立的 Drift 数据库管理模块。下游统一通过各模块提供的入口方法与关闭方法接入数据库，不直接构造底层 `sqlite3` / Drift 连接。

## 目录结构

```text
lib/core/storage/
├── local_database/                      # 本地数据库管理
│   ├── local_database.dart              # AppDatabase 定义（@DriftDatabase）
│   ├── local_database.g.dart            # Drift 生成代码（提交，不手改）
│   └── local_database_connection.dart   # 入口 openLocalDatabase / 关闭 closeLocalDatabase
├── life_log_database/                   # 上传的 life_log.db 数据库管理
│   ├── life_log_database.dart           # LifeLogDatabase 定义（@DriftDatabase）
│   ├── life_log_database.g.dart         # Drift 生成代码（提交，不手改）
│   ├── life_log_database_connection.dart # 入口 openLifeLogDatabase / 关闭 closeLifeLogDatabase
│   ├── life_log_database_file.dart      # 应用私有目录中已导入 life_log.db 的路径
│   └── tables/                          # 每个事件类型一个表定义文件
└── README.md
```

两个模块统一采用以下文件命名：

- `<module>_database.dart`：Drift 数据库定义；
- `<module>_database.g.dart`：Drift 生成代码；
- `<module>_database_connection.dart`：数据库 Drift 入口方法与关闭方法。

## local_database：本地数据库管理

- 数据库定义：`local_database.dart` 中的 `AppDatabase`（`schemaVersion = 1`），用于存放应用自身的业务数据。
- Drift 入口：
  - `openLocalDatabase({QueryExecutor? connection})`：打开应用本地数据库。
  - `closeLocalDatabase(AppDatabase database)`：关闭本地数据库。
- 使用约定：
  - 新增或修改表结构后执行 `fvm dart run build_runner build` 重新生成 `local_database.g.dart`。

## life_log_database：上传的 life_log.db 数据库管理

- 数据库定义：`life_log_database.dart` 中的 `LifeLogDatabase`，对应 `StardewValleyLifeLog` Mod 生成的 `life_log.db` 结构，`tables/` 下每个事件类型一个表定义文件，仅用于强类型读取。
- Drift 入口：
  - `openLifeLogDatabase(String path)`：只读打开上传的 `life_log.db`。
  - `closeLifeLogDatabase(LifeLogDatabase database)`：关闭数据库。
- 多实例约定：首页常驻连接与每日记忆 / 季节回忆页面各自持有独立的只读连接；应用对 `life_log.db` 不做任何写入，多个只读连接并存是安全的，因此 `openLifeLogDatabase` 会关闭 Drift 的多数据库实例警告。
- 文件位置：
  - `importedLifeLogDatabaseFile({directoryProvider})`：返回应用私有目录中已导入的 `life_log.db` 文件（不保证已存在）；首页导入服务与每日记忆模块共用。
- 职责边界：
  - 本模块只负责上传的 `life_log.db` 的数据库定义与 Drift 打开/关闭；

  - 若`docs/event-database-schema.md`更新表结构，需同步修改 `tables/`、`life_log_database.dart` ，并执行 `fvm dart run build_runner build`。

## 通用约定

- 生成的 `*.g.dart` 文件需提交到 git，禁止手改；
- 两个数据库相互独立，不混用连接或表定义；
- 下游不直接调用 `sqlite3.open`、`NativeDatabase` 或数据库实例的 `close()`，统一使用各模块的入口与关闭方法。
