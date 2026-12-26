import 'package:stardew_valley_life_log_app/features/home/presentation/providers/life_log_controller_provider.dart';

/// 固定返回空状态的控制器，用于不需要真实导入的 Widget/路由测试。
class EmptyLifeLogController extends LifeLogController {
  @override
  Future<LifeLogHomeState> build() async => const LifeLogHomeState.empty();
}
