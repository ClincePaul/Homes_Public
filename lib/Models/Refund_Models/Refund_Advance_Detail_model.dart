
class RefundDetails {
  final bool success;
  final int httpStatus;
  final String message;
  final RefundDatas data;

  RefundDetails({
    required this.success,
    required this.httpStatus,
    required this.message,
    required this.data,
  });

  factory RefundDetails.fromJson(Map<String, dynamic> json) {
    return RefundDetails(
      success: json['success'],
      httpStatus: json['httpstatus'],
      message: json['message'],
      data: RefundDatas.fromJson(json['data']['refund'][0]),
    );
  }
    Map<String, dynamic> toJson() {
    return {
      'success': success,
      'httpstatus': httpStatus,
      'message': message,
      'data': data.toJson(),  // Call the toJson() of RefundData
    };
  }
}

class RefundDatas {
  final int code;
  final int hosuhospital;
  final int hosufinancialyear;
  final int hopapatient;
  final int patientno;
  final int inpatientno;
  final int hosudepartment;
  final int hosusubdepartment;
  final int hosuinvestigation;
  final String investigationname;
  final int voucherno;
  final String voucherdate;
  final String accountdate;
  final String patientname;
  final String patientdetails;
  final int age;
  final String sex;
  final String clinicalunitname;
  final String doctorname;
  final String wardname;
   final String bedcategoryname;
  final String bedno;
  final  double advanceamount;
  final String particular;
  final int  hocorefund;
  final String advancetype;
  final int hocoadvance;

  RefundDatas({
    required this.code,
    required this.hosuhospital,
    required this.hosufinancialyear,
    required this.hopapatient,
    required this.patientno,
    required this.inpatientno,
    required this.hosudepartment,
    required this.hosusubdepartment,
    required this.hosuinvestigation,
    required this.investigationname,
    required this.voucherno,
    required this.voucherdate,
    required this.accountdate,
    required this.patientname,
    required this.patientdetails,
    required this.age,
    required this.sex,
    required this.clinicalunitname,
    required this.doctorname,
    required this.wardname,
    required this.bedcategoryname,
    required this.bedno,
  required this.advanceamount,
  required this.particular,
  required this.hocorefund,
  required this.advancetype,
  required this.hocoadvance,


  });

  factory RefundDatas.fromJson(Map<String, dynamic> json) {
    return RefundDatas(
      code: json['code'],
      hosuhospital: json['hosuhospital'],
      hosufinancialyear: json['hosufinancialyear'],
      hopapatient: json['hopapatient'],
      patientno: json['patientno'],
      inpatientno: json['inpatientno'],
      hosudepartment: json['hosudepartment'],
      hosusubdepartment: json['hosusubdepartment'],
      hosuinvestigation: json['hosuinvestigation'],
      investigationname: json['investigationname'],
      voucherno: json['voucherno'],
      voucherdate: json['voucherdate'],
      accountdate: json['accountdate'],
      patientname: json['patientname'],
      patientdetails: json['patientdetails'],

      age:json['age'],
      sex:json['sex'],
      clinicalunitname:json['clinicalunitname'],
      doctorname:json['doctorname'],
      wardname:json['wardname'],
       bedcategoryname:json['bedcategoryname'],
       bedno:json['bedno'],
       advanceamount:json['advanceamount'],
       particular: json['investigationname'],
       hocorefund:json['hocorefund'],
      advancetype:json['advancetype'],
      hocoadvance:json['hocoadvance'],
    );
  }
   Map<String, dynamic> toJson() {
    return {
      'code': code,
      'hosuhospital': hosuhospital,
      'hosufinancialyear': hosufinancialyear,
      'hopapatient': hopapatient,
      'patientno': patientno,
      'inpatientno': inpatientno,
      'hosudepartment': hosudepartment,
      'hosusubdepartment': hosusubdepartment,
      'hosuinvestigation': hosuinvestigation,
      'investigationname': investigationname,
      'voucherno': voucherno,
      'voucherdate': voucherdate,
      'accountdate': accountdate,
      'patientname': patientname,
      'patientdetails': patientdetails,
      'age':age,
      'clinicalunitname':clinicalunitname,
      'sex':sex,
      'doctorname':doctorname,
      'wardname':wardname,
       'bedcategoryname':bedcategoryname,
       'bedno':bedno,
       'advanceamount':advanceamount,
       'particular':investigationname,
       'hocorefund':  hocorefund,
       'advancetype':advancetype,
       'hocoadvance':hocoadvance
    };
  }
}
