import 'package:flutter/material.dart';

class InvestigationsModel {
  final int hosuinvestigation;
  final String investigationname;
  final int hosudepartment;
  final int hosusubdepartment;
  final String departmentname;
  final String subdepartmentname;
  final int investigationcharge;
  final int hosuhospital;
  final int hosudepartmentcategory;
  final int hosufinancialyear;
  final String rateeditable;
  final String ratecolor;
  final String showperformdoctor;
  final double? cgstPercentage;
  final double? sgstPercentage;
  final double? igstPercentage;
  final double? cgstAmount;
  final double? igstAmount;
  final double? sgstAmount;
  final double? gstAmount;
  final String collectiontype; //thsi name should be same as requisition model because it used in both op billing incestigation cards inside teh sheet and inside teh table too

  InvestigationsModel({
    required this.hosuinvestigation,
    required this.investigationname,
    required this.hosudepartment,
    required this.hosusubdepartment,
    required this.departmentname,
    required this.subdepartmentname,
    required this.investigationcharge,
    required this.hosuhospital,
    required this.hosudepartmentcategory,
    required this.hosufinancialyear,
    required this.rateeditable,
    required this.ratecolor,
    required this.showperformdoctor,
    this.cgstPercentage,
    this.igstPercentage,
    this.sgstPercentage,
    this.cgstAmount,
    this.gstAmount,
    this.igstAmount,
    this.sgstAmount,
    required this.collectiontype,
  });

  factory InvestigationsModel.fromJson(Map<String, dynamic> json) {
    return InvestigationsModel(
      ratecolor: json['color'] ?? Colors.black,
      hosuinvestigation: json['hosuinvestigation'] ?? 0,
      investigationname: json['investigationname'].trim() ?? '',
      hosudepartment: json['hosudepartment'] ?? 0,
      hosusubdepartment: json['hosusubdepartment'] ?? 0,
      departmentname: json['departmentname'] ?? '',
      subdepartmentname: json['subdepartmentname'] ?? '',
      hosudepartmentcategory: json['hosudepartmentcategory'] ?? 0,
      investigationcharge: json['investigationcharge'] ?? 0,
      hosufinancialyear: json['hosufinancialyear'] ?? 0,
      hosuhospital: json['hosuhospital'] ?? 0,
      rateeditable: json['rateeditable'] ?? 0,
      showperformdoctor: json['showperformdoctor'] ?? 'Y',
      cgstPercentage: json['cgst'] ?? 0.0000,
      sgstPercentage: json['sgst'] ?? 0.0000,
      igstPercentage: json['igst'] ?? 0.0000,
      cgstAmount: json['cgstamount'] ?? 0.0,
      gstAmount: json['gstamount'] ?? 0.0,
      igstAmount: json['igstamount'] ?? 0.0,
      sgstAmount: json['sgstamount'] ?? 0.0,
      collectiontype: json['collectiontype'] ?? 'I',
    );
  }
}
