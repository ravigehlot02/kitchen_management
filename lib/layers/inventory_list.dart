import 'dart:collection';
import 'package:beans_and_greens/model/inventory_item.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'drawer_content.dart';

class InventoryList extends StatefulWidget {
  InventoryList({Key? key, required this.title}): super(key: key);
  static const String routeName = '/InventoryList';
  final String title;

  @override
  _InventoryListState createState() => _InventoryListState();
}
class _InventoryListState  extends State<InventoryList>{
  final databaseInstance = FirebaseDatabase.instance;
  List<InventoryItem> inventoryItemList = [];

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  void _loadData() async {
    await databaseInstance.ref("inventory").once().then((value) {
      value.snapshot.children.forEach((element) {
        final dataInventory = Map<String, dynamic>.from(element.value as LinkedHashMap<dynamic,dynamic>);
        InventoryItem inventoryItem = InventoryItem.fromJson(dataInventory);
        if(inventoryItem.weight<=inventoryItem.minimumWeight)
          inventoryItemList.add(inventoryItem);
      });
    });
        print(inventoryItemList);
    setState(() {});
  }
  Widget appBarTitle = Text(
    "Inventory List",
    style: TextStyle(color: Colors.white),
  );

  PreferredSizeWidget buildBar(BuildContext context) {
    return AppBar(
        centerTitle: true,
        title: appBarTitle,
        iconTheme: IconThemeData(color: Colors.orange),
        backgroundColor: Colors.black,
        );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: buildBar(context),
      drawer: DrawerContent(title: widget.title),
      body: ListView.builder(
          itemCount: inventoryItemList.length,
          itemBuilder: (BuildContext context,int index){
            return ListTile(
                leading: Icon(Icons.list),
                trailing: Text(inventoryItemList[index].minimumWeight.toString() + '   '+(inventoryItemList[index].category),
                  style: TextStyle(
                      color: Colors.green,fontSize: 15),),
                title:Text(inventoryItemList[index].name)
            );
          }
      ),
    );
  }
}