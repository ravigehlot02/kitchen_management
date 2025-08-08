import 'dart:collection';
import 'dart:io';
import 'package:beans_and_greens/utilities/thermalprint.dart';
import 'package:beans_and_greens/model/productdetail.dart';
import 'package:beans_and_greens/utilities/counter_storage.dart';
import 'package:beans_and_greens/widgets/button_widget.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../utilities/preview_alert_dialogue.dart';
import '../utilities/size_config.dart';
import '../utilities/thermalkotprint.dart';
import 'drawer_content.dart';
import 'package:blue_thermal_printer/blue_thermal_printer.dart';
import 'package:path_provider/path_provider.dart';

class BillPrinting extends StatefulWidget {
  const BillPrinting({Key? key, required this.title}) : super(key: key);
  final String title;
  static const String routeName = '/BillPrinting';

  @override
  _BillPrintingState createState() => _BillPrintingState();
}

enum SingingCharacter { cash, online }

class _BillPrintingState extends State<BillPrinting> {
  SingingCharacter? _character = SingingCharacter.cash;
  static var _scaffoldKey = new GlobalKey<ScaffoldState>();
  static var _autocompleteKey = new GlobalKey();
  static var _listOfItemKey = new GlobalKey();
  static var _alertDialoguePreviewKey = new GlobalKey();
  final databaseInstanceMenu = FirebaseDatabase.instance.ref("menu");
  final databaseInstanceBill = FirebaseDatabase.instance.ref("bill");
  final databaseInstanceOrders = FirebaseDatabase.instance;
  late Future futureStream;
  late var menuItem;
  late final CounterStorage storage = new CounterStorage();
  String productName = '';
  int productRate = 0;
  final productQuantity = TextEditingController();
  final productDescription = TextEditingController();
  final customerName = TextEditingController();
  final customerPhn = TextEditingController();
  late final Map<String, int> products = {};
  static Map<String, Map<int, int>> itemNameList = {};
  late TextEditingController _textEditingControllerAutoComplete;
  late var billNumber;
  bool flagPrintButtonPressed = true;
  String typeOfPayment = 'CH';
  List<BluetoothDevice> _devices = [];
  BluetoothDevice? _device;
  bool _connected = false;
  bool _generateNewBillButton = false;
  late String pathImage;
  BlueThermalPrinter bluetooth = BlueThermalPrinter.instance;
  late ThermalPrint billPrint;
  late ThermalKOTPrint kotPrint;
  Map<int, int> itemQuantityAndRate = {};
  List<ProductDetails> dishName = [];
  String billDate = '';
  String billNumberCash = '';
  String billNumberOnline = '';

  Widget appBarTitle = Text(
    "Print Bill",
    style: TextStyle(color: Colors.white),
  );
  Icon actionIcon = Icon(
    Icons.print,
    color: Colors.orange,
  );

  PreferredSizeWidget buildBar(BuildContext context) {
    return AppBar(
        centerTitle: true,
        title: appBarTitle,
        iconTheme: IconThemeData(color: Colors.orange),
        backgroundColor: Colors.black,
        actions: <Widget>[
          IconButton(
            icon: actionIcon,
            onPressed: () {},
          ),
        ]);
  }

  void _loadData() async {
    databaseInstanceMenu.once().then((value) {
      value.snapshot.children.forEach((element) {
        dishName.add(ProductDetails(
            productName: element.key as String,
            productPrice: element.value.toString()));
      });
    });
  }

  @override
  void dispose() {
    super.dispose();
  }

