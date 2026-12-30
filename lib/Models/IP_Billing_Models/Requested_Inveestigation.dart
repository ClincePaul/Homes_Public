
import 'package:homes/Models/OP_BillScreen_Models/Patient_request_Model.dart';

class IpRequestedInvestigations {
  int code;
  int? hoenRequisition;
  final int? hosuhospital;
  final int? hosufinancialyear;
  int? hopaProvisionalDetails;
  int? hosuDoctor;
  DateTime? accountDate;
  DateTime? requisitionDate;
  String? requisitionStatus;
  int? hosuDepartment;
  String? departmentName;
  int? hosuSubDepartment;
  String? subDepartmentName;
  int? hosuInvestigation;
  String investigationName;
  int? hosuOt;
  int? hosuConcession;
  int? hosuAuthorisor;
  double investigationRate;
  int? noOfInvestigation;
  double? investigationCharge;
  double? concessionPercentage;
  double? concessionAmount;
  double? investigationAmount;
  int? entryUserId;
  String? remarks;
  int? hopaPatient;
  int? hosuCredit;
  String? rateEditable;
  int? requisitionNo;
  String? doctorRequired;
  String? collectiontype;
  int? doctorProtect;
  int? hopaConcession;
  int? hopaCredit;
  String? departmentWiseCredit;
  String? departmentWiseConcession;
  double? departmentConcession;
  double? departmentCredit;
  int? hosuDepartmentCategory;
  int? hopaCoRequisition;
  String? creditBill;
  String? creditDueCash;
  String? creditPackageDivision;
  String? departmentPackageDivision;
  int? patientCode;
  double? additionalCredit;
  String?creditType;
  String? restrictionOnNumber;
  String? doctorname;
  final String? showperformdoctor;
  final int? homrps;


  IpRequestedInvestigations({
    required this.code,
     this.hoenRequisition,
     this.hopaProvisionalDetails,
    this.hosuhospital = 0,  
    this.hosufinancialyear = 0,  
     this.hosuDoctor,
     this.accountDate,
     this.requisitionDate,
     this.requisitionStatus,
     this.hosuDepartment,
     this.departmentName,
     this.hosuSubDepartment,
     this.subDepartmentName,
     this.hosuInvestigation,
    required this.investigationName,
     this.hosuOt,
     this.hosuConcession,
     this.hosuAuthorisor,
    required this.investigationRate,
     this.noOfInvestigation = 1,
     this.investigationCharge,
     this.concessionPercentage,
     this.concessionAmount,
     this.investigationAmount,
     this.entryUserId,
     this.remarks,
     this.hopaPatient,
     this.hosuCredit,
     this.rateEditable = "false",
     this.requisitionNo,
     this.doctorRequired,
     this.collectiontype,
     this.doctorProtect,
     this.hopaConcession,
     this.hopaCredit,
     this.departmentWiseCredit,
     this.departmentWiseConcession,
     this.departmentConcession,
     this.departmentCredit,
     this.hosuDepartmentCategory,
     this.hopaCoRequisition,
     this.creditBill,
     this.creditDueCash,
     this.creditPackageDivision,
     this.departmentPackageDivision,
     this.patientCode,
     this.additionalCredit,
     this.creditType,
     this.restrictionOnNumber,
     this.doctorname,
     this.showperformdoctor,
     this.homrps,
  });


    factory  IpRequestedInvestigations.fromInvestigationModel(InvestigationsModel model) {
      
    return  IpRequestedInvestigations(
      hosuInvestigation: model.hosuinvestigation,
      investigationName: model.investigationname,
      hosuDepartment: model.hosudepartment,
      hosuDepartmentCategory: model.hosudepartmentcategory,
      hosuSubDepartment: model.hosusubdepartment,
      investigationRate: model.investigationcharge.toDouble(),
      hosufinancialyear: model.hosufinancialyear,
      hosuhospital: model.hosuhospital,
       rateEditable: model.rateeditable,
      showperformdoctor: model.showperformdoctor,
      collectiontype: model.collectiontype,
    //  doctorname: 'Self'
     
     
     doctorname: '',
     code: 0
    );
  } 



  factory IpRequestedInvestigations.fromJson(Map<String, dynamic> json) {
    return IpRequestedInvestigations(
      code: json['code'],
      hoenRequisition: json['hoenrequisition'],
      hopaProvisionalDetails: json['hopaprovisionaldetails'],
      hosuDoctor: json['hosudoctor'],
      accountDate: DateTime.parse(json['accountdate'] ?? " '' "),
      requisitionDate: DateTime.parse(json['requisitiondate']),
      requisitionStatus: json['requisitionstatus'],
      hosuDepartment: json['hosudepartment'],
      departmentName: json['departmentname'],
      hosuSubDepartment: json['hosusubdepartment'],
      subDepartmentName: json['subdepartmentname'],
      hosuInvestigation: json['hosuinvestigation'],
      investigationName: json['investigationname'],
      hosuOt: json['hosuot'],
      hosuConcession: json['hosuconcession'],
      hosuAuthorisor: json['hosuauthorisor'],
      investigationRate: json['investigationrate'],
      noOfInvestigation: json['noofinvestigation'],
      investigationCharge: json['investigationcharge'],
      concessionPercentage: json['concessionpercentage'],
      concessionAmount: json['concessionamount'],
      investigationAmount: json['investigationamount'],
      entryUserId: json['entryuserid'],
      remarks: json['remarks'],
      hopaPatient: json['hopapatient'],
      hosuCredit: json['hosucredit'],
      rateEditable: json['rateeditable'],
      requisitionNo: json['requisitionno'],
      doctorRequired: json['doctorrequired'],
      collectiontype: json['collectiontype'],
      doctorProtect: json['doctorprotect'],
      hopaConcession: json['hopaconcession'],
      hopaCredit: json['hopacredit'],
      departmentWiseCredit: json['departmentwisecredit'],
      departmentWiseConcession: json['departmentwiseconcession'],
      departmentConcession: json['departmentconcession'],
      departmentCredit: json['departmentcredit'],
      hosuDepartmentCategory: json['hosudepartmentcategory'],
      hopaCoRequisition: json['hopacorequisition'],
      creditBill: json['creditbill'],
      creditDueCash: json['creditduecash'],
      creditPackageDivision: json['creditpackagedivision'],
      departmentPackageDivision: json['departmentpackagedivision'],
      patientCode: json['patientcode'],
      additionalCredit: json['additionalcredit'],
      creditType: json['credittype'],
      restrictionOnNumber: json['restrictiononnumber'],
      doctorname: json['doctorname'],
      showperformdoctor: json['showperformdoctor'] ?? 'Y',
      homrps: json['homrps'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'code': code,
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
      'investigationname': investigationName,
      'hosuot': hosuOt,
      'hosuconcession': hosuConcession,
      'hosuauthorisor': hosuAuthorisor,
      'investigationrate': investigationRate,
      'noofinvestigation': noOfInvestigation,
      'investigationcharge': investigationCharge,
      'concessionpercentage': concessionPercentage,
      'concessionamount': concessionAmount,
      'investigationamount': investigationAmount,
      'entryuserid': entryUserId,
      'remarks': remarks,
      'hopapatient': hopaPatient,
      'hosucredit': hosuCredit,
      'rateeditable': rateEditable,
      'requisitionno': requisitionNo,
      'doctorrequired': doctorRequired,
      'collectiontype': collectiontype,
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
      'doctorname':doctorname,
      'showperformdoctor':showperformdoctor,
      'homrps':homrps,
    };
  }
}