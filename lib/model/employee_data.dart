import 'package:json_annotation/json_annotation.dart';
part 'employee_data.g.dart';

@JsonSerializable()
class EmployeeData {
  String  employeeName,employeeDesignation,workDescription,employeeExpertise,cuisineKnown;
  int employeeNumber;
  DateTime employeeDOB,employeeDOJ,employeeDOL,shiftSTime,shiftETime,breakTimeA;

  EmployeeData({required this.employeeName, required this.employeeDesignation, required this.workDescription, required this.employeeExpertise
    , required this.cuisineKnown,required this.employeeNumber,required this.employeeDOB, required this.employeeDOJ
    ,required  this.employeeDOL, required  this.shiftSTime, required  this.shiftETime, required  this.breakTimeA});

  factory EmployeeData.fromJson(Map<String,dynamic> json)=>_$EmployeeDataFromJson(json);

  Map<String, dynamic> toJson() =>_$EmployeeDataToJson(this);
}