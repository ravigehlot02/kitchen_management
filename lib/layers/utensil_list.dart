import 'dart:collection';

import 'package:beans_and_greens/model/utensil_item.dart';
import 'package:beans_and_greens/utilities/utensil_form.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';

import 'drawer_content.dart';

class UtensilList extends StatefulWidget{
  UtensilList({Key? key, required this.title}): super(key: key);
  static const String routeName = '/UtensilList';
  final String title;

  @override
  _UtensilListState createState() => _UtensilListState();
}
class _UtensilListState  extends State<UtensilList>{
  final databaseInstance = FirebaseDatabase.instance;
  List<UtensilItem> utensilItemList = [];
  static var _utensilFormKey = new GlobalKey();

  @override
  void initState() {
    super.initState();
    _loadData();
  }
  @override
  void dispose(){
    super.dispose();
  }

  void _loadData() async {
    await databaseInstance.ref("inventory").once().then((value) {
      value.snapshot.children.forEach((element) {
        final dataInventory = Map<String, dynamic>.from(element.value as LinkedHashMap<dynamic,dynamic>);
        UtensilItem utensilItem = UtensilItem.fromJson(dataInventory);
        utensilItemList.add(utensilItem);
      });
    });
    print(utensilItemList);
    setState(() {});
  }
  Widget appBarTitle = Text(
    "Utensil List",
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
          itemCount: utensilItemList.length,
          itemBuilder: (BuildContext context,int index){
            return ListTile(
                leading: Icon(Icons.list),
                trailing: Text( utensilItemList[index].type.toString() + '      '+utensilItemList[index].quantity.toString(),
                  style: TextStyle(
                      color: Colors.green,fontSize: 15),),
                title:Text(utensilItemList[index].name)
            );
          }
      ),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        backgroundColor: Colors.green,
        onPressed: () {
          showDialog(
            context: context,
            builder: (_) => AlertDialog(
                content: UtensilForm(
                  key: _utensilFormKey,
                )),
          );
        },
      ),
    );

  }
}