  void _getBillNumber() async {
    var event = await databaseInstanceBill.once(DatabaseEventType.value);
    final billSnapshot = event.snapshot.value;
    print(billSnapshot);
    print('Above is the number of bills');
    billNumber = billSnapshot as LinkedHashMap<dynamic, dynamic>;
    print('-----------------------');
    if (int.parse(billNumber['online'].split('OE')[0]) == int.parse(billDate)) {
      billNumberOnline = billDate +
          'OE' +
          (int.parse(billNumber['online'].split('OE')[1]) + 1).toString();
      print(billNumberOnline);
    } else {
      billNumberOnline = billDate + 'OE' + '01';
      print('not same date' + billNumberOnline);
    }
    if (int.parse(billNumber['cash'].split('CH')[0]) == int.parse(billDate)) {
      billNumberCash = billDate +
          'CH' +
          (int.parse(billNumber['cash'].split('CH')[1]) + 1).toString();
      print(billNumberCash);
    } else {
      billNumberCash = billDate + 'CH' + '01';
      print('not same date ch' + billNumberCash);
    }
    print(_character);
  }

  static String _displayStringForOption(ProductDetails option) =>
      option.productName;

  @override
  void initState() {
    super.initState();
    billDate = DateTime.now().year.toString() +
        DateTime.now().month.toString().padLeft(2, '0') +
        DateTime.now().day.toString().padLeft(2, '0');
    _loadData();
    _getBillNumber();
    initPlatformState();
    initSavetoPath();
    billPrint = ThermalPrint();
    kotPrint = ThermalKOTPrint();
  }

  initSavetoPath() async {
    //read and write
    //image max 300px X 300px
    final filename = 'bandg.png';
    var bytes = await rootBundle.load("assets/bandg.png");
    String dir = (await getApplicationDocumentsDirectory()).path;
    writeToFile(bytes, '$dir/$filename');
    setState(() {
      pathImage = '$dir/$filename';
    });
  }

  Future<void> initPlatformState() async {
    List<BluetoothDevice> devices = [];
    try {
      devices = await bluetooth.getBondedDevices();
    } on PlatformException {
      print("Platform Exception Occured");
    }
    bluetooth.onStateChanged().listen((state) {
      switch (state) {
        case BlueThermalPrinter.CONNECTED:
          setState(() {
            _connected = true;
          });
          break;
        case BlueThermalPrinter.DISCONNECTED:
          setState(() {
            _connected = false;
          });
          break;
        case BlueThermalPrinter.DISCONNECT_REQUESTED:
          setState(() {
            _connected = false;
            print("bluetooth device state: disconnect requested");
          });
          break;
        case BlueThermalPrinter.STATE_TURNING_OFF:
          setState(() {
            _connected = false;
            print("bluetooth device state: bluetooth turning off");
          });
          break;
        case BlueThermalPrinter.STATE_OFF:
          setState(() {
            _connected = false;
            print("bluetooth device state: bluetooth off");
          });
          break;
        case BlueThermalPrinter.STATE_ON:
          setState(() {
            _connected = false;
            print("bluetooth device state: bluetooth on");
          });
          break;
        case BlueThermalPrinter.STATE_TURNING_ON:
          setState(() {
            _connected = false;
            print("bluetooth device state: bluetooth turning on");
          });
          break;
        case BlueThermalPrinter.ERROR:
          setState(() {
            _connected = false;
            print("bluetooth device state: error");
          });
          break;
        default:
          print(state);
          break;
      }
    });
    if (!mounted) return;
    setState(() {
      _devices = devices;
    });
  }

  Future<void> writeToFile(ByteData data, String path) {
    final buffer = data.buffer;
    return new File(path).writeAsBytes(
        buffer.asUint8List(data.offsetInBytes, data.lengthInBytes));
  }

  void _connect() {
    if (_device == null) {
      show('No device selected.');
    } else {
      bluetooth.isConnected.then((isConnected) {
        if (!isConnected!) {
          bluetooth.connect(_device!).catchError((error) {});
        }
      });
    }
  }

  Future show(
    String message, {
    Duration duration = const Duration(seconds: 3),
  }) async {
    await new Future.delayed(new Duration(milliseconds: 100));
    Scaffold.of(_scaffoldKey.currentContext!).setState(() {
      new SnackBar(
        content: new Text(
          message,
          style: new TextStyle(
            color: Colors.white,
          ),
        ),
        duration: duration,
      );
    });
  }

