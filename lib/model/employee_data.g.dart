// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'employee_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

EmployeeData _$EmployeeDataFromJson(Map<String, dynamic> json) => EmployeeData(
      employeeName: json['employeeName'] as String,
      employeeDesignation: json['employeeDesignation'] as String,
      workDescription: json['workDescription'] as String,
      employeeExpertise: json['employeeExpertise'] as String,
      cuisineKnown: json['cuisineKnown'] as String,
      employeeNumber: json['employeeNumber'] as int,
      employeeDOB: DateTime.parse(json['employeeDOB'] as String),
      employeeDOJ: DateTime.parse(json['employeeDOJ'] as String),
      employeeDOL: DateTime.parse(json['employeeDOL'] as String),
      shiftSTime: DateTime.parse(json['shiftSTime'] as String),
      shiftETime: DateTime.parse(json['shiftETime'] as String),
      breakTimeA: DateTime.parse(json['breakTimeA'] as String),
    );

Map<String, dynamic> _$EmployeeDataToJson(EmployeeData instance) =>
    <String, dynamic>{
      'employeeName': instance.employeeName,
      'employeeDesignation': instance.employeeDesignation,
      'workDescription': instance.workDescription,
      'employeeExpertise': instance.employeeExpertise,
      'cuisineKnown': instance.cuisineKnown,
      'employeeNumber': instance.employeeNumber,
      'employeeDOB': instance.employeeDOB.toIso8601String(),
      'employeeDOJ': instance.employeeDOJ.toIso8601String(),
      'employeeDOL': instance.employeeDOL.toIso8601String(),
      'shiftSTime': instance.shiftSTime.toIso8601String(),
      'shiftETime': instance.shiftETime.toIso8601String(),
      'breakTimeA': instance.breakTimeA.toIso8601String(),
    };
