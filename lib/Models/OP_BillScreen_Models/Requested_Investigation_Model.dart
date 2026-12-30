import 'package:homes/Models/OP_BillScreen_Models/Patient_request_Model.dart';

class RequestedInvestigations {
  final int hocooutpatient;
  final int hosuhospital;
  final int hosufinancialyear;
  final int hosudepartment;
  final int hosusubdepartment;
  final int hosuinvestigation;
  final double investigationrate; // Changed from int to double
  final int noofinvestigation;
  final double investigationcharge; // Changed from int to double
  final double concessionpercentage; // Changed from int to double
  final double concessionamount; // Changed from int to double
  final double receiptamount; // Changed from int to double
  final double paidamount; // Changed from int to double
  final int hosudoctor;
  final int hopapatient;
  final String accountdate;
  final int entryuserid;
  final String rateeditable;
  final String collectiontype; 
  final String doctorrequired;
  final int requisitionno;
  final String remarks;
  final int doctorprotect;
  final int hopaconcession;
  final int hopacredit;
  final String departmentwisecredit;
  final String departmentwiseconcession;
  final double departmentconcession; // Changed from int to double
  final double departmentcredit; // Changed from int to double
  final int hosudepartmentcategory;
  final int hopacorequisition;
  final String creditbill;
  final String creditduecash;
  final int patientcode;
  final String credittype;
  final String investigationName;
  final String? doctorname;
  final String? showperformdoctor;
  final double? cgstPercentage;
  final double? sgstPercentage;
  final double? igstPercentage;
  final double? cgstAmount;
  final double? igstAmount;
  final double? sgstAmount;
  final double? gstAmount;
  final int? homrps;

  RequestedInvestigations({
    this.hocooutpatient = 0, // Default value
    this.hosuhospital = 0,
    this.hosufinancialyear = 0,
    this.hosudepartment = 0,
    this.hosusubdepartment = 0,
    this.hosuinvestigation = 0,
    this.investigationrate = 0.0,
    this.noofinvestigation = 1,
    this.investigationcharge = 0.0,
    this.concessionpercentage = 0.0,
    this.concessionamount = 0.0,
    this.receiptamount = 0.0,
    this.paidamount = 0.0,
    this.hosudoctor = 0,
    this.hopapatient = 0,
    this.accountdate = "",
    this.entryuserid = 0,
    this.rateeditable = "false",
    this.collectiontype = "",
    // this.doctorrequired = "Self",
    this.doctorrequired = "",
    this.requisitionno = 0,
    this.remarks = "",
    this.doctorprotect = 0,
    this.hopaconcession = 0,
    this.hopacredit = 0,
    this.departmentwisecredit = "",
    this.departmentwiseconcession = "",
    this.departmentconcession = 0.0,
    this.departmentcredit = 0.0,
    this.hosudepartmentcategory = 0,
    this.hopacorequisition = 0,
    this.creditbill = "",
    this.creditduecash = "",
    this.patientcode = 0,
    this.credittype = "",
    this.investigationName = "",
    this.doctorname,
    this.showperformdoctor,
    this.cgstPercentage,
    this.igstPercentage,
    this.sgstPercentage,
    this.cgstAmount,
    this.igstAmount,
    this.sgstAmount,
    this.gstAmount,
    this.homrps,
  });

  // Convert InvestigationsModel to RequestedInvestigations
  factory RequestedInvestigations.fromInvestigationModel(
      InvestigationsModel model) {
    return RequestedInvestigations(
        hosuinvestigation: model.hosuinvestigation,
        investigationName: model.investigationname,
        hosudepartment: model.hosudepartment,
        hosudepartmentcategory: model.hosudepartmentcategory,
        hosusubdepartment: model.hosusubdepartment,
        investigationrate: model.investigationcharge.toDouble(),
        hosufinancialyear: model.hosufinancialyear,
        hosuhospital: model.hosuhospital,
        rateeditable: model.rateeditable,
        showperformdoctor: model.showperformdoctor,
        cgstPercentage: model.cgstPercentage,
        sgstPercentage: model.sgstPercentage,
        igstPercentage: model.igstPercentage,
        igstAmount: model.igstAmount,
        sgstAmount: model.sgstAmount,
        cgstAmount: model.cgstAmount,
        gstAmount: model.gstAmount,
        collectiontype: model.collectiontype,
        //  doctorname: 'Self'
        doctorname: '');
  }

  factory RequestedInvestigations.fromJson(Map<String, dynamic> json) {
    return RequestedInvestigations(
      investigationName: json['investigationname'],
      hocooutpatient: json['hocooutpatient'],
      hosuhospital: json['hosuhospital'],
      hosufinancialyear: json['hosufinancialyear'],
      hosudepartment: json['hosudepartment'],
      hosusubdepartment: json['hosusubdepartment'],
      investigationrate: (json['investigationrate'] as num).toDouble(),
      noofinvestigation: json['noofinvestigation'],
      investigationcharge: (json['investigationcharge'] as num).toDouble(),
      concessionpercentage: (json['concessionpercentage'] as num).toDouble(),
      concessionamount: (json['concessionamount'] as num).toDouble(),
      receiptamount: (json['receiptamount'] as num).toDouble(),
      paidamount: (json['paidamount'] as num).toDouble(),
      hosudoctor: json['hosudoctor'],
      hopapatient: json['hopapatient'],
      accountdate: json['accountdate'],
      entryuserid: json['entryuserid'],
      rateeditable: json['rateeditable'],
      collectiontype: json['collectiontype'],
      doctorrequired: json['doctorrequired'],
      requisitionno: json['requisitionno'],
      remarks: json['remarks'],
      doctorprotect: json['doctorprotect'],
      hopaconcession: json['hopaconcession'],
      hopacredit: json['hopacredit'],
      departmentwisecredit: json['departmentwisecredit'],
      departmentwiseconcession: json['departmentwiseconcession'],
      departmentconcession: (json['departmentconcession'] as num).toDouble(),
      departmentcredit: (json['departmentcredit'] as num).toDouble(),
      hosudepartmentcategory: json['hosudepartmentcategory'],
      hopacorequisition: json['hopacorequisition'],
      creditbill: json['creditbill'],
      creditduecash: json['creditduecash'],
      patientcode: json['patientcode'],
      credittype: json['credittype'],
      hosuinvestigation: json['hosuinvestigation'],
      doctorname: json['doctorname'] ?? 'doctor',
      showperformdoctor: json['showperformdoctor'] ?? 'Y',
      cgstPercentage: json['cgst'] ?? 0.0,
      sgstPercentage: json['sgst'] ?? 0.0,
      igstPercentage: json['igst'] ?? 0.0,
      cgstAmount: json['cgstamount'] ?? 0.0,
      gstAmount: json['gstamount'] ?? 0.0,
      igstAmount: json['igstamount'] ?? 0.0,
      sgstAmount: json['sgstamount'] ?? 0.0,
      homrps: json['homrps'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'investigationname': investigationName,
      'hocooutpatient': hocooutpatient,
      'hosuhospital': hosuhospital,
      'hosufinancialyear': hosufinancialyear,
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
      'doctorrequired': doctorrequired,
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
      'doctorname': doctorname,
      'showperformdoctor': showperformdoctor,
      'cgst': cgstPercentage,
      'sgst': sgstPercentage,
      'igst': igstPercentage,
      'igstamount':igstAmount,
      'sgstamount':sgstAmount,
      'gstamount':gstAmount,
      'cgstamount':cgstAmount,
      'homrps':homrps,
    };
  }
}
