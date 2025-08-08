import 'package:json_annotation/json_annotation.dart';
part 'productdetail.g.dart';

@JsonSerializable()
class ProductDetails {
  String productName;
  String productPrice;


  ProductDetails({
    required this.productName,
    required this.productPrice,
  });
  factory ProductDetails.fromJson(Map<String,dynamic> json)=>_$ProductDetailsFromJson(json);

  Map<String, dynamic> toJson() =>_$ProductDetailsToJson(this);
}