import 'package:flutter/material.dart';

Widget createDrawerHeader() {
  return DrawerHeader(
      margin: EdgeInsets.zero,
      padding: EdgeInsets.zero,
      child: Stack(children: <Widget>[
        ///CachedNetworkImage(imageUrl:'https://drive.google.com/file/d/1Szyd6Z-Crup_gl1d5PKPGvVvYpAa-5iW/view?usp=sharing',),
        Image(image: AssetImage('assets/bandg.png'),
          height: 300.0,
          width: 200.0,
          fit: BoxFit.cover,
          filterQuality: FilterQuality.low,
        ),
        Positioned(
            bottom: 12.0,
            left: 16.0,
            child: Text("Welcome to B & G",
                style: TextStyle(
                    color: Colors.black,
                    fontSize: 20.0,
                    fontWeight: FontWeight.w500))),
      ]));
}