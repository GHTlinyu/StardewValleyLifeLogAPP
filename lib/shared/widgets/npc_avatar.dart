import 'package:flutter/material.dart';

/// NPC 头像素材目录。
const String _npcAssetDirectory = 'assets/images/npc';

/// 现有 NPC 素材对应的标准文件名（不含扩展名）。
const List<String> _npcAssetNames = <String>[
  'Abigail',
  'Alex',
  'Bouncer',
  'Caroline',
  'Clint',
  'Demetrius',
  'Dwarf',
  'Elliott',
  'Emily',
  'Evelyn',
  'George',
  'Gil',
  'Grandpa',
  'Gunther',
  'Gus',
  'Haley',
  'Harvey',
  'Jas',
  'Jodi',
  'Kent',
  'Krobus',
  'Leah',
  'Lewis',
  'Linus',
  'Marlon',
  'Marnie',
  'Maru',
  'MrQi',
  'Pam',
  'Penny',
  'Pierre',
  'Robin',
  'Sam',
  'Sandy',
  'Sebastian',
  'Shane',
  'Vincent',
  'Willy',
  'Wizard',
];

/// 归一化后的显示名别名 -> 素材文件名。
const Map<String, String> _npcNameAliases = <String, String>{
  // 简体中文显示名
  '阿比盖尔': 'Abigail',
  '亚历克斯': 'Alex',
  '保镖': 'Bouncer',
  '卡洛琳': 'Caroline',
  '克林特': 'Clint',
  '德米特里厄斯': 'Demetrius',
  '矮人': 'Dwarf',
  '艾利欧特': 'Elliott',
  '艾略特': 'Elliott',
  '艾米丽': 'Emily',
  '艾芙琳': 'Evelyn',
  '乔治': 'George',
  '吉尔': 'Gil',
  '爷爷': 'Grandpa',
  '祖父': 'Grandpa',
  '冈瑟': 'Gunther',
  '格斯': 'Gus',
  '海莉': 'Haley',
  '哈维': 'Harvey',
  '贾斯': 'Jas',
  '乔迪': 'Jodi',
  '肯特': 'Kent',
  '科罗布斯': 'Krobus',
  '莉亚': 'Leah',
  '刘易斯': 'Lewis',
  '莱纳斯': 'Linus',
  '马龙': 'Marlon',
  '玛妮': 'Marnie',
  '玛鲁': 'Maru',
  '齐先生': 'MrQi',
  '潘姆': 'Pam',
  '潘妮': 'Penny',
  '皮埃尔': 'Pierre',
  '罗宾': 'Robin',
  '山姆': 'Sam',
  '桑迪': 'Sandy',
  '塞巴斯蒂安': 'Sebastian',
  '谢恩': 'Shane',
  '文森特': 'Vincent',
  '威利': 'Willy',
  '法师': 'Wizard',
  // 繁体中文常见译名
  '阿比蓋爾': 'Abigail',
  '亞歷克斯': 'Alex',
  '保鏢': 'Bouncer',
  '艾利歐特': 'Elliott',
  '艾米麗': 'Emily',
  '喬治': 'George',
  '吉爾': 'Gil',
  '爺爺': 'Grandpa',
  '岡瑟': 'Gunther',
  '哈維': 'Harvey',
  '賈斯': 'Jas',
  '喬迪': 'Jodi',
  '科羅布斯': 'Krobus',
  '莉亞': 'Leah',
  '劉易斯': 'Lewis',
  '萊納斯': 'Linus',
  '馬龍': 'Marlon',
  '瑪妮': 'Marnie',
  '瑪魯': 'Maru',
  '齊先生': 'MrQi',
  '皮埃爾': 'Pierre',
  '羅賓': 'Robin',
  '謝恩': 'Shane',
  '法師': 'Wizard',
};

final Map<String, String> _canonicalNpcAssets = <String, String>{
  for (final String name in _npcAssetNames) _normalizeNpcKey(name): name,
};

final RegExp _npcKeyNoise = RegExp(r"[\s._\-'·]");

String _normalizeNpcKey(String? value) {
  if (value == null) {
    return '';
  }
  return value.trim().toLowerCase().replaceAll(_npcKeyNoise, '');
}

/// 将 NPC 内部名 / 显示名解析为素材文件名；无匹配素材时返回 null。
String? resolveNpcAssetName({String? npcId, required String npcName}) {
  final String idKey = _normalizeNpcKey(npcId);
  if (idKey.isNotEmpty) {
    final String? byId = _canonicalNpcAssets[idKey] ?? _npcNameAliases[idKey];
    if (byId != null) {
      return byId;
    }
  }
  final String nameKey = _normalizeNpcKey(npcName);
  if (nameKey.isEmpty) {
    return null;
  }
  return _canonicalNpcAssets[nameKey] ?? _npcNameAliases[nameKey];
}

/// NPC 头像组件：按 NPC 内部名或显示名匹配本地肖像素材，未匹配时使用默认图标。
class NpcAvatar extends StatelessWidget {
  const NpcAvatar({
    super.key,
    required this.npcName,
    this.npcId,
    this.size = 32,
  });

  final String npcName;
  final String? npcId;
  final double size;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;
    final String? assetName = resolveNpcAssetName(
      npcId: npcId,
      npcName: npcName,
    );

    final Widget fallback = ColoredBox(
      color: colorScheme.surfaceContainerHighest,
      child: Icon(
        Icons.person_outline,
        size: size * 0.55,
        color: colorScheme.onSurfaceVariant,
      ),
    );

    return SizedBox(
      width: size,
      height: size,
      child: ClipOval(
        child: assetName == null
            ? fallback
            : Image.asset(
                '$_npcAssetDirectory/$assetName.png',
                width: size,
                height: size,
                fit: BoxFit.cover,
                filterQuality: FilterQuality.medium,
                excludeFromSemantics: true,
                errorBuilder: (
                  BuildContext context,
                  Object error,
                  StackTrace? stack,
                ) => fallback,
              ),
      ),
    );
  }
}
