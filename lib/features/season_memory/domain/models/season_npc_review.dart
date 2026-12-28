/// 单个 NPC 的季节好感度净变化。
class SeasonNpcStanding {
  const SeasonNpcStanding({
    required this.npcName,
    required this.netChange,
    this.npcId,
  });

  /// NPC 内部名（用于匹配头像素材；可能为空）。
  final String? npcId;
  final String npcName;
  final int netChange;
}

/// NPC 关系回顾的结构化结果。
class SeasonNpcReview {
  const SeasonNpcReview({
    this.interactedNpcNames = const <String>{},
    this.topGrowth = const <SeasonNpcStanding>[],
    this.declines = const <SeasonNpcStanding>[],
  });

  /// 当季通过对话 / 送礼互动过的 NPC 显示名称集合。
  final Set<String> interactedNpcNames;

  /// 好感度净增长最多的 NPC（按净增长从高到低）。
  final List<SeasonNpcStanding> topGrowth;

  /// 关系净下降的 NPC（按净下降从多到少，净变化为负数）。
  final List<SeasonNpcStanding> declines;

  int get interactedNpcCount => interactedNpcNames.length;
}
