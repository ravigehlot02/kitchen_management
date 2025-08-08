import 'dart:async';
import 'dart:collection';
import 'package:beans_and_greens/utilities/inventory_cards.dart';
import 'package:beans_and_greens/model/inventory_item.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'drawer_content.dart';
import '../utilities/inventory_form.dart';

class MenuScreen extends StatefulWidget {
  const MenuScreen({Key? key, required this.title, required this.user})
      : super(key: key);
  final String title;
  final String user;
  static const String routeName = '/MenuScreen';

  @override
  _MenuScreenState createState() => _MenuScreenState();
}

final databaseInstance = FirebaseDatabase.instance;
late Future<LinkedHashMap<dynamic, dynamic>> futureStream;
List<InventoryCards> inventoryCardListSource = [];
List<InventoryCards> inventoryCardListGrocery = [];
List<InventoryCards> inventoryCardListVegetable = [];
List<InventoryCards> inventoryCardListSauce = [];
List<InventoryCards> inventoryCardListPackaging = [];

String appBarTitle1 = '';

class _MenuScreenState extends State<MenuScreen> {
  Icon actionIcon = Icon(
    Icons.search,
    color: Colors.orange,
  );
  static var _scaffoldKey = new GlobalKey<ScaffoldState>();
  static var _inventoryFormKey = new GlobalKey();
  final key = GlobalKey<ScaffoldState>();
  final TextEditingController _searchQuery = TextEditingController();
  static List<InventoryCards> _searchList = [];
  String _searchText = "";
  static late StreamSubscription<dynamic> streamSubscription;
  late DateTime currentBackPressTime;

  _MenuScreenState() {
    _searchQuery.addListener(() {
      if (_searchQuery.text.isEmpty) {
        setState(() {
          _searchText = "";
          _searchList = _buildSearchList(inventoryCardListSource);
        });
      } else {
        setState(() {
          _searchText = _searchQuery.text;
        });
      }
    });
  }

  @override
  void initState() {
    super.initState();
    appBarTitle1 = widget.title;
    _loadData();
  }

  @override
  void dispose() {
    super.dispose();
    streamSubscription.cancel();
  }

  Future<List<InventoryCards>> _loadData() async {
    streamSubscription =
        databaseInstance.ref("inventory").onValue.listen((event) {
      inventoryCardListSource = [];
      final data = event.snapshot.value as LinkedHashMap<dynamic, dynamic>;
      data.forEach((key, value) {
        final dataInventory = Map<String, dynamic>.from(value);
        InventoryItem inventoryItem = InventoryItem.fromJson(
            dataInventory); // add here condition to check if item not already added.
        inventoryCardListSource.add(
            InventoryCards(inventoryItem: inventoryItem, inventoryKey: key));
      });
    });

    return inventoryCardListSource;
  }

  List<InventoryCards> _buildSearchList(List<InventoryCards> sourceList) {
    _searchList = [];
    if (_searchText.isEmpty) {
      _searchList = sourceList;
      return _searchList; //_list.map((contact) =>  Uiitem(contact)).toList();
    } else {
      _searchList = sourceList
          .where((element) => element.inventoryItem.name
              .toLowerCase()
              .contains(_searchText.toLowerCase()))
          .toList();
      print('This is the search list build search' + '${_searchList.length}');
      return _searchList; //_searchList.map((contact) =>  Uiitem(contact)).toList();
    }
  }

