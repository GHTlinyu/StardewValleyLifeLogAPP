import 'package:drift/drift.dart';

/// `tv_watched_event_details`：看电视详情（1:1）。
class TvWatchedEventDetails extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get gameEventId => integer()();

  TextColumn get programId => text()();

  TextColumn get programName => text()();
}
