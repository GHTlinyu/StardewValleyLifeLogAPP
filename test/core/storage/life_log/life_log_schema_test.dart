import 'package:flutter_test/flutter_test.dart';
import 'package:stardew_valley_life_log_app/core/storage/life_log/life_log_schema.dart';

void main() {
  test('预期表清单包含公共事件表、27 张详情表与 11 张子表', () {
    expect(lifeLogDatabaseFileName, 'life_log.db');
    expect(lifeLogExpectedTableNames, contains('game_events'));
    expect(lifeLogExpectedTableNames, hasLength(39));
    expect(lifeLogExpectedTableNames.toSet(), hasLength(39));
  });
}
