/// 星露谷季节。
enum StardewSeason { spring, summer, fall, winter }

/// 星露谷每季天数。
const int stardewDaysPerSeason = 28;

/// 星露谷游戏日期（由 `game_events.game_day` 文本解析得到）。
class StardewDate {
  const StardewDate({
    required this.year,
    required this.season,
    required this.day,
  });

  final int year;
  final StardewSeason season;

  /// 季节内第几天（1 ~ [stardewDaysPerSeason]）。
  final int day;

  StardewSeasonId get seasonId => StardewSeasonId(year: year, season: season);
}

/// 季节标识：年份 + 季节，用于季节回忆分组与排序。
class StardewSeasonId {
  const StardewSeasonId({required this.year, required this.season});

  final int year;
  final StardewSeason season;

  /// 线性排序序号（年份越晚、季节越靠后数值越大）。
  int get sortIndex => year * StardewSeason.values.length + season.index;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is StardewSeasonId && other.year == year && other.season == season;

  @override
  int get hashCode => Object.hash(year, season);

  @override
  String toString() => 'StardewSeasonId($year, ${season.name})';
}

final RegExp _seasonPattern = RegExp(
  r'(?<![A-Za-z])(Spring|Summer|Fall|Autumn|Winter)(?![A-Za-z])|(春季|夏季|秋季|冬季|春天|夏天|秋天|冬天|春|夏|秋|冬)',
  caseSensitive: false,
);

final List<RegExp> _yearPatterns = <RegExp>[
  RegExp(r'(?<![A-Za-z])Year\s*(\d+)(?!\d)', caseSensitive: false),
  RegExp(r'(?<![A-Za-z])Y\s*(\d+)(?!\d)', caseSensitive: false),
  RegExp(r'第\s*(\d+)\s*年'),
  RegExp(r'(\d+)\s*年'),
];

final RegExp _dayLabelPattern = RegExp(r'第?\s*(\d{1,2})\s*[日天号]');
final RegExp _numberPattern = RegExp(r'\d{1,2}');

/// 解析 `game_events.game_day` 文本。
///
/// `game_day` 来自 `Game1.Date.ToString()`，会随游戏语言本地化，
/// 常见形式包括：
/// - 英文：`1 Spring, Year 1`、`01 spring Y1`、`Spring 1, Year 1`
/// - 中文：`第1年春季第1天`、`第1年 春季 1日`、`春季 1日 第1年`
///
/// 解析时依次提取季节、年份与日期数字，不依赖固定语序与标点；
/// 无法识别、日期越界或年份非法时返回 null。
StardewDate? parseStardewDate(String raw) {
  String remaining = raw.trim();
  if (remaining.isEmpty) {
    return null;
  }

  final RegExpMatch? seasonMatch = _seasonPattern.firstMatch(remaining);
  if (seasonMatch == null) {
    return null;
  }
  final String seasonToken = seasonMatch.group(1) ?? seasonMatch.group(2) ?? '';
  final StardewSeason? season = _parseSeasonToken(seasonToken);
  if (season == null) {
    return null;
  }
  remaining = remaining.replaceRange(seasonMatch.start, seasonMatch.end, ' ');

  int? year;
  for (final RegExp pattern in _yearPatterns) {
    final RegExpMatch? yearMatch = pattern.firstMatch(remaining);
    if (yearMatch != null) {
      year = int.parse(yearMatch.group(1)!);
      remaining = remaining.replaceRange(yearMatch.start, yearMatch.end, ' ');
      break;
    }
  }
  if (year == null || year < 1) {
    return null;
  }

  int? day;
  final RegExpMatch? dayLabelMatch = _dayLabelPattern.firstMatch(remaining);
  if (dayLabelMatch != null) {
    day = int.parse(dayLabelMatch.group(1)!);
  } else {
    final List<int> candidates = _numberPattern
        .allMatches(remaining)
        .map((RegExpMatch match) => int.parse(match.group(0)!))
        .where((int value) => value >= 1 && value <= stardewDaysPerSeason)
        .toList(growable: false);
    if (candidates.isNotEmpty) {
      day = candidates.first;
    }
  }
  if (day == null || day < 1 || day > stardewDaysPerSeason) {
    return null;
  }
  return StardewDate(year: year, season: season, day: day);
}

StardewSeason? _parseSeasonToken(String token) {
  return switch (token.toLowerCase()) {
    'spring' || '春季' || '春天' || '春' => StardewSeason.spring,
    'summer' || '夏季' || '夏天' || '夏' => StardewSeason.summer,
    'fall' || 'autumn' || '秋季' || '秋天' || '秋' => StardewSeason.fall,
    'winter' || '冬季' || '冬天' || '冬' => StardewSeason.winter,
    _ => null,
  };
}
