import 'package:beans_and_greens/model/inventory_item.dart';
import 'package:flutter/material.dart';
import 'inventory_card_detail.dart';
import '../utilities/size_config.dart';

class InventoryCards extends StatelessWidget {
  final InventoryItem inventoryItem;
  final String inventoryKey;

  InventoryCards({required this.inventoryItem, required this.inventoryKey});

  Widget itemImage() {
    return new Container(
      alignment: FractionalOffset.topCenter,
      /*child: CachedNetworkImage(
        imageUrl:
            'https://images.unsplash.com/photo-1628613779039-7a71e2df81d5?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=926&q=80',
        */
      child: Image(
        image: AssetImage('assets/bandg.png'),
        width: SizeConfig.blockSizeHorizontal * 50,
        height: SizeConfig.blockSizeVertical * 8,
        fit: BoxFit.cover,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);
    return SizedBox(
      height: double.infinity,
      child: Container(
        padding: EdgeInsets.all(1.0),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(5.0),
          color: (inventoryItem.minimumWeight>inventoryItem.weight)?Colors.red:Colors.green,
          ),
        margin: EdgeInsets.all(3.0),
        child: Card(
          margin: EdgeInsets.all(1),
          borderOnForeground: false,
          clipBehavior: Clip.antiAlias,
          color: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(5.0),
          ),
          elevation: 5.0,
          child: InkWell(
            splashColor: Colors.blue,
            onTap: () {
              print(inventoryItem.name + ' was pressed');
              print(inventoryKey + ' was  inventory key');
              showDialog(
                context: context,
                builder: (BuildContext context) {
                  return new AlertDialog(
                    backgroundColor: Colors.white,
                    contentPadding: EdgeInsets.zero,
                    content: InventoryCardDetails(
                        inventoryItem: inventoryItem, inventoryKey: inventoryKey),
                  );
                },
              );
            },
            child: Stack(
              children: [
                itemImage(),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    new ListTile(
                      title: Text(
                        inventoryItem.name,
                        style: TextStyle(
                          fontFamily: 'Rubik',
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                          fontSize: SizeConfig.safeBlockHorizontal * 4.2),
                      ),
                      subtitle: Text(
                        'Weight: ${(inventoryItem.weight).toStringAsPrecision(2)} ',
                        style: TextStyle(
                          fontFamily: 'Rubik',
                          color: Colors.black,
                          fontSize: SizeConfig.safeBlockHorizontal * 4,
                        ),
                      ),
                    ),
                    ]
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
