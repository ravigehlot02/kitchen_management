import 'package:flutter/material.dart';

import 'decimal_validation.dart';
import 'inventory_form.dart';


class MyTabbedPage extends StatefulWidget {
  const MyTabbedPage({required Key key}) : super(key: key);
  @override
  _MyTabbedPageState createState() => new _MyTabbedPageState();
}

class _MyTabbedPageState extends State<MyTabbedPage>
    with SingleTickerProviderStateMixin {
  final List<Tab> myTabs = <Tab>[
        Tab(text: 'Weight'),
        Tab(text: 'Litre'),
        Tab(text: 'Quantity',),
        ];

  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = new TabController(vsync: this, length: myTabs.length);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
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
  @override
  Widget build(BuildContext context) {
    return new Scaffold(
      appBar: new AppBar(
        bottom: new TabBar(
          controller: _tabController,
          tabs: myTabs,
        ),
      ),
      body: new TabBarView(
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
                          } else if (num.parse(weightController.text) <=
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
  }
}