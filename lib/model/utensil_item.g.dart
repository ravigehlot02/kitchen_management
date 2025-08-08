// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'utensil_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UtensilItem _$UtensilItemFromJson(Map<String, dynamic> json) => UtensilItem(
      name: json['name'] as String,
      type: json['type'] as String,
      quantity: json['quantity'] as int,
    );

Map<String, dynamic> _$UtensilItemToJson(UtensilItem instance) =>
    <String, dynamic>{
      'name': instance.name,
      'type': instance.type,
      'quantity': instance.quantity,
    };
