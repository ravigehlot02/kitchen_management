import 'package:beans_and_greens/utilities/date_picker_widget.dart';
import 'package:beans_and_greens/model/inventory_item.dart';
import 'package:beans_and_greens/utilities/size_config.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'decimal_validation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class InventoryForm extends StatefulWidget {
  const InventoryForm({Key? key}) : super(key: key);

  @override
  State<StatefulWidget> createState() {
    return InventoryFormState();
  }
}

TextEditingController categoryController = new TextEditingController();
TextEditingController nameController = new TextEditingController();
TextEditingController weightController = new TextEditingController();
TextEditingController typeController = new TextEditingController();
DateTime expiryController = DateTime.now();
TextEditingController minWeightController = new TextEditingController();
late SharedPreferences logindata;

enum SingingCharacter { grocery, vegetable, sauce, packaging }

class DecimalNumberEditingRegexValidator extends RegexValidator {
  DecimalNumberEditingRegexValidator()
      : super(regexSource: "^\$|^(0|([1-9][0-9]{0,3}))(\\.[0-9]{0,2})?\$");
}

class DecimalNumberSubmitValidator implements StringValidator {
  @override
  bool isValid(String value) {
    try {
      final number = double.parse(value);
      return number > 0.0;
    } catch (e) {
      return false;
    }
  }
}

class InventoryFormState extends State<InventoryForm> {
  @override
  void initState() {
    checkIfAlreadyLogin();
    super.initState();
  }

  void checkIfAlreadyLogin() async {
    logindata = await SharedPreferences.getInstance();
  }

  late TabController tabController;

