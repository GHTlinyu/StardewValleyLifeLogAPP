# 架构说明

## 当前状态

- 工程由 `flutter create`（Flutter 3.47.9）生成，仅包含 Android / iOS 平台目录。
- 当前代码只有 Flutter 默认计数器示例（`lib/main.dart`）与模板测试（`test/widget_test.dart`）。
- 状态管理、路由、本地存储、网络、国际化等基础设施**尚未选型**。

## 设计目标

- 纯移动端（Android / iOS）；后续是否扩展其他平台按需评估。
- 业务代码按功能（feature-first）组织，功能之间低耦合，公共能力下沉到 `core/` 与 `shared/`。
- 依赖保持精简：每引入一个能力都要满足“成熟、维护活跃”的依赖原则（见 [../AGENTS.md](../AGENTS.md)）。

## 目标目录结构（随开发逐步落地）

```text
lib/
├── main.dart                 # 入口：初始化与启动 App
├── app/                      # 应用级配置：MaterialApp、主题、路由表
├── core/                     # 基础设施：常量、主题、工具、错误处理、日志等
├── shared/                   # 跨功能复用的 UI 组件与扩展
└── features/
    └── <feature>/            # 按业务功能划分，功能间不直接互相 import
        ├── data/             # 数据源、DTO、仓储实现
        ├── domain/           # 实体、用例、仓储接口
        └── presentation/     # 页面、Widget、状态控制器
```

## 分层约束

- 依赖方向：`presentation` → `domain` ← `data`；`domain` 只包含纯业务逻辑，不依赖具体实现。
- `features/` 之间禁止直接互相引用；确需复用的代码下沉到 `core/` 或 `shared/`（或抽取为独立 feature）。
- 平台相关代码集中在平台目录或必要的插件封装中，业务层不直接调用平台 API（除非经 `core/` 封装）。
- 数据模型与界面模型分离：数据层 DTO 不直接暴露给页面（视后续选型细化）。

## 待决策事项

以下内容在开始业务开发前需明确：

- 状态管理方案（如 Riverpod / Bloc / 原生方案等，待评估）
- 路由与导航方案（如 go_router 等，待评估）
- 本地存储方案（如 SQLite/Drift、Isar、shared_preferences 等，待评估）
- 国际化与文案管理（如 flutter_localizations + intl）
- 依赖注入、网络层、测试策略与 CI 方案
