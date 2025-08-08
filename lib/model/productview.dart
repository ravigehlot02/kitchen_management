import 'package:beans_and_greens/model/productdetail.dart';


class ProductViewModel {
  static List<ProductDetails> prod1 = [];

  static Future loadProducts() async {
    try {
      ///Object object = FirebaseDatabase.instance.ref("menu").once();
      ///List<ProductDetails> jsonString = ProductDetails.fromJson(object);
      ///Map parsedJson = json.decode(jsonString);
      ///var categoryJson = parsedJson['products'] as List;
      ///for (int i = 0; i < categoryJson.length; i++) {
      ///  print(Map<String, String>.from(categoryJson[i]));
     ///   prod.add(new ProductDetails.fromJson(Map<String,String>.from(categoryJson[i])));
     /// }
    } catch (e) {
      print(e);
    }
  }
}