import 'package:flutter/material.dart';
import 'package:stardew_valley_life_log_app/features/home/domain/entities/life_log_event.dart';
import 'package:stardew_valley_life_log_app/features/home/domain/entities/life_log_event_detail.dart';
import 'package:stardew_valley_life_log_app/features/home/presentation/life_log_localization.dart';
import 'package:stardew_valley_life_log_app/l10n/app_localizations.dart';

/// 单条游戏日志卡片：展示公共事件字段与详情内容。
class LifeLogEventCard extends StatelessWidget {
  const LifeLogEventCard({super.key, required this.event});

  final LifeLogEvent event;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Expanded(
                  child: Text(
                    lifeLogEventTypeLabel(l10n, event.eventType),
                    style: textTheme.titleMedium,
                  ),
                ),
                if (event.category.isNotEmpty)
                  Text(
                    lifeLogCategoryLabel(l10n, event.category),
                    style: textTheme.bodySmall,
                  ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              '${event.gameDay} ${event.gameTime}',
              style: textTheme.bodyMedium,
            ),
            if (event.locationName != null && event.locationName!.isNotEmpty)
              _InfoRow(label: l10n.labelLocation, value: event.locationName!),
            if (event.tileX != null || event.tileY != null)
              _InfoRow(
                label: l10n.labelCoordinates,
                value: '(${event.tileX ?? '-'}, ${event.tileY ?? '-'})',
              ),
            if (event.saveId.isNotEmpty)
              _InfoRow(label: l10n.labelSaveId, value: event.saveId),
            if (event.whichFarm.isNotEmpty)
              _InfoRow(label: l10n.labelFarmType, value: event.whichFarm),
            const Divider(height: 16),
            ..._buildDetail(l10n, event.detail),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildDetail(AppLocalizations l10n, LifeLogEventDetail? detail) {
    final List<Widget> children = <Widget>[];

    void addField(String label, String? value) {
      if (value == null || value.isEmpty) {
        return;
      }
      children.add(_InfoRow(label: label, value: value));
    }

    void addList(String label, List<String> items) {
      if (items.isEmpty) {
        return;
      }
      children.add(_ListSection(label: label, items: items));
    }

    if (detail == null) {
      children.add(Text(l10n.labelNoDetail));
      return children;
    }

    switch (detail) {
      case NpcDialogueEventDetail d:
        addField(l10n.labelNpc, d.npcDisplayName);
        addField(l10n.labelDialogue, d.dialogueText);

      case HoeDiggingEventDetail d:
        addField(l10n.labelHoeLevel, d.hoeLevel.toString());
        addField(l10n.labelStaminaCost, _formatNumber(d.staminaCost));
        addField(l10n.labelCharged, lifeLogBoolLabel(l10n, d.isCharged));
        addList(
          l10n.labelDrops,
          d.drops
              .map((LifeLogItemEntry item) => _formatItem(l10n, item))
              .toList(),
        );

      case ItemPurchasedEventDetail d:
        addField(l10n.labelItem, d.itemName);
        addField(l10n.labelQuantity, d.quantity.toString());
        addField(l10n.labelQuality, lifeLogQualityLabel(l10n, d.quality));
        addField(l10n.labelUnitPrice, d.unitPrice.toString());
        addField(l10n.labelTotalPrice, d.totalPrice.toString());
        addField(l10n.labelShop, d.shopName);

      case ItemSoldEventDetail d:
        addField(l10n.labelItem, d.itemName);
        addField(l10n.labelQuantity, d.quantity.toString());
        addField(l10n.labelQuality, lifeLogQualityLabel(l10n, d.quality));
        addField(l10n.labelUnitPrice, d.unitPrice.toString());
        addField(l10n.labelTotalPrice, d.totalPrice.toString());
        addField(l10n.labelChannel, lifeLogChannelLabel(l10n, d.channel));
        addField(l10n.labelShop, d.shopName);

      case TrashCanSearchEventDetail d:
        addField(l10n.labelTrashCan, d.trashCanId);
        if (d.itemName != null) {
          addField(
            l10n.labelFoundItem,
            '${d.itemName} ×${d.quantity} · '
            '${l10n.labelQuality} ${lifeLogQualityLabel(l10n, d.quality)}',
          );
        }
        addField(
          l10n.labelMegaSuccess,
          lifeLogBoolLabel(l10n, d.isMegaSuccess),
        );
        addField(
          l10n.labelDoubleMegaSuccess,
          lifeLogBoolLabel(l10n, d.isDoubleMegaSuccess),
        );
        addField(l10n.labelWitness, d.witnessNpcName);
        if (d.friendshipChange != null) {
          addField(
            l10n.labelFriendshipChange,
            _formatSigned(d.friendshipChange!),
          );
        }

      case CropPlantingEventDetail d:
        addField(l10n.labelSeed, d.seedName);
        addField(l10n.labelGardenPot, lifeLogBoolLabel(l10n, d.isGardenPot));

      case TreePlantingEventDetail d:
        addField(l10n.labelItem, d.itemName);
        addField(l10n.labelGardenPot, lifeLogBoolLabel(l10n, d.isGardenPot));

      case GrassPlantingEventDetail d:
        addField(l10n.labelItem, d.itemName);

      case CropHarvestEventDetail d:
        addField(
          l10n.labelHarvestType,
          lifeLogHarvestTypeLabel(l10n, d.harvestType),
        );
        addField(l10n.labelItem, d.itemName);
        addField(l10n.labelQuantity, d.quantity.toString());
        addField(l10n.labelQuality, lifeLogQualityLabel(l10n, d.quality));

      case FishCaughtEventDetail d:
        addField(l10n.labelItem, d.itemName);
        addField(l10n.labelQuantity, d.quantity.toString());
        addField(l10n.labelQuality, lifeLogQualityLabel(l10n, d.quality));
        if (d.fishSize != null) {
          addField(l10n.labelFishSize, '${d.fishSize} cm');
        }
        addField(l10n.labelPerfect, lifeLogBoolLabel(l10n, d.isPerfect));
        addField(l10n.labelTreasure, lifeLogBoolLabel(l10n, d.hasTreasure));
        if (d.durationSeconds != null) {
          addField(
            l10n.labelDurationSeconds,
            _formatNumber(d.durationSeconds!),
          );
        }
        addList(
          l10n.labelTreasure,
          d.treasures
              .map((LifeLogItemEntry item) => _formatItem(l10n, item))
              .toList(),
        );

      case ForageCollectedEventDetail d:
        addField(l10n.labelItem, d.itemName);
        addField(l10n.labelQuantity, d.quantity.toString());
        addField(l10n.labelQuality, lifeLogQualityLabel(l10n, d.quality));

      case TreeChoppedEventDetail d:
        addField(l10n.labelTreeType, d.treeType);
        addList(
          l10n.labelDrops,
          d.drops
              .map((LifeLogItemEntry item) => _formatItem(l10n, item))
              .toList(),
        );

      case OreMinedEventDetail d:
        addField(l10n.labelStoneType, d.stoneType);
        addField(l10n.labelPickaxeLevel, d.pickaxeLevel.toString());
        addList(
          l10n.labelDrops,
          d.drops
              .map((LifeLogItemEntry item) => _formatItem(l10n, item))
              .toList(),
        );

      case MuseumDonationEventDetail d:
        addField(l10n.labelDonationItem, d.itemName);
        addList(
          l10n.labelRewards,
          d.rewards
              .map(
                (LifeLogMuseumReward reward) =>
                    '${reward.rewardItemName ?? reward.rewardId} ×${reward.quantity}',
              )
              .toList(),
        );

      case QuestEventDetail d:
        addField(l10n.labelQuestName, d.questName);
        addField(l10n.labelQuestDescription, d.questDescription);
        addField(l10n.labelQuestObjective, d.currentObjective);
        addField(l10n.labelNpc, d.npcName);
        addField(l10n.labelStatus, lifeLogQuestStatusLabel(l10n, d.status));
        addList(
          l10n.labelRewards,
          d.rewards.map((LifeLogQuestReward reward) {
            final String name = reward.rewardName ?? reward.rewardId ?? '';
            final String type = lifeLogRewardTypeLabel(l10n, reward.rewardType);
            return '${name.isEmpty ? type : name} ×${reward.quantity}（$type）';
          }).toList(),
        );

      case ItemCraftedEventDetail d:
        addField(l10n.labelItem, d.itemName);
        addField(l10n.labelQuantity, d.quantity.toString());

      case ItemCookedEventDetail d:
        addField(l10n.labelItem, d.itemName);
        addField(l10n.labelQuantity, d.quantity.toString());

      case MonsterDefeatedEventDetail d:
        addField(l10n.labelMonster, d.monsterName);
        if (d.floorLevel != null) {
          addField(l10n.labelFloorLevel, d.floorLevel.toString());
        }
        addField(l10n.labelWeapon, d.weapon);
        if (d.weaponLevel > 0) {
          addField(l10n.labelWeaponLevel, d.weaponLevel.toString());
        }
        addList(
          l10n.labelDrops,
          d.drops
              .map((LifeLogItemEntry item) => _formatItem(l10n, item))
              .toList(),
        );

      case PlayerFaintedEventDetail d:
        if (d.floorLevel != null) {
          addField(l10n.labelFloorLevel, d.floorLevel.toString());
        }
        addField(l10n.labelMonster, d.monsterName);
        addField(l10n.labelStamina, _formatNumber(d.stamina));
        addField(l10n.labelHealth, d.health.toString());
        addList(
          l10n.labelLostItems,
          d.lostItems
              .map((LifeLogItemEntry item) => _formatItem(l10n, item))
              .toList(),
        );

      case MilestoneEventDetail d:
        addField(l10n.labelBundle, d.bundleName);
        addField(l10n.labelArea, d.areaName);
        addField(l10n.labelProject, d.projectName);
        addList(
          l10n.labelRewards,
          d.rewards.map((LifeLogMilestoneReward reward) {
            final String type = lifeLogRewardTypeLabel(l10n, reward.rewardType);
            return '${reward.rewardName} ×${reward.quantity}（$type，'
                '${l10n.labelQuality} ${lifeLogQualityLabel(l10n, reward.quality)}）';
          }).toList(),
        );

      case ArtisanGoodsHarvestEventDetail d:
        addField(l10n.labelItem, d.itemName);
        addField(l10n.labelQuantity, d.quantity.toString());
        addField(l10n.labelQuality, lifeLogQualityLabel(l10n, d.quality));
        addField(l10n.labelMachine, d.machineName);

      case AnimalPettedEventDetail d:
        addField(l10n.labelAnimalType, d.animalTypeName);
        addField(l10n.labelAnimal, d.animalName);
        addField(l10n.labelFriendshipBefore, d.friendshipBefore.toString());
        addField(l10n.labelFriendshipAfter, d.friendshipAfter.toString());

      case AnimalProduceCollectedEventDetail d:
        addField(l10n.labelItem, d.itemName);
        addField(l10n.labelQuantity, d.quantity.toString());
        addField(l10n.labelQuality, lifeLogQualityLabel(l10n, d.quality));
        addField(l10n.labelAnimalType, d.animalTypeName);
        addField(l10n.labelAnimal, d.animalName);

      case SkillLevelUpEventDetail d:
        addField(l10n.labelSkill, d.skillName);
        addField(l10n.labelLevel, '${d.levelBefore} → ${d.levelAfter}');
        addField(l10n.labelProfession, d.professionName);

      case BombExplodedEventDetail d:
        addField(l10n.labelBomb, d.bombName);
        addField(l10n.labelRadius, d.radius.toString());
        addList(
          l10n.labelDestroyedObjects,
          d.destroyedObjects
              .map(
                (LifeLogDestroyedObject object) =>
                    '${object.targetName} ×${object.quantity}（'
                    '${lifeLogTargetTypeLabel(l10n, object.targetType)}）',
              )
              .toList(),
        );
        addList(
          l10n.labelDrops,
          d.drops
              .map((LifeLogItemEntry item) => _formatItem(l10n, item))
              .toList(),
        );

      case NpcGiftEventDetail d:
        addField(l10n.labelNpc, d.npcName);
        addField(l10n.labelItem, d.itemName);
        addField(l10n.labelQuality, lifeLogQualityLabel(l10n, d.quality));
        addField(l10n.labelReaction, lifeLogReactionLabel(l10n, d.reaction));
        addField(l10n.labelResponse, d.responseText);

      case NpcFriendshipChangedEventDetail d:
        addField(l10n.labelNpc, d.npcName);
        addField(l10n.labelFriendshipBefore, d.friendshipBefore.toString());
        addField(l10n.labelFriendshipAfter, d.friendshipAfter.toString());
        addField(l10n.labelFriendshipChange, _formatSigned(d.friendshipChange));
        addField(
          l10n.labelChangeReason,
          lifeLogChangeReasonLabel(l10n, d.changeReason),
        );
    }

    return children;
  }

