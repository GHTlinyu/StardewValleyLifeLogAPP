// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appTitle => '星露谷生活日志';

  @override
  String get navDiary => '日记';

  @override
  String get navVillagers => '老乡';

  @override
  String get homeTitle => '首页';

  @override
  String get homeWelcome => '星露谷生活日志';

  @override
  String get userTitle => '用户';

  @override
  String get languageTitle => '语言';

  @override
  String get languageChinese => '简体中文';

  @override
  String get languageEnglish => 'English';

  @override
  String get themeModeTitle => '主题';

  @override
  String get themeModeSystem => '跟随系统';

  @override
  String get themeModeLight => '浅色';

  @override
  String get themeModeDark => '深色';

  @override
  String get homeImportAction => '导入日志';

  @override
  String get homeImportButton => '导入 life_log.db';

  @override
  String get homeEmptyNoFileTitle => '尚未导入日志数据库';

  @override
  String get homeEmptyNoFileDescription =>
      '请导入由 StardewValleyLifeLog MOD 生成的 life_log.db 文件以查看游戏日志。';

  @override
  String get homeEmptyNoLogsTitle => '暂无日志记录';

  @override
  String get homeEmptyNoLogsDescription => '已导入的数据库中没有游戏事件。';

  @override
  String get homeLoadErrorTitle => '加载日志数据库失败';

  @override
  String get lifeLogErrorFileNotFound => '所选文件不存在。';

  @override
  String get lifeLogErrorInvalidFile => '所选文件不是有效的 SQLite 数据库。';

  @override
  String get lifeLogErrorIncompatibleSchema => '数据库缺少 life_log 所需的表或字段。';

  @override
  String get lifeLogErrorImportFailed => '导入数据库文件失败。';

  @override
  String get lifeLogErrorReadFailed => '读取数据库内容失败。';

  @override
  String get labelCategory => '分类';

  @override
  String get labelSaveId => '存档';

  @override
  String get labelWeather => '天气';

  @override
  String get labelDailyLuck => '今日运势';

  @override
  String get labelFarmType => '农场类型';

  @override
  String get labelLocation => '地点';

  @override
  String get labelCoordinates => '坐标';

  @override
  String get labelNoDetail => '无详情数据';

  @override
  String get labelNpc => 'NPC';

  @override
  String get labelDialogue => '对话';

  @override
  String get labelHoeLevel => '锄头等级';

  @override
  String get labelStaminaCost => '体力消耗';

  @override
  String get labelCharged => '蓄力';

  @override
  String get labelItem => '物品';

  @override
  String get labelQuantity => '数量';

  @override
  String get labelQuality => '品质';

  @override
  String get labelUnitPrice => '单价';

  @override
  String get labelTotalPrice => '总价';

  @override
  String get labelShop => '商店';

  @override
  String get labelChannel => '渠道';

  @override
  String get labelTrashCan => '垃圾桶';

  @override
  String get labelFoundItem => '找到物品';

  @override
  String get labelMegaSuccess => '超级成功';

  @override
  String get labelDoubleMegaSuccess => '双重超级成功';

  @override
  String get labelWitness => '目击者';

  @override
  String get labelFriendshipChange => '好感度变化';

  @override
  String get labelSeed => '种子';

  @override
  String get labelCrop => '作物';

  @override
  String get labelCanLevel => '水壶等级';

  @override
  String get labelFertilizer => '肥料';

  @override
  String get labelGardenPot => '花盆种植';

  @override
  String get labelHarvestType => '收获类型';

  @override
  String get labelFishSize => '鱼尺寸（厘米）';

  @override
  String get labelPerfect => '完美钓鱼';

  @override
  String get labelTreasure => '宝箱';

  @override
  String get labelDurationSeconds => '耗时（秒）';

  @override
  String get labelTreeType => '树木类型';

  @override
  String get labelDrops => '掉落物';

  @override
  String get labelStoneType => '矿石类型';

  @override
  String get labelPickaxeLevel => '镐子等级';

  @override
  String get labelDonationItem => '捐赠物品';

  @override
  String get labelRewards => '奖励';

  @override
  String get labelQuestName => '任务名称';

  @override
  String get labelQuestDescription => '任务描述';

  @override
  String get labelQuestObjective => '当前目标';

  @override
  String get labelStatus => '状态';

  @override
  String get labelMonster => '怪物';

  @override
  String get labelFloorLevel => '层数';

  @override
  String get labelWeapon => '武器';

  @override
  String get labelWeaponLevel => '武器等级';

  @override
  String get labelStamina => '体力';

  @override
  String get labelHealth => '生命值';

  @override
  String get labelLostItems => '损失物品';

  @override
  String get labelBundle => '贡献包';

  @override
  String get labelArea => '区域';

  @override
  String get labelProject => '项目';

  @override
  String get labelMachine => '机器';

  @override
  String get labelAnimal => '动物';

  @override
  String get labelAnimalType => '动物类型';

  @override
  String get labelFriendshipBefore => '原好感度';

  @override
  String get labelFriendshipAfter => '现好感度';

  @override
  String get labelSkill => '技能';

  @override
  String get labelLevel => '等级';

  @override
  String get labelProfession => '职业';

  @override
  String get labelBomb => '炸弹';

  @override
  String get labelRadius => '爆炸半径';

  @override
  String get labelDestroyedObjects => '被摧毁物';

  @override
  String get labelReaction => '反应';

  @override
  String get labelResponse => '回应';

  @override
  String get labelChangeReason => '变化来源';

  @override
  String get eventTypeNpcDialogue => 'NPC 对话';

  @override
  String get eventTypeHoeDigging => '锄头挖掘';

  @override
  String get eventTypeItemPurchased => '物品购买';

  @override
  String get eventTypeItemSold => '物品出售';

  @override
  String get eventTypeTrashCanSearch => '翻垃圾桶';

  @override
  String get eventTypeCropPlanting => '农作物种植';

  @override
  String get eventTypeCropWatering => '农作物浇水';

  @override
  String get eventTypeCropFertilizing => '农作物施肥';

  @override
  String get eventTypeTreePlanting => '树苗种植';

  @override
  String get eventTypeGrassPlanting => '草籽种植';

  @override
  String get eventTypeCropHarvest => '农作物收获';

  @override
  String get eventTypeFishCaught => '钓鱼';

  @override
  String get eventTypeForageCollected => '采集';

  @override
  String get eventTypeTreeChopped => '伐木';

  @override
  String get eventTypeOreMined => '挖矿';

  @override
  String get eventTypeMuseumDonation => '博物馆捐赠';

  @override
  String get eventTypeQuest => '任务事件';

  @override
  String get eventTypeItemCrafted => '手工制作';

  @override
  String get eventTypeItemCooked => '烹饪';

  @override
  String get eventTypeMonsterDefeated => '怪物击败';

  @override
  String get eventTypePlayerFainted => '玩家晕倒/击倒';

  @override
  String get eventTypeMilestone => '里程碑事件';

  @override
  String get eventTypeArtisanGoodsHarvest => '手工制品收获';

  @override
  String get eventTypeAnimalPetted => '家畜/宠物摸摸';

  @override
  String get eventTypeAnimalProduceCollected => '家畜产物收集';

  @override
  String get eventTypeSkillLevelUp => '技能升级';

  @override
  String get eventTypeBombExploded => '炸弹爆炸';

  @override
  String get eventTypeNpcGift => 'NPC 送礼';

  @override
  String get eventTypeNpcFriendshipChanged => 'NPC 好感度变化';

  @override
  String get categorySocial => '社交';

  @override
  String get categoryTillage => '耕地';

  @override
  String get categoryArtifactSpot => '远古斑点';

  @override
  String get categoryWildDigging => '野生挖掘';

  @override
  String get categoryEmptyDig => '空挖';

  @override
  String get categoryEconomy => '经济';

  @override
  String get categoryExploration => '探索';

  @override
  String get categoryFarming => '耕种';

  @override
  String get categoryForaging => '采集';

  @override
  String get categorySuccess => '成功';

  @override
  String get categoryEscaped => '逃脱';

  @override
  String get categoryFailed => '失败';

  @override
  String get categoryTree => '树';

  @override
  String get categoryStump => '树桩';

  @override
  String get categorySapling => '树苗';

  @override
  String get categoryFruitTree => '果树';

  @override
  String get categoryLog => '原木';

  @override
  String get categoryMoss => '苔藓';

  @override
  String get categoryTwig => '树枝';

  @override
  String get categoryStone => '石头';

  @override
  String get categoryOre => '矿石';

  @override
  String get categoryCoal => '煤炭';

  @override
  String get categoryGem => '宝石';

  @override
  String get categoryGeode => '晶球';

  @override
  String get categoryMystic => '神秘石';

  @override
  String get categoryBoulder => '巨石';

  @override
  String get categoryDonation => '捐赠';

  @override
  String get categoryMain => '主线';

  @override
  String get categoryDaily => '每日';

  @override
  String get categorySpecialOrder => '特别订单';

  @override
  String get categoryBackpack => '背包制作';

  @override
  String get categoryWorkbench => '工作台';

  @override
  String get categoryKitchen => '厨房';

  @override
  String get categoryCookoutKit => '野炊工具';

  @override
  String get categoryCave => '洞穴';

  @override
  String get categoryDungeon => '地牢';

  @override
  String get categoryOther => '其他';

  @override
  String get categoryExhausted => '体力耗尽';

  @override
  String get categoryLateNight => '深夜';

  @override
  String get categoryKnockedOut => '击倒';

  @override
  String get categoryCommunityCenter => '社区中心';

  @override
  String get categoryJoja => 'Joja';

  @override
  String get categoryArtisanGoods => '手工制品';

  @override
  String get categoryFarmAnimal => '农场动物';

  @override
  String get categoryCherryBomb => '樱桃炸弹';

  @override
  String get categoryBomb => '炸弹';

  @override
  String get categoryMegaBomb => '大炸弹';

  @override
  String get categoryFishing => '钓鱼';

  @override
  String get categoryMining => '采矿';

  @override
  String get categoryCombat => '战斗';

  @override
  String get qualityCommon => '普通';

  @override
  String get qualitySilver => '银星';

  @override
  String get qualityGold => '金星';

  @override
  String get qualityIridium => '铱星';

  @override
  String get commonYes => '是';

  @override
  String get commonNo => '否';

  @override
  String get harvestTypeCrop => '农作物';

  @override
  String get harvestTypeFruit => '果树';

  @override
  String get harvestTypeMushroom => '蘑菇';

  @override
  String get harvestTypeHay => '干草';

  @override
  String get harvestTypeFiber => '纤维';

  @override
  String get channelShop => '商店出售';

  @override
  String get channelShippingBin => '出货箱出售';

  @override
  String get questStatusCompleted => '完成';

  @override
  String get questStatusFailed => '失败';

  @override
  String get reactionLove => '喜爱';

  @override
  String get reactionLike => '喜欢';

  @override
  String get reactionNeutral => '一般';

  @override
  String get reactionDislike => '不喜欢';

  @override
  String get reactionHate => '讨厌';

  @override
  String get reactionSpecial => '特殊';

  @override
  String get rewardTypeMoney => '金币';

  @override
  String get rewardTypeItem => '物品';

  @override
  String get rewardTypeFriendship => '好感度';

  @override
  String get rewardTypeGems => '宝石';

  @override
  String get rewardTypeMail => '邮件';

  @override
  String get rewardTypeResetEvent => '重置事件';

  @override
  String get rewardTypeUnlock => '解锁';

  @override
  String get targetTypeObject => '放置物';

  @override
  String get targetTypeCrop => '作物';

  @override
  String get targetTypeTree => '树';

  @override
  String get targetTypeFruitTree => '果树';

  @override
  String get targetTypeGrass => '草';

  @override
  String get targetTypeMonster => '怪物';

  @override
  String get weatherSunny => '晴天';

  @override
  String get weatherRainy => '雨天';

  @override
  String get weatherStormy => '雷雨';

  @override
  String get weatherSnowy => '雪天';

  @override
  String get weatherWindy => '大风';

  @override
  String get weatherGreenRain => '绿雨';

  @override
  String get changeReasonTalk => '每日对话';

  @override
  String get changeReasonGift => '送礼';

  @override
  String get changeReasonBouquet => '接受花束';

  @override
  String get changeReasonEngagement => '接受求婚';

  @override
  String get changeReasonProposalRejected => '求婚被拒';

  @override
  String get changeReasonKiss => '亲吻配偶';

  @override
  String get changeReasonQuest => '任务奖励';

  @override
  String get changeReasonSpecialOrder => '特别订单奖励';

  @override
  String get changeReasonEvent => '事件脚本与对话选项';

  @override
  String get changeReasonFestival => '节日活动';

  @override
  String get changeReasonTrashCan => '翻垃圾桶被看到';

  @override
  String get changeReasonSlingshot => '弹弓击中 NPC';

  @override
  String get changeReasonSpouseJealousy => '配偶嫉妒';

  @override
  String get changeReasonSpouseMonster => '配偶击杀农舍怪物';

  @override
  String get changeReasonMail => '社区中心公告板感谢信';

  @override
  String get changeReasonTriggerAction => '触发器行动';

  @override
  String get changeReasonDailyDecay => '每日未对话衰减';

  @override
  String get changeReasonWeeklyGiftBonus => '每周送礼奖励';

  @override
  String get changeReasonBreakup => '枯萎花束分手';

  @override
  String get changeReasonDivorce => '离婚';

  @override
  String get changeReasonHouseUpgrade => '潘姆房屋升级奖励';

  @override
  String get changeReasonOther => '其他';
}
