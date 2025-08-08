import 'package:json_annotation/json_annotation.dart';
part 'utensil_item.g.dart';

@JsonSerializable()
class UtensilItem {
  String  name, type;
  int quantity;


  UtensilItem({required this.name, required this.type,required  this.quantity});

  factory UtensilItem.fromJson(Map<String,dynamic> json)=>_$UtensilItemFromJson(json);

  Map<String, dynamic> toJson() =>_$UtensilItemToJson(this);
}