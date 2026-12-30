class MainTableModel {
  final double totalamount;
  final double opipreceiptamount;
  final double totalConcessionValue;
  final double totalCredit;
  final bool isAllPerformingDoctorValid;
  final bool isAnyEditableRateRowIsEmpty;
  final String totalTaxAmount;

  MainTableModel({
  required this.totalamount,
  required this.opipreceiptamount,
  required this.totalConcessionValue,
  required this.totalCredit,
  required this.isAllPerformingDoctorValid,
  required this.isAnyEditableRateRowIsEmpty,
  required this.totalTaxAmount,
  });

  factory MainTableModel.fromJson(Map<String, dynamic> json) {
    return MainTableModel(
      totalamount: json['totalamount'],
      opipreceiptamount: json['opipreceiptamount'],
      totalConcessionValue: json['totalConcessionValue'],
      totalCredit: json['totalCredit'],
      isAllPerformingDoctorValid :json['isAllPerformingDoctorValid'],
      isAnyEditableRateRowIsEmpty: json['isAnyEditableRateRowIsEmpty'],
      totalTaxAmount: json['totaltaxamount'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'totalamount': totalamount,
      'opipreceiptamount' : opipreceiptamount,
      'totalConcessionValue':totalConcessionValue,
      'totalCredit':totalCredit,
      'isAllPerformingDoctorValid ':isAllPerformingDoctorValid,
      'isAnyEditableRateRowIsEmpty' : isAnyEditableRateRowIsEmpty,
      'totaltaxamount' : totalTaxAmount,
    };
  }
}



class OPIPInvestigation {
  final String investigationname;
  final int noofinvestigation;
  final int investigationrate;
  final int investigationcharge;
  final int paidamount;
  final int hocooutpatient;
  final int hosuhospital;
  final String credittype;
  final int hosufinancialyear;
  final int hosudepartment;
  final int hosusubdepartment;
  final int concessionpercentage;
  final int hosuinvestigation;
  final int receiptamount;
  final int patientcode;
  final String creditduecash;
  final String creditbill;
  final String rateeditable;
  final String accountdate;
  final int entryuserid;
  final int hosudoctor;
  final String collectiontype;
  final int requisitionno;
  final int hosudepartmentcategory;
  final String remarks;
  final int hopacorequisition;
  final String doctorrequired;
  final String departmentwisecredit;
  final int doctorprotect;

  // Constructor
  OPIPInvestigation({
    required this.investigationname,
    required this.noofinvestigation,
    required this.investigationrate,
    required this.investigationcharge,
    required this.paidamount,
    required this.hocooutpatient,
    required this.hosuhospital,
    required this.credittype,
    required this.hosufinancialyear,
    required this.hosudepartment,
    required this.hosusubdepartment,
    required this.concessionpercentage,
    required this.hosuinvestigation,
    required this.receiptamount,
    required this.patientcode,
    required this.creditduecash,
    required this.creditbill,
    required this.rateeditable,
    required this.accountdate,
    required this.entryuserid,
    required this.hosudoctor,
    required this.collectiontype,
    required this.requisitionno,
    required this.hosudepartmentcategory,
    required this.remarks,
    required this.hopacorequisition,
    required this.doctorrequired,
    required this.departmentwisecredit,
    required this.doctorprotect,
  });

  // Method to convert JSON to Investigation object
  factory OPIPInvestigation.fromJson(Map<String, dynamic> json) {
    return OPIPInvestigation(
      investigationname: json['investigationname'],
      noofinvestigation: json['noofinvestigation'],
      investigationrate: json['investigationrate'],
      investigationcharge: json['investigationcharge'],
      paidamount: json['paidamount'],
      hocooutpatient: json['hocooutpatient'],
      hosuhospital: json['hosuhospital'],
      credittype: json['credittype'],
      hosufinancialyear: json['hosufinancialyear'],
      hosudepartment: json['hosudepartment'],
      hosusubdepartment: json['hosusubdepartment'],
      concessionpercentage: json['concessionpercentage'],
      hosuinvestigation: json['hosuinvestigation'],
      receiptamount: json['receiptamount'],
      patientcode: json['patientcode'],
      creditduecash: json['creditduecash'],
      creditbill: json['creditbill'],
      rateeditable: json['rateeditable'],
      accountdate: json['accountdate'],
      entryuserid: json['entryuserid'],
      hosudoctor: json['hosudoctor'],
      collectiontype: json['collectiontype'],
      requisitionno: json['requisitionno'],
      hosudepartmentcategory: json['hosudepartmentcategory'],
      remarks: json['remarks'],
      hopacorequisition: json['hopacorequisition'],
      doctorrequired: json['doctorrequired'],
      departmentwisecredit: json['departmentwisecredit'],
      doctorprotect: json['doctorprotect'],
    );
  }

  // Method to convert Investigation object to JSON
  Map<String, dynamic> toJson() {
    return {
      'investigationname': investigationname,
      'noofinvestigation': noofinvestigation,
      'investigationrate': investigationrate,
      'investigationcharge': investigationcharge,
   
      'paidamount': paidamount,
      'hocooutpatient': hocooutpatient,
      'hosuhospital': hosuhospital,
      'credittype': credittype,
      'hosufinancialyear': hosufinancialyear,
      'hosudepartment': hosudepartment,
      'hosusubdepartment': hosusubdepartment,
      'concessionpercentage': concessionpercentage,
      'hosuinvestigation': hosuinvestigation,
      'receiptamount': receiptamount,
      'patientcode': patientcode,
      'creditduecash': creditduecash,
      'creditbill': creditbill,
      'rateeditable': rateeditable,
 
      'accountdate': accountdate,
      'entryuserid': entryuserid,
      'hosudoctor': hosudoctor,
      'collectiontype': collectiontype,
      'requisitionno': requisitionno,
      'hosudepartmentcategory': hosudepartmentcategory,
      'remarks': remarks,
      'hopacorequisition': hopacorequisition,
      'doctorrequired': doctorrequired,
      'departmentwisecredit': departmentwisecredit,
      'doctorprotect': doctorprotect,
    };
  }
}