  List<DropdownMenuItem<BluetoothDevice>> _getDeviceItems() {
    List<DropdownMenuItem<BluetoothDevice>> items = [];
    if (_devices.isEmpty) {
      items.add(DropdownMenuItem(
        child: Text('NONE'),
      ));
    } else {
      _devices.forEach((device1) {
        items.add(DropdownMenuItem(
          child: Text(device1.name!),
          value: device1,
        ));
      });
    }
    return items;
  }

  void _disconnect() {
    bluetooth.disconnect();
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);
    return Scaffold(
        key: _scaffoldKey,
        appBar: buildBar(context),
        drawer: DrawerContent(title: widget.title),
        body: SingleChildScrollView(
            physics: ScrollPhysics(),
            child: Center(
              child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: <Widget>[
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        SizedBox(
                          width: SizeConfig.blockSizeHorizontal * 5,
                        ),
                        SizedBox(
                          width: SizeConfig.blockSizeHorizontal * 45,
                          child: TextField(
                            controller: customerName,
                            decoration: InputDecoration(
                                fillColor: Colors.white, hintText: 'Cust Name'),
                          ),
                        ),
                        SizedBox(
                          width: SizeConfig.blockSizeHorizontal * 5,
                        ),
                        SizedBox(
                          width: SizeConfig.blockSizeHorizontal * 40,
                          child: TextField(
                            onChanged: (text) => {},
                            style: TextStyle(),
                            controller: customerPhn,
                            decoration: InputDecoration(
                                fillColor: Colors.white,
                                hintText: 'Phone Number'),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: SizeConfig.blockSizeVertical * 5,
                    ),
                    Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Text(
                            'Item Name',
                            style: TextStyle(
                                fontWeight: FontWeight.w500,
                                fontSize: SizeConfig.safeBlockHorizontal * 5),
                          ),
                          Text(
                            '         Quantity',
                            style: TextStyle(
                                fontWeight: FontWeight.w500,
                                fontSize: SizeConfig.safeBlockHorizontal * 5),
                          )
                        ]),
                    ListView.builder(
                        key: _listOfItemKey,
                        itemCount: products.length,
                        shrinkWrap: true,
                        itemBuilder: (BuildContext context, index) {
                          if (products.isNotEmpty) {
                            itemQuantityAndRate.clear();
                            dishName.forEach((element) {
                              if (element.toString().trim() ==
                                  products.keys.elementAt(index)) {
                                itemQuantityAndRate[
                                        products.values.elementAt(index)] =
                                    int.parse(element.productPrice);
                              }
                            });
                            print('Products details list builder');
                            print(products);
                          }
                          String key = products.keys.elementAt(index);
                          int value = products.values.elementAt(index);
                          print('inside list builder method');
                          return Container(
                              child: Table(
                                  border: null,
                                  columnWidths: const <int, TableColumnWidth>{
                                    0: FlexColumnWidth(),
                                    1: FixedColumnWidth(10),
                                    2: IntrinsicColumnWidth(),
                                  },
                                  defaultVerticalAlignment:
                                      TableCellVerticalAlignment.middle,
                                  children: <TableRow>[
                                    TableRow(
                                      children: <Widget>[
                                        Padding(
                                            padding: EdgeInsets.fromLTRB(
                                                20, 2, 2, 2),
                                            child: Text(
                                              key,
                                              style: TextStyle(
                                                  fontWeight: FontWeight.w400,
                                                  fontSize: SizeConfig
                                                          .safeBlockHorizontal *
                                                      4),
                                            )),
                                        Padding(
                                            padding: EdgeInsets.fromLTRB(
                                                10, 2, 2, 2),
                                            child: Text(
                                              value.toString(),
                                              style: TextStyle(
                                                  fontWeight: FontWeight.w400,
                                                  fontSize: SizeConfig
                                                          .safeBlockHorizontal *
                                                      4),
                                            )),
                                        Container(
                                          width:
                                              SizeConfig.blockSizeHorizontal *
                                                  20,
                                        )
                                      ],
                                    ),
                                  ]));
                        }),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        SizedBox(
                          width: SizeConfig.blockSizeHorizontal * 50,
                          child: RawAutocomplete<ProductDetails>(
                              initialValue: TextEditingValue(
                                text: productName,
                              ),
                              key: _autocompleteKey,
                              displayStringForOption: _displayStringForOption,
                              optionsBuilder:
                                  (TextEditingValue textEditingValue) {
                                if (textEditingValue.text == '') {
                                  return const Iterable<ProductDetails>.empty();
                                }
                                return dishName.where((ProductDetails option) {
                                  print("---" +
                                      option.productName.toLowerCase() +
                                      '....');
                                  return option.productName
                                      .toLowerCase()
                                      .contains(
                                          textEditingValue.text.toLowerCase());
                                }).toList();
                              },
                              fieldViewBuilder: (BuildContext context,
                                  TextEditingController
                                      fieldTextEditingController,
                                  FocusNode fieldFocusNode,
                                  VoidCallback onFieldSubmitted) {
                                _textEditingControllerAutoComplete =
                                    fieldTextEditingController;
                                return TextField(
                                  controller: fieldTextEditingController,
                                  focusNode: fieldFocusNode,
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold),
                                );
                              },
                              onSelected: (ProductDetails selection) => {
                                    productName =
                                        _displayStringForOption(selection),
                                  },
                              optionsViewBuilder: (BuildContext context,
                                  AutocompleteOnSelected<ProductDetails>
                                      onSelected,
                                  Iterable<ProductDetails> options) {
                                return Align(
                                  alignment: Alignment.topLeft,
                                  child: Material(
                                    child: Container(
                                      width:
                                          SizeConfig.blockSizeHorizontal * 50,
                                      height: SizeConfig.blockSizeVertical * 40,
                                      color: Colors.cyan,
                                      child: ListView.builder(
                                        padding: EdgeInsets.all(10.0),
                                        itemCount: options.length,
                                        itemBuilder:
                                            (BuildContext context, int index) {
                                          final ProductDetails option =
                                              options.elementAt(index);
                                          return GestureDetector(
                                            onTap: () {
                                              onSelected(option);
                                            },
                                            child: ListTile(
                                              title: Text(option.productName,
                                                  style: const TextStyle(
                                                      color: Colors.white)),
                                            ),
                                          );
                                        },
                                      ),
                                    ),
                                  ),
                                );
                              }),
                        ),
                        SizedBox(
                          width: SizeConfig.blockSizeHorizontal * 15,
                          child: TextField(
                            controller: productQuantity,
                            showCursor: true,
                            keyboardType: TextInputType.number,
                            decoration: InputDecoration(
                                fillColor: Colors.white, hintText: 'Qty'),
                          ),
                        ),
                        ElevatedButton(
                          onPressed: () async {
                            if (productName != '' &&
                                productQuantity.text != '') {
                              setState(() {
                                products[productName] =
                                    int.parse(productQuantity.text);
                              });
                              print(products);
                              print('say hello for product details');
                            }
                            setState(() {
                              productQuantity.clear();
                              productName = '';
                              _textEditingControllerAutoComplete.clear();
                            });
                          },
                          child: Text('Add',
                              style: TextStyle(
                                color: Colors.black,
                              )),
                          style: ButtonStyle(
                            backgroundColor: WidgetStateProperty.resolveWith(
                                (states) => Colors.blue),
                            elevation: WidgetStateProperty.resolveWith(
                                (states) => 4.0),
                          ),
                        ),
                      ],
                    ),
                    Center(
                      child: SizedBox(
                        width: SizeConfig.blockSizeHorizontal * 80,
                        child: TextField(
                          controller: productDescription,
                          showCursor: true,
                          keyboardType: TextInputType.text,
                          decoration: InputDecoration(
                              fillColor: Colors.white,
                              hintText: 'Cooking Instruction'),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: SizeConfig.blockSizeVertical * 3,
                    ),
                    Container(
                      height: SizeConfig.blockSizeVertical * 6,
                      child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: <Widget>[
                            SizedBox(
                              width: SizeConfig.blockSizeHorizontal * 40,
                              child: ListTile(
                                title: const Text('Cash'),
                                leading: Radio<SingingCharacter>(
                                  fillColor: WidgetStateColor.resolveWith(
                                      (states) => Colors.redAccent.shade700),
                                  value: SingingCharacter.cash,
                                  groupValue: _character,
                                  onChanged: (SingingCharacter? value) {
                                    setState(() {
                                      _character = value;
                                      typeOfPayment = 'CH';
                                    });
                                  },
                                ),
                              ),
                            ),
                            SizedBox(
                              width: SizeConfig.blockSizeHorizontal * 40,
                              child: ListTile(
                                title: const Text('Online'),
                                leading: Radio<SingingCharacter>(
                                  fillColor: WidgetStateColor.resolveWith(
                                      (states) => Colors.redAccent.shade700),
                                  value: SingingCharacter.online,
                                  groupValue: _character,
                                  onChanged: (SingingCharacter? value) {
                                    setState(() {
                                      _character = value;
                                      typeOfPayment = 'OE';
                                    });
                                  },
                                ),
                              ),
                            ),
                          ]),
                    ),
                    SizedBox(
                      height: SizeConfig.blockSizeVertical * 2,
                    ),
                    Container(
                      width: SizeConfig.blockSizeHorizontal * 50,
                      child: ButtonWidget(
                        text: 'See Preview',
                        onClicked: () async {
                          productRate = 0;
                          products.forEach((key, value) {
                            dishName.forEach((element) {
                              if (element.productName == key) {
                                productRate = int.parse(element.productPrice);
                              }
                            });
                            Map<int, int> itemQuantityAndRate = {};
                            itemQuantityAndRate[productRate] = value;
                            itemNameList[key] = itemQuantityAndRate;
                          });
                          print(itemQuantityAndRate);
                          print("printing table data");
                          print(itemNameList);
                          showDialog(
                              context: context,
                              builder: (_) {
                                return CupertinoAlertDialog(
                                  key: _alertDialoguePreviewKey,
                                  title: Text('KOT BILL PREVIEW'),
                                  content: PreviewAlertDialogue(
                                    itemNameListm: itemNameList,
                                  ),
                                  actions: <CupertinoDialogAction>[
                                    CupertinoDialogAction(
                                      child: const Text('CANCEL'),
                                      onPressed: () {
                                        Navigator.pop(context);
                                      },
                                    ),
                                    CupertinoDialogAction(
                                      child: const Text('Ok!'),
                                      isDestructiveAction: true,
                                      onPressed: () {
                                        // Do something destructive.
                                        Navigator.pop(context);
                                      },
                                    )
                                  ],
                                );
                              });
                        },
                      ),
                    ),
                    Container(
                      child: Padding(
                        padding: const EdgeInsets.all(2.0),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: <Widget>[
                            SizedBox(
                              width: 10,
                            ),
                            Text(
                              'Device:',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(
                              width: 10,
                            ),
                            Expanded(
                              child: DropdownButton(
                                items: _getDeviceItems(),
                                onChanged: (value) => setState(() {
                                  if (value != null)
                                    _device = value as BluetoothDevice;
                                }),
                                value: _device,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.brown),
                          onPressed: () {
                            initPlatformState();
                          },
                          child: Text(
                            'Refresh',
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                        SizedBox(
                          width: 10,
                        ),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                              backgroundColor:
                                  _connected ? Colors.red : Colors.green),
                          onPressed: _connected ? _disconnect : _connect,
                          child: Text(
                            _connected ? 'Disconnect' : 'Connect',
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ],
                    ),
                    Padding(
                      padding: EdgeInsets.all(5.0),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(
                                left: 10.0, right: 10.0, top: 10),
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.brown),
                              onPressed: _connected
                                  ? () {
                                      productRate = 0;
                                      itemNameList.clear();
                                      products.forEach((key, value) {
                                        dishName.forEach((element) {
                                          if (element.productName == key) {
                                            productRate =
                                                int.parse(element.productPrice);
                                          }
                                        });
                                        itemQuantityAndRate = {};
                                        itemQuantityAndRate[productRate] =
                                            value;
                                        itemNameList[key] = itemQuantityAndRate;
                                      });
                                      print(itemQuantityAndRate);
                                      print("printing table data");
                                      print(itemNameList);
                                      kotPrint.sample(
                                          pathImage,
                                          itemNameList,
                                          (typeOfPayment.contains('CH')
                                              ? billNumberCash
                                              : billNumberOnline),
                                          bluetooth,
                                          productDescription.text);
                                    }
                                  : null,
                              child: Text('PRINT KOT',
                                  style: TextStyle(color: Colors.white)),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(
                                left: 10.0, right: 10.0, top: 10),
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.brown),
                              onPressed: _connected
                                  ? () async {
                                      productRate = 0;
                                      itemNameList.clear();
                                      products.forEach((key, value) {
                                        dishName.forEach((element) {
                                          if (element.productName == key) {
                                            productRate =
                                                int.parse(element.productPrice);
                                          }
                                        });
                                        itemQuantityAndRate = {};
                                        itemQuantityAndRate[productRate] =
                                            value;
                                        itemNameList[key] = itemQuantityAndRate;
                                      });
                                      print(itemQuantityAndRate);
                                      print("printing table data");
                                      print(itemNameList);
                                      if (flagPrintButtonPressed) {
                                        flagPrintButtonPressed = true; //false;
                                        if (typeOfPayment == 'CH') {
                                          billPrint.sample(
                                              pathImage,
                                              itemNameList,
                                              customerName.text,
                                              billNumberCash,
                                              bluetooth,
                                              productDescription.text);
                                          databaseInstanceBill
                                              .update({'cash': billNumberCash});
                                          await databaseInstanceOrders
                                              .ref("orders/cash/" +
                                                  billDate +
                                                  "/")
                                              .push()
                                              .set({
                                            "billnumber": billNumberCash,
                                            "name": customerName.text,
                                            "phone": customerPhn.text,
                                            "orderdetails": itemNameList
                                          });
                                        } else {
                                          billPrint.sample(
                                              pathImage,
                                              itemNameList,
                                              customerName.text,
                                              billNumberOnline,
                                              bluetooth,
                                              productDescription.text);
                                          databaseInstanceBill.update(
                                              {'online': billNumberOnline});
                                          databaseInstanceOrders
                                              .ref("orders/online/" +
                                                  billDate +
                                                  "/")
                                              .push()
                                              .set({
                                            "billnumber": billNumberOnline,
                                            "name": customerName.text,
                                            "phone": customerPhn.text,
                                            "orderdetails": itemNameList
                                          });
                                        }
                                      }
                                      setState(() {
                                        _generateNewBillButton = true;
                                      });
                                    }
                                  : null,
                              child: Text('PRINT BILL',
                                  style: TextStyle(color: Colors.white)),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Center(
                      child: ElevatedButton(
                        onPressed: _generateNewBillButton
                            ? () {
                                setState(() {
                                  _generateNewBillButton = false;
                                  customerName.clear();
                                  customerPhn.clear();
                                  itemNameList = {};
                                  products.clear();
                                  productDescription.clear();
                                  flagPrintButtonPressed = true;
                                  typeOfPayment.contains('OE')
                                      ? billNumberOnline = billDate +
                                          'OE' +
                                          (int.parse(billNumberOnline
                                                      .split('OE')[1]) +
                                                  1)
                                              .toString()
                                      : billNumberCash = billDate +
                                          'CH' +
                                          (int.parse(billNumberCash
                                                      .split('CH')[1]) +
                                                  1)
                                              .toString();
                                });
                              }
                            : null,
                        child: Text(
                          'Generate New Bill',
                          style: TextStyle(
                              fontSize: SizeConfig.safeBlockHorizontal * 5),
                        ),
                      ),
                    ),
                  ]),
            ))); // for searching the printers
  }
}
