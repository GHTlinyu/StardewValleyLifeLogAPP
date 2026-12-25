import 'package:stardew_valley_life_log_app/features/home/presentation/providers/life_log_controller.dart';

/// 固定返回空状态的控制器，用于不需要真实导入的 Widget/路由测试。
class EmptyLifeLogController extends LifeLogController {
  @override
  Future<LifeLogHomeState> build() async => const LifeLogHomeState.empty();
}

/// 固定返回指定状态的控制器，并记录 `pickAndImport` 调用次数。
class StaticLifeLogController extends LifeLogController {
  StaticLifeLogController(this.initialState);

  final LifeLogHomeState initialState;
  int pickAndImportCalls = 0;
  int importFromPathCalls = 0;

  @override
  Future<LifeLogHomeState> build() async => initialState;

  @override
  Future<void> pickAndImport() async {
    pickAndImportCalls++;
  }

  @override
  Future<void> importFromPath(String sourcePath) async {
    importFromPathCalls++;
  }
}

/// 构建时抛出指定错误的控制器，用于测试错误状态展示。
class ErrorLifeLogController extends LifeLogController {
  ErrorLifeLogController(this.error);

  final Object error;

  @override
  Future<LifeLogHomeState> build() async {
    throw error;
  }
}
