import 'package:blue_thermal_printer/blue_thermal_printer.dart';
import 'package:intl/intl.dart';

class ThermalPrint {

  late BlueThermalPrinter bluetooth;

  sample(String pathImage,Map<String, Map<int, int>> itemNameList1,String custName,String countStorage,BlueThermalPrinter blue,String note) async {
    bluetooth = blue;

    print(itemNameList1);
    print('-------------------------------------------------------------');
    //SIZE
    // 0- normal size text
    // 1- only bold text
    // 2- bold with medium text
    // 3- bold with large text
    //ALIGN
    // 0- ESC_ALIGN_LEFT
    // 1- ESC_ALIGN_CENTER
    // 2- ESC_ALIGN_RIGHT

//     var response = await http.get("IMAGE_URL");
//     Uint8List bytes = response.bodyBytes;
    var formatter = new DateFormat('dd/MM/yyyy');
    int finalTotal = 0;
    bluetooth.isConnected.then((isConnected) {
      if (isConnected!) {
        //bluetooth.printImage(pathImage);
        bluetooth.printNewLine();
        bluetooth.printCustom("Beans and Greens", 3, 1);
        bluetooth.printCustom("Add: Narpat Nagar", 1, 1);
        bluetooth.printCustom("Pal Road, Jodhpur", 1, 1);
        bluetooth.printCustom("T: 02913592620", 1, 1);
        bluetooth.printCustom("----------------------------------------------",1,1);
        bluetooth.printCustom("FSSAI LIC. No.: 22222074000962 ", 1, 1);
        bluetooth.printLeftRight('Date: ' + formatter.format(DateTime.now()), 'Bill No. ' + countStorage, 1);
        bluetooth.printLeftRight('Time: ' + (DateTime
            .now()
            .hour).toString().padLeft(2, '0') +
            ':' +
            (DateTime
                .now()
                .minute).toString().padLeft(2, '0'), '', 1);
        bluetooth.printNewLine();
        bluetooth.printCustom("TAKE AWAY", 2, 1);
        bluetooth.printNewLine();
        bluetooth.printLeftRight("NAME: "+custName,'', 1);
        bluetooth.printCustom("Summary", 2, 1);
        bluetooth.printCustom("----------------------------------------------",1,1);
        bluetooth.printNewLine();
        bluetooth.printLeftRight("Items", "Price   Amount", 1, format: "%-15s %15s %n");
        itemNameList1.forEach((key1, value1) {
          bluetooth.printCustom("    "+key1, 1, 0);
          bluetooth.printLeftRight(value1.keys.elementAt(0).toString()+' X '+ value1.values.elementAt(0).toString(),value1.keys.elementAt(0).toString()+'         '+ (value1.keys.elementAt(0) * value1.values.elementAt(0)).toString(), 1, format: "%-15s %15s %n");
          finalTotal =
              finalTotal + value1.keys.elementAt(0) * value1.values.elementAt(0);
        });
        bluetooth.printCustom("----------------------------------------------",1,1);
        bluetooth.printLeftRight("Total", "Rs. "+finalTotal.toString(), 3, format: "%-15s %15s %n");
        bluetooth.printCustom("----------------------------------------------",1,1);
        bluetooth.printCustom("NOTE: "+note,1,1);
        bluetooth.printNewLine();
        bluetooth.printNewLine();
        bluetooth.paperCut();
      }
    }).onError((error, stackTrace) {
      print(error);
    });

  }
}