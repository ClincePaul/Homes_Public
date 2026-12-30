class AdvRefTableModel {
  final bool success;
  final int httpStatus;
  final String message;
  final Data data;

  AdvRefTableModel({
    required this.success,
    required this.httpStatus,
    required this.message,
    required this.data,
  });

  factory AdvRefTableModel.fromJson(Map<String, dynamic> json) {
    return AdvRefTableModel(
      success: json['success'],
      httpStatus: json['httpstatus'],
      message: json['message'],
      data: Data.fromJson(json['data']),
    );
  }
}

class Data {
  final List<AdvanceDetails> advanceDetails;
  final List<RefundDetails> refundDetails;

  Data({
    required this.advanceDetails,
    required this.refundDetails,
  });

  factory Data.fromJson(Map<String, dynamic> json) {
    var advanceList = json['advanceaetails'] as List? ?? [];
    var refundList = json['refunddetails'] as List? ?? [];

    return Data(
      advanceDetails:
          advanceList.map((i) => AdvanceDetails.fromJson(i)).toList(),
      refundDetails:
          refundList.map((i) => RefundDetails.fromJson(i)).toList(),
    );
  }
}

class AdvanceDetails {
  final int hopapatient;
  final int? hocoadvance;
  final double advanceAmount;
  final int? hosuDepartment;
  final String? departmentName;
  final int? hosuSubDepartment;
  final String? subDepartmentName;
  final int? hosuInvestigation;
  final String? investigationName;
  final DateTime advanceDate;
  final int? receiptno;
  final int? hocorefund;
  final int? patientno;
  final int? inpatientno;
  final String? patientname;
  final int? age;
  final String? sex;
  final int? voucherno;
  final String? accountdate;
  final int? code;
  final String? advancetype;
  final String? patientdetails;
  final int? transactionno;
  final String? bedno;
  final String? wardname;
  final String? doctorname;
  final String? clinicalunitname;
  final String? bedcategoryname;
  final int? flag;
  final String? paymentplan;
  final int? refundstatus;

  AdvanceDetails({
    required this.hopapatient,
    this.hocoadvance,
    required this.advanceAmount,
    this.hosuDepartment,
    this.departmentName,
    this.hosuSubDepartment,
    this.subDepartmentName,
    this.hosuInvestigation,
    this.investigationName,
    required this.advanceDate,
    this.receiptno,
    this.hocorefund,
    this.patientno,
    this.inpatientno,
    this.patientname,
    this.age,
    this.sex,
    this.voucherno,
    this.accountdate,
    this.code,
    this.advancetype,
    this.patientdetails,
    this.transactionno,
    this.bedno,
    this.wardname,
    this.doctorname,
    this.clinicalunitname,
    this.bedcategoryname,
    this.flag,
    this.paymentplan,
    this.refundstatus,
  });

  factory AdvanceDetails.fromJson(Map<String, dynamic> json) {
    return AdvanceDetails(
      hopapatient: json['hopapatient'],
      hocoadvance: json['hocoadvance'],
      advanceAmount: (json['advanceamount'] as num).toDouble(),
      hosuDepartment: json['hosudepartment'],
      departmentName: json['departmentname'],
      hosuSubDepartment: json['hosusubdepartment'],
      subDepartmentName: json['subdepartmentname'],
      hosuInvestigation: json['hosuinvestigation'],
      investigationName: json['invetsigationname'],
      receiptno: json['receiptno'],
      hocorefund: json['hocorefund'],
      patientno: json['patientno'],
      inpatientno: json['inpatientno'],
      patientname: json['patientname'],
      age: json['age'],
      sex: json['sex'],
      voucherno: json['voucherno'],
      accountdate: json['accountdate'],
      code:json['code'],
      advancetype: json['advancetype'],
      patientdetails: json['patientdetails'],
      transactionno: json['transactionno'],
      bedno: json['bedno'],
      wardname: json['wardname'],
      doctorname: json['doctorname'],
      clinicalunitname: json['clinicalunitname'],
      bedcategoryname: json['bedcategoryname'],
      flag: json['flag'],
      paymentplan: json['paymentplan'],
      refundstatus: json['refundstatus'],
      advanceDate: DateTime.parse(json['advancedate'],
      
      ),
    );
  }
}

class RefundDetails {
  final int? hocorefund;
  final int? hosuDepartment;
  final String? departmentName;
  final int? hosuSubDepartment;
  final String? subDepartmentName;
  final int? hosuInvestigation;
  final String? investigationName;
  final double refundAmount;
  final DateTime refundDate;
  final int? voucherno;

  RefundDetails({
    this.hocorefund,
    this.hosuDepartment,
    this.departmentName,
    this.hosuSubDepartment,
    this.subDepartmentName,
    this.hosuInvestigation,
    this.investigationName,
    required this.refundAmount,
    required this.refundDate,
    this.voucherno,
  });

  factory RefundDetails.fromJson(Map<String, dynamic> json) {
    return RefundDetails(
      hocorefund: json['hocorefund'],
      hosuDepartment: json['hosudepartment'],
      departmentName: json['departmentname'],
      hosuSubDepartment: json['hosusubdepartment'],
      subDepartmentName: json['subdepartmentname'],
      hosuInvestigation: json['hosuinvestigation'],
      investigationName: json['invetsigationname'],
      refundAmount: (json['refundamount'] as num).toDouble(),
      voucherno: json['voucherno'],
      refundDate: DateTime.parse(json['refunddate']),
    );
  }
}