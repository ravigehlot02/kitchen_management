import 'package:beans_and_greens/model/inventory_item.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'decimal_validation.dart';
import 'inventory_form.dart';
import '../utilities/size_config.dart';
import 'package:shared_preferences/shared_preferences.dart';

class InventoryCardDetails extends StatefulWidget {
  static const String routeName = '/LoginBG';

  final String inventoryKey;

  final InventoryItem inventoryItem;
  @override
  _InventoryCardDetailsState createState() => _InventoryCardDetailsState();
  InventoryCardDetails(
      {required this.inventoryItem, required this.inventoryKey});
}

class _InventoryCardDetailsState extends State<InventoryCardDetails> {
  final _formKey = new GlobalKey<FormState>();
  final weightTextController = new TextEditingController();
  final _databaseRef = FirebaseDatabase.instance.ref('inventory');
  late SharedPreferences logindata;

  Widget itemImage() {
    return new Container(
      height: 250.0,
      alignment: FractionalOffset.center,

      /// child: CachedNetworkImage(imageUrl:'https://images.unsplash.com/photo-1628613779039-7a71e2df81d5?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=926&q=80',
      child: Image(
        image: AssetImage('assets/fruit.jpg'),
        fit: BoxFit.fitWidth,
        filterQuality: FilterQuality.low,
      ),
    );
  }

