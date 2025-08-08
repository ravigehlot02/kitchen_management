import 'package:blue_thermal_printer/blue_thermal_printer.dart';
import 'package:intl/intl.dart';

class ThermalKOTPrint {
  late BlueThermalPrinter bluetooth;

  sample(String pathImage, Map<String, Map<int, int>> itemNameList1,
      String countStorage, BlueThermalPrinter blue, String note) async {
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
    bluetooth.isConnected.then((isConnected) {
      if (isConnected!) {
        //bluetooth.printImage(pathImage);
        bluetooth.printCustom("ID: " + countStorage, 3, 1);
        bluetooth.printLeftRight(
            'Date: ' + formatter.format(DateTime.now()),
            'Time: ' +
                (DateTime.now().hour).toString().padLeft(2, '0') +
                ':' +
                (DateTime.now().minute).toString().padLeft(2, '0'),
            1);
        bluetooth.printCustom(
            "----------------------------------------------", 1, 1);
        itemNameList1.forEach((key1, value1) {
          bluetooth.printCustom(
              key1 + '  ' + value1.values.elementAt(0).toString(), 2, 1);
        });
        bluetooth.printCustom(
            "----------------------------------------------", 1, 1);
        bluetooth.printCustom("NOTE: " + note, 1, 1);
        bluetooth.printNewLine();
        bluetooth.paperCut();
      }
    });
  }
}
