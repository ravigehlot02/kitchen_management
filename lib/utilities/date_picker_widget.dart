import 'package:flutter/material.dart';

class DatePickerWidget extends StatefulWidget{
  final ValueChanged<DateTime> onDateTimeChanged;

  DatePickerWidget({Key? key,required this.onDateTimeChanged}): super(key: key);

  @override
  _DatePickerWidgetState createState() => _DatePickerWidgetState();
}

class _DatePickerWidgetState extends State<DatePickerWidget>{

  DateTime date=DateTime.now();
  String getText(){return '${date.day}/${date.month}/${date.year}';}

  @override
  Widget build(BuildContext context) => TextButton(
    child: Padding(
      padding: EdgeInsets.only(left: 8.0),
      child: Text(getText(),
        style: TextStyle(color: Colors.black,
          fontFamily: 'Rubik',
          fontWeight: FontWeight.w600,
          fontSize: 18.0,
        ),
      ),
    ),
     onPressed:  ()=> {
      pickDate(context),
     },
  );

  Future pickDate(BuildContext context) async {

    final initialDate = DateTime.now();
    final DateTime newDate = await showDatePicker(firstDate: DateTime(DateTime.now().year),
        initialDate: initialDate,
        lastDate: DateTime(DateTime.now().year + 10),
        context: context) as DateTime;
    setState(() {
      date = newDate;
      widget.onDateTimeChanged(newDate);
    });

  }

}