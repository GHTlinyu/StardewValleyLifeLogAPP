import 'dart:async';
import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:stardew_valley_life_log_app/core/storage/life_log_database/life_log_database.dart';
import 'package:stardew_valley_life_log_app/core/storage/life_log_database/life_log_database_connection.dart';
import 'package:stardew_valley_life_log_app/features/home/data/repositories/life_log_repository.dart';
import 'package:stardew_valley_life_log_app/features/home/data/services/life_log_import_service.dart';
import 'package:stardew_valley_life_log_app/features/home/data/services/life_log_incoming_file_service.dart';
import 'package:stardew_valley_life_log_app/features/home/domain/entities/life_log_event.dart';
import 'package:stardew_valley_life_log_app/features/home/domain/errors/life_log_exception.dart';

/// 首页日志状态。
class LifeLogHomeState {
  const LifeLogHomeState({required this.hasFile, required this.events});

  const LifeLogHomeState.empty()
    : hasFile = false,
      events = const <LifeLogEvent>[];

  /// 是否已导入 `life_log.db` 文件。
  final bool hasFile;

  /// 解析后的日志事件列表。
  final List<LifeLogEvent> events;

  /// 去重后的存档 ID 列表（保持事件顺序，最近有事件的存档在前）。
  List<String> get saveIds {
    final Set<String> seen = <String>{};
    final List<String> result = <String>[];
    for (final LifeLogEvent event in events) {
      if (event.saveId.isNotEmpty && seen.add(event.saveId)) {
        result.add(event.saveId);
      }
    }
    return result;
  }
}

/// 首页日志控制器：负责导入 `life_log.db`、打开只读数据库并加载日志列表。
final AsyncNotifierProvider<LifeLogController, LifeLogHomeState>
lifeLogControllerProvider =
    AsyncNotifierProvider<LifeLogController, LifeLogHomeState>(
      LifeLogController.new,
    );

/// 首页日志状态控制器。
class LifeLogController extends AsyncNotifier<LifeLogHomeState> {
  final LifeLogImportService _importService = LifeLogImportService();
  final LifeLogIncomingFileService _incomingService =
      LifeLogIncomingFileService();
  LifeLogDatabase? _database;

  @override
  Future<LifeLogHomeState> build() async {
    _incomingService.attach(_handleIncomingFile);
    ref.onDispose(() {
      _incomingService.detach();
      final LifeLogDatabase? database = _database;
      _database = null;
      if (database != null) {
        unawaited(closeLifeLogDatabase(database));
      }
    });

    final String? initialIncomingFile = await _incomingService.getInitialFile();
    if (initialIncomingFile != null && initialIncomingFile.isNotEmpty) {
      return _importAndLoad(initialIncomingFile);
    }
    return _loadCurrent();
  }

  /// 打开系统文件选择器并导入所选 `life_log.db`。
  Future<void> pickAndImport() async {
    String? sourcePath;
    try {
      sourcePath = await _importService.pickFile();
    } catch (error, stackTrace) {
      state = AsyncError<LifeLogHomeState>(_toException(error), stackTrace);
      return;
    }
    if (sourcePath == null) {
      return;
    }
    await importFromPath(sourcePath);
  }

  /// 导入指定路径的 `life_log.db`（用于文件选择器与其他应用分享/打开）。
  Future<void> importFromPath(String sourcePath) async {
    state = const AsyncLoading<LifeLogHomeState>();
    try {
      final LifeLogHomeState nextState = await _importAndLoad(sourcePath);
      state = AsyncData<LifeLogHomeState>(nextState);
    } catch (error, stackTrace) {
      state = AsyncError<LifeLogHomeState>(_toException(error), stackTrace);
    }
  }

  Future<void> _handleIncomingFile(String path) async {
    await importFromPath(path);
  }

  Future<LifeLogHomeState> _loadCurrent() async {
    final File? file = await _importService.findCurrentFile();
    if (file == null) {
      return const LifeLogHomeState.empty();
    }
    try {
      final LifeLogDatabase database = await _openDatabase(file.path);
      final List<LifeLogEvent> events = await LifeLogRepository(database)
          .loadEvents();
      return LifeLogHomeState(hasFile: true, events: events);
    } catch (error) {
      await _closeDatabase();
      throw _toException(error, fallback: LifeLogErrorCode.readFailed);
    }
  }

  Future<LifeLogHomeState> _importAndLoad(String sourcePath) async {
    final File target;
    try {
      target = await _importService.importFromPath(sourcePath);
    } catch (error) {
      throw _toException(error);
    }

    await _closeDatabase();
    try {
      final LifeLogDatabase database = await _openDatabase(target.path);
      final List<LifeLogEvent> events = await LifeLogRepository(database)
          .loadEvents();
      return LifeLogHomeState(hasFile: true, events: events);
    } catch (error) {
      await _closeDatabase();
      throw _toException(error, fallback: LifeLogErrorCode.readFailed);
    }
  }

  Future<LifeLogDatabase> _openDatabase(String path) async {
    await _closeDatabase();
    final LifeLogDatabase database = openLifeLogDatabase(path);
    _database = database;
    return database;
  }

  Future<void> _closeDatabase() async {
    final LifeLogDatabase? database = _database;
    _database = null;
    if (database != null) {
      await closeLifeLogDatabase(database);
    }
  }

  LifeLogException _toException(
    Object error, {
    LifeLogErrorCode fallback = LifeLogErrorCode.importFailed,
  }) {
    if (error is LifeLogException) {
      return error;
    }
    return LifeLogException(fallback, details: error);
  }
}
