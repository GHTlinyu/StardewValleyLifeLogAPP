// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appTitle => '星露谷日志';

  @override
  String get navDiary => '日记';

  @override
  String get navVillagers => '老乡';

  @override
  String get homeTitle => '首页';

  @override
  String get homeWelcome => '星露谷日志';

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

  @override
  String get dailyMemoryTitle => '每日记忆';

  @override
  String get dailyMemoryOverviewTitle => '每日概览';

  @override
  String get dailyMemoryOverviewActivity => '活动概述';

  @override
  String get dailyMemoryOverviewDetails => '活动细节';

  @override
  String get dailyMemoryOverviewHighlights => '重要时刻';

  @override
  String get dailyMemoryTimelineTitle => '生活时间轴';

  @override
  String get dailyMemoryTimelineEmpty => '今天还没有生活记录。';

  @override
  String get dailyMemoryHarvestTitle => '当日收获';

  @override
  String get dailyMemoryDirectItems => '直接获得物品';

  @override
  String dailyMemoryItemTotal(int count) {
    return '共 $count 件';
  }

  @override
  String get dailyMemoryNoItems => '今天没有直接获得物品。';

  @override
  String get dailyMemorySaleGold => '出售获得金币';

  @override
  String dailyMemorySoldItems(int count) {
    return '出售 $count 件物品';
  }

  @override
  String get dailyMemoryNoSale => '暂无出售收入';

  @override
  String get dailyMemoryOtherGold => '其他金币收入';

  @override
  String get dailyMemoryOtherGoldNote => '任务奖励等';

  @override
  String get dailyMemorySpentGold => '今日支出（不计入收获）';

  @override
  String dailyMemorySpentItems(int count) {
    return '购买 $count 件物品';
  }

  @override
  String dailyMemoryGoldAmount(String amount) {
    return '$amount 金';
  }

  @override
  String get dailyMemoryRetry => '重试';

  @override
  String get dailyMemoryLoadErrorTitle => '加载每日记忆失败';

  @override
  String get dailyMemoryErrorDatabaseUnavailable =>
      '找不到已导入的 life_log.db，请先在首页重新导入日志。';

  @override
  String get dailyMemoryErrorReadFailed => '读取每日记忆数据失败。';

  @override
  String get dailyMemoryEmptySaveTitle => '暂无日志记录';

  @override
  String get dailyMemoryEmptySaveDescription => '这个存档目前还没有可回顾的生活记录。';

  @override
  String get dailyMemoryPreviousDay => '前一天';

  @override
  String get dailyMemoryNextDay => '后一天';

  @override
  String get dailyMemorySelectDay => '选择日期';

  @override
  String get dailyMemoryQuietDayOverview => '今天没有记录到明确的活动，过得比较平静。';

  @override
  String get dailyMemoryRoughDayOverview => '今天过得有些波折，好好休息一下吧。';

  @override
  String get dailyMemoryNoDetails => '今天没有更多活动细节。';

  @override
  String get dailyMemoryNoHighlights => '今天没有特别值得纪念的时刻。';

  @override
  String get dailyMemoryClauseSeparator => '、';

  @override
  String get dailyMemoryClauseTerminator => '。';

  @override
  String dailyMemoryGameDay(int year, String season, int day) {
    return '第 $year 年 · $season $day 日';
  }

  @override
  String get seasonSpring => '春季';

  @override
  String get seasonSummer => '夏季';

  @override
  String get seasonFall => '秋季';

  @override
  String get seasonWinter => '冬季';

  @override
  String get activityOverviewFarming => '今天忙于农场经营';

  @override
  String get activityOverviewMining => '今天在矿洞探险';

  @override
  String get activityOverviewSocial => '今天忙着和村民打交道';

  @override
  String get activityOverviewCommerce => '今天忙着买卖交易';

  @override
  String get activityOverviewExploration => '今天四处探索收集';

  @override
  String get activityOverviewGrowth => '今天专注于成长进步';

  @override
  String get activityOverviewCrafting => '今天沉浸在手作与烹饪';

  @override
  String get activitySecondaryFarming => '农场经营';

  @override
  String get activitySecondaryMining => '矿洞探险';

  @override
  String get activitySecondarySocial => '社交生活';

  @override
  String get activitySecondaryCommerce => '商业活动';

  @override
  String get activitySecondaryExploration => '探索收集';

  @override
  String get activitySecondaryGrowth => '成长进步';

  @override
  String get activitySecondaryCrafting => '生活制作';

  @override
  String dailyMemoryOverviewSingle(String phrase) {
    return '$phrase。';
  }

  @override
  String dailyMemoryOverviewDual(String primary, String secondary) {
    return '$primary，也没少在$secondary上花时间。';
  }

  @override
  String dailyMemoryFarmingPlantingClause(int count) {
    return '播种栽种 $count 次';
  }

  @override
  String dailyMemoryFarmingTillageClause(int count) {
    return '耕地 $count 次';
  }

  @override
  String dailyMemoryFarmingWateringClause(int count) {
    return '为 $count 块农田浇水';
  }

  @override
  String dailyMemoryFarmingFertilizingClause(int count) {
    return '施肥 $count 次';
  }

  @override
  String dailyMemoryFarmingHarvestClause(int count) {
    return '收获作物 $count 次';
  }

  @override
  String dailyMemoryFarmingAnimalClause(int count) {
    return '照顾动物 $count 次';
  }

  @override
  String dailyMemoryFarmingTreeClause(int count) {
    return '砍伐树木 $count 次';
  }

  @override
  String dailyMemoryFarmingArtisanClause(int count) {
    return '收取手工制品 $count 次';
  }

  @override
  String dailyMemoryDetailSocial(int count) {
    return '与 $count 位村民进行了互动。';
  }

  @override
  String dailyMemoryDetailSocialWithGifts(int count, int gifts) {
    return '与 $count 位村民进行了互动，送出了 $gifts 份礼物。';
  }

  @override
  String dailyMemoryDetailSocialFallback(int count) {
    return '进行了 $count 次村民交流。';
  }

  @override
  String dailyMemoryCommercePurchaseClause(int count, String gold) {
    return '购买 $count 次共支出 $gold 金币';
  }

  @override
  String dailyMemoryCommerceSaleClause(int count, String gold) {
    return '出售 $count 次共获得 $gold 金币';
  }

  @override
  String dailyMemoryMiningOreClause(int count) {
    return '挖矿 $count 次';
  }

  @override
  String dailyMemoryMiningMonsterClause(int count) {
    return '击败怪物 $count 只';
  }

  @override
  String dailyMemoryMiningBombClause(int count) {
    return '使用炸弹 $count 次';
  }

  @override
  String dailyMemoryExplorationForageClause(int count) {
    return '采集 $count 次';
  }

  @override
  String dailyMemoryExplorationFishingClause(int count) {
    return '钓到 $count 条鱼';
  }

  @override
  String dailyMemoryExplorationFishingAttemptClause(int count) {
    return '尝试钓鱼 $count 次';
  }

  @override
  String dailyMemoryExplorationDigClause(int count) {
    return '挖掘 $count 次';
  }

  @override
  String dailyMemoryExplorationTrashClause(int count) {
    return '翻找垃圾桶 $count 次';
  }

  @override
  String dailyMemoryGrowthSkillClause(int count) {
    return '技能升级 $count 次';
  }

  @override
  String dailyMemoryGrowthQuestClause(int count) {
    return '完成任务 $count 个';
  }

  @override
  String dailyMemoryGrowthQuestFailedClause(int count) {
    return '任务失败 $count 个';
  }

  @override
  String dailyMemoryGrowthMuseumClause(int count) {
    return '向博物馆捐赠 $count 件物品';
  }

  @override
  String dailyMemoryGrowthMilestoneClause(int count) {
    return '达成里程碑 $count 个';
  }

  @override
  String dailyMemoryCraftingCraftClause(int count) {
    return '制作物品 $count 次';
  }

  @override
  String dailyMemoryCookingClause(int count) {
    return '烹饪料理 $count 次';
  }

  @override
  String get timelineGroupFarmCare => '照料农田';

  @override
  String get timelineGroupPlanting => '播种栽种';

  @override
  String get timelineGroupHarvesting => '收获作物';

  @override
  String get timelineGroupWoodcutting => '砍伐树木';

  @override
  String get timelineGroupAnimalCare => '照顾动物';

  @override
  String get timelineGroupArtisanGoods => '收取手工制品';

  @override
  String get timelineGroupMining => '矿洞探险';

  @override
  String get timelineGroupVillagerTalk => '村民交流';

  @override
  String get timelineGroupShopping => '商店采购';

  @override
  String get timelineGroupSelling => '出售物品';

  @override
  String get timelineGroupExploration => '探索收集';

  @override
  String get timelineGroupCrafting => '手工制作';

  @override
  String get timelineGroupCooking => '烹饪料理';

  @override
  String get timelineGroupDonation => '博物馆捐赠';

  @override
  String get timelineGroupQuest => '任务进展';

  @override
  String get timelineGroupMilestone => '社区里程碑';

  @override
  String get timelineGroupSkillLevelUp => '技能升级';

  @override
  String get timelineGroupFainted => '意外晕倒';

  @override
  String get timelineGroupOther => '生活记录';

  @override
  String dailyMemoryTimelineSocial(int count) {
    return '与 $count 位村民进行了交流。';
  }

  @override
  String dailyMemoryTimelineSocialWithGifts(int count, int gifts) {
    return '与 $count 位村民交流，送出了 $gifts 份礼物。';
  }

  @override
  String dailyMemoryTimelineSocialFallback(int count) {
    return '进行了 $count 次村民交流。';
  }

  @override
  String dailyMemoryTimelineShopping(int count, String gold) {
    return '购买物品 $count 次，支出 $gold 金币。';
  }

  @override
  String dailyMemoryTimelineSelling(int count, String gold) {
    return '出售物品 $count 次，获得 $gold 金币。';
  }

  @override
  String dailyMemoryTimelineHarvestingWithQuantity(int count, int quantity) {
    return '收获作物 $count 次，共 $quantity 件。';
  }

  @override
  String dailyMemoryTimelineWoodcutting(int count, int quantity) {
    return '砍伐树木 $count 次，获得 $quantity 件掉落物。';
  }

  @override
  String dailyMemoryTimelineAnimalPettedClause(int count) {
    return '抚摸动物 $count 次';
  }

  @override
  String dailyMemoryTimelineAnimalProduceClause(int count) {
    return '收集畜产品 $count 次';
  }

  @override
  String dailyMemoryTimelineArtisanGoods(int count, int quantity) {
    return '收取手工制品 $count 次，共 $quantity 件。';
  }

  @override
  String dailyMemoryTimelineCrafting(int count, int quantity) {
    return '制作物品 $count 次，共 $quantity 件。';
  }

  @override
  String dailyMemoryTimelineCooking(int count, int quantity) {
    return '烹饪料理 $count 次，共 $quantity 份。';
  }

  @override
  String dailyMemoryTimelineDonationWithItems(String items) {
    return '捐赠了 $items。';
  }

  @override
  String dailyMemoryTimelineDonation(int count) {
    return '向博物馆捐赠了 $count 件物品。';
  }

  @override
  String dailyMemoryTimelineQuestFallback(int count) {
    return '记录了 $count 个任务事件。';
  }

  @override
  String dailyMemoryTimelineMilestoneWithNames(String names) {
    return '达成里程碑：$names。';
  }

  @override
  String dailyMemoryTimelineMilestone(int count) {
    return '达成了 $count 个重要里程碑。';
  }

  @override
  String dailyMemoryTimelineSkillUp(String skill, int level) {
    return '「$skill」达到 $level 级';
  }

  @override
  String dailyMemoryTimelineSkillUpFallback(int count) {
    return '有 $count 项技能升级。';
  }

  @override
  String dailyMemoryTimelineOther(int count) {
    return '记录了 $count 件生活事件。';
  }

  @override
  String dailyMemoryHighlightMilestoneBundle(String name) {
    return '完成了贡献包「$name」';
  }

  @override
  String dailyMemoryHighlightMilestoneArea(String name) {
    return '修复了社区中心区域「$name」';
  }

  @override
  String dailyMemoryHighlightMilestoneProject(String name) {
    return '达成了 Joja 里程碑「$name」';
  }

  @override
  String get dailyMemoryHighlightMilestone => '达成了一个重要里程碑';

  @override
  String dailyMemoryHighlightSkill(String skill, int level) {
    return '技能升级：$skill 达到 $level 级';
  }

  @override
  String dailyMemoryHighlightSkillWithProfession(
    String skill,
    int level,
    String profession,
  ) {
    return '技能升级：$skill 达到 $level 级，解锁职业「$profession」';
  }

  @override
  String get dailyMemoryHighlightSkillFallback => '有一项技能升级了';

  @override
  String dailyMemoryHighlightQuest(String name) {
    return '完成任务「$name」';
  }

  @override
  String dailyMemoryHighlightSpecialOrder(String name) {
    return '完成特别订单「$name」';
  }

  @override
  String get dailyMemoryHighlightQuestFallback => '完成了一个任务';

  @override
  String dailyMemoryHighlightMuseum(String item) {
    return '向博物馆捐赠了 $item';
  }

  @override
  String get dailyMemoryHighlightMuseumFallback => '向博物馆捐赠了藏品';

  @override
  String dailyMemoryHighlightPerfectFish(String item) {
    return '完美钓起 $item';
  }

  @override
  String get dailyMemoryHighlightPerfectFishFallback => '完成了一次完美钓鱼';

  @override
  String dailyMemoryHighlightFriendship(String npc, int hearts) {
    return '与 $npc 的好感度提升到了 $hearts 颗心';
  }

  @override
  String dailyMemoryHighlightFaintedMine(int floor, String monster) {
    return '在矿洞第 $floor 层被 $monster 击倒';
  }

  @override
  String dailyMemoryHighlightFaintedMonster(String monster) {
    return '被 $monster 击倒了一次';
  }

  @override
  String get dailyMemoryHighlightFaintedExhausted => '今天体力耗尽晕倒了';

  @override
  String get dailyMemoryHighlightFaintedLateNight => '今天熬夜太晚晕倒了';

  @override
  String get dailyMemoryHighlightFainted => '今天不小心晕倒了';

  @override
  String get seasonMemoryTitle => '季节回忆';

  @override
  String seasonYearLabel(int year, String season) {
    return '第 $year 年 · $season';
  }

  @override
  String seasonDayLabel(String season, int day) {
    return '$season $day 日';
  }

  @override
  String get seasonPrevious => '上一季';

  @override
  String get seasonNext => '下一季';

  @override
  String get seasonSelect => '选择季节';

  @override
  String get seasonMemoryLoadErrorTitle => '加载季节回忆失败';

  @override
  String get seasonMemoryErrorDatabaseUnavailable =>
      '找不到已导入的 life_log.db，请先在首页重新导入日志。';

  @override
  String get seasonMemoryErrorReadFailed => '读取季节回忆数据失败。';

  @override
  String get seasonMemoryRetry => '重试';

  @override
  String get seasonMemoryEmptyTitle => '暂无季节记录';

  @override
  String get seasonMemoryEmptyDescription => '这个存档目前还没有可回顾的季节记录。';

  @override
  String get seasonClauseSeparator => '、';

  @override
  String get seasonClauseTerminator => '。';

  @override
  String get seasonValueSeparator => ' · ';

  @override
  String get homeMemorySheetTitle => '选择回忆';

  @override
  String get homeDailyMemorySubtitle => '回顾每一天的生活点滴';

  @override
  String get homeSeasonMemorySubtitle => '看看这个季节的成长与变化';

  @override
  String get seasonOverviewTitle => '季节数据总览';

  @override
  String get seasonOverviewActivity => '季节概述';

  @override
  String get seasonOverviewChanges => '成长变化';

  @override
  String get seasonOverviewImpression => '季节印象';

  @override
  String seasonOverviewSingleFull(String primary) {
    return '过去 28 天里，你的生活重心一直在$primary上。';
  }

  @override
  String seasonOverviewDualFull(String primary, String secondary) {
    return '过去 28 天里，你的生活重心在$primary和$secondary之间。';
  }

  @override
  String seasonOverviewSinglePartial(int days, String primary) {
    return '这个季节已记录 $days 天，你的生活重心在$primary上。';
  }

  @override
  String seasonOverviewDualPartial(int days, String primary, String secondary) {
    return '这个季节已记录 $days 天，你的生活重心在$primary和$secondary之间。';
  }

  @override
  String get seasonOverviewQuiet => '这个季节没有记录到明确的活动，过得平静而安稳。';

  @override
  String get seasonNoChanges => '这个季节没有更多可统计的变化。';

  @override
  String seasonImpressionWithHighlights(int count) {
    return '这个季节留下了 $count 个值得珍藏的重要时刻。';
  }

  @override
  String get seasonImpressionWithoutHighlights => '这个季节没有特别的波澜，但每一步都算数。';

  @override
  String get seasonDomainFarming => '农场经营';

  @override
  String get seasonDomainMining => '矿洞探险';

  @override
  String get seasonDomainSocial => '社交生活';

  @override
  String get seasonDomainEconomy => '经济生活';

  @override
  String get seasonDomainExploration => '收集探索';

  @override
  String get seasonDomainGrowth => '成长进步';

  @override
  String get seasonDomainSectionTitle => '这个季节做了什么';

  @override
  String get seasonHighlightsSectionTitle => '季节重要时刻';

  @override
  String get seasonHighlightsEmpty => '这个季节还没有值得纪念的重要时刻。';

  @override
  String get seasonNpcSectionTitle => 'NPC 关系回顾';

  @override
  String get seasonDomainEmpty => '这个季节暂无记录';

  @override
  String get seasonMetricPlanting => '种植';

  @override
  String get seasonMetricHarvest => '收获';

  @override
  String get seasonMetricTrees => '树木';

  @override
  String get seasonMetricAnimals => '家畜';

  @override
  String get seasonMetricFieldCare => '农田照料';

  @override
  String get seasonMetricHandmade => '手工与烹饪';

  @override
  String get seasonMetricOreMined => '挖矿';

  @override
  String get seasonMetricMonstersDefeated => '击败怪物';

  @override
  String get seasonMetricMineDepth => '矿洞层数';

  @override
  String get seasonMetricBombs => '使用炸弹';

  @override
  String get seasonMetricDialogue => '对话';

  @override
  String get seasonMetricGifts => '送礼';

  @override
  String get seasonMetricFriendship => '好感度变化';

  @override
  String get seasonMetricPurchases => '购买';

  @override
  String get seasonMetricSales => '出售';

  @override
  String get seasonMetricGoldBalance => '金币收支';

  @override
  String get seasonMetricQuestRewards => '任务金币奖励';

  @override
  String get seasonMetricFishing => '钓鱼';

  @override
  String get seasonMetricForaging => '采集';

  @override
  String get seasonMetricMuseum => '博物馆捐赠';

  @override
  String get seasonMetricDiggingTrash => '挖掘与翻找';

  @override
  String get seasonMetricSkillUps => '技能升级';

  @override
  String get seasonMetricQuestsCompleted => '任务完成';

  @override
  String get seasonMetricQuestsFailed => '任务失败';

  @override
  String get seasonMetricMilestones => '里程碑';

  @override
  String seasonValueTimes(int count) {
    return '$count 次';
  }

  @override
  String seasonValueHarvest(int count, int quantity) {
    return '$count 次 · 共 $quantity 件';
  }

  @override
  String seasonValueTreePlantingClause(int count) {
    return '种植 $count 次';
  }

  @override
  String seasonValueTreeChoppedClause(int count) {
    return '砍伐 $count 次';
  }

  @override
  String seasonValueAnimalPettedClause(int count) {
    return '抚摸 $count 次';
  }

  @override
  String seasonValueAnimalProduceClause(int count) {
    return '收集产物 $count 次';
  }

  @override
  String seasonValueTillageClause(int count) {
    return '耕地 $count 次';
  }

  @override
  String seasonValueWateringClause(int count) {
    return '浇水 $count 次';
  }

  @override
  String seasonValueFertilizingClause(int count) {
    return '施肥 $count 次';
  }

  @override
  String seasonValueArtisanClause(int count) {
    return '收取手工制品 $count 次';
  }

  @override
  String seasonValueCraftClause(int count) {
    return '制作 $count 次';
  }

  @override
  String seasonValueCookClause(int count) {
    return '烹饪 $count 次';
  }

  @override
  String seasonValueMonsters(int count) {
    return '$count 只';
  }

  @override
  String seasonValueMineFloor(int floor) {
    return '第 $floor 层';
  }

  @override
  String seasonValueGifts(int count) {
    return '$count 份';
  }

  @override
  String seasonValueFriendshipGain(int points) {
    return '+$points';
  }

  @override
  String seasonValueFriendshipLoss(int points) {
    return '-$points';
  }

  @override
  String seasonValueFriendshipMixed(int gain, int loss) {
    return '+$gain / -$loss';
  }

  @override
  String seasonValuePurchase(int count, String gold) {
    return '$count 次 · 支出 $gold 金';
  }

  @override
  String seasonValueSale(int count, String gold) {
    return '$count 次 · 收入 $gold 金';
  }

  @override
  String seasonValueNetIncome(String gold) {
    return '净收入 +$gold 金';
  }

  @override
  String seasonValueNetExpense(String gold) {
    return '净支出 $gold 金';
  }

  @override
  String get seasonValueBalanced => '收支平衡';

  @override
  String seasonGoldAmount(String amount) {
    return '$amount 金';
  }

  @override
  String seasonValueFishingCaught(int count) {
    return '钓到 $count 条鱼';
  }

  @override
  String seasonValueFishingAttempts(int count) {
    return '尝试 $count 次';
  }

  @override
  String seasonValueMuseum(int count) {
    return '$count 件';
  }

  @override
  String seasonValueDigClause(int count) {
    return '挖掘 $count 次';
  }

  @override
  String seasonValueTrashClause(int count) {
    return '翻垃圾桶 $count 次';
  }

  @override
  String seasonValueQuests(int count) {
    return '$count 个';
  }

  @override
  String seasonValueMilestones(int count) {
    return '$count 个';
  }

  @override
  String seasonClauseHarvest(int count, int quantity) {
    return '收获 $count 次共 $quantity 件';
  }

  @override
  String seasonClauseAnimals(int count) {
    return '照顾家畜 $count 次';
  }

  @override
  String seasonClauseFarmingGeneral(int count) {
    return '在农场劳作 $count 次';
  }

  @override
  String seasonClauseOreMined(int count) {
    return '挖矿 $count 次';
  }

  @override
  String seasonClauseMonsters(int count) {
    return '击败怪物 $count 只';
  }

  @override
  String seasonClauseMineDepth(int floor) {
    return '最远到达矿洞第 $floor 层';
  }

  @override
  String seasonClauseBombs(int count) {
    return '使用炸弹 $count 次';
  }

  @override
  String seasonClauseMiningGeneral(int count) {
    return '在矿洞探险 $count 次';
  }

  @override
  String seasonClauseSocial(int npcCount) {
    return '与 $npcCount 位村民进行了互动';
  }

  @override
  String seasonClauseSocialWithGifts(int npcCount, int gifts) {
    return '与 $npcCount 位村民互动，送出 $gifts 份礼物';
  }

  @override
  String seasonClauseSocialFallback(int count) {
    return '进行了 $count 次村民交流';
  }

  @override
  String seasonClausePurchases(int count, String gold) {
    return '购买 $count 次共支出 $gold 金币';
  }

  @override
  String seasonClauseSales(int count, String gold) {
    return '出售 $count 次共获得 $gold 金币';
  }

  @override
  String seasonClauseNetIncome(String gold) {
    return '金币净收入 +$gold 金币';
  }

  @override
  String seasonClauseNetExpense(String gold) {
    return '金币净支出 $gold 金币';
  }

  @override
  String get seasonClauseNetBalanced => '金币收支平衡';

  @override
  String seasonClauseFishing(int count) {
    return '钓到 $count 条鱼';
  }

  @override
  String seasonClauseFishingAttempts(int count) {
    return '尝试钓鱼 $count 次';
  }

  @override
  String seasonClauseForaging(int count) {
    return '采集 $count 次';
  }

  @override
  String seasonClauseMuseum(int count) {
    return '向博物馆捐赠 $count 件藏品';
  }

  @override
  String seasonClauseExplorationGeneral(int count) {
    return '探索收集 $count 次';
  }

  @override
  String seasonClauseSkillUps(int count) {
    return '技能升级 $count 次';
  }

  @override
  String seasonClauseQuests(int count) {
    return '完成任务 $count 个';
  }

  @override
  String seasonClauseMilestones(int count) {
    return '达成里程碑 $count 个';
  }

  @override
  String seasonClauseGrowthGeneral(int count) {
    return '取得成长进步 $count 次';
  }

  @override
  String get seasonHighlightFirstHarvest => '第一次收获农作物';

  @override
  String seasonHighlightFirstHarvestItem(String item) {
    return '第一次收获农作物：$item';
  }

  @override
  String get seasonHighlightFirstMine => '第一次进入矿洞';

  @override
  String get seasonHighlightFirstFish => '第一次钓到鱼';

  @override
  String seasonHighlightFirstFishItem(String item) {
    return '第一次钓到鱼：$item';
  }

  @override
  String get seasonHighlightFirstMuseum => '第一次向博物馆捐赠';

  @override
  String seasonHighlightFirstMuseumItem(String item) {
    return '第一次向博物馆捐赠：$item';
  }

  @override
  String get seasonHighlightFirstQuest => '完成第一个任务';

  @override
  String seasonHighlightSkill(String skill, int level) {
    return '「$skill」技能升级到 $level 级';
  }

  @override
  String seasonHighlightSkillWithProfession(
    String skill,
    int level,
    String profession,
  ) {
    return '「$skill」升到 $level 级，解锁职业「$profession」';
  }

  @override
  String get seasonHighlightSkillFallback => '有一项技能升级了';

  @override
  String seasonHighlightMilestoneBundle(String name) {
    return '完成贡献包「$name」';
  }

  @override
  String seasonHighlightMilestoneArea(String name) {
    return '修复社区中心区域「$name」';
  }

  @override
  String seasonHighlightMilestoneProject(String name) {
    return '达成 Joja 里程碑「$name」';
  }

  @override
  String get seasonHighlightMilestone => '达成一个重要的里程碑';

  @override
  String seasonHighlightSpecialOrder(String name) {
    return '完成特别订单「$name」';
  }

  @override
  String get seasonHighlightSpecialOrderFallback => '完成了一个特别订单';

  @override
  String seasonNpcSummary(int npcCount, int giftCount) {
    return '这个季节与 $npcCount 位村民互动，送出了 $giftCount 份礼物。';
  }

  @override
  String seasonNpcSummaryFallback(int interactions, int gifts) {
    return '这个季节进行了 $interactions 次村民交流，送出了 $gifts 份礼物。';
  }

  @override
  String get seasonNpcSummaryEmpty => '这个季节还没有和村民互动。';

  @override
  String get seasonNpcGrowthTitle => '好感度增长最多';

  @override
  String get seasonNpcDeclineTitle => '关系出现下降';

  @override
  String get seasonNpcGrowthEmpty => '这个季节没有村民的好感度增长。';

  @override
  String get seasonNpcDeclineEmpty => '这个季节没有村民的关系出现下降。';

  @override
  String seasonNpcPositiveChange(int points) {
    return '+$points 好感度';
  }

  @override
  String seasonNpcNegativeChange(int points) {
    return '-$points 好感度';
  }

  @override
  String get eventTypeNpcHeartEvent => 'NPC 红心事件';

  @override
  String get timelineGroupHeartEvent => '红心事件';

  @override
  String heartEventNpcLabel(String name, int level) {
    return '$name（$level 心）';
  }

  @override
  String heartEventSingle(String name, int level) {
    return '与$name经历了 $level 心事件';
  }

  @override
  String heartEventMulti(String names) {
    return '红心事件：$names';
  }

  @override
  String heartEventFallback(int count) {
    return '记录了 $count 次红心事件';
  }

  @override
  String dailyMemoryDetailHeartEvent(int count) {
    return '经历了 $count 次红心事件。';
  }

  @override
  String get seasonMetricHeartEvents => '红心事件';

  @override
  String seasonClauseHeartEvents(int count) {
    return '经历了 $count 次红心事件';
  }

  @override
  String seasonHighlightFirstHeartEvent(String name, int level) {
    return '第一次触发红心事件：与$name经历了 $level 心事件';
  }

  @override
  String seasonHighlightFirstHeartEventMulti(String names) {
    return '第一次触发红心事件：$names';
  }

  @override
  String get eventTypePlayerOutfitChanged => '玩家穿搭';

  @override
  String get eventTypeTvWatched => '看电视';

  @override
  String get eventTypeHomeDecoration => '装修';

  @override
  String get eventTypePhoneCall => '通电话';

  @override
  String get eventTypeCalendarViewed => '看日历';

  @override
  String get activityOverviewLeisure => '今天享受了悠闲时光';

  @override
  String get activitySecondaryLeisure => '休闲生活';

  @override
  String dailyMemoryLeisureOutfitClause(int count) {
    return '更换穿搭 $count 次';
  }

  @override
  String dailyMemoryLeisureTvClause(int count) {
    return '观看电视 $count 次';
  }

  @override
  String dailyMemoryLeisureHomeDecorationClause(int count) {
    return '布置家居 $count 次';
  }

  @override
  String dailyMemoryLeisureCalendarClause(int count) {
    return '查看日历 $count 次';
  }

  @override
  String dailyMemoryDetailPhoneCall(int count) {
    return '通话 $count 次。';
  }

  @override
  String get timelineGroupOutfitChange => '更换穿搭';

  @override
  String get timelineGroupTvWatching => '观看电视';

  @override
  String get timelineGroupHomeDecoration => '布置家居';

  @override
  String get timelineGroupPhoneCall => '通电话';

  @override
  String get timelineGroupCalendarViewing => '查看日历';

  @override
  String dailyMemoryTimelineTvWithPrograms(int count, String programs) {
    return '观看电视 $count 次：$programs';
  }

  @override
  String dailyMemoryTimelineHomeDecorationWithItems(int count, String items) {
    return '布置家居 $count 次：$items';
  }

  @override
  String dailyMemoryPhoneCallOutgoingNpc(String npc, String action) {
    return '外拨给$npc：$action';
  }

  @override
  String dailyMemoryPhoneCallOutgoing(String action) {
    return '外拨：$action';
  }

  @override
  String dailyMemoryPhoneCallIncomingNpc(String npc, String action) {
    return '接到$npc的来电：$action';
  }

  @override
  String dailyMemoryPhoneCallIncoming(String action) {
    return '接到来电：$action';
  }

  @override
  String dailyMemoryPhoneCallSummary(int count, String details) {
    return '通话 $count 次：$details';
  }

  @override
  String get dailyMemoryPhoneCallDetailSeparator => '；';

  @override
  String get tvProgramWeather => '天气预报';

  @override
  String get tvProgramFortune => '运势占卜';

  @override
  String get tvProgramLivinOffTheLand => '离地生活';

  @override
  String get tvProgramQueenOfSauce => '酱料女皇';

  @override
  String get tvProgramFishing => '钓鱼频道';

  @override
  String get tvProgramCursedDoll => '???';

  @override
  String get tvProgramGreenRain => '绿雨雪花屏';

  @override
  String get phoneActionCheckShopStock => '查看商店库存';

  @override
  String get phoneActionHouseUpgradeCost => '查看房屋升级费用';

  @override
  String get phoneActionBuildingUpgradeCost => '查看建筑升级费用';

  @override
  String get phoneActionToolUpgradeCost => '查看工具升级费用';

  @override
  String get phoneActionAnimalPrices => '查看家畜价格';

  @override
  String get phoneActionSaloon => '询问营业与今日菜品';

  @override
  String get phoneActionAdventureGuild => '找回矿洞丢失物品';

  @override
  String get phoneActionIncoming0 => '询问农场有没有猪';

  @override
  String get phoneActionIncoming1 => '关心农场近况';

  @override
  String get phoneActionIncoming2 => '感谢光顾并宣传商店';

  @override
  String get phoneActionIncoming3 => '听不懂的预录留言';

  @override
  String get phoneActionIncoming4 => '感谢酱料';

  @override
  String get phoneActionIncoming5 => '推销帽子';

  @override
  String get phoneActionIncoming6 => '诡异低语';

  @override
  String get phoneActionIncoming7 => 'Joja 退款骗局';

  @override
  String get seasonDomainLeisure => '休闲生活';

  @override
  String get seasonMetricOutfitChanges => '更换穿搭';

  @override
  String get seasonMetricTvWatched => '观看电视';

  @override
  String get seasonMetricHomeDecorations => '布置家居';

  @override
  String get seasonMetricCalendarViewed => '查看日历';

  @override
  String get seasonMetricPhoneCalls => '通话';

  @override
  String seasonClausePhoneCalls(int count) {
    return '通话 $count 次';
  }

  @override
  String seasonClauseOutfitChanges(int count) {
    return '更换穿搭 $count 次';
  }

  @override
  String seasonClauseTvWatched(int count) {
    return '观看电视 $count 次';
  }

  @override
  String seasonClauseHomeDecorations(int count) {
    return '布置家居 $count 次';
  }

  @override
  String seasonClauseCalendarViewed(int count) {
    return '查看日历 $count 次';
  }

  @override
  String get homeSaveGameTimeLabel => '游戏时间';

  @override
  String get homeSaveRealTimeLabel => '现实时间';

  @override
  String homeSaveGameTime(int year, String season, int day, String time) {
    return '第$year年 $season$day日 $time';
  }
}
