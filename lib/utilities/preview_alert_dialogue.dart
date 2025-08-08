import 'package:flutter/material.dart';

class PreviewAlertDialogue extends StatefulWidget {
  const PreviewAlertDialogue({Key? key, required this.itemNameListm})
      : super(key: key);
  final Map<String, Map<int, int>> itemNameListm;

  @override
  State<StatefulWidget> createState() => _PreviewAlertDialogueState();
}

late Map<String, Map<int, int>> itemNameList;

class _PreviewAlertDialogueState extends State<PreviewAlertDialogue> {
  void initState() {
    super.initState();
    itemNameList = widget.itemNameListm;
    print(itemNameList);
  }

  @override
  Widget build(BuildContext context) {
    List<TableRow> tableRow = [];
    print('-----------------------');
    print('inside preview alert dialogue');
    print(itemNameList);
    if (itemNameList.length > 0) {
      itemNameList.forEach((key1, value1) {
        tableRow.add(TableRow(children: [
          Text(key1, style: TextStyle(fontSize: 16)),
          Text((value1.values.elementAt(0)).toString(),
              style: TextStyle(fontSize: 16)),
          Text((value1.keys.elementAt(0)).toString(),
              style: TextStyle(fontSize: 16)),
        ]));
      });
    } else {
      itemNameList.forEach((key1, value1) {
        tableRow.add(TableRow(children: [
          Text('NILL', style: TextStyle(fontSize: 16)),
          Text('NILL', style: TextStyle(fontSize: 16)),
          Text('NILL', style: TextStyle(fontSize: 16)),
        ]));
      });
    }
    return SizedBox(
      height: 500,
      child: Scaffold(
        body: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Table(
            children: [
              TableRow(
                children: [
                  Padding(
                      padding: EdgeInsets.fromLTRB(0, 2, 0, 2),
                      child: Text("Name", style: TextStyle(fontSize: 15))),
                  Text("Qty.", style: TextStyle(fontSize: 15)),
                  Text("Price", style: TextStyle(fontSize: 15)),
                  Text("Remove", style: TextStyle(fontSize: 15))
                ],
              ),
            ],
            border: TableBorder.all(),
          ),
          SizedBox(
            height: 400,
            width: 350,
            child: ListView.builder(
              itemCount: tableRow.length,
              itemBuilder: (context, index) {
                return Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      SizedBox(
                        width: 172,
                        child: Table(
                          defaultColumnWidth: FlexColumnWidth(),
                          textDirection: TextDirection.ltr,
                          children: [tableRow[index]],
                          border: TableBorder.all(),
                        ),
                      ),
                      SizedBox(
                        height: 20,
                        width: 55,
                        child: ElevatedButton(
                          onPressed: () {
                            print(index);
                            setState(() {
                              int i = 0;
                              var keyDelete;
                              itemNameList.forEach((key, value) {
                                if (i == index) {
                                  keyDelete = key;
                                }
                              });
                              itemNameList.remove(keyDelete);
                            });
                          },
                          child: Icon(Icons.delete_outline, size: 18.0),
                        ),
                      )
                    ]);
              },
            ),
          ),
        ]),
      ),
    );
  }
}
