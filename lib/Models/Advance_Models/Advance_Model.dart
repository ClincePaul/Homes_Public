class AdvanceReceiptResponse {
  final bool success;
  final int httpStatus;
  final String message;
  final AdvanceData data;

  AdvanceReceiptResponse({
    required this.success,
    required this.httpStatus,
    required this.message,
    required this.data,
  });

  // Factory constructor to parse the response JSON
  factory AdvanceReceiptResponse.fromJson(Map<String, dynamic> json) {
    return AdvanceReceiptResponse(
      success: json['success'],
      httpStatus: json['httpstatus'],
      message: json['message'],
      data: AdvanceData.fromJson(json['data']),
    );
  }
}

class AdvanceData {
  final List<Advance> advanceList; // List of Advance objects

  AdvanceData({required this.advanceList});

  factory AdvanceData.fromJson(Map<String, dynamic> json) {
    // Now we expect advance to be a list
    var list = json['advance'] as List;
    List<Advance> advanceList = list.map((i) => Advance.fromJson(i)).toList();
    return AdvanceData(advanceList: advanceList);
  }
}

class Advance {
  final int code;
  final int hosuHospital;
  final int hosuFinancialYear;
  final int receiptNo;
  final String receiptDate;
  final int hopaPatient;
  final int inpatientNo;
  final int hosuDepartment;
  final int hosuSubDepartment;
  final String advanceType;
  final String? patientName;
  final int? age;
  final String? sex;
  final String? patientDetails;
  final String? doctorname;
  final String? clinicalunitname;
  final int? inpatientno;
  final String? wardname;
  final String? bedcategoryname;
  final String? bedno;
  final int? transactionno;

  Advance({
    required this.code,
    required this.hosuHospital,
    required this.hosuFinancialYear,
    required this.receiptNo,
    required this.receiptDate,
    required this.hopaPatient,
    required this.inpatientNo,
    required this.hosuDepartment,
    required this.hosuSubDepartment,
    required this.advanceType,
    required this.patientName,
    this.age,
    this.sex,
    this.patientDetails,
    this.doctorname,
    this.clinicalunitname,
    this.inpatientno,
    this.wardname,
    this.bedcategoryname,
    this.bedno,
    this.transactionno,
  });

  factory Advance.fromJson(Map<String, dynamic> json) {
    return Advance(
      code: json['code'],
      hosuHospital: json['hosuhospital'],
      hosuFinancialYear: json['hosufinancialyear'],
      receiptNo: json['receiptno'],
      receiptDate: json['receiptdate'],
      hopaPatient: json['hopapatient'],
      inpatientNo: json['inpatientno'],
      hosuDepartment: json['hosudepartment'],
      hosuSubDepartment: json['hosusubdepartment'],
      advanceType: json['advancetype'] ?? 'Advc Type',
      patientName: json['patientname'] ?? 'Name',
      age: json['age'] ?? 'Age',
      sex: json['sex'] ?? 'Sex',
      patientDetails: json['patientdetails'] ?? 'Details',
      doctorname: json['doctorname'] ?? 'Doctor',
      clinicalunitname: json['clinicalunitname'] ??'Clincial uni',
      inpatientno: json['inpatientno'] ?? 'IP NO',
      wardname: json['wardname'] ?? 'Ward Name',
      bedcategoryname: json['bedcategoryname'] ?? 'Bed Catg',
      bedno: json['bedno'] ?? 'Bed No',
      transactionno: json['transactionno'] ?? 'transactionno',
    );

  }
}
