import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:stardew_valley_life_log_app/core/storage/life_log_database/life_log_database.dart';
import 'package:stardew_valley_life_log_app/core/storage/life_log_database/life_log_database_connection.dart';
import 'package:stardew_valley_life_log_app/core/storage/life_log_database/life_log_database_file.dart';
import 'package:stardew_valley_life_log_app/features/daily_memory/data/repositories/daily_memory_repository.dart';
import 'package:stardew_valley_life_log_app/features/daily_memory/domain/errors/daily_memory_exception.dart';
import 'package:stardew_valley_life_log_app/features/daily_memory/domain/models/daily_memory_report.dart';
import 'package:stardew_valley_life_log_app/features/daily_memory/domain/services/daily_memory_engine.dart';

/// 每日记忆页面状态。
class DailyMemoryState {
  const DailyMemoryState({
    required this.saveId,
    required this.gameDays,
    required this.selectedGameDay,
    required this.report,
  });

  final String saveId;

  /// 存档下有记录的游戏日期列表（最近的日期在前）。
  final List<String> gameDays;
  final String selectedGameDay;
  final DailyMemoryReport report;

  bool get isEmpty => gameDays.isEmpty;

  int get selectedIndex => gameDays.indexOf(selectedGameDay);

  DailyMemoryState copyWith({
    String? selectedGameDay,
    DailyMemoryReport? report,
  }) {
    return DailyMemoryState(
      saveId: saveId,
      gameDays: gameDays,
      selectedGameDay: selectedGameDay ?? this.selectedGameDay,
      report: report ?? this.report,
    );
  }
}

/// 每日记忆控制器 Provider（按存档 ID 区分，离开页面后自动释放）。
final dailyMemoryControllerProvider = AsyncNotifierProvider.autoDispose
    .family<DailyMemoryController, DailyMemoryState, String>(
      DailyMemoryController.new,
    );

/// 每日记忆状态控制器：只读打开已导入的 `life_log.db`，加载日期与单日报告。
class DailyMemoryController extends AsyncNotifier<DailyMemoryState> {
  DailyMemoryController(this.saveId);

  final String saveId;

  _DatabaseSession? _session;
  int _loadToken = 0;

  @override
  Future<DailyMemoryState> build() async {
    _loadToken++;
    final _DatabaseSession? previousSession = _session;
    _session = null;
    if (previousSession != null) {
      unawaited(previousSession.close());
    }

    final file = await importedLifeLogDatabaseFile();
    if (!await file.exists()) {
      throw const DailyMemoryException(
        DailyMemoryErrorCode.databaseUnavailable,
      );
    }

    final LifeLogDatabase database;
    try {
      database = openLifeLogDatabase(file.path);
    } catch (error) {
      throw DailyMemoryException(
        DailyMemoryErrorCode.readFailed,
        details: error,
      );
    }
    final _DatabaseSession session = _DatabaseSession(database);
    _session = session;
    ref.onDispose(() {
      if (identical(_session, session)) {
        _session = null;
      }
      unawaited(session.close());
    });

    try {
      final List<String> gameDays = await session.repository.loadGameDays(
        saveId,
      );
      if (gameDays.isEmpty) {
        return DailyMemoryState(
          saveId: saveId,
          gameDays: const <String>[],
          selectedGameDay: '',
          report: const DailyMemoryReport.empty(),
        );
      }

      final String selectedGameDay = gameDays.first;
      final report = await _loadReport(session.repository, selectedGameDay);
      return DailyMemoryState(
        saveId: saveId,
        gameDays: gameDays,
        selectedGameDay: selectedGameDay,
        report: report,
      );
    } catch (error) {
      if (identical(_session, session)) {
        _session = null;
      }
      await session.close();
      if (error is DailyMemoryException) {
        rethrow;
      }
      throw DailyMemoryException(
        DailyMemoryErrorCode.readFailed,
        details: error,
      );
    }
  }

  /// 切换查看的游戏日期。
  Future<void> selectDay(String gameDay) async {
    final DailyMemoryState? current = state.value;
    final _DatabaseSession? session = _session;
    if (current == null ||
        session == null ||
        session.isClosed ||
        gameDay == current.selectedGameDay ||
        !current.gameDays.contains(gameDay)) {
      return;
    }

    final int token = ++_loadToken;
    state = const AsyncLoading<DailyMemoryState>();
    try {
      final report = await _loadReport(session.repository, gameDay);
      if (token != _loadToken || !identical(_session, session)) {
        return;
      }
      state = AsyncData<DailyMemoryState>(
        current.copyWith(selectedGameDay: gameDay, report: report),
      );
    } catch (error, stackTrace) {
      if (token != _loadToken || !identical(_session, session)) {
        return;
      }
      state = AsyncError<DailyMemoryState>(
        DailyMemoryException(DailyMemoryErrorCode.readFailed, details: error),
        stackTrace,
      );
    }
  }

  Future<DailyMemoryReport> _loadReport(
    DailyMemoryRepository repository,
    String gameDay,
  ) async {
    final events = await repository.loadDayEvents(
      saveId: saveId,
      gameDay: gameDay,
    );
    return const DailyMemoryEngine().build(events);
  }
}

/// 一次数据库打开会话：绑定控制器本次构建打开的连接，避免重建时误关新连接。
class _DatabaseSession {
  _DatabaseSession(this.database)
    : repository = DailyMemoryRepository(database);

  final LifeLogDatabase database;
  final DailyMemoryRepository repository;
  bool _closed = false;

  bool get isClosed => _closed;

  Future<void> close() async {
    if (_closed) {
      return;
    }
    _closed = true;
    await closeLifeLogDatabase(database);
  }
}
