import 'package:beans_and_greens/routes/page_routes.dart';
import 'package:beans_and_greens/widgets/DrawerHeader.dart';
import 'package:beans_and_greens/widgets/drawerbody.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class DrawerContent extends StatelessWidget {
  const DrawerContent({Key? key, required this.title}) : super(key: key);
  final String title;

  Future<void> removeSharedPreferences()async {
    SharedPreferences logindata = await SharedPreferences.getInstance();
    logindata.clear();
  }
  @override
  Widget build(BuildContext context) {
   return Drawer(
     child: ListView(
       padding: EdgeInsets.zero,
       children: <Widget>[
         createDrawerHeader(),
         createDrawerBodyItem(
           icon: Icons.home,
           text: 'Store',
           onTap: () {
             Navigator.pop(context);
             Navigator.pushReplacementNamed(context, PageRoutes.home);
           }
         ),
         Divider(),
         createDrawerBodyItem(
           icon: Icons.local_printshop,
           text: 'Bill Printing',
           onTap: () {
             Navigator.pop(context);
             Navigator.pushReplacementNamed(context, PageRoutes.billPrinting);
           }
         ),
         Divider(),
         createDrawerBodyItem(
             icon: Icons.local_grocery_store,
             text: 'Inventory List',
             onTap: () {
               Navigator.pop(context);
               Navigator.pushReplacementNamed(context, PageRoutes.inventoryList);
             }
         ),
         Divider(),
         createDrawerBodyItem(
             icon: Icons.kitchen,
             text: 'Utensil List',
             onTap: () {
               Navigator.pop(context);
               Navigator.pushReplacementNamed(context, PageRoutes.utensilList);
             }
         ),
         Divider(),
         createDrawerBodyItem(
             icon: Icons.logout,
             text: 'LOG OUT',
             onTap: () {
               Navigator.pop(context);
               removeSharedPreferences();
               Navigator.pushReplacementNamed(context, PageRoutes.loginBG);
             }
         ),
         Divider(),
         ListTile(
           title: Text('App version 1.1.0'),
           onTap: () {},
         ),
       ],
     ),
   );
  }
}