  Widget weightDeductor() {
    return Container(
      alignment: Alignment.centerLeft,
      padding: EdgeInsets.fromLTRB(0.0, 0.0, 0.0, 2.0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4.0),
        color: Color(0xFFeeeeee),
      ),
      child: SizedBox(
        height: 50.0,
        width: 100.0,
        child: Form(
          key: _formKey,
          child: TextFormField(
            autofocus: true,
            controller: weightTextController,
            keyboardType: TextInputType.numberWithOptions(
              decimal: true,
            ),
            inputFormatters: [
              ValidatorInputFormatter(
                  editingValidator: DecimalNumberEditingRegexValidator()),
            ],
            textInputAction: TextInputAction.done,
            decoration: InputDecoration(
              border: InputBorder.none,
              contentPadding: EdgeInsets.all(10.0),
            ),
            style: TextStyle(
              color: Colors.black,
              fontFamily: 'Rubik',
              fontWeight: FontWeight.w600,
              fontSize: 18.0,
            ),
            validator: (value) {
              print('inside validation ');
              if (value == null || value.isEmpty) {
                return 'Enter value';
              } else if (num.parse(weightTextController.text) >
                  widget.inventoryItem.weight) {
                return '<= Weight';
              }
              return null;
            },
          ),
        ),
      ),
    );
  }

  @override
  void initState() {
    print(widget.inventoryKey);
    checkIfAlreadyLogin();
    super.initState();
  }

  void checkIfAlreadyLogin() async {
    logindata = await SharedPreferences.getInstance();
  }

  @override
  Widget build(BuildContext context) {
    String weightType = '';
    String unitType = '';
    if (widget.inventoryItem.itemWeightType == 0) {
      weightType = 'Weight';
      unitType = 'Kg';
    } else if (widget.inventoryItem.itemWeightType == 1) {
      weightType = 'Litre';
      unitType = 'Lt';
    } else {
      weightType = 'Unit';
      unitType = 'unit';
    }
    SizeConfig().init(context);
    num valWeight = 0.0;
    var formatter = new DateFormat('yyyy-MM-dd');
    String formatted = '';
    return SingleChildScrollView(
      child: Stack(
        children: [
          Card(
            color: Colors.white,
            child: Column(
              children: [
                itemImage(),
                Padding(
                  padding: EdgeInsets.fromLTRB(10.0, 10.0, 0.0, 10.0),
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Text('Name: '),
                            Text(
                              '${widget.inventoryItem.name}',
                              style: TextStyle(
                                  color: Colors.blue[900],
                                  fontWeight: FontWeight.w400),
                            ),
                          ],
                        ),
                        SizedBox(
                          height: 10.0,
                        ),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Text('Type: '),
                            Text(
                              '${widget.inventoryItem.type}',
                              style: TextStyle(
                                  color: Colors.blue[900],
                                  fontWeight: FontWeight.w400),
                            ),
                          ],
                        ),
                        SizedBox(
                          height: 10.0,
                        ),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Text('Expiry: '),
                            Text(
                              '${widget.inventoryItem.expiry.day}-${widget.inventoryItem.expiry.month}-${widget.inventoryItem.expiry.year}',
                              style: TextStyle(
                                  color: Colors.blue[900],
                                  fontWeight: FontWeight.w400),
                            ),
                          ],
                        ),
                        SizedBox(
                          height: 10.0,
                        ),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Text('Minimum Limit: '),
                            Text(
                              '${widget.inventoryItem.minimumWeight} ' +
                                  unitType,
                              style: TextStyle(
                                  color: Colors.blue[900],
                                  fontWeight: FontWeight.w400),
                            ),
                          ],
                        ),
                        SizedBox(
                          height: 10.0,
                        ),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Text(weightType + ": "),
                            Text(
                              '${(widget.inventoryItem.weight).toStringAsPrecision(2)} ' +
                                  unitType,
                              style: TextStyle(
                                  color: Colors.blue[900],
                                  fontWeight: FontWeight.w400),
                            ),
                            SizedBox(
                              width: 20.0,
                            ),
                            weightDeductor(),
                          ],
                        ),
                      ]),
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: EdgeInsets.all(5.0),
                      width: 120.0,
                      child: new ElevatedButton(
                          style: ButtonStyle(
                            elevation: WidgetStateProperty.resolveWith(
                                (states) => 5.0),
                            backgroundColor: WidgetStateProperty.resolveWith(
                                (states) => Color(0xFF2E7D32)),
                          ),
                          onPressed: () async => {
                                valWeight = widget.inventoryItem.weight +
                                    num.parse(weightTextController.text),
                                formatted = formatter.format(DateTime.now()),
                                print(formatted),
                                await _databaseRef
                                    .child(widget.inventoryKey)
                                    .update({
                                  'weight': valWeight,
                                  'expiry': formatted,
                                  'lastEdited':
                                      logindata.getString('username') ??
                                          'No Data',
                                }),
                                Navigator.of(context, rootNavigator: true)
                                    .pop('dialog'),
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                      content: Text('Adding to Inventory.')),
                                ),
                              },
                          child: Text(
                            'Add',
                            style: TextStyle(fontSize: 28),
                          )),
                    ),
                    SizedBox(
                      width: 20.0,
                    ),
                    Container(
                      padding: EdgeInsets.all(5.0),
                      width: 120.0,
                      child: new ElevatedButton(
                          style: ButtonStyle(
                            elevation: WidgetStateProperty.resolveWith(
                                (states) => 5.0),
                            backgroundColor: WidgetStateProperty.resolveWith(
                                (states) => Color(0xFF2E7D32)),
                          ),
                          onPressed: () async => {
                                if (_formKey.currentState!.validate())
                                  {
                                    valWeight = widget.inventoryItem.weight -
                                        num.parse(weightTextController.text),
                                    if (valWeight == 0.0)
                                      {
                                        formatted =
                                            formatter.format(DateTime.now()),
                                        print(formatted),
                                        await _databaseRef
                                            .child(widget.inventoryKey)
                                            .update({
                                          'weight': valWeight,
                                          'expiry': formatted,
                                          'lastEdited':
                                              logindata.getString('username') ??
                                                  'No Data',
                                        }),
                                      }
                                    else
                                      {
                                        await _databaseRef
                                            .child(widget.inventoryKey)
                                            .update({
                                          'weight': valWeight,
                                          'lastEdited':
                                              logindata.getString('username') ??
                                                  'No Data',
                                        }),
                                      },
                                    Navigator.of(context, rootNavigator: true)
                                        .pop('dialog'),
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                          content: Text(
                                              'Taking item from Inventory.')),
                                    ),
                                  }
                              },
                          child: Text(
                            'Take',
                            style: TextStyle(fontSize: 28),
                          )),
                    ),
                  ],
                )
              ],
            ),
          ),
          Container(
            alignment: Alignment.topRight,
            child: new IconButton(
              onPressed: () => {
                Navigator.maybePop(context),
              },
              icon: const Icon(Icons.cancel),
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}
