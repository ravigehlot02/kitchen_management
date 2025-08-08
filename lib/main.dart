import 'package:beans_and_greens/layers/inventory_list.dart';
import 'package:beans_and_greens/layers/login_screen.dart';
import 'package:beans_and_greens/routes/page_routes.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'layers/bill_printing.dart';
import 'layers/home_inventory.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);
  static const appTitle = 'Beans and Greens';

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: appTitle,
      theme: ThemeData(
        brightness: Brightness.light,
        primaryColor: const Color(0xFF64dd17),
        fontFamily: 'Heebo',
        textTheme: const TextTheme(
          displayLarge: TextStyle(
            fontSize: 72.0,
            fontWeight: FontWeight.bold,
            fontFamily: 'Heebo',
          ),
          headlineMedium: TextStyle(
            fontSize: 30.0,
            fontWeight: FontWeight.bold,
            fontFamily: 'Heebo',
          ),
          titleLarge: TextStyle(
            fontSize: 18.0,
            fontStyle: FontStyle.italic,
            fontFamily: 'Heebo',
          ),
          bodyMedium: TextStyle(
              fontFamily: 'Heebo', color: Colors.black, fontSize: 16.0),
        ),
        colorScheme: ColorScheme.fromSwatch()
            .copyWith(secondary: const Color(0xFFfb8c00)),
      ),
      home: LoginBG(),
      routes: {
        PageRoutes.loginBG: (context) => LoginBG(),
        PageRoutes.home: (context) => MenuScreen(
              title: appTitle,
              user: "Dummy_User",
            ),
        PageRoutes.billPrinting: (context) => BillPrinting(title: appTitle),
        PageRoutes.inventoryList: (context) => InventoryList(title: appTitle),
      },
    );
  }
}