  Widget appBarTitle = Text(
    appBarTitle1,
    style: TextStyle(color: Colors.white),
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
            onPressed: () {
              setState(() {
                if (this.actionIcon.icon == Icons.search) {
                  this.actionIcon = Icon(
                    Icons.close,
                    color: Colors.orange,
                  );
                  this.appBarTitle = TextField(
                    controller: _searchQuery,
                    style: TextStyle(
                      color: Colors.orange,
                    ),
                    decoration: InputDecoration(
                        hintText: "Search here..",
                        hintStyle: TextStyle(color: Colors.white)),
                    onChanged: (text) {
                      _handleSearchStart();
                    },
                  );
                } else {
                  _handleSearchEnd();
                }
              });
            },
          ),
        ]);
  }

  void _handleSearchStart() {
    setState(() {
      _buildSearchList(inventoryCardListSource);
    });
  }

  void _handleSearchEnd() {
    setState(() {
      this.actionIcon = Icon(
        Icons.search,
        color: Colors.orange,
      );
      this.appBarTitle = Text(
        "Home",
        style: TextStyle(color: Colors.white),
      );
      _searchQuery.clear();
    });
  }

  Widget getBody() {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.green[800],
          toolbarHeight: 0,
          bottom: const TabBar(
            isScrollable: true,
            labelColor: Colors.black,
            tabs: [
              Tab(
                text: 'Grocery',
                icon: Icon(Icons.local_grocery_store),
              ),
              Tab(
                text: 'Vegetable',
                icon: Icon(Icons.fastfood),
              ),
              Tab(
                text: 'Sauce',
                icon: Icon(Icons.liquor),
              ),
              Tab(
                text: 'Packaging',
                icon: Icon(Icons.backpack_sharp),
              ),
            ],
          ),
          title: null,
        ),
        body: Container(
          child: TabBarView(
            children: [
              FutureBuilder(
                  future: _loadData(),
                  builder: (BuildContext context,
                      AsyncSnapshot<List<InventoryCards>> snapshot) {
                    print(snapshot);
                    print('------------------');
                    if (snapshot.connectionState == ConnectionState.done) {
                      inventoryCardListGrocery = [];
                      inventoryCardListGrocery = inventoryCardListSource
                          .where((element) => element.inventoryItem.category
                              .toLowerCase()
                              .contains('grocery'))
                          .toList();
                      print(inventoryCardListGrocery);
                      return GridView(
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                          crossAxisSpacing: 0,
                          mainAxisSpacing: 0,
                        ),
                        children: (_searchText == '')
                            ? inventoryCardListGrocery
                            : _buildSearchList(inventoryCardListGrocery),
                      );
                    } else if (snapshot.connectionState ==
                        ConnectionState.none) {
                      return Center(child: Text("No data Yet"));
                    } else {
                      return Center(
                        child: const CircularProgressIndicator(
                          backgroundColor: Colors.redAccent,
                          valueColor: AlwaysStoppedAnimation(Colors.green),
                        ),
                      );
                    }
                  }),
              FutureBuilder(
                  future: _loadData(),
                  builder: (BuildContext context,
                      AsyncSnapshot<List<InventoryCards>> snapshot) {
                    print(snapshot);
                    print('------------------');
                    if (snapshot.connectionState == ConnectionState.done) {
                      inventoryCardListVegetable = [];
                      inventoryCardListVegetable = inventoryCardListSource
                          .where((element) => element.inventoryItem.category
                              .toLowerCase()
                              .contains('vegetable'))
                          .toList();
                      print(inventoryCardListVegetable);
                      return GridView(
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                          crossAxisSpacing: 0,
                          mainAxisSpacing: 0,
                        ),
                        children: (_searchText == '')
                            ? inventoryCardListVegetable
                            : _buildSearchList(inventoryCardListVegetable),
                      );
                    } else if (snapshot.connectionState ==
                        ConnectionState.none) {
                      return Center(child: Text("No data Yet"));
                    } else {
                      return Center(
                        child: const CircularProgressIndicator(
                          backgroundColor: Colors.redAccent,
                          valueColor: AlwaysStoppedAnimation(Colors.green),
                        ),
                      );
                    }
                  }),
              FutureBuilder(
                  future: _loadData(),
                  builder: (BuildContext context,
                      AsyncSnapshot<List<InventoryCards>> snapshot) {
                    print(snapshot);
                    print('------------------');
                    if (snapshot.connectionState == ConnectionState.done) {
                      inventoryCardListSauce = [];
                      inventoryCardListSauce = inventoryCardListSource
                          .where((element) => element.inventoryItem.category
                              .toLowerCase()
                              .contains('sauce'))
                          .toList();
                      print(inventoryCardListSauce);
                      return GridView(
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                          crossAxisSpacing: 0,
                          mainAxisSpacing: 0,
                        ),
                        children: (_searchText == '')
                            ? inventoryCardListSauce
                            : _buildSearchList(inventoryCardListSauce),
                      );
                    } else if (snapshot.connectionState ==
                        ConnectionState.none) {
                      return Center(child: Text("No data Yet"));
                    } else {
                      return Center(
                        child: const CircularProgressIndicator(
                          backgroundColor: Colors.redAccent,
                          valueColor: AlwaysStoppedAnimation(Colors.green),
                        ),
                      );
                    }
                  }),
              FutureBuilder(
                  future: _loadData(),
                  builder: (BuildContext context,
                      AsyncSnapshot<List<InventoryCards>> snapshot) {
                    print(snapshot);
                    for (int i = 0; i < inventoryCardListSource.length; i++) {
                      print(inventoryCardListSource[i].inventoryItem.category);
                    }
                    print('------------------');
                    if (snapshot.connectionState == ConnectionState.done) {
                      inventoryCardListPackaging = [];
                      inventoryCardListPackaging = inventoryCardListSource
                          .where((element) => element.inventoryItem.category
                              .toLowerCase()
                              .contains('packaging'))
                          .toList();
                      print(inventoryCardListPackaging);
                      return GridView(
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                          crossAxisSpacing: 0,
                          mainAxisSpacing: 0,
                        ),
                        children: (_searchText == '')
                            ? inventoryCardListPackaging
                            : _buildSearchList(inventoryCardListPackaging),
                      );
                    } else if (snapshot.connectionState ==
                        ConnectionState.none) {
                      return Center(child: Text("No data Yet"));
                    } else {
                      return Center(
                        child: const CircularProgressIndicator(
                          backgroundColor: Colors.redAccent,
                          valueColor: AlwaysStoppedAnimation(Colors.green),
                        ),
                      );
                    }
                  }),
            ],
          ),
        ),
      ),
    );
  }

  Future<bool> onWillPop() {
    DateTime now = DateTime.now();
    if (now.difference(currentBackPressTime) > Duration(seconds: 2)) {
      currentBackPressTime = now;
      const SnackBar(content: Text('Press back button one more time'));
      return Future.value(false);
    }
    return Future.value(true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: buildBar(context),
      key: _scaffoldKey,
      body: PopScope(child: getBody()),
      drawer: DrawerContent(title: widget.title),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        backgroundColor: Colors.green,
        onPressed: () {
          showDialog(
            context: context,
            builder: (_) => AlertDialog(
                content: InventoryForm(
              key: _inventoryFormKey,
            )),
          );
        },
      ),
    );
  }
}
