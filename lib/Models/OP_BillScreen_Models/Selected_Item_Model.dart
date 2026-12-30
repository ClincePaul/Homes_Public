import 'dart:convert';

class SelectedItem {
  int hocooutpatient;
  int hosuhospital;
  int hosufinancialyear;
  int sucompany;
  int hosudepartment;
  int hosusubdepartment;
  int hosuinvestigation;
  int investigationrate;
  int noofinvestigation;
  int investigationcharge;
  int concessionpercentage;
  int concessionamount;
  int receiptamount;
  int paidamount;
  int hosudoctor;
  int hopapatient;
  String accountdate;
  int entryuserid;
  String rateeditable;
  String collectiontype;
  int requisitionno;
  String remarks;
  int doctorprotect;
  int hopaconcession;
  int hopacredit;
  String departmentwisecredit;
  String departmentwiseconcession;
  int departmentconcession;
  int departmentcredit;
  int hosudepartmentcategory;
  int hopacorequisition;
  String creditbill;
  String creditduecash;
  int patientcode;
  String credittype;
  String investigationname;
  String? cgstamount;
  String? sgstamount;
  String? igstamount;
  String? gstamount;
  int? calculatedAmount;
  int? homrps;

  SelectedItem({
    required this.hocooutpatient,
    required this.hosuhospital,
    required this.hosufinancialyear,
    required this.sucompany,
    required this.hosudepartment,
    required this.hosusubdepartment,
    required this.hosuinvestigation,
    required this.investigationrate,
    required this.noofinvestigation,
    required this.investigationcharge,
    required this.concessionpercentage,
    required this.concessionamount,
    required this.receiptamount,
    required this.paidamount,
    required this.hosudoctor,
    required this.hopapatient,
    required this.accountdate,
    required this.entryuserid,
    required this.rateeditable,
    required this.collectiontype,
    required this.requisitionno,
    required this.remarks,
    required this.doctorprotect,
    required this.hopaconcession,
    required this.hopacredit,
    required this.departmentwisecredit,
    required this.departmentwiseconcession,
    required this.departmentconcession,
    required this.departmentcredit,
    required this.hosudepartmentcategory,
    required this.hopacorequisition,
    required this.creditbill,
    required this.creditduecash,
    required this.patientcode,
    required this.credittype,
    required this.investigationname,
    this.cgstamount,
    this.igstamount,
    this.sgstamount,
    this.gstamount,
    this.calculatedAmount,
    this.homrps,
  });

  Map<String, dynamic> toJson() {
    return {
      'hocooutpatient': hocooutpatient,
      'hosuhospital': hosuhospital,
      'hosufinancialyear': hosufinancialyear,
      'sucompany': sucompany,
      'hosudepartment': hosudepartment,
      'hosusubdepartment': hosusubdepartment,
      'hosuinvestigation': hosuinvestigation,
      'investigationrate': investigationrate,
      'noofinvestigation': noofinvestigation,
      'investigationcharge': investigationcharge,
      'concessionpercentage': concessionpercentage,
      'concessionamount': concessionamount,
      'receiptamount': receiptamount,
      'paidamount': paidamount,
      'hosudoctor': hosudoctor,
      'hopapatient': hopapatient,
      'accountdate': accountdate,
      'entryuserid': entryuserid,
      'rateeditable': rateeditable,
      'collectiontype': collectiontype,
      'requisitionno': requisitionno,
      'remarks': remarks,
      'doctorprotect': doctorprotect,
      'hopaconcession': hopaconcession,
      'hopacredit': hopacredit,
      'departmentwisecredit': departmentwisecredit,
      'departmentwiseconcession': departmentwiseconcession,
      'departmentconcession': departmentconcession,
      'departmentcredit': departmentcredit,
      'hosudepartmentcategory': hosudepartmentcategory,
      'hopacorequisition': hopacorequisition,
      'creditbill': creditbill,
      'creditduecash': creditduecash,
      'patientcode': patientcode,
      'credittype': credittype,
      'investigationname': investigationname,
      'cgstamount': cgstamount,
      'sgstamount': sgstamount,
      'igstamount': igstamount,
      'gstamount': gstamount,
      'calculatedamount': calculatedAmount,
      'homrps': homrps,
    };
  }

  @override
  String toString() {
    return jsonEncode(toJson());
  }
}
