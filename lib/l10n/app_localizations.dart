import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('zh'),
    Locale('en'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Stardew Valley Log'**
  String get appTitle;

  /// No description provided for @navDiary.
  ///
  /// In en, this message translates to:
  /// **'Diary'**
  String get navDiary;

  /// No description provided for @navVillagers.
  ///
  /// In en, this message translates to:
  /// **'Villagers'**
  String get navVillagers;

  /// No description provided for @homeTitle.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get homeTitle;

  /// No description provided for @homeWelcome.
  ///
  /// In en, this message translates to:
  /// **'Stardew Valley Log'**
  String get homeWelcome;

  /// No description provided for @userTitle.
  ///
  /// In en, this message translates to:
  /// **'User'**
  String get userTitle;

  /// No description provided for @languageTitle.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get languageTitle;

  /// No description provided for @languageChinese.
  ///
  /// In en, this message translates to:
  /// **'简体中文'**
  String get languageChinese;

  /// No description provided for @languageEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// No description provided for @themeModeTitle.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get themeModeTitle;

  /// No description provided for @themeModeSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get themeModeSystem;

  /// No description provided for @themeModeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeModeLight;

  /// No description provided for @themeModeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeModeDark;

  /// No description provided for @homeImportAction.
  ///
  /// In en, this message translates to:
  /// **'Import logs'**
  String get homeImportAction;

  /// No description provided for @homeImportButton.
  ///
  /// In en, this message translates to:
  /// **'Import life_log.db'**
  String get homeImportButton;

  /// No description provided for @homeEmptyNoFileTitle.
  ///
  /// In en, this message translates to:
  /// **'No log database imported'**
  String get homeEmptyNoFileTitle;

  /// No description provided for @homeEmptyNoFileDescription.
  ///
  /// In en, this message translates to:
  /// **'Import the life_log.db file generated by the StardewValleyLifeLog mod to view game logs.'**
  String get homeEmptyNoFileDescription;

  /// No description provided for @homeEmptyNoLogsTitle.
  ///
  /// In en, this message translates to:
  /// **'No log records'**
  String get homeEmptyNoLogsTitle;

  /// No description provided for @homeEmptyNoLogsDescription.
  ///
  /// In en, this message translates to:
  /// **'The imported database contains no game events.'**
  String get homeEmptyNoLogsDescription;

  /// No description provided for @homeLoadErrorTitle.
  ///
  /// In en, this message translates to:
  /// **'Failed to load log database'**
  String get homeLoadErrorTitle;

  /// No description provided for @lifeLogErrorFileNotFound.
  ///
  /// In en, this message translates to:
  /// **'The selected file does not exist.'**
  String get lifeLogErrorFileNotFound;

  /// No description provided for @lifeLogErrorInvalidFile.
  ///
  /// In en, this message translates to:
  /// **'The selected file is not a valid SQLite database.'**
  String get lifeLogErrorInvalidFile;

  /// No description provided for @lifeLogErrorIncompatibleSchema.
  ///
  /// In en, this message translates to:
  /// **'The database is missing tables or columns required by life_log.'**
  String get lifeLogErrorIncompatibleSchema;

  /// No description provided for @lifeLogErrorImportFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to import the database file.'**
  String get lifeLogErrorImportFailed;

  /// No description provided for @lifeLogErrorReadFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to read the database content.'**
  String get lifeLogErrorReadFailed;

  /// No description provided for @labelCategory.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get labelCategory;

  /// No description provided for @labelSaveId.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get labelSaveId;

  /// No description provided for @labelWeather.
  ///
  /// In en, this message translates to:
  /// **'Weather'**
  String get labelWeather;

  /// No description provided for @labelDailyLuck.
  ///
  /// In en, this message translates to:
  /// **'Daily Luck'**
  String get labelDailyLuck;

  /// No description provided for @labelFarmType.
  ///
  /// In en, this message translates to:
  /// **'Farm Type'**
  String get labelFarmType;

  /// No description provided for @labelLocation.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get labelLocation;

  /// No description provided for @labelCoordinates.
  ///
  /// In en, this message translates to:
  /// **'Coordinates'**
  String get labelCoordinates;

  /// No description provided for @labelNoDetail.
  ///
  /// In en, this message translates to:
  /// **'No detail data'**
  String get labelNoDetail;

  /// No description provided for @labelNpc.
  ///
  /// In en, this message translates to:
  /// **'NPC'**
  String get labelNpc;

  /// No description provided for @labelDialogue.
  ///
  /// In en, this message translates to:
  /// **'Dialogue'**
  String get labelDialogue;

  /// No description provided for @labelHoeLevel.
  ///
  /// In en, this message translates to:
  /// **'Hoe Level'**
  String get labelHoeLevel;

  /// No description provided for @labelStaminaCost.
  ///
  /// In en, this message translates to:
  /// **'Stamina Cost'**
  String get labelStaminaCost;

  /// No description provided for @labelCharged.
  ///
  /// In en, this message translates to:
  /// **'Charged'**
  String get labelCharged;

  /// No description provided for @labelItem.
  ///
  /// In en, this message translates to:
  /// **'Item'**
  String get labelItem;

  /// No description provided for @labelQuantity.
  ///
  /// In en, this message translates to:
  /// **'Qty'**
  String get labelQuantity;

  /// No description provided for @labelQuality.
  ///
  /// In en, this message translates to:
  /// **'Quality'**
  String get labelQuality;

  /// No description provided for @labelUnitPrice.
  ///
  /// In en, this message translates to:
  /// **'Unit Price'**
  String get labelUnitPrice;

  /// No description provided for @labelTotalPrice.
  ///
  /// In en, this message translates to:
  /// **'Total Price'**
  String get labelTotalPrice;

  /// No description provided for @labelShop.
  ///
  /// In en, this message translates to:
  /// **'Shop'**
  String get labelShop;

  /// No description provided for @labelChannel.
  ///
  /// In en, this message translates to:
  /// **'Channel'**
  String get labelChannel;

  /// No description provided for @labelTrashCan.
  ///
  /// In en, this message translates to:
  /// **'Trash Can'**
  String get labelTrashCan;

  /// No description provided for @labelFoundItem.
  ///
  /// In en, this message translates to:
  /// **'Found'**
  String get labelFoundItem;

  /// No description provided for @labelMegaSuccess.
  ///
  /// In en, this message translates to:
  /// **'Mega Success'**
  String get labelMegaSuccess;

  /// No description provided for @labelDoubleMegaSuccess.
  ///
  /// In en, this message translates to:
  /// **'Double Mega Success'**
  String get labelDoubleMegaSuccess;

  /// No description provided for @labelWitness.
  ///
  /// In en, this message translates to:
  /// **'Witness'**
  String get labelWitness;

  /// No description provided for @labelFriendshipChange.
  ///
  /// In en, this message translates to:
  /// **'Friendship Change'**
  String get labelFriendshipChange;

  /// No description provided for @labelSeed.
  ///
  /// In en, this message translates to:
  /// **'Seed'**
  String get labelSeed;

  /// No description provided for @labelCrop.
  ///
  /// In en, this message translates to:
  /// **'Crop'**
  String get labelCrop;

  /// No description provided for @labelCanLevel.
  ///
  /// In en, this message translates to:
  /// **'Watering Can Level'**
  String get labelCanLevel;

  /// No description provided for @labelFertilizer.
  ///
  /// In en, this message translates to:
  /// **'Fertilizer'**
  String get labelFertilizer;

  /// No description provided for @labelGardenPot.
  ///
  /// In en, this message translates to:
  /// **'Garden Pot'**
  String get labelGardenPot;

  /// No description provided for @labelHarvestType.
  ///
  /// In en, this message translates to:
  /// **'Harvest Type'**
  String get labelHarvestType;

  /// No description provided for @labelFishSize.
  ///
  /// In en, this message translates to:
  /// **'Fish Size (cm)'**
  String get labelFishSize;

  /// No description provided for @labelPerfect.
  ///
  /// In en, this message translates to:
  /// **'Perfect'**
  String get labelPerfect;

  /// No description provided for @labelTreasure.
  ///
  /// In en, this message translates to:
  /// **'Treasure'**
  String get labelTreasure;

  /// No description provided for @labelDurationSeconds.
  ///
  /// In en, this message translates to:
  /// **'Duration (s)'**
  String get labelDurationSeconds;

  /// No description provided for @labelTreeType.
  ///
  /// In en, this message translates to:
  /// **'Tree Type'**
  String get labelTreeType;

  /// No description provided for @labelDrops.
  ///
  /// In en, this message translates to:
  /// **'Drops'**
  String get labelDrops;

  /// No description provided for @labelStoneType.
  ///
  /// In en, this message translates to:
  /// **'Stone Type'**
  String get labelStoneType;

  /// No description provided for @labelPickaxeLevel.
  ///
  /// In en, this message translates to:
  /// **'Pickaxe Level'**
  String get labelPickaxeLevel;

  /// No description provided for @labelDonationItem.
  ///
  /// In en, this message translates to:
  /// **'Donated Item'**
  String get labelDonationItem;

  /// No description provided for @labelRewards.
  ///
  /// In en, this message translates to:
  /// **'Rewards'**
  String get labelRewards;

  /// No description provided for @labelQuestName.
  ///
  /// In en, this message translates to:
  /// **'Quest'**
  String get labelQuestName;

  /// No description provided for @labelQuestDescription.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get labelQuestDescription;

  /// No description provided for @labelQuestObjective.
  ///
  /// In en, this message translates to:
  /// **'Current Objective'**
  String get labelQuestObjective;

  /// No description provided for @labelStatus.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get labelStatus;

  /// No description provided for @labelMonster.
  ///
  /// In en, this message translates to:
  /// **'Monster'**
  String get labelMonster;

  /// No description provided for @labelFloorLevel.
  ///
  /// In en, this message translates to:
  /// **'Floor'**
  String get labelFloorLevel;

  /// No description provided for @labelWeapon.
  ///
  /// In en, this message translates to:
  /// **'Weapon'**
  String get labelWeapon;

  /// No description provided for @labelWeaponLevel.
  ///
  /// In en, this message translates to:
  /// **'Weapon Level'**
  String get labelWeaponLevel;

  /// No description provided for @labelStamina.
  ///
  /// In en, this message translates to:
  /// **'Stamina'**
  String get labelStamina;

  /// No description provided for @labelHealth.
  ///
  /// In en, this message translates to:
  /// **'Health'**
  String get labelHealth;

  /// No description provided for @labelLostItems.
  ///
  /// In en, this message translates to:
  /// **'Lost Items'**
  String get labelLostItems;

  /// No description provided for @labelBundle.
  ///
  /// In en, this message translates to:
  /// **'Bundle'**
  String get labelBundle;

  /// No description provided for @labelArea.
  ///
  /// In en, this message translates to:
  /// **'Area'**
  String get labelArea;

  /// No description provided for @labelProject.
  ///
  /// In en, this message translates to:
  /// **'Project'**
  String get labelProject;

  /// No description provided for @labelMachine.
  ///
  /// In en, this message translates to:
  /// **'Machine'**
  String get labelMachine;

  /// No description provided for @labelAnimal.
  ///
  /// In en, this message translates to:
  /// **'Animal'**
  String get labelAnimal;

  /// No description provided for @labelAnimalType.
  ///
  /// In en, this message translates to:
  /// **'Animal Type'**
  String get labelAnimalType;

  /// No description provided for @labelFriendshipBefore.
  ///
  /// In en, this message translates to:
  /// **'Friendship Before'**
  String get labelFriendshipBefore;

  /// No description provided for @labelFriendshipAfter.
  ///
  /// In en, this message translates to:
  /// **'Friendship After'**
  String get labelFriendshipAfter;

  /// No description provided for @labelSkill.
  ///
  /// In en, this message translates to:
  /// **'Skill'**
  String get labelSkill;

  /// No description provided for @labelLevel.
  ///
  /// In en, this message translates to:
  /// **'Level'**
  String get labelLevel;

  /// No description provided for @labelProfession.
  ///
  /// In en, this message translates to:
  /// **'Profession'**
  String get labelProfession;

  /// No description provided for @labelBomb.
  ///
  /// In en, this message translates to:
  /// **'Bomb'**
  String get labelBomb;

  /// No description provided for @labelRadius.
  ///
  /// In en, this message translates to:
  /// **'Radius'**
  String get labelRadius;

  /// No description provided for @labelDestroyedObjects.
  ///
  /// In en, this message translates to:
  /// **'Destroyed Objects'**
  String get labelDestroyedObjects;

  /// No description provided for @labelReaction.
  ///
  /// In en, this message translates to:
  /// **'Reaction'**
  String get labelReaction;

  /// No description provided for @labelResponse.
  ///
  /// In en, this message translates to:
  /// **'Response'**
  String get labelResponse;

  /// No description provided for @labelChangeReason.
  ///
  /// In en, this message translates to:
  /// **'Reason'**
  String get labelChangeReason;

  /// No description provided for @eventTypeNpcDialogue.
  ///
  /// In en, this message translates to:
  /// **'NPC Dialogue'**
  String get eventTypeNpcDialogue;

  /// No description provided for @eventTypeHoeDigging.
  ///
  /// In en, this message translates to:
  /// **'Hoe Digging'**
  String get eventTypeHoeDigging;

  /// No description provided for @eventTypeItemPurchased.
  ///
  /// In en, this message translates to:
  /// **'Item Purchased'**
  String get eventTypeItemPurchased;

  /// No description provided for @eventTypeItemSold.
  ///
  /// In en, this message translates to:
  /// **'Item Sold'**
  String get eventTypeItemSold;

  /// No description provided for @eventTypeTrashCanSearch.
  ///
  /// In en, this message translates to:
  /// **'Trash Can Search'**
  String get eventTypeTrashCanSearch;

  /// No description provided for @eventTypeCropPlanting.
  ///
  /// In en, this message translates to:
  /// **'Crop Planting'**
  String get eventTypeCropPlanting;

  /// No description provided for @eventTypeCropWatering.
  ///
  /// In en, this message translates to:
  /// **'Crop Watering'**
  String get eventTypeCropWatering;

  /// No description provided for @eventTypeCropFertilizing.
  ///
  /// In en, this message translates to:
  /// **'Crop Fertilizing'**
  String get eventTypeCropFertilizing;

  /// No description provided for @eventTypeTreePlanting.
  ///
  /// In en, this message translates to:
  /// **'Tree Planting'**
  String get eventTypeTreePlanting;

  /// No description provided for @eventTypeGrassPlanting.
  ///
  /// In en, this message translates to:
  /// **'Grass Planting'**
  String get eventTypeGrassPlanting;

  /// No description provided for @eventTypeCropHarvest.
  ///
  /// In en, this message translates to:
  /// **'Crop Harvest'**
  String get eventTypeCropHarvest;

  /// No description provided for @eventTypeFishCaught.
  ///
  /// In en, this message translates to:
  /// **'Fish Caught'**
  String get eventTypeFishCaught;

  /// No description provided for @eventTypeForageCollected.
  ///
  /// In en, this message translates to:
  /// **'Forage Collected'**
  String get eventTypeForageCollected;

  /// No description provided for @eventTypeTreeChopped.
  ///
  /// In en, this message translates to:
  /// **'Tree Chopped'**
  String get eventTypeTreeChopped;

  /// No description provided for @eventTypeOreMined.
  ///
  /// In en, this message translates to:
  /// **'Ore Mined'**
  String get eventTypeOreMined;

  /// No description provided for @eventTypeMuseumDonation.
  ///
  /// In en, this message translates to:
  /// **'Museum Donation'**
  String get eventTypeMuseumDonation;

  /// No description provided for @eventTypeQuest.
  ///
  /// In en, this message translates to:
  /// **'Quest Event'**
  String get eventTypeQuest;

  /// No description provided for @eventTypeItemCrafted.
  ///
  /// In en, this message translates to:
  /// **'Item Crafted'**
  String get eventTypeItemCrafted;

  /// No description provided for @eventTypeItemCooked.
  ///
  /// In en, this message translates to:
  /// **'Item Cooked'**
  String get eventTypeItemCooked;

  /// No description provided for @eventTypeMonsterDefeated.
  ///
  /// In en, this message translates to:
  /// **'Monster Defeated'**
  String get eventTypeMonsterDefeated;

  /// No description provided for @eventTypePlayerFainted.
  ///
  /// In en, this message translates to:
  /// **'Player Fainted'**
  String get eventTypePlayerFainted;

  /// No description provided for @eventTypeMilestone.
  ///
  /// In en, this message translates to:
  /// **'Milestone Event'**
  String get eventTypeMilestone;

  /// No description provided for @eventTypeArtisanGoodsHarvest.
  ///
  /// In en, this message translates to:
  /// **'Artisan Goods Harvest'**
  String get eventTypeArtisanGoodsHarvest;

  /// No description provided for @eventTypeAnimalPetted.
  ///
  /// In en, this message translates to:
  /// **'Animal Petted'**
  String get eventTypeAnimalPetted;

  /// No description provided for @eventTypeAnimalProduceCollected.
  ///
  /// In en, this message translates to:
  /// **'Animal Produce Collected'**
  String get eventTypeAnimalProduceCollected;

  /// No description provided for @eventTypeSkillLevelUp.
  ///
  /// In en, this message translates to:
  /// **'Skill Level Up'**
  String get eventTypeSkillLevelUp;

  /// No description provided for @eventTypeBombExploded.
  ///
  /// In en, this message translates to:
  /// **'Bomb Exploded'**
  String get eventTypeBombExploded;

  /// No description provided for @eventTypeNpcGift.
  ///
  /// In en, this message translates to:
  /// **'NPC Gift'**
  String get eventTypeNpcGift;

  /// No description provided for @eventTypeNpcFriendshipChanged.
  ///
  /// In en, this message translates to:
  /// **'NPC Friendship Changed'**
  String get eventTypeNpcFriendshipChanged;

  /// No description provided for @categorySocial.
  ///
  /// In en, this message translates to:
  /// **'Social'**
  String get categorySocial;

  /// No description provided for @categoryTillage.
  ///
  /// In en, this message translates to:
  /// **'Tillage'**
  String get categoryTillage;

  /// No description provided for @categoryArtifactSpot.
  ///
  /// In en, this message translates to:
  /// **'Artifact Spot'**
  String get categoryArtifactSpot;

  /// No description provided for @categoryWildDigging.
  ///
  /// In en, this message translates to:
  /// **'Wild Digging'**
  String get categoryWildDigging;

  /// No description provided for @categoryEmptyDig.
  ///
  /// In en, this message translates to:
  /// **'Empty Dig'**
  String get categoryEmptyDig;

  /// No description provided for @categoryEconomy.
  ///
  /// In en, this message translates to:
  /// **'Economy'**
  String get categoryEconomy;

  /// No description provided for @categoryExploration.
  ///
  /// In en, this message translates to:
  /// **'Exploration'**
  String get categoryExploration;

  /// No description provided for @categoryFarming.
  ///
  /// In en, this message translates to:
  /// **'Farming'**
  String get categoryFarming;

  /// No description provided for @categoryForaging.
  ///
  /// In en, this message translates to:
  /// **'Foraging'**
  String get categoryForaging;

  /// No description provided for @categorySuccess.
  ///
  /// In en, this message translates to:
  /// **'Success'**
  String get categorySuccess;

  /// No description provided for @categoryEscaped.
  ///
  /// In en, this message translates to:
  /// **'Escaped'**
  String get categoryEscaped;

  /// No description provided for @categoryFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get categoryFailed;

  /// No description provided for @categoryTree.
  ///
  /// In en, this message translates to:
  /// **'Tree'**
  String get categoryTree;

  /// No description provided for @categoryStump.
  ///
  /// In en, this message translates to:
  /// **'Stump'**
  String get categoryStump;

  /// No description provided for @categorySapling.
  ///
  /// In en, this message translates to:
  /// **'Sapling'**
  String get categorySapling;

  /// No description provided for @categoryFruitTree.
  ///
  /// In en, this message translates to:
  /// **'Fruit Tree'**
  String get categoryFruitTree;

  /// No description provided for @categoryLog.
  ///
  /// In en, this message translates to:
  /// **'Log'**
  String get categoryLog;

  /// No description provided for @categoryMoss.
  ///
  /// In en, this message translates to:
  /// **'Moss'**
  String get categoryMoss;

  /// No description provided for @categoryTwig.
  ///
  /// In en, this message translates to:
  /// **'Twig'**
  String get categoryTwig;

  /// No description provided for @categoryStone.
  ///
  /// In en, this message translates to:
  /// **'Stone'**
  String get categoryStone;

  /// No description provided for @categoryOre.
  ///
  /// In en, this message translates to:
  /// **'Ore'**
  String get categoryOre;

  /// No description provided for @categoryCoal.
  ///
  /// In en, this message translates to:
  /// **'Coal'**
  String get categoryCoal;

  /// No description provided for @categoryGem.
  ///
  /// In en, this message translates to:
  /// **'Gem'**
  String get categoryGem;

  /// No description provided for @categoryGeode.
  ///
  /// In en, this message translates to:
  /// **'Geode'**
  String get categoryGeode;

  /// No description provided for @categoryMystic.
  ///
  /// In en, this message translates to:
  /// **'Mystic Stone'**
  String get categoryMystic;

  /// No description provided for @categoryBoulder.
  ///
  /// In en, this message translates to:
  /// **'Boulder'**
  String get categoryBoulder;

  /// No description provided for @categoryDonation.
  ///
  /// In en, this message translates to:
  /// **'Donation'**
  String get categoryDonation;

  /// No description provided for @categoryMain.
  ///
  /// In en, this message translates to:
  /// **'Main'**
  String get categoryMain;

  /// No description provided for @categoryDaily.
  ///
  /// In en, this message translates to:
  /// **'Daily'**
  String get categoryDaily;

  /// No description provided for @categorySpecialOrder.
  ///
  /// In en, this message translates to:
  /// **'Special Order'**
  String get categorySpecialOrder;

  /// No description provided for @categoryBackpack.
  ///
  /// In en, this message translates to:
  /// **'Backpack'**
  String get categoryBackpack;

  /// No description provided for @categoryWorkbench.
  ///
  /// In en, this message translates to:
  /// **'Workbench'**
  String get categoryWorkbench;

  /// No description provided for @categoryKitchen.
  ///
  /// In en, this message translates to:
  /// **'Kitchen'**
  String get categoryKitchen;

  /// No description provided for @categoryCookoutKit.
  ///
  /// In en, this message translates to:
  /// **'Cookout Kit'**
  String get categoryCookoutKit;

  /// No description provided for @categoryCave.
  ///
  /// In en, this message translates to:
  /// **'Cave'**
  String get categoryCave;

  /// No description provided for @categoryDungeon.
  ///
  /// In en, this message translates to:
  /// **'Dungeon'**
  String get categoryDungeon;

  /// No description provided for @categoryOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get categoryOther;

  /// No description provided for @categoryExhausted.
  ///
  /// In en, this message translates to:
  /// **'Exhausted'**
  String get categoryExhausted;

  /// No description provided for @categoryLateNight.
  ///
  /// In en, this message translates to:
  /// **'Late Night'**
  String get categoryLateNight;

  /// No description provided for @categoryKnockedOut.
  ///
  /// In en, this message translates to:
  /// **'Knocked Out'**
  String get categoryKnockedOut;

  /// No description provided for @categoryCommunityCenter.
  ///
  /// In en, this message translates to:
  /// **'Community Center'**
  String get categoryCommunityCenter;

  /// No description provided for @categoryJoja.
  ///
  /// In en, this message translates to:
  /// **'Joja'**
  String get categoryJoja;

  /// No description provided for @categoryArtisanGoods.
  ///
  /// In en, this message translates to:
  /// **'Artisan Goods'**
  String get categoryArtisanGoods;

  /// No description provided for @categoryFarmAnimal.
  ///
  /// In en, this message translates to:
  /// **'Farm Animal'**
  String get categoryFarmAnimal;

  /// No description provided for @categoryCherryBomb.
  ///
  /// In en, this message translates to:
  /// **'Cherry Bomb'**
  String get categoryCherryBomb;

  /// No description provided for @categoryBomb.
  ///
  /// In en, this message translates to:
  /// **'Bomb'**
  String get categoryBomb;

  /// No description provided for @categoryMegaBomb.
  ///
  /// In en, this message translates to:
  /// **'Mega Bomb'**
  String get categoryMegaBomb;

  /// No description provided for @categoryFishing.
  ///
  /// In en, this message translates to:
  /// **'Fishing'**
  String get categoryFishing;

  /// No description provided for @categoryMining.
  ///
  /// In en, this message translates to:
  /// **'Mining'**
  String get categoryMining;

  /// No description provided for @categoryCombat.
  ///
  /// In en, this message translates to:
  /// **'Combat'**
  String get categoryCombat;

  /// No description provided for @qualityCommon.
  ///
  /// In en, this message translates to:
  /// **'Common'**
  String get qualityCommon;

  /// No description provided for @qualitySilver.
  ///
  /// In en, this message translates to:
  /// **'Silver'**
  String get qualitySilver;

  /// No description provided for @qualityGold.
  ///
  /// In en, this message translates to:
  /// **'Gold'**
  String get qualityGold;

  /// No description provided for @qualityIridium.
  ///
  /// In en, this message translates to:
  /// **'Iridium'**
  String get qualityIridium;

  /// No description provided for @commonYes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get commonYes;

  /// No description provided for @commonNo.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get commonNo;

  /// No description provided for @harvestTypeCrop.
  ///
  /// In en, this message translates to:
  /// **'Crop'**
  String get harvestTypeCrop;

  /// No description provided for @harvestTypeFruit.
  ///
  /// In en, this message translates to:
  /// **'Fruit Tree'**
  String get harvestTypeFruit;

  /// No description provided for @harvestTypeMushroom.
  ///
  /// In en, this message translates to:
  /// **'Mushroom'**
  String get harvestTypeMushroom;

  /// No description provided for @harvestTypeHay.
  ///
  /// In en, this message translates to:
  /// **'Hay'**
  String get harvestTypeHay;

  /// No description provided for @harvestTypeFiber.
  ///
  /// In en, this message translates to:
  /// **'Fiber'**
  String get harvestTypeFiber;

  /// No description provided for @channelShop.
  ///
  /// In en, this message translates to:
  /// **'Sold at shop'**
  String get channelShop;

  /// No description provided for @channelShippingBin.
  ///
  /// In en, this message translates to:
  /// **'Sold via shipping bin'**
  String get channelShippingBin;

  /// No description provided for @questStatusCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get questStatusCompleted;

  /// No description provided for @questStatusFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get questStatusFailed;

  /// No description provided for @reactionLove.
  ///
  /// In en, this message translates to:
  /// **'Love'**
  String get reactionLove;

  /// No description provided for @reactionLike.
  ///
  /// In en, this message translates to:
  /// **'Like'**
  String get reactionLike;

  /// No description provided for @reactionNeutral.
  ///
  /// In en, this message translates to:
  /// **'Neutral'**
  String get reactionNeutral;

  /// No description provided for @reactionDislike.
  ///
  /// In en, this message translates to:
  /// **'Dislike'**
  String get reactionDislike;

  /// No description provided for @reactionHate.
  ///
  /// In en, this message translates to:
  /// **'Hate'**
  String get reactionHate;

  /// No description provided for @reactionSpecial.
  ///
  /// In en, this message translates to:
  /// **'Special'**
  String get reactionSpecial;

  /// No description provided for @rewardTypeMoney.
  ///
  /// In en, this message translates to:
  /// **'Money'**
  String get rewardTypeMoney;

  /// No description provided for @rewardTypeItem.
  ///
  /// In en, this message translates to:
  /// **'Item'**
  String get rewardTypeItem;

  /// No description provided for @rewardTypeFriendship.
  ///
  /// In en, this message translates to:
  /// **'Friendship'**
  String get rewardTypeFriendship;

  /// No description provided for @rewardTypeGems.
  ///
  /// In en, this message translates to:
  /// **'Gems'**
  String get rewardTypeGems;

  /// No description provided for @rewardTypeMail.
  ///
  /// In en, this message translates to:
  /// **'Mail'**
  String get rewardTypeMail;

  /// No description provided for @rewardTypeResetEvent.
  ///
  /// In en, this message translates to:
  /// **'Reset event'**
  String get rewardTypeResetEvent;

  /// No description provided for @rewardTypeUnlock.
  ///
  /// In en, this message translates to:
  /// **'Unlock'**
  String get rewardTypeUnlock;

  /// No description provided for @targetTypeObject.
  ///
  /// In en, this message translates to:
  /// **'Object'**
  String get targetTypeObject;

  /// No description provided for @targetTypeCrop.
  ///
  /// In en, this message translates to:
  /// **'Crop'**
  String get targetTypeCrop;

  /// No description provided for @targetTypeTree.
  ///
  /// In en, this message translates to:
  /// **'Tree'**
  String get targetTypeTree;

  /// No description provided for @targetTypeFruitTree.
  ///
  /// In en, this message translates to:
  /// **'Fruit Tree'**
  String get targetTypeFruitTree;

  /// No description provided for @targetTypeGrass.
  ///
  /// In en, this message translates to:
  /// **'Grass'**
  String get targetTypeGrass;

  /// No description provided for @targetTypeMonster.
  ///
  /// In en, this message translates to:
  /// **'Monster'**
  String get targetTypeMonster;

  /// No description provided for @weatherSunny.
  ///
  /// In en, this message translates to:
  /// **'Sunny'**
  String get weatherSunny;

  /// No description provided for @weatherRainy.
  ///
  /// In en, this message translates to:
  /// **'Rainy'**
  String get weatherRainy;

  /// No description provided for @weatherStormy.
  ///
  /// In en, this message translates to:
  /// **'Stormy'**
  String get weatherStormy;

  /// No description provided for @weatherSnowy.
  ///
  /// In en, this message translates to:
  /// **'Snowy'**
  String get weatherSnowy;

  /// No description provided for @weatherWindy.
  ///
  /// In en, this message translates to:
  /// **'Windy'**
  String get weatherWindy;

  /// No description provided for @weatherGreenRain.
  ///
  /// In en, this message translates to:
  /// **'Green Rain'**
  String get weatherGreenRain;

  /// No description provided for @changeReasonTalk.
  ///
  /// In en, this message translates to:
  /// **'Daily talk'**
  String get changeReasonTalk;

  /// No description provided for @changeReasonGift.
  ///
  /// In en, this message translates to:
  /// **'Gift'**
  String get changeReasonGift;

  /// No description provided for @changeReasonBouquet.
  ///
  /// In en, this message translates to:
  /// **'Bouquet'**
  String get changeReasonBouquet;

  /// No description provided for @changeReasonEngagement.
  ///
  /// In en, this message translates to:
  /// **'Engagement'**
  String get changeReasonEngagement;

  /// No description provided for @changeReasonProposalRejected.
  ///
  /// In en, this message translates to:
  /// **'Proposal rejected'**
  String get changeReasonProposalRejected;

  /// No description provided for @changeReasonKiss.
  ///
  /// In en, this message translates to:
  /// **'Kiss'**
  String get changeReasonKiss;

  /// No description provided for @changeReasonQuest.
  ///
  /// In en, this message translates to:
  /// **'Quest reward'**
  String get changeReasonQuest;

  /// No description provided for @changeReasonSpecialOrder.
  ///
  /// In en, this message translates to:
  /// **'Special order reward'**
  String get changeReasonSpecialOrder;

  /// No description provided for @changeReasonEvent.
  ///
  /// In en, this message translates to:
  /// **'Event script'**
  String get changeReasonEvent;

  /// No description provided for @changeReasonFestival.
  ///
  /// In en, this message translates to:
  /// **'Festival'**
  String get changeReasonFestival;

  /// No description provided for @changeReasonTrashCan.
  ///
  /// In en, this message translates to:
  /// **'Caught searching trash'**
  String get changeReasonTrashCan;

  /// No description provided for @changeReasonSlingshot.
  ///
  /// In en, this message translates to:
  /// **'Slingshot hit'**
  String get changeReasonSlingshot;

  /// No description provided for @changeReasonSpouseJealousy.
  ///
  /// In en, this message translates to:
  /// **'Spouse jealousy'**
  String get changeReasonSpouseJealousy;

  /// No description provided for @changeReasonSpouseMonster.
  ///
  /// In en, this message translates to:
  /// **'Spouse killed monster'**
  String get changeReasonSpouseMonster;

  /// No description provided for @changeReasonMail.
  ///
  /// In en, this message translates to:
  /// **'Mail'**
  String get changeReasonMail;

  /// No description provided for @changeReasonTriggerAction.
  ///
  /// In en, this message translates to:
  /// **'Trigger action'**
  String get changeReasonTriggerAction;

  /// No description provided for @changeReasonDailyDecay.
  ///
  /// In en, this message translates to:
  /// **'Daily decay'**
  String get changeReasonDailyDecay;

  /// No description provided for @changeReasonWeeklyGiftBonus.
  ///
  /// In en, this message translates to:
  /// **'Weekly gift bonus'**
  String get changeReasonWeeklyGiftBonus;

  /// No description provided for @changeReasonBreakup.
  ///
  /// In en, this message translates to:
  /// **'Breakup'**
  String get changeReasonBreakup;

  /// No description provided for @changeReasonDivorce.
  ///
  /// In en, this message translates to:
  /// **'Divorce'**
  String get changeReasonDivorce;

  /// No description provided for @changeReasonHouseUpgrade.
  ///
  /// In en, this message translates to:
  /// **'House upgrade reward'**
  String get changeReasonHouseUpgrade;

  /// No description provided for @changeReasonOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get changeReasonOther;

  /// No description provided for @dailyMemoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Daily Memory'**
  String get dailyMemoryTitle;

  /// No description provided for @dailyMemoryOverviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Daily Overview'**
  String get dailyMemoryOverviewTitle;

  /// No description provided for @dailyMemoryOverviewActivity.
  ///
  /// In en, this message translates to:
  /// **'Activity Overview'**
  String get dailyMemoryOverviewActivity;

  /// No description provided for @dailyMemoryOverviewDetails.
  ///
  /// In en, this message translates to:
  /// **'Activity Details'**
  String get dailyMemoryOverviewDetails;

  /// No description provided for @dailyMemoryOverviewHighlights.
  ///
  /// In en, this message translates to:
  /// **'Highlights'**
  String get dailyMemoryOverviewHighlights;

  /// No description provided for @dailyMemoryTimelineTitle.
  ///
  /// In en, this message translates to:
  /// **'Life Timeline'**
  String get dailyMemoryTimelineTitle;

  /// No description provided for @dailyMemoryTimelineEmpty.
  ///
  /// In en, this message translates to:
  /// **'No life events recorded today.'**
  String get dailyMemoryTimelineEmpty;

  /// No description provided for @dailyMemoryHarvestTitle.
  ///
  /// In en, this message translates to:
  /// **'Today\'s Harvest'**
  String get dailyMemoryHarvestTitle;

  /// No description provided for @dailyMemoryDirectItems.
  ///
  /// In en, this message translates to:
  /// **'Directly Obtained Items'**
  String get dailyMemoryDirectItems;

  /// No description provided for @dailyMemoryItemTotal.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 item total} other{{count} items total}}'**
  String dailyMemoryItemTotal(int count);

  /// No description provided for @dailyMemoryNoItems.
  ///
  /// In en, this message translates to:
  /// **'No items directly obtained today.'**
  String get dailyMemoryNoItems;

  /// No description provided for @dailyMemorySaleGold.
  ///
  /// In en, this message translates to:
  /// **'Gold from Sales'**
  String get dailyMemorySaleGold;

  /// No description provided for @dailyMemorySoldItems.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Sold 1 item} other{Sold {count} items}}'**
  String dailyMemorySoldItems(int count);

  /// No description provided for @dailyMemoryNoSale.
  ///
  /// In en, this message translates to:
  /// **'No sales today'**
  String get dailyMemoryNoSale;

  /// No description provided for @dailyMemoryOtherGold.
  ///
  /// In en, this message translates to:
  /// **'Other Gold Income'**
  String get dailyMemoryOtherGold;

  /// No description provided for @dailyMemoryOtherGoldNote.
  ///
  /// In en, this message translates to:
  /// **'Quest rewards and similar'**
  String get dailyMemoryOtherGoldNote;

  /// No description provided for @dailyMemorySpentGold.
  ///
  /// In en, this message translates to:
  /// **'Today\'s Spending (not counted as harvest)'**
  String get dailyMemorySpentGold;

  /// No description provided for @dailyMemorySpentItems.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Purchased 1 item} other{Purchased {count} items}}'**
  String dailyMemorySpentItems(int count);

  /// No description provided for @dailyMemoryGoldAmount.
  ///
  /// In en, this message translates to:
  /// **'{amount}g'**
  String dailyMemoryGoldAmount(String amount);

  /// No description provided for @dailyMemoryRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get dailyMemoryRetry;

  /// No description provided for @dailyMemoryLoadErrorTitle.
  ///
  /// In en, this message translates to:
  /// **'Failed to load daily memory'**
  String get dailyMemoryLoadErrorTitle;

  /// No description provided for @dailyMemoryErrorDatabaseUnavailable.
  ///
  /// In en, this message translates to:
  /// **'The imported life_log.db could not be found. Please import it again from the home page.'**
  String get dailyMemoryErrorDatabaseUnavailable;

  /// No description provided for @dailyMemoryErrorReadFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to read daily memory data.'**
  String get dailyMemoryErrorReadFailed;

  /// No description provided for @dailyMemoryEmptySaveTitle.
  ///
  /// In en, this message translates to:
  /// **'No log records'**
  String get dailyMemoryEmptySaveTitle;

  /// No description provided for @dailyMemoryEmptySaveDescription.
  ///
  /// In en, this message translates to:
  /// **'This save has no life records to look back on yet.'**
  String get dailyMemoryEmptySaveDescription;

  /// No description provided for @dailyMemoryPreviousDay.
  ///
  /// In en, this message translates to:
  /// **'Previous day'**
  String get dailyMemoryPreviousDay;

  /// No description provided for @dailyMemoryNextDay.
  ///
  /// In en, this message translates to:
  /// **'Next day'**
  String get dailyMemoryNextDay;

  /// No description provided for @dailyMemorySelectDay.
  ///
  /// In en, this message translates to:
  /// **'Select day'**
  String get dailyMemorySelectDay;

  /// No description provided for @dailyMemoryQuietDayOverview.
  ///
  /// In en, this message translates to:
  /// **'No clear activities logged today, just a quiet day.'**
  String get dailyMemoryQuietDayOverview;

  /// No description provided for @dailyMemoryRoughDayOverview.
  ///
  /// In en, this message translates to:
  /// **'A bit of a rough day — time for some rest.'**
  String get dailyMemoryRoughDayOverview;

  /// No description provided for @dailyMemoryNoDetails.
  ///
  /// In en, this message translates to:
  /// **'No further activity details today.'**
  String get dailyMemoryNoDetails;

  /// No description provided for @dailyMemoryNoHighlights.
  ///
  /// In en, this message translates to:
  /// **'Nothing especially memorable today.'**
  String get dailyMemoryNoHighlights;

  /// No description provided for @dailyMemoryClauseSeparator.
  ///
  /// In en, this message translates to:
  /// **', '**
  String get dailyMemoryClauseSeparator;

  /// No description provided for @dailyMemoryClauseTerminator.
  ///
  /// In en, this message translates to:
  /// **'.'**
  String get dailyMemoryClauseTerminator;

  /// No description provided for @dailyMemoryGameDay.
  ///
  /// In en, this message translates to:
  /// **'{season} {day}, Year {year}'**
  String dailyMemoryGameDay(int year, String season, int day);

  /// No description provided for @seasonSpring.
  ///
  /// In en, this message translates to:
  /// **'Spring'**
  String get seasonSpring;

  /// No description provided for @seasonSummer.
  ///
  /// In en, this message translates to:
  /// **'Summer'**
  String get seasonSummer;

  /// No description provided for @seasonFall.
  ///
  /// In en, this message translates to:
  /// **'Fall'**
  String get seasonFall;

  /// No description provided for @seasonWinter.
  ///
  /// In en, this message translates to:
  /// **'Winter'**
  String get seasonWinter;

  /// No description provided for @activityOverviewFarming.
  ///
  /// In en, this message translates to:
  /// **'Spent the day busy with farm work'**
  String get activityOverviewFarming;

  /// No description provided for @activityOverviewMining.
  ///
  /// In en, this message translates to:
  /// **'Spent the day exploring the mines'**
  String get activityOverviewMining;

  /// No description provided for @activityOverviewSocial.
  ///
  /// In en, this message translates to:
  /// **'Spent the day among the villagers'**
  String get activityOverviewSocial;

  /// No description provided for @activityOverviewCommerce.
  ///
  /// In en, this message translates to:
  /// **'Spent the day trading and doing business'**
  String get activityOverviewCommerce;

  /// No description provided for @activityOverviewExploration.
  ///
  /// In en, this message translates to:
  /// **'Spent the day exploring and gathering'**
  String get activityOverviewExploration;

  /// No description provided for @activityOverviewGrowth.
  ///
  /// In en, this message translates to:
  /// **'Focused on growing and making progress'**
  String get activityOverviewGrowth;

  /// No description provided for @activityOverviewCrafting.
  ///
  /// In en, this message translates to:
  /// **'Spent the day crafting and cooking'**
  String get activityOverviewCrafting;

  /// No description provided for @activitySecondaryFarming.
  ///
  /// In en, this message translates to:
  /// **'farm work'**
  String get activitySecondaryFarming;

  /// No description provided for @activitySecondaryMining.
  ///
  /// In en, this message translates to:
  /// **'exploring the mines'**
  String get activitySecondaryMining;

  /// No description provided for @activitySecondarySocial.
  ///
  /// In en, this message translates to:
  /// **'socializing'**
  String get activitySecondarySocial;

  /// No description provided for @activitySecondaryCommerce.
  ///
  /// In en, this message translates to:
  /// **'trading'**
  String get activitySecondaryCommerce;

  /// No description provided for @activitySecondaryExploration.
  ///
  /// In en, this message translates to:
  /// **'exploring and gathering'**
  String get activitySecondaryExploration;

  /// No description provided for @activitySecondaryGrowth.
  ///
  /// In en, this message translates to:
  /// **'making progress'**
  String get activitySecondaryGrowth;

  /// No description provided for @activitySecondaryCrafting.
  ///
  /// In en, this message translates to:
  /// **'crafting and cooking'**
  String get activitySecondaryCrafting;

  /// No description provided for @dailyMemoryOverviewSingle.
  ///
  /// In en, this message translates to:
  /// **'{phrase}.'**
  String dailyMemoryOverviewSingle(String phrase);

  /// No description provided for @dailyMemoryOverviewDual.
  ///
  /// In en, this message translates to:
  /// **'{primary}, and still made plenty of time for {secondary}.'**
  String dailyMemoryOverviewDual(String primary, String secondary);

  /// No description provided for @dailyMemoryFarmingPlantingClause.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{planted 1 time} other{planted {count} times}}'**
  String dailyMemoryFarmingPlantingClause(int count);

  /// No description provided for @dailyMemoryFarmingTillageClause.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{tilled 1 tile} other{tilled {count} tiles}}'**
  String dailyMemoryFarmingTillageClause(int count);

  /// No description provided for @dailyMemoryFarmingWateringClause.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{watered 1 tile} other{watered {count} tiles}}'**
  String dailyMemoryFarmingWateringClause(int count);

  /// No description provided for @dailyMemoryFarmingFertilizingClause.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{fertilized 1 time} other{fertilized {count} times}}'**
  String dailyMemoryFarmingFertilizingClause(int count);

  /// No description provided for @dailyMemoryFarmingHarvestClause.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{harvested 1 time} other{harvested {count} times}}'**
  String dailyMemoryFarmingHarvestClause(int count);

  /// No description provided for @dailyMemoryFarmingAnimalClause.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{tended to 1 animal} other{tended to animals {count} times}}'**
  String dailyMemoryFarmingAnimalClause(int count);

  /// No description provided for @dailyMemoryFarmingTreeClause.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{chopped 1 tree} other{chopped trees {count} times}}'**
  String dailyMemoryFarmingTreeClause(int count);

  /// No description provided for @dailyMemoryFarmingArtisanClause.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{collected artisan goods 1 time} other{collected artisan goods {count} times}}'**
  String dailyMemoryFarmingArtisanClause(int count);

  /// No description provided for @dailyMemoryDetailSocial.
  ///
  /// In en, this message translates to:
  /// **'Interacted with {count, plural, =1{1 villager} other{{count} villagers}}.'**
  String dailyMemoryDetailSocial(int count);

  /// No description provided for @dailyMemoryDetailSocialWithGifts.
  ///
  /// In en, this message translates to:
  /// **'Interacted with {count, plural, =1{1 villager} other{{count} villagers}} and gave {gifts, plural, =1{1 gift} other{{gifts} gifts}}.'**
  String dailyMemoryDetailSocialWithGifts(int count, int gifts);

  /// No description provided for @dailyMemoryDetailSocialFallback.
  ///
  /// In en, this message translates to:
  /// **'Had {count, plural, =1{1 village interaction} other{{count} village interactions}}.'**
  String dailyMemoryDetailSocialFallback(int count);

  /// No description provided for @dailyMemoryCommercePurchaseClause.
  ///
  /// In en, this message translates to:
  /// **'bought items {count, plural, =1{1 time} other{{count} times}} for {gold}g'**
  String dailyMemoryCommercePurchaseClause(int count, String gold);

  /// No description provided for @dailyMemoryCommerceSaleClause.
  ///
  /// In en, this message translates to:
  /// **'sold items {count, plural, =1{1 time} other{{count} times}} for {gold}g'**
  String dailyMemoryCommerceSaleClause(int count, String gold);

  /// No description provided for @dailyMemoryMiningOreClause.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{mined 1 time} other{mined {count} times}}'**
  String dailyMemoryMiningOreClause(int count);

  /// No description provided for @dailyMemoryMiningMonsterClause.
  ///
  /// In en, this message translates to:
  /// **'defeated {count, plural, =1{1 monster} other{{count} monsters}}'**
  String dailyMemoryMiningMonsterClause(int count);

  /// No description provided for @dailyMemoryMiningBombClause.
  ///
  /// In en, this message translates to:
  /// **'used {count, plural, =1{1 bomb} other{{count} bombs}}'**
  String dailyMemoryMiningBombClause(int count);

  /// No description provided for @dailyMemoryExplorationForageClause.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{gathered forage 1 time} other{gathered forage {count} times}}'**
  String dailyMemoryExplorationForageClause(int count);

  /// No description provided for @dailyMemoryExplorationFishingClause.
  ///
  /// In en, this message translates to:
  /// **'caught {count, plural, =1{1 fish} other{{count} fish}}'**
  String dailyMemoryExplorationFishingClause(int count);

  /// No description provided for @dailyMemoryExplorationFishingAttemptClause.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{tried fishing 1 time} other{tried fishing {count} times}}'**
  String dailyMemoryExplorationFishingAttemptClause(int count);

  /// No description provided for @dailyMemoryExplorationDigClause.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{dug 1 time} other{dug {count} times}}'**
  String dailyMemoryExplorationDigClause(int count);

  /// No description provided for @dailyMemoryExplorationTrashClause.
  ///
  /// In en, this message translates to:
  /// **'searched {count, plural, =1{1 trash can} other{{count} trash cans}}'**
  String dailyMemoryExplorationTrashClause(int count);

  /// No description provided for @dailyMemoryGrowthSkillClause.
  ///
  /// In en, this message translates to:
  /// **'gained {count, plural, =1{1 skill level} other{{count} skill levels}}'**
  String dailyMemoryGrowthSkillClause(int count);

  /// No description provided for @dailyMemoryGrowthQuestClause.
  ///
  /// In en, this message translates to:
  /// **'completed {count, plural, =1{1 quest} other{{count} quests}}'**
  String dailyMemoryGrowthQuestClause(int count);

  /// No description provided for @dailyMemoryGrowthQuestFailedClause.
  ///
  /// In en, this message translates to:
  /// **'failed {count, plural, =1{1 quest} other{{count} quests}}'**
  String dailyMemoryGrowthQuestFailedClause(int count);

  /// No description provided for @dailyMemoryGrowthMuseumClause.
  ///
  /// In en, this message translates to:
  /// **'donated {count, plural, =1{1 item} other{{count} items}} to the museum'**
  String dailyMemoryGrowthMuseumClause(int count);

  /// No description provided for @dailyMemoryGrowthMilestoneClause.
  ///
  /// In en, this message translates to:
  /// **'reached {count, plural, =1{1 milestone} other{{count} milestones}}'**
  String dailyMemoryGrowthMilestoneClause(int count);

  /// No description provided for @dailyMemoryCraftingCraftClause.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{crafted 1 time} other{crafted {count} times}}'**
  String dailyMemoryCraftingCraftClause(int count);

  /// No description provided for @dailyMemoryCookingClause.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{cooked 1 time} other{cooked {count} times}}'**
  String dailyMemoryCookingClause(int count);

  /// No description provided for @timelineGroupFarmCare.
  ///
  /// In en, this message translates to:
  /// **'Farm Care'**
  String get timelineGroupFarmCare;

  /// No description provided for @timelineGroupPlanting.
  ///
  /// In en, this message translates to:
  /// **'Planting'**
  String get timelineGroupPlanting;

  /// No description provided for @timelineGroupHarvesting.
  ///
  /// In en, this message translates to:
  /// **'Harvesting'**
  String get timelineGroupHarvesting;

  /// No description provided for @timelineGroupWoodcutting.
  ///
  /// In en, this message translates to:
  /// **'Woodcutting'**
  String get timelineGroupWoodcutting;

  /// No description provided for @timelineGroupAnimalCare.
  ///
  /// In en, this message translates to:
  /// **'Animal Care'**
  String get timelineGroupAnimalCare;

  /// No description provided for @timelineGroupArtisanGoods.
  ///
  /// In en, this message translates to:
  /// **'Artisan Goods'**
  String get timelineGroupArtisanGoods;

  /// No description provided for @timelineGroupMining.
  ///
  /// In en, this message translates to:
  /// **'Mining'**
  String get timelineGroupMining;

  /// No description provided for @timelineGroupVillagerTalk.
  ///
  /// In en, this message translates to:
  /// **'Village Chats'**
  String get timelineGroupVillagerTalk;

  /// No description provided for @timelineGroupShopping.
  ///
  /// In en, this message translates to:
  /// **'Shopping'**
  String get timelineGroupShopping;

  /// No description provided for @timelineGroupSelling.
  ///
  /// In en, this message translates to:
  /// **'Selling'**
  String get timelineGroupSelling;

  /// No description provided for @timelineGroupExploration.
  ///
  /// In en, this message translates to:
  /// **'Exploring'**
  String get timelineGroupExploration;

  /// No description provided for @timelineGroupCrafting.
  ///
  /// In en, this message translates to:
  /// **'Crafting'**
  String get timelineGroupCrafting;

  /// No description provided for @timelineGroupCooking.
  ///
  /// In en, this message translates to:
  /// **'Cooking'**
  String get timelineGroupCooking;

  /// No description provided for @timelineGroupDonation.
  ///
  /// In en, this message translates to:
  /// **'Museum Donation'**
  String get timelineGroupDonation;

  /// No description provided for @timelineGroupQuest.
  ///
  /// In en, this message translates to:
  /// **'Quests'**
  String get timelineGroupQuest;

  /// No description provided for @timelineGroupMilestone.
  ///
  /// In en, this message translates to:
  /// **'Milestone'**
  String get timelineGroupMilestone;

  /// No description provided for @timelineGroupSkillLevelUp.
  ///
  /// In en, this message translates to:
  /// **'Skill Level Up'**
  String get timelineGroupSkillLevelUp;

  /// No description provided for @timelineGroupFainted.
  ///
  /// In en, this message translates to:
  /// **'Fainted'**
  String get timelineGroupFainted;

  /// No description provided for @timelineGroupOther.
  ///
  /// In en, this message translates to:
  /// **'Life Log'**
  String get timelineGroupOther;

  /// No description provided for @dailyMemoryTimelineSocial.
  ///
  /// In en, this message translates to:
  /// **'Chatted with {count, plural, =1{1 villager} other{{count} villagers}}.'**
  String dailyMemoryTimelineSocial(int count);

  /// No description provided for @dailyMemoryTimelineSocialWithGifts.
  ///
  /// In en, this message translates to:
  /// **'Chatted with {count, plural, =1{1 villager} other{{count} villagers}} and gave {gifts, plural, =1{1 gift} other{{gifts} gifts}}.'**
  String dailyMemoryTimelineSocialWithGifts(int count, int gifts);

  /// No description provided for @dailyMemoryTimelineSocialFallback.
  ///
  /// In en, this message translates to:
  /// **'Had {count, plural, =1{1 village interaction} other{{count} village interactions}}.'**
  String dailyMemoryTimelineSocialFallback(int count);

  /// No description provided for @dailyMemoryTimelineShopping.
  ///
  /// In en, this message translates to:
  /// **'Made {count, plural, =1{1 purchase} other{{count} purchases}} totaling {gold}g.'**
  String dailyMemoryTimelineShopping(int count, String gold);

  /// No description provided for @dailyMemoryTimelineSelling.
  ///
  /// In en, this message translates to:
  /// **'Made {count, plural, =1{1 sale} other{{count} sales}} worth {gold}g.'**
  String dailyMemoryTimelineSelling(int count, String gold);

  /// No description provided for @dailyMemoryTimelineHarvestingWithQuantity.
  ///
  /// In en, this message translates to:
  /// **'Harvested {count, plural, =1{1 time} other{{count} times}} for {quantity, plural, =1{1 item} other{{quantity} items}}.'**
  String dailyMemoryTimelineHarvestingWithQuantity(int count, int quantity);

  /// No description provided for @dailyMemoryTimelineWoodcutting.
  ///
  /// In en, this message translates to:
  /// **'Chopped {count, plural, =1{1 tree} other{{count} trees}} and got {quantity, plural, =1{1 drop} other{{quantity} drops}}.'**
  String dailyMemoryTimelineWoodcutting(int count, int quantity);

  /// No description provided for @dailyMemoryTimelineAnimalPettedClause.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{petted 1 animal} other{petted animals {count} times}}'**
  String dailyMemoryTimelineAnimalPettedClause(int count);

  /// No description provided for @dailyMemoryTimelineAnimalProduceClause.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{collected animal produce 1 time} other{collected animal produce {count} times}}'**
  String dailyMemoryTimelineAnimalProduceClause(int count);

  /// No description provided for @dailyMemoryTimelineArtisanGoods.
  ///
  /// In en, this message translates to:
  /// **'Collected artisan goods {count, plural, =1{1 time} other{{count} times}} for {quantity, plural, =1{1 item} other{{quantity} items}}.'**
  String dailyMemoryTimelineArtisanGoods(int count, int quantity);

  /// No description provided for @dailyMemoryTimelineCrafting.
  ///
  /// In en, this message translates to:
  /// **'Crafted {count, plural, =1{1 time} other{{count} times}} for {quantity, plural, =1{1 item} other{{quantity} items}}.'**
  String dailyMemoryTimelineCrafting(int count, int quantity);

  /// No description provided for @dailyMemoryTimelineCooking.
  ///
  /// In en, this message translates to:
  /// **'Cooked {count, plural, =1{1 time} other{{count} times}} for {quantity, plural, =1{1 dish} other{{quantity} dishes}}.'**
  String dailyMemoryTimelineCooking(int count, int quantity);

  /// No description provided for @dailyMemoryTimelineDonationWithItems.
  ///
  /// In en, this message translates to:
  /// **'Donated {items}.'**
  String dailyMemoryTimelineDonationWithItems(String items);

  /// No description provided for @dailyMemoryTimelineDonation.
  ///
  /// In en, this message translates to:
  /// **'Donated {count, plural, =1{1 item} other{{count} items}} to the museum.'**
  String dailyMemoryTimelineDonation(int count);

  /// No description provided for @dailyMemoryTimelineQuestFallback.
  ///
  /// In en, this message translates to:
  /// **'Logged {count, plural, =1{1 quest event} other{{count} quest events}}.'**
  String dailyMemoryTimelineQuestFallback(int count);

  /// No description provided for @dailyMemoryTimelineMilestoneWithNames.
  ///
  /// In en, this message translates to:
  /// **'Reached milestones: {names}.'**
  String dailyMemoryTimelineMilestoneWithNames(String names);

  /// No description provided for @dailyMemoryTimelineMilestone.
  ///
  /// In en, this message translates to:
  /// **'Reached {count, plural, =1{1 important milestone} other{{count} important milestones}}.'**
  String dailyMemoryTimelineMilestone(int count);

  /// No description provided for @dailyMemoryTimelineSkillUp.
  ///
  /// In en, this message translates to:
  /// **'{skill} reached level {level}'**
  String dailyMemoryTimelineSkillUp(String skill, int level);

  /// No description provided for @dailyMemoryTimelineSkillUpFallback.
  ///
  /// In en, this message translates to:
  /// **'Gained {count, plural, =1{1 skill level} other{{count} skill levels}}.'**
  String dailyMemoryTimelineSkillUpFallback(int count);

  /// No description provided for @dailyMemoryTimelineOther.
  ///
  /// In en, this message translates to:
  /// **'Logged {count, plural, =1{1 life event} other{{count} life events}}.'**
  String dailyMemoryTimelineOther(int count);

  /// No description provided for @dailyMemoryHighlightMilestoneBundle.
  ///
  /// In en, this message translates to:
  /// **'Completed the bundle {name}'**
  String dailyMemoryHighlightMilestoneBundle(String name);

  /// No description provided for @dailyMemoryHighlightMilestoneArea.
  ///
  /// In en, this message translates to:
  /// **'Restored the Community Center area {name}'**
  String dailyMemoryHighlightMilestoneArea(String name);

  /// No description provided for @dailyMemoryHighlightMilestoneProject.
  ///
  /// In en, this message translates to:
  /// **'Reached the Joja milestone {name}'**
  String dailyMemoryHighlightMilestoneProject(String name);

  /// No description provided for @dailyMemoryHighlightMilestone.
  ///
  /// In en, this message translates to:
  /// **'Reached an important milestone'**
  String get dailyMemoryHighlightMilestone;

  /// No description provided for @dailyMemoryHighlightSkill.
  ///
  /// In en, this message translates to:
  /// **'Skill up: {skill} reached level {level}'**
  String dailyMemoryHighlightSkill(String skill, int level);

  /// No description provided for @dailyMemoryHighlightSkillWithProfession.
  ///
  /// In en, this message translates to:
  /// **'Skill up: {skill} reached level {level}, unlocking the {profession} profession'**
  String dailyMemoryHighlightSkillWithProfession(
    String skill,
    int level,
    String profession,
  );

  /// No description provided for @dailyMemoryHighlightSkillFallback.
  ///
  /// In en, this message translates to:
  /// **'A skill leveled up'**
  String get dailyMemoryHighlightSkillFallback;

  /// No description provided for @dailyMemoryHighlightQuest.
  ///
  /// In en, this message translates to:
  /// **'Completed the quest {name}'**
  String dailyMemoryHighlightQuest(String name);

  /// No description provided for @dailyMemoryHighlightSpecialOrder.
  ///
  /// In en, this message translates to:
  /// **'Completed the special order {name}'**
  String dailyMemoryHighlightSpecialOrder(String name);

  /// No description provided for @dailyMemoryHighlightQuestFallback.
  ///
  /// In en, this message translates to:
  /// **'Completed a quest'**
  String get dailyMemoryHighlightQuestFallback;

  /// No description provided for @dailyMemoryHighlightMuseum.
  ///
  /// In en, this message translates to:
  /// **'Donated {item} to the museum'**
  String dailyMemoryHighlightMuseum(String item);

  /// No description provided for @dailyMemoryHighlightMuseumFallback.
  ///
  /// In en, this message translates to:
  /// **'Donated an item to the museum'**
  String get dailyMemoryHighlightMuseumFallback;

  /// No description provided for @dailyMemoryHighlightPerfectFish.
  ///
  /// In en, this message translates to:
  /// **'Caught {item} with a perfect catch'**
  String dailyMemoryHighlightPerfectFish(String item);

  /// No description provided for @dailyMemoryHighlightPerfectFishFallback.
  ///
  /// In en, this message translates to:
  /// **'Made a perfect catch'**
  String get dailyMemoryHighlightPerfectFishFallback;

  /// No description provided for @dailyMemoryHighlightFriendship.
  ///
  /// In en, this message translates to:
  /// **'Friendship with {npc} reached {hearts, plural, =1{1 heart} other{{hearts} hearts}}'**
  String dailyMemoryHighlightFriendship(String npc, int hearts);

  /// No description provided for @dailyMemoryHighlightFaintedMine.
  ///
  /// In en, this message translates to:
  /// **'Was knocked out on mine floor {floor} by {monster}'**
  String dailyMemoryHighlightFaintedMine(int floor, String monster);

  /// No description provided for @dailyMemoryHighlightFaintedMonster.
  ///
  /// In en, this message translates to:
  /// **'Was knocked out by {monster}'**
  String dailyMemoryHighlightFaintedMonster(String monster);

  /// No description provided for @dailyMemoryHighlightFaintedExhausted.
  ///
  /// In en, this message translates to:
  /// **'Collapsed from exhaustion today'**
  String get dailyMemoryHighlightFaintedExhausted;

  /// No description provided for @dailyMemoryHighlightFaintedLateNight.
  ///
  /// In en, this message translates to:
  /// **'Collapsed from staying up too late today'**
  String get dailyMemoryHighlightFaintedLateNight;

  /// No description provided for @dailyMemoryHighlightFainted.
  ///
  /// In en, this message translates to:
  /// **'Fainted today'**
  String get dailyMemoryHighlightFainted;

  /// No description provided for @seasonMemoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Season Memories'**
  String get seasonMemoryTitle;

  /// No description provided for @seasonYearLabel.
  ///
  /// In en, this message translates to:
  /// **'{season}, Year {year}'**
  String seasonYearLabel(int year, String season);

  /// No description provided for @seasonDayLabel.
  ///
  /// In en, this message translates to:
  /// **'{season} {day}'**
  String seasonDayLabel(String season, int day);

  /// No description provided for @seasonPrevious.
  ///
  /// In en, this message translates to:
  /// **'Previous season'**
  String get seasonPrevious;

  /// No description provided for @seasonNext.
  ///
  /// In en, this message translates to:
  /// **'Next season'**
  String get seasonNext;

  /// No description provided for @seasonSelect.
  ///
  /// In en, this message translates to:
  /// **'Select season'**
  String get seasonSelect;

  /// No description provided for @seasonMemoryLoadErrorTitle.
  ///
  /// In en, this message translates to:
  /// **'Failed to load season memories'**
  String get seasonMemoryLoadErrorTitle;

  /// No description provided for @seasonMemoryErrorDatabaseUnavailable.
  ///
  /// In en, this message translates to:
  /// **'The imported life_log.db could not be found. Please import it again from the home page.'**
  String get seasonMemoryErrorDatabaseUnavailable;

  /// No description provided for @seasonMemoryErrorReadFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to read season memory data.'**
  String get seasonMemoryErrorReadFailed;

  /// No description provided for @seasonMemoryRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get seasonMemoryRetry;

  /// No description provided for @seasonMemoryEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No season records'**
  String get seasonMemoryEmptyTitle;

  /// No description provided for @seasonMemoryEmptyDescription.
  ///
  /// In en, this message translates to:
  /// **'This save has no season records to look back on yet.'**
  String get seasonMemoryEmptyDescription;

  /// No description provided for @seasonClauseSeparator.
  ///
  /// In en, this message translates to:
  /// **', '**
  String get seasonClauseSeparator;

  /// No description provided for @seasonClauseTerminator.
  ///
  /// In en, this message translates to:
  /// **'.'**
  String get seasonClauseTerminator;

  /// No description provided for @seasonValueSeparator.
  ///
  /// In en, this message translates to:
  /// **' · '**
  String get seasonValueSeparator;

  /// No description provided for @homeMemorySheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose a memory'**
  String get homeMemorySheetTitle;

  /// No description provided for @homeDailyMemorySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Look back on each day'**
  String get homeDailyMemorySubtitle;

  /// No description provided for @homeSeasonMemorySubtitle.
  ///
  /// In en, this message translates to:
  /// **'See how you grew this season'**
  String get homeSeasonMemorySubtitle;

  /// No description provided for @seasonOverviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Season Overview'**
  String get seasonOverviewTitle;

  /// No description provided for @seasonOverviewActivity.
  ///
  /// In en, this message translates to:
  /// **'Season Summary'**
  String get seasonOverviewActivity;

  /// No description provided for @seasonOverviewChanges.
  ///
  /// In en, this message translates to:
  /// **'Growth & Changes'**
  String get seasonOverviewChanges;

  /// No description provided for @seasonOverviewImpression.
  ///
  /// In en, this message translates to:
  /// **'Season Impression'**
  String get seasonOverviewImpression;

  /// No description provided for @seasonOverviewSingleFull.
  ///
  /// In en, this message translates to:
  /// **'Over the past 28 days, your days centered on {primary}.'**
  String seasonOverviewSingleFull(String primary);

  /// No description provided for @seasonOverviewDualFull.
  ///
  /// In en, this message translates to:
  /// **'Over the past 28 days, your days centered on {primary} and {secondary}.'**
  String seasonOverviewDualFull(String primary, String secondary);

  /// No description provided for @seasonOverviewSinglePartial.
  ///
  /// In en, this message translates to:
  /// **'Across {days} recorded days this season, your days centered on {primary}.'**
  String seasonOverviewSinglePartial(int days, String primary);

  /// No description provided for @seasonOverviewDualPartial.
  ///
  /// In en, this message translates to:
  /// **'Across {days} recorded days this season, your days centered on {primary} and {secondary}.'**
  String seasonOverviewDualPartial(int days, String primary, String secondary);

  /// No description provided for @seasonOverviewQuiet.
  ///
  /// In en, this message translates to:
  /// **'No clear activities logged this season — a calm and steady time.'**
  String get seasonOverviewQuiet;

  /// No description provided for @seasonNoChanges.
  ///
  /// In en, this message translates to:
  /// **'No further changes to summarize this season.'**
  String get seasonNoChanges;

  /// No description provided for @seasonImpressionWithHighlights.
  ///
  /// In en, this message translates to:
  /// **'This season left {count, plural, =1{1 moment} other{{count} moments}} worth treasuring.'**
  String seasonImpressionWithHighlights(int count);

  /// No description provided for @seasonImpressionWithoutHighlights.
  ///
  /// In en, this message translates to:
  /// **'A gentle season without big milestones — every step still counted.'**
  String get seasonImpressionWithoutHighlights;

  /// No description provided for @seasonDomainFarming.
  ///
  /// In en, this message translates to:
  /// **'Farming'**
  String get seasonDomainFarming;

  /// No description provided for @seasonDomainMining.
  ///
  /// In en, this message translates to:
  /// **'Mining'**
  String get seasonDomainMining;

  /// No description provided for @seasonDomainSocial.
  ///
  /// In en, this message translates to:
  /// **'Social Life'**
  String get seasonDomainSocial;

  /// No description provided for @seasonDomainEconomy.
  ///
  /// In en, this message translates to:
  /// **'Economy'**
  String get seasonDomainEconomy;

  /// No description provided for @seasonDomainExploration.
  ///
  /// In en, this message translates to:
  /// **'Exploration & Collection'**
  String get seasonDomainExploration;

  /// No description provided for @seasonDomainGrowth.
  ///
  /// In en, this message translates to:
  /// **'Growth & Progress'**
  String get seasonDomainGrowth;

  /// No description provided for @seasonDomainSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'What You Did This Season'**
  String get seasonDomainSectionTitle;

  /// No description provided for @seasonHighlightsSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Season Highlights'**
  String get seasonHighlightsSectionTitle;

  /// No description provided for @seasonHighlightsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No memorable highlights yet this season.'**
  String get seasonHighlightsEmpty;

  /// No description provided for @seasonNpcSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Villager Relationships'**
  String get seasonNpcSectionTitle;

  /// No description provided for @seasonDomainEmpty.
  ///
  /// In en, this message translates to:
  /// **'No records this season'**
  String get seasonDomainEmpty;

  /// No description provided for @seasonMetricPlanting.
  ///
  /// In en, this message translates to:
  /// **'Planting'**
  String get seasonMetricPlanting;

  /// No description provided for @seasonMetricHarvest.
  ///
  /// In en, this message translates to:
  /// **'Harvest'**
  String get seasonMetricHarvest;

  /// No description provided for @seasonMetricTrees.
  ///
  /// In en, this message translates to:
  /// **'Trees'**
  String get seasonMetricTrees;

  /// No description provided for @seasonMetricAnimals.
  ///
  /// In en, this message translates to:
  /// **'Animals'**
  String get seasonMetricAnimals;

  /// No description provided for @seasonMetricFieldCare.
  ///
  /// In en, this message translates to:
  /// **'Field Care'**
  String get seasonMetricFieldCare;

  /// No description provided for @seasonMetricHandmade.
  ///
  /// In en, this message translates to:
  /// **'Crafting & Cooking'**
  String get seasonMetricHandmade;

  /// No description provided for @seasonMetricOreMined.
  ///
  /// In en, this message translates to:
  /// **'Ore Mined'**
  String get seasonMetricOreMined;

  /// No description provided for @seasonMetricMonstersDefeated.
  ///
  /// In en, this message translates to:
  /// **'Monsters Defeated'**
  String get seasonMetricMonstersDefeated;

  /// No description provided for @seasonMetricMineDepth.
  ///
  /// In en, this message translates to:
  /// **'Deepest Mine Floor'**
  String get seasonMetricMineDepth;

  /// No description provided for @seasonMetricBombs.
  ///
  /// In en, this message translates to:
  /// **'Bombs Used'**
  String get seasonMetricBombs;

  /// No description provided for @seasonMetricDialogue.
  ///
  /// In en, this message translates to:
  /// **'Conversations'**
  String get seasonMetricDialogue;

  /// No description provided for @seasonMetricGifts.
  ///
  /// In en, this message translates to:
  /// **'Gifts Given'**
  String get seasonMetricGifts;

  /// No description provided for @seasonMetricFriendship.
  ///
  /// In en, this message translates to:
  /// **'Friendship Change'**
  String get seasonMetricFriendship;

  /// No description provided for @seasonMetricPurchases.
  ///
  /// In en, this message translates to:
  /// **'Purchases'**
  String get seasonMetricPurchases;

  /// No description provided for @seasonMetricSales.
  ///
  /// In en, this message translates to:
  /// **'Sales'**
  String get seasonMetricSales;

  /// No description provided for @seasonMetricGoldBalance.
  ///
  /// In en, this message translates to:
  /// **'Gold Balance'**
  String get seasonMetricGoldBalance;

  /// No description provided for @seasonMetricQuestRewards.
  ///
  /// In en, this message translates to:
  /// **'Quest Gold Rewards'**
  String get seasonMetricQuestRewards;

  /// No description provided for @seasonMetricFishing.
  ///
  /// In en, this message translates to:
  /// **'Fishing'**
  String get seasonMetricFishing;

  /// No description provided for @seasonMetricForaging.
  ///
  /// In en, this message translates to:
  /// **'Foraging'**
  String get seasonMetricForaging;

  /// No description provided for @seasonMetricMuseum.
  ///
  /// In en, this message translates to:
  /// **'Museum Donations'**
  String get seasonMetricMuseum;

  /// No description provided for @seasonMetricDiggingTrash.
  ///
  /// In en, this message translates to:
  /// **'Digging & Trash'**
  String get seasonMetricDiggingTrash;

  /// No description provided for @seasonMetricSkillUps.
  ///
  /// In en, this message translates to:
  /// **'Skill Level Ups'**
  String get seasonMetricSkillUps;

  /// No description provided for @seasonMetricQuestsCompleted.
  ///
  /// In en, this message translates to:
  /// **'Quests Completed'**
  String get seasonMetricQuestsCompleted;

  /// No description provided for @seasonMetricQuestsFailed.
  ///
  /// In en, this message translates to:
  /// **'Quests Failed'**
  String get seasonMetricQuestsFailed;

  /// No description provided for @seasonMetricMilestones.
  ///
  /// In en, this message translates to:
  /// **'Milestones'**
  String get seasonMetricMilestones;

  /// No description provided for @seasonValueTimes.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 time} other{{count} times}}'**
  String seasonValueTimes(int count);

  /// No description provided for @seasonValueHarvest.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 time} other{{count} times}} · {quantity, plural, =1{1 item} other{{quantity} items}}'**
  String seasonValueHarvest(int count, int quantity);

  /// No description provided for @seasonValueTreePlantingClause.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{planted 1 time} other{planted {count} times}}'**
  String seasonValueTreePlantingClause(int count);

  /// No description provided for @seasonValueTreeChoppedClause.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{chopped 1 tree} other{chopped {count} trees}}'**
  String seasonValueTreeChoppedClause(int count);

  /// No description provided for @seasonValueAnimalPettedClause.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{petted 1 animal} other{petted animals {count} times}}'**
  String seasonValueAnimalPettedClause(int count);

  /// No description provided for @seasonValueAnimalProduceClause.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{collected produce 1 time} other{collected produce {count} times}}'**
  String seasonValueAnimalProduceClause(int count);

  /// No description provided for @seasonValueTillageClause.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{tilled 1 tile} other{tilled {count} tiles}}'**
  String seasonValueTillageClause(int count);

  /// No description provided for @seasonValueWateringClause.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{watered 1 tile} other{watered {count} tiles}}'**
  String seasonValueWateringClause(int count);

  /// No description provided for @seasonValueFertilizingClause.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{fertilized 1 time} other{fertilized {count} times}}'**
  String seasonValueFertilizingClause(int count);

  /// No description provided for @seasonValueArtisanClause.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{collected artisan goods 1 time} other{collected artisan goods {count} times}}'**
  String seasonValueArtisanClause(int count);

  /// No description provided for @seasonValueCraftClause.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{crafted 1 time} other{crafted {count} times}}'**
  String seasonValueCraftClause(int count);

  /// No description provided for @seasonValueCookClause.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{cooked 1 time} other{cooked {count} times}}'**
  String seasonValueCookClause(int count);

  /// No description provided for @seasonValueMonsters.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 monster} other{{count} monsters}}'**
  String seasonValueMonsters(int count);

  /// No description provided for @seasonValueMineFloor.
  ///
  /// In en, this message translates to:
  /// **'Floor {floor}'**
  String seasonValueMineFloor(int floor);

  /// No description provided for @seasonValueGifts.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 gift} other{{count} gifts}}'**
  String seasonValueGifts(int count);

  /// No description provided for @seasonValueFriendshipGain.
  ///
  /// In en, this message translates to:
  /// **'+{points}'**
  String seasonValueFriendshipGain(int points);

  /// No description provided for @seasonValueFriendshipLoss.
  ///
  /// In en, this message translates to:
  /// **'-{points}'**
  String seasonValueFriendshipLoss(int points);

  /// No description provided for @seasonValueFriendshipMixed.
  ///
  /// In en, this message translates to:
  /// **'+{gain} / -{loss}'**
  String seasonValueFriendshipMixed(int gain, int loss);

  /// No description provided for @seasonValuePurchase.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 purchase} other{{count} purchases}} · spent {gold}g'**
  String seasonValuePurchase(int count, String gold);

  /// No description provided for @seasonValueSale.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 sale} other{{count} sales}} · earned {gold}g'**
  String seasonValueSale(int count, String gold);

  /// No description provided for @seasonValueNetIncome.
  ///
  /// In en, this message translates to:
  /// **'net income +{gold}g'**
  String seasonValueNetIncome(String gold);

  /// No description provided for @seasonValueNetExpense.
  ///
  /// In en, this message translates to:
  /// **'net expense {gold}g'**
  String seasonValueNetExpense(String gold);

  /// No description provided for @seasonValueBalanced.
  ///
  /// In en, this message translates to:
  /// **'balanced'**
  String get seasonValueBalanced;

  /// No description provided for @seasonGoldAmount.
  ///
  /// In en, this message translates to:
  /// **'{amount}g'**
  String seasonGoldAmount(String amount);

  /// No description provided for @seasonValueFishingCaught.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{caught 1 fish} other{caught {count} fish}}'**
  String seasonValueFishingCaught(int count);

  /// No description provided for @seasonValueFishingAttempts.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{tried 1 time} other{tried {count} times}}'**
  String seasonValueFishingAttempts(int count);

  /// No description provided for @seasonValueMuseum.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 item} other{{count} items}}'**
  String seasonValueMuseum(int count);

  /// No description provided for @seasonValueDigClause.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{dug 1 time} other{dug {count} times}}'**
  String seasonValueDigClause(int count);

  /// No description provided for @seasonValueTrashClause.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{searched 1 trash can} other{searched {count} trash cans}}'**
  String seasonValueTrashClause(int count);

  /// No description provided for @seasonValueQuests.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 quest} other{{count} quests}}'**
  String seasonValueQuests(int count);

  /// No description provided for @seasonValueMilestones.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 milestone} other{{count} milestones}}'**
  String seasonValueMilestones(int count);

  /// No description provided for @seasonClauseHarvest.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{harvested 1 time} other{harvested {count} times}} for {quantity, plural, =1{1 item} other{{quantity} items}}'**
  String seasonClauseHarvest(int count, int quantity);

  /// No description provided for @seasonClauseAnimals.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{tended to 1 animal} other{tended to animals {count} times}}'**
  String seasonClauseAnimals(int count);

  /// No description provided for @seasonClauseFarmingGeneral.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{did 1 farm task} other{did {count} farm tasks}}'**
  String seasonClauseFarmingGeneral(int count);

  /// No description provided for @seasonClauseOreMined.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{mined 1 time} other{mined {count} times}}'**
  String seasonClauseOreMined(int count);

  /// No description provided for @seasonClauseMonsters.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{defeated 1 monster} other{defeated {count} monsters}}'**
  String seasonClauseMonsters(int count);

  /// No description provided for @seasonClauseMineDepth.
  ///
  /// In en, this message translates to:
  /// **'reached mine floor {floor}'**
  String seasonClauseMineDepth(int floor);

  /// No description provided for @seasonClauseBombs.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{used 1 bomb} other{used {count} bombs}}'**
  String seasonClauseBombs(int count);

  /// No description provided for @seasonClauseMiningGeneral.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{had 1 mining trip} other{had {count} mining trips}}'**
  String seasonClauseMiningGeneral(int count);

  /// No description provided for @seasonClauseSocial.
  ///
  /// In en, this message translates to:
  /// **'{npcCount, plural, =1{interacted with 1 villager} other{interacted with {npcCount} villagers}}'**
  String seasonClauseSocial(int npcCount);

  /// No description provided for @seasonClauseSocialWithGifts.
  ///
  /// In en, this message translates to:
  /// **'{npcCount, plural, =1{interacted with 1 villager} other{interacted with {npcCount} villagers}} and gave {gifts, plural, =1{1 gift} other{{gifts} gifts}}'**
  String seasonClauseSocialWithGifts(int npcCount, int gifts);

  /// No description provided for @seasonClauseSocialFallback.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{had 1 village interaction} other{had {count} village interactions}}'**
  String seasonClauseSocialFallback(int count);

  /// No description provided for @seasonClausePurchases.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{bought items 1 time} other{bought items {count} times}} for {gold}g'**
  String seasonClausePurchases(int count, String gold);

  /// No description provided for @seasonClauseSales.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{sold items 1 time} other{sold items {count} times}} for {gold}g'**
  String seasonClauseSales(int count, String gold);

  /// No description provided for @seasonClauseNetIncome.
  ///
  /// In en, this message translates to:
  /// **'net gold income +{gold}g'**
  String seasonClauseNetIncome(String gold);

  /// No description provided for @seasonClauseNetExpense.
  ///
  /// In en, this message translates to:
  /// **'net gold expense {gold}g'**
  String seasonClauseNetExpense(String gold);

  /// No description provided for @seasonClauseNetBalanced.
  ///
  /// In en, this message translates to:
  /// **'gold income and spending balanced'**
  String get seasonClauseNetBalanced;

  /// No description provided for @seasonClauseFishing.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{caught 1 fish} other{caught {count} fish}}'**
  String seasonClauseFishing(int count);

  /// No description provided for @seasonClauseFishingAttempts.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{tried fishing 1 time} other{tried fishing {count} times}}'**
  String seasonClauseFishingAttempts(int count);

  /// No description provided for @seasonClauseForaging.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{gathered forage 1 time} other{gathered forage {count} times}}'**
  String seasonClauseForaging(int count);

  /// No description provided for @seasonClauseMuseum.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{donated 1 item} other{donated {count} items}} to the museum'**
  String seasonClauseMuseum(int count);

  /// No description provided for @seasonClauseExplorationGeneral.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{explored and gathered 1 time} other{explored and gathered {count} times}}'**
  String seasonClauseExplorationGeneral(int count);

  /// No description provided for @seasonClauseSkillUps.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{gained 1 skill level} other{gained {count} skill levels}}'**
  String seasonClauseSkillUps(int count);

  /// No description provided for @seasonClauseQuests.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{completed 1 quest} other{completed {count} quests}}'**
  String seasonClauseQuests(int count);

  /// No description provided for @seasonClauseMilestones.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{reached 1 milestone} other{reached {count} milestones}}'**
  String seasonClauseMilestones(int count);

  /// No description provided for @seasonClauseGrowthGeneral.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{made 1 step forward} other{made {count} steps forward}}'**
  String seasonClauseGrowthGeneral(int count);

  /// No description provided for @seasonHighlightFirstHarvest.
  ///
  /// In en, this message translates to:
  /// **'First crop harvest'**
  String get seasonHighlightFirstHarvest;

  /// No description provided for @seasonHighlightFirstHarvestItem.
  ///
  /// In en, this message translates to:
  /// **'First crop harvest: {item}'**
  String seasonHighlightFirstHarvestItem(String item);

  /// No description provided for @seasonHighlightFirstMine.
  ///
  /// In en, this message translates to:
  /// **'First trip into the mines'**
  String get seasonHighlightFirstMine;

  /// No description provided for @seasonHighlightFirstFish.
  ///
  /// In en, this message translates to:
  /// **'First fish caught'**
  String get seasonHighlightFirstFish;

  /// No description provided for @seasonHighlightFirstFishItem.
  ///
  /// In en, this message translates to:
  /// **'First fish caught: {item}'**
  String seasonHighlightFirstFishItem(String item);

  /// No description provided for @seasonHighlightFirstMuseum.
  ///
  /// In en, this message translates to:
  /// **'First museum donation'**
  String get seasonHighlightFirstMuseum;

  /// No description provided for @seasonHighlightFirstMuseumItem.
  ///
  /// In en, this message translates to:
  /// **'First museum donation: {item}'**
  String seasonHighlightFirstMuseumItem(String item);

  /// No description provided for @seasonHighlightFirstQuest.
  ///
  /// In en, this message translates to:
  /// **'Completed your first quest'**
  String get seasonHighlightFirstQuest;

  /// No description provided for @seasonHighlightSkill.
  ///
  /// In en, this message translates to:
  /// **'{skill} reached level {level}'**
  String seasonHighlightSkill(String skill, int level);

  /// No description provided for @seasonHighlightSkillWithProfession.
  ///
  /// In en, this message translates to:
  /// **'{skill} reached level {level}, unlocking the {profession} profession'**
  String seasonHighlightSkillWithProfession(
    String skill,
    int level,
    String profession,
  );

  /// No description provided for @seasonHighlightSkillFallback.
  ///
  /// In en, this message translates to:
  /// **'A skill leveled up'**
  String get seasonHighlightSkillFallback;

  /// No description provided for @seasonHighlightMilestoneBundle.
  ///
  /// In en, this message translates to:
  /// **'Completed the bundle {name}'**
  String seasonHighlightMilestoneBundle(String name);

  /// No description provided for @seasonHighlightMilestoneArea.
  ///
  /// In en, this message translates to:
  /// **'Restored the Community Center area {name}'**
  String seasonHighlightMilestoneArea(String name);

  /// No description provided for @seasonHighlightMilestoneProject.
  ///
  /// In en, this message translates to:
  /// **'Reached the Joja milestone {name}'**
  String seasonHighlightMilestoneProject(String name);

  /// No description provided for @seasonHighlightMilestone.
  ///
  /// In en, this message translates to:
  /// **'Reached an important milestone'**
  String get seasonHighlightMilestone;

  /// No description provided for @seasonHighlightSpecialOrder.
  ///
  /// In en, this message translates to:
  /// **'Completed the special order {name}'**
  String seasonHighlightSpecialOrder(String name);

  /// No description provided for @seasonHighlightSpecialOrderFallback.
  ///
  /// In en, this message translates to:
  /// **'Completed a special order'**
  String get seasonHighlightSpecialOrderFallback;

  /// No description provided for @seasonNpcSummary.
  ///
  /// In en, this message translates to:
  /// **'You interacted with {npcCount, plural, =1{1 villager} other{{npcCount} villagers}} and gave {giftCount, plural, =1{1 gift} other{{giftCount} gifts}} this season.'**
  String seasonNpcSummary(int npcCount, int giftCount);

  /// No description provided for @seasonNpcSummaryFallback.
  ///
  /// In en, this message translates to:
  /// **'You logged {interactions, plural, =1{1 village interaction} other{{interactions} village interactions}} and gave {gifts, plural, =1{1 gift} other{{gifts} gifts}} this season.'**
  String seasonNpcSummaryFallback(int interactions, int gifts);

  /// No description provided for @seasonNpcSummaryEmpty.
  ///
  /// In en, this message translates to:
  /// **'No villager interactions this season yet.'**
  String get seasonNpcSummaryEmpty;

  /// No description provided for @seasonNpcGrowthTitle.
  ///
  /// In en, this message translates to:
  /// **'Most Friendship Gained'**
  String get seasonNpcGrowthTitle;

  /// No description provided for @seasonNpcDeclineTitle.
  ///
  /// In en, this message translates to:
  /// **'Relationships That Declined'**
  String get seasonNpcDeclineTitle;

  /// No description provided for @seasonNpcGrowthEmpty.
  ///
  /// In en, this message translates to:
  /// **'No villagers gained friendship this season.'**
  String get seasonNpcGrowthEmpty;

  /// No description provided for @seasonNpcDeclineEmpty.
  ///
  /// In en, this message translates to:
  /// **'No relationships declined this season.'**
  String get seasonNpcDeclineEmpty;

  /// No description provided for @seasonNpcPositiveChange.
  ///
  /// In en, this message translates to:
  /// **'+{points} friendship'**
  String seasonNpcPositiveChange(int points);

  /// No description provided for @seasonNpcNegativeChange.
  ///
  /// In en, this message translates to:
  /// **'-{points} friendship'**
  String seasonNpcNegativeChange(int points);

  /// No description provided for @eventTypeNpcHeartEvent.
  ///
  /// In en, this message translates to:
  /// **'NPC Heart Event'**
  String get eventTypeNpcHeartEvent;

  /// No description provided for @timelineGroupHeartEvent.
  ///
  /// In en, this message translates to:
  /// **'Heart Event'**
  String get timelineGroupHeartEvent;

  /// No description provided for @heartEventNpcLabel.
  ///
  /// In en, this message translates to:
  /// **'{name} ({level, plural, =1{1 heart} other{{level} hearts}})'**
  String heartEventNpcLabel(String name, int level);

  /// No description provided for @heartEventSingle.
  ///
  /// In en, this message translates to:
  /// **'Shared a {level}-heart event with {name}'**
  String heartEventSingle(String name, int level);

  /// No description provided for @heartEventMulti.
  ///
  /// In en, this message translates to:
  /// **'Heart event: {names}'**
  String heartEventMulti(String names);

  /// No description provided for @heartEventFallback.
  ///
  /// In en, this message translates to:
  /// **'Logged {count, plural, =1{1 heart event} other{{count} heart events}}'**
  String heartEventFallback(int count);

  /// No description provided for @dailyMemoryDetailHeartEvent.
  ///
  /// In en, this message translates to:
  /// **'Experienced {count, plural, =1{1 heart event} other{{count} heart events}}.'**
  String dailyMemoryDetailHeartEvent(int count);

  /// No description provided for @seasonMetricHeartEvents.
  ///
  /// In en, this message translates to:
  /// **'Heart Events'**
  String get seasonMetricHeartEvents;

  /// No description provided for @seasonClauseHeartEvents.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{experienced 1 heart event} other{experienced {count} heart events}}'**
  String seasonClauseHeartEvents(int count);

  /// No description provided for @seasonHighlightFirstHeartEvent.
  ///
  /// In en, this message translates to:
  /// **'First heart event: shared a {level}-heart event with {name}'**
  String seasonHighlightFirstHeartEvent(String name, int level);

  /// No description provided for @seasonHighlightFirstHeartEventMulti.
  ///
  /// In en, this message translates to:
  /// **'First heart event: {names}'**
  String seasonHighlightFirstHeartEventMulti(String names);

  /// No description provided for @eventTypePlayerOutfitChanged.
  ///
  /// In en, this message translates to:
  /// **'Player Outfit Changed'**
  String get eventTypePlayerOutfitChanged;

  /// No description provided for @eventTypeTvWatched.
  ///
  /// In en, this message translates to:
  /// **'TV Watched'**
  String get eventTypeTvWatched;

  /// No description provided for @eventTypeHomeDecoration.
  ///
  /// In en, this message translates to:
  /// **'Home Decoration'**
  String get eventTypeHomeDecoration;

  /// No description provided for @eventTypePhoneCall.
  ///
  /// In en, this message translates to:
  /// **'Phone Call'**
  String get eventTypePhoneCall;

  /// No description provided for @eventTypeCalendarViewed.
  ///
  /// In en, this message translates to:
  /// **'Calendar Viewed'**
  String get eventTypeCalendarViewed;

  /// No description provided for @activityOverviewLeisure.
  ///
  /// In en, this message translates to:
  /// **'Spent the day enjoying the little things'**
  String get activityOverviewLeisure;

  /// No description provided for @activitySecondaryLeisure.
  ///
  /// In en, this message translates to:
  /// **'leisure time'**
  String get activitySecondaryLeisure;

  /// No description provided for @dailyMemoryLeisureOutfitClause.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{changed outfit 1 time} other{changed outfit {count} times}}'**
  String dailyMemoryLeisureOutfitClause(int count);

  /// No description provided for @dailyMemoryLeisureTvClause.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{watched TV 1 time} other{watched TV {count} times}}'**
  String dailyMemoryLeisureTvClause(int count);

  /// No description provided for @dailyMemoryLeisureHomeDecorationClause.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{decorated the home 1 time} other{decorated the home {count} times}}'**
  String dailyMemoryLeisureHomeDecorationClause(int count);

  /// No description provided for @dailyMemoryLeisureCalendarClause.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{checked the calendar 1 time} other{checked the calendar {count} times}}'**
  String dailyMemoryLeisureCalendarClause(int count);

  /// No description provided for @dailyMemoryDetailPhoneCall.
  ///
  /// In en, this message translates to:
  /// **'Made or received {count, plural, =1{1 phone call} other{{count} phone calls}}.'**
  String dailyMemoryDetailPhoneCall(int count);

  /// No description provided for @timelineGroupOutfitChange.
  ///
  /// In en, this message translates to:
  /// **'Outfit Change'**
  String get timelineGroupOutfitChange;

  /// No description provided for @timelineGroupTvWatching.
  ///
  /// In en, this message translates to:
  /// **'Watching TV'**
  String get timelineGroupTvWatching;

  /// No description provided for @timelineGroupHomeDecoration.
  ///
  /// In en, this message translates to:
  /// **'Home Decorating'**
  String get timelineGroupHomeDecoration;

  /// No description provided for @timelineGroupPhoneCall.
  ///
  /// In en, this message translates to:
  /// **'Phone Calls'**
  String get timelineGroupPhoneCall;

  /// No description provided for @timelineGroupCalendarViewing.
  ///
  /// In en, this message translates to:
  /// **'Calendar Check'**
  String get timelineGroupCalendarViewing;

  /// No description provided for @dailyMemoryTimelineTvWithPrograms.
  ///
  /// In en, this message translates to:
  /// **'Watched TV {count, plural, =1{1 time} other{{count} times}}: {programs}'**
  String dailyMemoryTimelineTvWithPrograms(int count, String programs);

  /// No description provided for @dailyMemoryTimelineHomeDecorationWithItems.
  ///
  /// In en, this message translates to:
  /// **'Decorated the home {count, plural, =1{1 time} other{{count} times}}: {items}'**
  String dailyMemoryTimelineHomeDecorationWithItems(int count, String items);

  /// No description provided for @dailyMemoryPhoneCallOutgoingNpc.
  ///
  /// In en, this message translates to:
  /// **'Called {npc}: {action}'**
  String dailyMemoryPhoneCallOutgoingNpc(String npc, String action);

  /// No description provided for @dailyMemoryPhoneCallOutgoing.
  ///
  /// In en, this message translates to:
  /// **'Outgoing call: {action}'**
  String dailyMemoryPhoneCallOutgoing(String action);

  /// No description provided for @dailyMemoryPhoneCallIncomingNpc.
  ///
  /// In en, this message translates to:
  /// **'Call from {npc}: {action}'**
  String dailyMemoryPhoneCallIncomingNpc(String npc, String action);

  /// No description provided for @dailyMemoryPhoneCallIncoming.
  ///
  /// In en, this message translates to:
  /// **'Incoming call: {action}'**
  String dailyMemoryPhoneCallIncoming(String action);

  /// No description provided for @dailyMemoryPhoneCallSummary.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 call} other{{count} calls}}: {details}'**
  String dailyMemoryPhoneCallSummary(int count, String details);

  /// No description provided for @dailyMemoryPhoneCallDetailSeparator.
  ///
  /// In en, this message translates to:
  /// **'; '**
  String get dailyMemoryPhoneCallDetailSeparator;

  /// No description provided for @tvProgramWeather.
  ///
  /// In en, this message translates to:
  /// **'Weather Forecast'**
  String get tvProgramWeather;

  /// No description provided for @tvProgramFortune.
  ///
  /// In en, this message translates to:
  /// **'Fortune Teller'**
  String get tvProgramFortune;

  /// No description provided for @tvProgramLivinOffTheLand.
  ///
  /// In en, this message translates to:
  /// **'Livin\' Off the Land'**
  String get tvProgramLivinOffTheLand;

  /// No description provided for @tvProgramQueenOfSauce.
  ///
  /// In en, this message translates to:
  /// **'The Queen of Sauce'**
  String get tvProgramQueenOfSauce;

  /// No description provided for @tvProgramFishing.
  ///
  /// In en, this message translates to:
  /// **'Fishing'**
  String get tvProgramFishing;

  /// No description provided for @tvProgramCursedDoll.
  ///
  /// In en, this message translates to:
  /// **'???'**
  String get tvProgramCursedDoll;

  /// No description provided for @tvProgramGreenRain.
  ///
  /// In en, this message translates to:
  /// **'Green Rain Static'**
  String get tvProgramGreenRain;

  /// No description provided for @phoneActionCheckShopStock.
  ///
  /// In en, this message translates to:
  /// **'Check shop stock'**
  String get phoneActionCheckShopStock;

  /// No description provided for @phoneActionHouseUpgradeCost.
  ///
  /// In en, this message translates to:
  /// **'Check house upgrade costs'**
  String get phoneActionHouseUpgradeCost;

  /// No description provided for @phoneActionBuildingUpgradeCost.
  ///
  /// In en, this message translates to:
  /// **'Check building upgrade costs'**
  String get phoneActionBuildingUpgradeCost;

  /// No description provided for @phoneActionToolUpgradeCost.
  ///
  /// In en, this message translates to:
  /// **'Check tool upgrade costs'**
  String get phoneActionToolUpgradeCost;

  /// No description provided for @phoneActionAnimalPrices.
  ///
  /// In en, this message translates to:
  /// **'Check animal prices'**
  String get phoneActionAnimalPrices;

  /// No description provided for @phoneActionSaloon.
  ///
  /// In en, this message translates to:
  /// **'Ask about hours and today\'s menu'**
  String get phoneActionSaloon;

  /// No description provided for @phoneActionAdventureGuild.
  ///
  /// In en, this message translates to:
  /// **'Recover lost mine items'**
  String get phoneActionAdventureGuild;

  /// No description provided for @phoneActionIncoming0.
  ///
  /// In en, this message translates to:
  /// **'Ask if the farm has pigs'**
  String get phoneActionIncoming0;

  /// No description provided for @phoneActionIncoming1.
  ///
  /// In en, this message translates to:
  /// **'Check in on the farm'**
  String get phoneActionIncoming1;

  /// No description provided for @phoneActionIncoming2.
  ///
  /// In en, this message translates to:
  /// **'Thank you and promote the shop'**
  String get phoneActionIncoming2;

  /// No description provided for @phoneActionIncoming3.
  ///
  /// In en, this message translates to:
  /// **'Unintelligible recorded message'**
  String get phoneActionIncoming3;

  /// No description provided for @phoneActionIncoming4.
  ///
  /// In en, this message translates to:
  /// **'Thank you for the sauce'**
  String get phoneActionIncoming4;

  /// No description provided for @phoneActionIncoming5.
  ///
  /// In en, this message translates to:
  /// **'Hat sales pitch'**
  String get phoneActionIncoming5;

  /// No description provided for @phoneActionIncoming6.
  ///
  /// In en, this message translates to:
  /// **'Eerie whispers'**
  String get phoneActionIncoming6;

  /// No description provided for @phoneActionIncoming7.
  ///
  /// In en, this message translates to:
  /// **'Joja refund scam'**
  String get phoneActionIncoming7;

  /// No description provided for @seasonDomainLeisure.
  ///
  /// In en, this message translates to:
  /// **'Leisure & Home'**
  String get seasonDomainLeisure;

  /// No description provided for @seasonMetricOutfitChanges.
  ///
  /// In en, this message translates to:
  /// **'Outfit Changes'**
  String get seasonMetricOutfitChanges;

  /// No description provided for @seasonMetricTvWatched.
  ///
  /// In en, this message translates to:
  /// **'TV Watched'**
  String get seasonMetricTvWatched;

  /// No description provided for @seasonMetricHomeDecorations.
  ///
  /// In en, this message translates to:
  /// **'Home Decorating'**
  String get seasonMetricHomeDecorations;

  /// No description provided for @seasonMetricCalendarViewed.
  ///
  /// In en, this message translates to:
  /// **'Calendar Checks'**
  String get seasonMetricCalendarViewed;

  /// No description provided for @seasonMetricPhoneCalls.
  ///
  /// In en, this message translates to:
  /// **'Phone Calls'**
  String get seasonMetricPhoneCalls;

  /// No description provided for @seasonClausePhoneCalls.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{made or received 1 phone call} other{made or received {count} phone calls}}'**
  String seasonClausePhoneCalls(int count);

  /// No description provided for @seasonClauseOutfitChanges.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{changed outfits 1 time} other{changed outfits {count} times}}'**
  String seasonClauseOutfitChanges(int count);

  /// No description provided for @seasonClauseTvWatched.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{watched TV 1 time} other{watched TV {count} times}}'**
  String seasonClauseTvWatched(int count);

  /// No description provided for @seasonClauseHomeDecorations.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{decorated the home 1 time} other{decorated the home {count} times}}'**
  String seasonClauseHomeDecorations(int count);

  /// No description provided for @seasonClauseCalendarViewed.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{checked the calendar 1 time} other{checked the calendar {count} times}}'**
  String seasonClauseCalendarViewed(int count);

  /// No description provided for @homeSaveGameTimeLabel.
  ///
  /// In en, this message translates to:
  /// **'Game Time'**
  String get homeSaveGameTimeLabel;

  /// No description provided for @homeSaveRealTimeLabel.
  ///
  /// In en, this message translates to:
  /// **'Real Time'**
  String get homeSaveRealTimeLabel;

  /// No description provided for @homeSaveGameTime.
  ///
  /// In en, this message translates to:
  /// **'{season} {day}, Y{year} {time}'**
  String homeSaveGameTime(int year, String season, int day, String time);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'zh'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
