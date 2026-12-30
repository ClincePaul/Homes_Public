class IPSelectedItem {
  final String code;
  final String hoenRequisition;
  final String hopaProvisionalDetails;
  final String hosuDoctor;
  final String accountDate;
  final String requisitionDate;
  final String requisitionStatus;
  final String hosuDepartment;
  final String departmentName;
  final String hosuSubDepartment;
  final String subDepartmentName;
  final String hosuInvestigation;
  final String investigationname;
  final String hosuOt;
  final String hosuConcession;
  final String hosuAuthorisor;
  final int investigationrate;
  final int noOfInvestigation;
  final int investigationCharge;
  final int concessionPercentage;
  final int concessionamount;
  final int investigationAmount;
  final String entryUserId;
  final String remarks;
  final String hopapatient;
  final String hosuCredit;
  final bool rateEditable;
  final String requisitionNo;
  final bool doctorRequired;
  final String collectionType;
  final bool doctorProtect;
  final int hopaConcession;
  final int hopaCredit;
  final String departmentWiseCredit;
  final String departmentWiseConcession;
  final int departmentConcession;
  final int departmentCredit;
  final String hosuDepartmentCategory;
  final String hopaCoRequisition;
  final String creditBill;
  final String creditDueCash;
  final String creditPackageDivision;
  final String departmentPackageDivision;
  final String patientCode;
  final int additionalCredit;
  final String creditType;
  final String restrictionOnNumber;
  final int paidamount;

  // Constructor
  IPSelectedItem({
    required this.code,
    required this.hoenRequisition,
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
    required this.investigationAmount,
    required this.entryUserId,
    required this.remarks,
    required this.hopapatient,
    required this.hosuCredit,
    required this.rateEditable,
    required this.requisitionNo,
    required this.doctorRequired,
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
  });

  // You can also define methods to convert to and from JSON if needed
  factory IPSelectedItem.fromJson(Map<String, dynamic> json) {
    return IPSelectedItem(
      code: json['code'],
      hoenRequisition: json['hoenRequisition'],
      hopaProvisionalDetails: json['hopaProvisionalDetails'],
      hosuDoctor: json['hosuDoctor'],
      accountDate: json['accountDate'],
      requisitionDate: json['requisitionDate'],
      requisitionStatus: json['requisitionStatus'],
      hosuDepartment: json['hosuDepartment'],
      departmentName: json['departmentName'],
      hosuSubDepartment: json['hosuSubDepartment'],
      subDepartmentName: json['subDepartmentName'],
      hosuInvestigation: json['hosuInvestigation'],
      investigationname: json['investigationname'],
      hosuOt: json['hosuOt'],
      hosuConcession: json['hosuConcession'],
      hosuAuthorisor: json['hosuAuthorisor'],
      investigationrate: json['investigationrate'],
      noOfInvestigation: json['noOfInvestigation'],
      investigationCharge: json['investigationCharge'],
      concessionPercentage: json['concessionPercentage'],
      concessionamount: json['concessionamount'],
      investigationAmount: json['investigationAmount'],
      entryUserId: json['entryUserId'],
      remarks: json['remarks'],
      hopapatient: json['hopapatient'],
      hosuCredit: json['hosuCredit'],
      rateEditable: json['rateEditable'],
      requisitionNo: json['requisitionNo'],
      doctorRequired: json['doctorRequired'],
      collectionType: json['collectionType'],
      doctorProtect: json['doctorProtect'],
      hopaConcession: json['hopaConcession'],
      hopaCredit: json['hopaCredit'],
      departmentWiseCredit: json['departmentWiseCredit'],
      departmentWiseConcession: json['departmentWiseConcession'],
      departmentConcession: json['departmentConcession'],
      departmentCredit: json['departmentCredit'],
      hosuDepartmentCategory: json['hosuDepartmentCategory'],
      hopaCoRequisition: json['hopaCoRequisition'],
      creditBill: json['creditBill'],
      creditDueCash: json['creditDueCash'],
      creditPackageDivision: json['creditPackageDivision'],
      departmentPackageDivision: json['departmentPackageDivision'],
      patientCode: json['patientCode'],
      additionalCredit: json['additionalCredit'],
      creditType: json['creditType'],
      restrictionOnNumber: json['restrictionOnNumber'],
      paidamount: json['paidamount'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'code': code,
      'hoenRequisition': hoenRequisition,
      'hopaProvisionalDetails': hopaProvisionalDetails,
      'hosuDoctor': hosuDoctor,
      'accountDate': accountDate,
      'requisitionDate': requisitionDate,
      'requisitionStatus': requisitionStatus,
      'hosuDepartment': hosuDepartment,
      'departmentName': departmentName,
      'hosuSubDepartment': hosuSubDepartment,
      'subDepartmentName': subDepartmentName,
      'hosuInvestigation': hosuInvestigation,
      'investigationname': investigationname,
      'hosuOt': hosuOt,
      'hosuConcession': hosuConcession,
      'hosuAuthorisor': hosuAuthorisor,
      'investigationrate': investigationrate,
      'noOfInvestigation': noOfInvestigation,
      'investigationCharge': investigationCharge,
      'concessionPercentage': concessionPercentage,
      'concessionamount': concessionamount,
      'investigationAmount': investigationAmount,
      'entryUserId': entryUserId,
      'remarks': remarks,
      'hopapatient': hopapatient,
      'hosuCredit': hosuCredit,
      'rateEditable': rateEditable,
      'requisitionNo': requisitionNo,
      'doctorRequired': doctorRequired,
      'collectionType': collectionType,
      'doctorProtect': doctorProtect,
      'hopaConcession': hopaConcession,
      'hopaCredit': hopaCredit,
      'departmentWiseCredit': departmentWiseCredit,
      'departmentWiseConcession': departmentWiseConcession,
      'departmentConcession': departmentConcession,
      'departmentCredit': departmentCredit,
      'hosuDepartmentCategory': hosuDepartmentCategory,
      'hopaCoRequisition': hopaCoRequisition,
      'creditBill': creditBill,
      'creditDueCash': creditDueCash,
      'creditPackageDivision': creditPackageDivision,
      'departmentPackageDivision': departmentPackageDivision,
      'patientCode': patientCode,
      'additionalCredit': additionalCredit,
      'creditType': creditType,
      'restrictionOnNumber': restrictionOnNumber,
      'paidamount': paidamount,
    };
  }
}
