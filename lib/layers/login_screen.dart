import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'home_inventory.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginBG extends StatefulWidget {
  static const String routeName = '/LoginBG';
  @override
  _LoginBGState createState() => _LoginBGState();
}

final _auth = FirebaseAuth.instance;

class _LoginBGState extends State<LoginBG> {
  late SharedPreferences logindata;
  late bool newuser;
  static const appTitle = 'Beans and Greens';
  String email = '';
  String password = '';
  bool showSpinner = false;
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();

  Widget appBarTitle = Text(
    appTitle,
    style: TextStyle(color: Colors.white),
  );
  @override
  void initState() {
    checkIfAlreadyLogin();
    super.initState();
  }

  void checkIfAlreadyLogin() async {
    logindata = await SharedPreferences.getInstance();
    newuser = (logindata.getBool('login') ?? true);
    print(newuser);
    if (newuser == false) {
      Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => MenuScreen(
              title: appTitle,
              user: "Dummy_USER",
            ),
          ));
    }
  }

  @override
  void dispose() {
    // Clean up the controller when the widget is disposed.
    usernameController.dispose();
    passwordController.dispose();
    super.dispose();
  }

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
      backgroundColor: Colors.white,
      appBar: buildBar(context),
      body: SingleChildScrollView(
        child: Column(
          children: <Widget>[
            Padding(
              padding: const EdgeInsets.only(top: 5.0),
              child: Center(
                child: Container(
                    width: 350,
                    height: 300,
                    /*decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(50.0)),*/
                    child: Image.asset('assets/bandg.png')),
              ),
            ),
            Padding(
              //padding: const EdgeInsets.only(left:15.0,right: 15.0,top:0,bottom: 0),
              padding: EdgeInsets.symmetric(horizontal: 15),
              child: TextField(
                controller: usernameController,
                decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: 'Email',
                    hintText: 'Enter valid email id as abc@gmail.com'),
                onChanged: (value) {
                  email = value.trim();
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(
                  left: 15.0, right: 15.0, top: 15, bottom: 0),
              //padding: EdgeInsets.symmetric(horizontal: 15),
              child: TextField(
                controller: passwordController,
                obscureText: true,
                decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: 'Password',
                    hintText: 'Enter secure password'),
                onChanged: (value) {
                  password = value.trim();
                  //Do something with the user input.
                },
              ),
            ),
            SizedBox(
              height: 20,
            ),
            Container(
              height: 50,
              width: 250,
              decoration: BoxDecoration(
                  color: Colors.green.shade900,
                  borderRadius: BorderRadius.circular(20)),
              child: TextButton(
                onPressed: () async {
                  setState(() {
                    showSpinner = true;
                  });
                  String username = usernameController.text;
                  String password = passwordController.text;
                  if (username != '' && password != '') {
                    print('Successfull');
                    logindata.setBool('login', false);
                    logindata.setString('username', username.split('@')[0]);
                    try {
                      final user = await _auth.signInWithEmailAndPassword(
                          email: email, password: password);
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => MenuScreen(
                              title: appTitle,
                              user: user.toString(),
                            ),
                          ));
                    } catch (e) {
                      print(e);
                    }
                    setState(() {
                      showSpinner = false;
                    });
                  }
                },
                child: Text(
                  'Login',
                  style: TextStyle(color: Colors.white, fontSize: 25),
                ),
              ),
            ),
            SizedBox(
              height: 130,
            ),
          ],
        ),
      ),
    );
  }
}