  Widget categoryFormInputString() {
    return SizedBox(
      height: SizeConfig.blockSizeVertical * 12,
      width: SizeConfig.blockSizeHorizontal * 65,
      child: Container(
          alignment: Alignment.centerLeft,
          padding: EdgeInsets.fromLTRB(10.0, 0.0, 0.0, 0.0),
          decoration: BoxDecoration(
            boxShadow: kElevationToShadow[6],
            borderRadius: BorderRadius.circular(10.0),
            color: Color(0xFFeeeeee),
          ),
          child: Column(
            children: [
              Container(
                height: SizeConfig.blockSizeVertical * 6,
                child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: <Widget>[
                      SizedBox(
                        width: SizeConfig.blockSizeHorizontal * 30,
                        child: Row(
                          children: [
                            const Text('Grocery'),
                            Radio<SingingCharacter>(
                              fillColor: WidgetStateColor.resolveWith(
                                  (states) => Colors.redAccent.shade700),
                              value: SingingCharacter.grocery,
                              groupValue: _character,
                              onChanged: (SingingCharacter? value) {
                                setState(() {
                                  _character = value;
                                });
                              },
                            )
                          ],
                        ),
                      ),
                      SizedBox(
                        width: SizeConfig.blockSizeHorizontal * 32,
                        child: Row(
                          children: [
                            const Text('Vegetable'),
                            Radio<SingingCharacter>(
                              fillColor: WidgetStateColor.resolveWith(
                                  (states) => Colors.redAccent.shade700),
                              value: SingingCharacter.vegetable,
                              groupValue: _character,
                              onChanged: (SingingCharacter? value) {
                                setState(() {
                                  _character = value;
                                });
                              },
                            ),
                          ],
                        ),
                      ),
                    ]),
              ),
              Container(
                height: SizeConfig.blockSizeVertical * 6,
                child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: <Widget>[
                      SizedBox(
                        width: SizeConfig.blockSizeHorizontal * 28,
                        child: Row(
                          children: [
                            const Text('Sauce'),
                            Radio<SingingCharacter>(
                              fillColor: WidgetStateColor.resolveWith(
                                  (states) => Colors.redAccent.shade700),
                              value: SingingCharacter.sauce,
                              groupValue: _character,
                              onChanged: (SingingCharacter? value) {
                                setState(() {
                                  _character = value;
                                });
                              },
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        width: SizeConfig.blockSizeHorizontal * 35,
                        child: Row(
                          children: [
                            const Text('Packaging'),
                            Radio<SingingCharacter>(
                              fillColor: WidgetStateColor.resolveWith(
                                  (states) => Colors.redAccent.shade700),
                              value: SingingCharacter.packaging,
                              groupValue: _character,
                              onChanged: (SingingCharacter? value) {
                                setState(() {
                                  _character = value;
                                });
                              },
                            ),
                          ],
                        ),
                      ),
                    ]),
              ),
            ],
          )),
    );
  }

  Widget nameFormInputString() {
    return SizedBox(
      height: 50.0,
      width: 250.0,
      child: Container(
        alignment: Alignment.centerLeft,
        padding: EdgeInsets.fromLTRB(10.0, 0.0, 0.0, 0.0),
        decoration: BoxDecoration(
          boxShadow: kElevationToShadow[6],
          borderRadius: BorderRadius.circular(10.0),
          color: Color(0xFFeeeeee),
        ),
        child: TextFormField(
          controller: nameController,
          inputFormatters: <TextInputFormatter>[
            FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z0-9]')),
          ],
          textInputAction: TextInputAction.done,
          decoration: InputDecoration(
            border: InputBorder.none,
            contentPadding: EdgeInsets.all(10.0),
            hintText: 'Item Name',
          ),
          style: TextStyle(
            color: Colors.black,
            fontFamily: 'Rubik',
            fontWeight: FontWeight.w600,
            fontSize: 18.0,
          ),
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter value';
            }
            return null;
          },
        ),
      ),
    );
  }

  Widget typeFormInputString() {
    return SizedBox(
      height: 50.0,
      width: 250.0,
      child: Container(
        alignment: Alignment.centerLeft,
        padding: EdgeInsets.fromLTRB(10.0, 0.0, 0.0, 0.0),
        decoration: BoxDecoration(
          boxShadow: kElevationToShadow[6],
          borderRadius: BorderRadius.circular(10.0),
          color: Color(0xFFeeeeee),
        ),
        child: TextFormField(
          controller: typeController,
          inputFormatters: <TextInputFormatter>[
            FilteringTextInputFormatter.allow(RegExp("[a-z]")),
          ],
          keyboardType: TextInputType.text,
          textInputAction: TextInputAction.done,
          decoration: InputDecoration(
            border: InputBorder.none,
            contentPadding: EdgeInsets.all(10.0),
            hintText: 'Item Type',
          ),
          style: TextStyle(
            color: Colors.black,
            fontFamily: 'Rubik',
            fontWeight: FontWeight.w600,
            fontSize: 18.0,
          ),
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter value';
            }
            return null;
          },
        ),
      ),
    );
  }

  Widget weightFormInputNumber() {
    return SizedBox(
        height: 155.0,
        child: Container(
          child: DefaultTabController(
            length: 3,
            child: Builder(builder: (BuildContext context) {
              tabController = DefaultTabController.of(context);
              tabController.addListener(() {
                if (!tabController.indexIsChanging) {
                  // Your code goes here.
                  // To get index of current tab use tabController.index
                }
              });
              return Scaffold(
                appBar: AppBar(
                  toolbarTextStyle: TextStyle(
                    fontSize: 14,
                  ),
                  backgroundColor: Colors.green[800],
                  toolbarHeight: 0,
                  bottom: const TabBar(
                    isScrollable: true,
                    tabs: [
                      Tab(text: 'Weight'),
                      Tab(text: 'Litre'),
                      Tab(
                        text: 'Quantity',
                      ),
                    ],
                  ),
                  title: null,
                ),
                body: TabBarView(
                  children: [
                    Column(children: [
                      Container(
                        alignment: Alignment.centerLeft,
                        padding: EdgeInsets.fromLTRB(10.0, 0.0, 0.0, 0.0),
                        decoration: BoxDecoration(
                          boxShadow: kElevationToShadow[6],
                          borderRadius: BorderRadius.circular(10.0),
                          color: Color(0xFFeeeeee),
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 220,
                              child: TextFormField(
                                controller: weightController,
                                keyboardType: TextInputType.numberWithOptions(
                                  decimal: true,
                                ),
                                inputFormatters: [
                                  ValidatorInputFormatter(
                                      editingValidator:
                                          DecimalNumberEditingRegexValidator()),
                                ],
                                textInputAction: TextInputAction.done,
                                decoration: InputDecoration(
                                  border: InputBorder.none,
                                  contentPadding: EdgeInsets.all(10.0),
                                  hintText: 'Weight',
                                ),
                                style: TextStyle(
                                  color: Colors.black,
                                  fontFamily: 'Rubik',
                                  fontWeight: FontWeight.w600,
                                  fontSize: 18.0,
                                ),
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'Please enter value';
                                  } else if (num.parse(weightController.text) <=
                                      num.parse(minWeightController.text)) {
                                    return 'Weight > Min Limit';
                                  }
                                  return null;
                                },
                              ),
                            ),
                            Container(
                              padding: EdgeInsets.all(2.0),
                              alignment: Alignment.centerRight,
                              child: Text(
                                'Kg',
                                style: TextStyle(
                                    fontFamily: 'Rubik',
                                    color: Colors.redAccent,
                                    fontSize: 18.0),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        height: 5,
                      ),
                      minFormInputNumber('Kg'),
                    ]),
                    Column(
                      children: [
                        Container(
                          alignment: Alignment.centerLeft,
                          padding: EdgeInsets.fromLTRB(10.0, 0.0, 0.0, 0.0),
                          decoration: BoxDecoration(
                            boxShadow: kElevationToShadow[6],
                            borderRadius: BorderRadius.circular(10.0),
                            color: Color(0xFFeeeeee),
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 200,
                                child: TextFormField(
                                  controller: weightController,
                                  keyboardType: TextInputType.numberWithOptions(
                                    decimal: true,
                                  ),
                                  inputFormatters: [
                                    ValidatorInputFormatter(
                                        editingValidator:
                                            DecimalNumberEditingRegexValidator()),
                                  ],
                                  textInputAction: TextInputAction.done,
                                  decoration: InputDecoration(
                                    border: InputBorder.none,
                                    contentPadding: EdgeInsets.all(10.0),
                                    hintText: 'Litre',
                                  ),
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontFamily: 'Rubik',
                                    fontWeight: FontWeight.w600,
                                    fontSize: 18.0,
                                  ),
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return 'Please enter value';
                                    } else if (num.parse(
                                            weightController.text) <=
                                        num.parse(minWeightController.text)) {
                                      return 'Litre > Min Limit';
                                    }
                                    return null;
                                  },
                                ),
                              ),
                              Container(
                                padding: EdgeInsets.all(2.0),
                                alignment: Alignment.centerRight,
                                child: Text(
                                  'Lt',
                                  style: TextStyle(
                                      fontFamily: 'Rubik',
                                      color: Colors.redAccent,
                                      fontSize: 18.0),
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(
                          height: 5,
                        ),
                        minFormInputNumber('Lt'),
                      ],
                    ),
                    Column(children: [
                      Container(
                        alignment: Alignment.centerLeft,
                        padding: EdgeInsets.fromLTRB(10.0, 0.0, 0.0, 0.0),
                        decoration: BoxDecoration(
                          boxShadow: kElevationToShadow[6],
                          borderRadius: BorderRadius.circular(10.0),
                          color: Color(0xFFeeeeee),
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 200,
                              child: TextFormField(
                                controller: weightController,
                                keyboardType: TextInputType.numberWithOptions(
                                  decimal: true,
                                ),
                                inputFormatters: [
                                  ValidatorInputFormatter(
                                      editingValidator:
                                          DecimalNumberEditingRegexValidator()),
                                ],
                                textInputAction: TextInputAction.done,
                                decoration: InputDecoration(
                                  border: InputBorder.none,
                                  contentPadding: EdgeInsets.all(10.0),
                                  hintText: 'Quantity',
                                ),
                                style: TextStyle(
                                  color: Colors.black,
                                  fontFamily: 'Rubik',
                                  fontWeight: FontWeight.w600,
                                  fontSize: 18.0,
                                ),
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'Please enter value';
                                  } else if (num.parse(weightController.text) <=
                                      num.parse(minWeightController.text)) {
                                    return 'Quantty > Min Limit';
                                  }
                                  return null;
                                },
                              ),
                            ),
                            Container(
                              padding: EdgeInsets.all(2.0),
                              alignment: Alignment.centerRight,
                              child: Text(
                                'Unit',
                                style: TextStyle(
                                    fontFamily: 'Rubik',
                                    color: Colors.redAccent,
                                    fontSize: 18.0),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        height: 5,
                      ),
                      minFormInputNumber('Unit'),
                    ]),
                  ],
                ),
              );
            }),
          ),
        ));
  }

  Widget minFormInputNumber(String representaion) {
    return SizedBox(
      height: 50.0,
      child: Container(
        alignment: Alignment.centerLeft,
        padding: EdgeInsets.fromLTRB(10.0, 0.0, 0.0, 0.0),
        decoration: BoxDecoration(
          boxShadow: kElevationToShadow[6],
          borderRadius: BorderRadius.circular(10.0),
          color: Color(0xFFeeeeee),
        ),
        child: Row(
          children: [
            SizedBox(
              width: 200,
              child: TextFormField(
                controller: minWeightController,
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
                  hintText: 'Min Limit',
                ),
                style: TextStyle(
                  color: Colors.black,
                  fontFamily: 'Rubik',
                  fontWeight: FontWeight.w600,
                  fontSize: 18.0,
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter value';
                  } else if (num.parse(weightController.text) <=
                      num.parse(minWeightController.text)) {
                    return 'Min Limit < Weight';
                  }
                  return null;
                },
              ),
            ),
            Container(
              padding: EdgeInsets.all(2.0),
              alignment: Alignment.centerRight,
              child: Text(
                representaion,
                style: TextStyle(
                    fontFamily: 'Rubik',
                    color: Colors.redAccent,
                    fontSize: 18.0),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget textFormInputDate() {
    return SizedBox(
      height: 50.0,
      width: 250.0,
      child: Container(
        alignment: Alignment.centerLeft,
        padding: EdgeInsets.fromLTRB(10.0, 0.0, 0.0, 0.0),
        decoration: BoxDecoration(
          boxShadow: kElevationToShadow[6],
          borderRadius: BorderRadius.circular(10.0),
          color: Color(0xFFeeeeee),
        ),
        child: DatePickerWidget(
          onDateTimeChanged: (newDateTime) {
            expiryController = newDateTime;
            print('$expiryController $newDateTime textforminput');
          },
          key: GlobalKey<FormState>(),
        ),
      ),
    );
  }

  SingingCharacter? _character = SingingCharacter.grocery;
  final _formKey = GlobalKey<FormState>();
  final _databaseRef = FirebaseDatabase.instance.ref('inventory');
  var formatter = new DateFormat('yyyy-MM-dd');
  String formatted = '';

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);
    return Container(
      color: Colors.white,
      child: SizedBox(
        width: 300.0,
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: <Widget>[
                categoryFormInputString(),
                SizedBox(
                  height: 10.0,
                ),
                nameFormInputString(),
                SizedBox(
                  height: 10.0,
                ),
                typeFormInputString(),
                SizedBox(
                  height: 10.0,
                ),
                textFormInputDate(),
                SizedBox(
                  height: 20.0,
                ),
                weightFormInputNumber(),
                SizedBox(
                  height: 10.0,
                ),
                Padding(
                  padding: EdgeInsets.only(top: 10.0),
                  child: ElevatedButton(
                    onPressed: () async {
                      print('Floating form was called');
                      print(tabController.index);
                      print(expiryController);
                      if (_formKey.currentState!.validate()) {
                        Navigator.of(context, rootNavigator: true)
                            .pop('dialog');
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Adding Data')),
                        );
                        try {
                          formatted = formatter.format(expiryController);
                          InventoryItem it = new InventoryItem(
                            category: (_character!.index == 0)
                                ? 'grocery'
                                : (_character!.index == 1)
                                    ? 'vegetable'
                                    : (_character!.index == 2)
                                        ? 'sauce'
                                        : 'packaging',
                            name: nameController.text.toString().trim(),
                            type: typeController.text.toString().trim(),
                            weight: num.parse(
                                weightController.text.toString().trim()),
                            expiry: DateTime.parse(formatted),
                            minimumWeight: num.parse(
                                minWeightController.text.toString().trim()),
                            itemWeightType: tabController.index,
                            lastEdited:
                                logindata.getString('username') ?? 'No Data',
                          );
                          await _databaseRef.push().update(it.toJson());
                          print('We wrote data to realtime database');
                        } catch (e) {
                          print('we got an error! $e');
                        }
                        nameController.clear();
                        typeController.clear();
                        weightController.clear();
                        minWeightController.clear();
                      }
                    },
                    style: ButtonStyle(
                      visualDensity: VisualDensity.standard,
                      backgroundColor: WidgetStateColor.resolveWith(
                          (states) => Colors.green),
                      elevation:
                          WidgetStateProperty.resolveWith((states) => 10.0),
                      shadowColor: WidgetStateProperty.resolveWith(
                          (states) => Colors.yellow),
                    ),
                    child: Text(
                      'Add',
                      style: TextStyle(
                        color: Colors.white,
                        fontFamily: 'Rubik',
                        fontWeight: FontWeight.w600,
                        fontSize: 26.0,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
