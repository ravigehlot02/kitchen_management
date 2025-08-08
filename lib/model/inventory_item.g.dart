// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'inventory_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

InventoryItem _$InventoryItemFromJson(Map<String, dynamic> json) =>
    InventoryItem(
      name: json['name'] as String,
      type: json['type'] as String,
      weight: json['weight'] as num,
      expiry: DateTime.parse(json['expiry'] as String),
      lastEdited: json['lastEdited'] as String,
      minimumWeight: json['minimumWeight'] as num,
      category: json['category'] as String,
      itemWeightType: json['itemWeightType'] as int,
    );

Map<String, dynamic> _$InventoryItemToJson(InventoryItem instance) =>
    <String, dynamic>{
      'name': instance.name,
      'type': instance.type,
      'category': instance.category,
      'lastEdited': instance.lastEdited,
      'itemWeightType': instance.itemWeightType,
      'weight': instance.weight,
      'minimumWeight': instance.minimumWeight,
      'expiry': instance.expiry.toIso8601String(),
    };
