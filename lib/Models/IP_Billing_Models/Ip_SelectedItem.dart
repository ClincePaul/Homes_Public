import 'dart:convert';

class IPSelectedItem {
  int code;
  int hoenRequisition;
  int? hosuhospital;
  int? hosufinancialyear;
  int hopaProvisionalDetails;
  int hosuDoctor;
  String accountDate;
  String requisitionDate;
  String requisitionStatus;
  int hosuDepartment;
  String departmentName;
  int hosuSubDepartment;
  String subDepartmentName;
  int hosuInvestigation;
  String investigationname;
  int hosuOt;
  int hosuConcession;
  int hosuAuthorisor;
  int investigationrate;
  int noOfInvestigation;
  int investigationCharge;
  int concessionPercentage;
  int concessionamount;
  int creditamount;
  int investigationAmount;
  int entryUserId;
  String remarks;
  int hopapatient;
  int hosuCredit;
  String rateEditable;
  int requisitionNo;
  String collectionType;
  int doctorProtect;
  int hopaConcession;
  int hopaCredit;
  String departmentWiseCredit;
  String departmentWiseConcession;
  int departmentConcession;
  int departmentCredit;
  int hosuDepartmentCategory;
  int hopaCoRequisition;
  String creditBill;
  String creditDueCash;
  String creditPackageDivision;
  String departmentPackageDivision;
  int patientCode;
  int additionalCredit;
  String creditType;
  String restrictionOnNumber;
  int paidamount;
  int? homrps;



  IPSelectedItem({
    required this.code,
    required this.hoenRequisition,
    this.hosuhospital,
    this.hosufinancialyear,
    required this.hopaProvisionalDetails,
    required this.hosuDoctor,
    required this.accountDate,
    required this.requisitionDate,
    required this.requisitionStatus,
    required this.hosuDepartment,
    required this.departmentName,
    required this.hosuSubDepartment,
    required this.subDepartmentName,
    required this.hosuInvestigation,
    required this.investigationname,
    required this.hosuOt,
    required this.hosuConcession,
    required this.hosuAuthorisor,
    required this.investigationrate,
    required this.noOfInvestigation,
    required this.investigationCharge,
    required this.concessionPercentage,
    required this.concessionamount,
    required this.creditamount,
    required this.investigationAmount,
    required this.entryUserId,
    required this.remarks,
    required this.hopapatient,
    required this.hosuCredit,
    required this.rateEditable,
    required this.requisitionNo,
    required this.collectionType,
    required this.doctorProtect,
    required this.hopaConcession,
    required this.hopaCredit,
    required this.departmentWiseCredit,
    required this.departmentWiseConcession,
    required this.departmentConcession,
    required this.departmentCredit,
    required this.hosuDepartmentCategory,
    required this.hopaCoRequisition,
    required this.creditBill,
    required this.creditDueCash,
    required this.creditPackageDivision,
    required this.departmentPackageDivision,
    required this.patientCode,
    required this.additionalCredit,
    required this.creditType,
    required this.restrictionOnNumber,
    required this.paidamount,
    this.homrps,

  });

  Map<String, dynamic> toJson() {
    return {
      'code': code,
      'hosuhospital': hosuhospital,
      'hosufinancialyear': hosufinancialyear,
      'hoenrequisition': hoenRequisition,
      'hopaprovisionaldetails': hopaProvisionalDetails,
      'hosudoctor': hosuDoctor,
      'accountdate': accountDate,
      'requisitiondate': requisitionDate,
      'requisitionstatus': requisitionStatus,
      'hosudepartment': hosuDepartment,
      'departmentname': departmentName,
      'hosusubdepartment': hosuSubDepartment,
      'subdepartmentname': subDepartmentName,
      'hosuinvestigation': hosuInvestigation,
      'investigationname': investigationname,
      'hosuot': hosuOt,
      'hosuconcession': hosuConcession,
      'hosuauthorisor': hosuAuthorisor,
      'investigationrate': investigationrate,
      'noofinvestigation': noOfInvestigation,
      'investigationcharge': investigationCharge,
      'concessionpercentage': concessionPercentage,
      'concessionamount': concessionamount,
      'creditamount' : creditamount,
      'investigationamount': investigationAmount,
      'entryuserid': entryUserId,
      'remarks': remarks,
      'hopapatient': hopapatient,
      'hosucredit': hosuCredit,
      'rateeditable': rateEditable,
      'requisitionno': requisitionNo,
      'collectiontype': collectionType,
      'doctorprotect': doctorProtect,
      'hopaconcession': hopaConcession,
      'hopacredit': hopaCredit,
      'departmentwisecredit': departmentWiseCredit,
      'departmentwiseconcession': departmentWiseConcession,
      'departmentconcession': departmentConcession,
      'departmentcredit': departmentCredit,
      'hosudepartmentcategory': hosuDepartmentCategory,
      'hopacorequisition': hopaCoRequisition,
      'creditbill': creditBill,
      'creditduecash': creditDueCash,
      'creditpackagedivision': creditPackageDivision,
      'departmentpackagedivision': departmentPackageDivision,
      'patientcode': patientCode,
      'additionalcredit': additionalCredit,
      'credittype': creditType,
      'restrictiononnumber': restrictionOnNumber,
      'paidamount' : paidamount,
      'homrps' : homrps,
    };
  }

  @override
  String toString() {
    return jsonEncode(toJson());
  }
}
