import 'package:json_annotation/json_annotation.dart';
part 'inventory_item.g.dart';

@JsonSerializable()
class InventoryItem {
  String  name, type,category,lastEdited;
  int itemWeightType;
  num weight, minimumWeight;

  DateTime expiry;

  InventoryItem({required this.name, required this.type, required this.weight, required this.expiry,required this.lastEdited,
    required this.minimumWeight, required this.category, required  this.itemWeightType});

  factory InventoryItem.fromJson(Map<String,dynamic> json)=>_$InventoryItemFromJson(json);

  Map<String, dynamic> toJson() =>_$InventoryItemToJson(this);
}