  static String _formatNumber(double value) {
    if (value == value.truncateToDouble()) {
      return value.toInt().toString();
    }
    return value.toString();
  }

  static String _formatSigned(int value) {
    return value > 0 ? '+$value' : value.toString();
  }

  static String _formatItem(AppLocalizations l10n, LifeLogItemEntry item) {
    final List<String> parts = <String>[
      item.itemName,
      '${l10n.labelQuantity} ${item.quantity}',
    ];
    if (item.quality != null) {
      parts.add(
        '${l10n.labelQuality} ${lifeLogQualityLabel(l10n, item.quality!)}',
      );
    }
    return parts.join(' · ');
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final TextStyle? labelStyle = Theme.of(context).textTheme.bodyMedium
        ?.copyWith(fontWeight: FontWeight.w500);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          SizedBox(width: 88, child: Text('$label:', style: labelStyle)),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }
}

class _ListSection extends StatelessWidget {
  const _ListSection({required this.label, required this.items});

  final String label;
  final List<String> items;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.only(top: 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            '$label:',
            style: textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w500),
          ),
          for (final String item in items)
            Padding(
              padding: const EdgeInsets.only(left: 12, top: 2),
              child: Text('· $item', style: textTheme.bodyMedium),
            ),
        ],
      ),
    );
  }
}
