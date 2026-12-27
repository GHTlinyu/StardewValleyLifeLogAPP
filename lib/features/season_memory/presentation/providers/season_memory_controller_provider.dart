import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:stardew_valley_life_log_app/core/storage/life_log_database/life_log_database.dart';
import 'package:stardew_valley_life_log_app/core/storage/life_log_database/life_log_database_connection.dart';
import 'package:stardew_valley_life_log_app/core/storage/life_log_database/life_log_database_file.dart';
import 'package:stardew_valley_life_log_app/core/utils/stardew_calendar.dart';
import 'package:stardew_valley_life_log_app/features/season_memory/data/repositories/season_memory_repository.dart';
import 'package:stardew_valley_life_log_app/features/season_memory/domain/errors/season_memory_exception.dart';
import 'package:stardew_valley_life_log_app/features/season_memory/domain/models/season_first_milestone.dart';
import 'package:stardew_valley_life_log_app/features/season_memory/domain/models/season_memory_report.dart';
import 'package:stardew_valley_life_log_app/features/season_memory/domain/services/season_memory_engine.dart';

/// 季节回忆页面状态。
class SeasonMemoryState {
  const SeasonMemoryState({
    required this.saveId,
    required this.seasons,
    this.selectedSeason,
    this.report,
  });

  final String saveId;

  /// 存档下有记录的季节列表（最近的季节在前）。
  final List<StardewSeasonId> seasons;
  final StardewSeasonId? selectedSeason;
  final SeasonMemoryReport? report;

  bool get isEmpty => seasons.isEmpty;

  int get selectedIndex =>
      selectedSeason == null ? -1 : seasons.indexOf(selectedSeason!);

  SeasonMemoryState copyWith({
    StardewSeasonId? selectedSeason,
    SeasonMemoryReport? report,
  }) {
    return SeasonMemoryState(
      saveId: saveId,
      seasons: seasons,
      selectedSeason: selectedSeason ?? this.selectedSeason,
      report: report ?? this.report,
    );
  }
}

/// 季节回忆控制器 Provider（按存档 ID 区分，离开页面后自动释放）。
final seasonMemoryControllerProvider = AsyncNotifierProvider.autoDispose
    .family<SeasonMemoryController, SeasonMemoryState, String>(
      SeasonMemoryController.new,
    );

/// 季节回忆状态控制器：只读打开已导入的 `life_log.db`，加载季节列表与单季报告。
class SeasonMemoryController extends AsyncNotifier<SeasonMemoryState> {
  SeasonMemoryController(this.saveId);

  final String saveId;

  _DatabaseSession? _session;
  Map<StardewSeasonId, List<String>> _seasonDays =
      <StardewSeasonId, List<String>>{};
  Map<SeasonFirstMilestone, String> _firstOccurrences =
      <SeasonFirstMilestone, String>{};
  int _loadToken = 0;

  @override
  Future<SeasonMemoryState> build() async {
    _loadToken++;
    _seasonDays = <StardewSeasonId, List<String>>{};
    _firstOccurrences = <SeasonFirstMilestone, String>{};
    final _DatabaseSession? previousSession = _session;
    _session = null;
    if (previousSession != null) {
      unawaited(previousSession.close());
    }

    final file = await importedLifeLogDatabaseFile();
    if (!await file.exists()) {
      throw const SeasonMemoryException(
        SeasonMemoryErrorCode.databaseUnavailable,
      );
    }

    final LifeLogDatabase database;
    try {
      database = openLifeLogDatabase(file.path);
    } catch (error) {
      throw SeasonMemoryException(
        SeasonMemoryErrorCode.readFailed,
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
      final Map<StardewSeasonId, List<String>> seasonDays = await session
          .repository
          .loadSeasonDays(saveId);
      if (seasonDays.isEmpty) {
        return SeasonMemoryState(
          saveId: saveId,
          seasons: const <StardewSeasonId>[],
        );
      }
      final List<StardewSeasonId> seasons = seasonDays.keys.toList()
        ..sort(
          (StardewSeasonId a, StardewSeasonId b) =>
              b.sortIndex.compareTo(a.sortIndex),
        );
      final Map<SeasonFirstMilestone, String> firstOccurrences = await session
          .repository
          .loadFirstOccurrences(saveId);
      _seasonDays = seasonDays;
      _firstOccurrences = firstOccurrences;

      final StardewSeasonId selectedSeason = seasons.first;
      final SeasonMemoryReport report = await _loadReport(
        session.repository,
        selectedSeason,
      );
      return SeasonMemoryState(
        saveId: saveId,
        seasons: List.unmodifiable(seasons),
        selectedSeason: selectedSeason,
        report: report,
      );
    } catch (error) {
      if (identical(_session, session)) {
        _session = null;
      }
      await session.close();
      if (error is SeasonMemoryException) {
        rethrow;
      }
      throw SeasonMemoryException(
        SeasonMemoryErrorCode.readFailed,
        details: error,
      );
    }
  }

  /// 切换查看的季节。
  Future<void> selectSeason(StardewSeasonId season) async {
    final SeasonMemoryState? current = state.value;
    final _DatabaseSession? session = _session;
    if (current == null ||
        session == null ||
        session.isClosed ||
        season == current.selectedSeason ||
        !current.seasons.contains(season)) {
      return;
    }

    final int token = ++_loadToken;
    state = const AsyncLoading<SeasonMemoryState>();
    try {
      final SeasonMemoryReport report = await _loadReport(
        session.repository,
        season,
      );
      if (token != _loadToken || !identical(_session, session)) {
        return;
      }
      state = AsyncData<SeasonMemoryState>(
        current.copyWith(selectedSeason: season, report: report),
      );
    } catch (error, stackTrace) {
      if (token != _loadToken || !identical(_session, session)) {
        return;
      }
      state = AsyncError<SeasonMemoryState>(
        SeasonMemoryException(SeasonMemoryErrorCode.readFailed, details: error),
        stackTrace,
      );
    }
  }

  Future<SeasonMemoryReport> _loadReport(
    SeasonMemoryRepository repository,
    StardewSeasonId season,
  ) async {
    final List<String> gameDays = _seasonDays[season] ?? const <String>[];
    final events = await repository.loadSeasonEvents(
      saveId: saveId,
      gameDays: gameDays,
    );
    return const SeasonMemoryEngine().build(
      season: season,
      events: events,
      firstOccurrenceDays: _firstOccurrences,
    );
  }
}

/// 一次数据库打开会话：绑定控制器本次构建打开的连接，避免重建时误关新连接。
class _DatabaseSession {
  _DatabaseSession(this.database)
    : repository = SeasonMemoryRepository(database);

  final LifeLogDatabase database;
  final SeasonMemoryRepository repository;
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
