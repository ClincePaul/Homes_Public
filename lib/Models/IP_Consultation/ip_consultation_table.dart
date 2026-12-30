class IpConsultModel {
  final bool success;
  final int httpstatus;
  final String message;
  final IpConsultData data;

  const IpConsultModel({
    required this.success,
    required this.httpstatus,
    required this.message,
    required this.data,
  });

  factory IpConsultModel.fromJson(Map<String, dynamic> json) {
    return IpConsultModel(
      success: json['success'],
      httpstatus: json['httpstatus'],
      message: json['message'],
      data: IpConsultData.fromJson(json['data']),
    );
  }
}

class IpConsultData {
  final int receiptno;
  final String receiptdate;
  final int hosuhospital;
  final int hosufinanacialyear;
  final int hosudepartment;
  final int hosusubdepartment;
  final int hosuinvestigation;
  final int hosudoctor;
  final int investigationrate;
  final int noofinvestigation;
  final double concessionamount;
  final double concessionpercentage;
  final double receiptamount;
  final int consultationtype;
  final String investigationname;
  final String? renewaldate;

  IpConsultData({
    required this.receiptno,
    required this.receiptdate,
    required this.hosuhospital,
    required this.hosufinanacialyear,
    required this.hosudepartment,
    required this.hosusubdepartment,
    required this.hosuinvestigation,
    required this.hosudoctor,
    required this.investigationrate,
    required this.noofinvestigation,
    required this.concessionamount,
    required this.concessionpercentage,
    required this.receiptamount,
    required this.consultationtype,
    required this.investigationname,
    this.renewaldate,
  });

  factory IpConsultData.fromJson(Map<String, dynamic> json) {
    return IpConsultData(
      receiptno: json['receiptno'],
      receiptdate: json['receiptdate'],
      hosuhospital: json['hosuhospital'],
      hosufinanacialyear: json['hosufinanacialyear'],
      hosudepartment: json['hosudepartment'],
      hosusubdepartment: json['hosusubdepartment'],
      hosuinvestigation: json['hosuinvestigation'],
      hosudoctor: json['hosudoctor'],
      investigationrate: json['investigationrate'],
      noofinvestigation: json['noofinvestigation'],
      concessionamount: (json['concessionamount'] as num).toDouble(),
      concessionpercentage:
          (json['concessionpercentage'] as num).toDouble(),
      receiptamount: (json['receiptamount'] as num).toDouble(),
      consultationtype: json['consultationtype'],
      investigationname: json['investigationname'],
      renewaldate: json['renewaldate'],
    );
  }
}
