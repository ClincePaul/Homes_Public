class OpIpAllReportsModel {
  bool success;
  int httpStatus;
  String message;
  OpIpAllReportsData data;

  OpIpAllReportsModel({
    required this.success,
    required this.httpStatus,
    required this.message,
    required this.data,
  });

  factory OpIpAllReportsModel.fromJson(Map<String, dynamic> json) {
    return OpIpAllReportsModel(
      success: json['success'],
      httpStatus: json['httpstatus'],
      message: json['message'],
      data: OpIpAllReportsData.fromJson(json['data']),
    );
  }
}

class OpIpAllReportsData {
  List<OpIpReportItem> data;

  OpIpAllReportsData({required this.data});

  factory OpIpAllReportsData.fromJson(Map<String, dynamic> json) {
    var list = json['data'] as List;
    List<OpIpReportItem> items =
        list.map((i) => OpIpReportItem.fromJson(i)).toList();
    return OpIpAllReportsData(data: items);
  }
}

class OpIpReportItem {
  int? hopapatient;
  String? patientNo;
  String? patientType;
  double? totalAmount;
  double? concessionAmount;
  double? requisitionAmount;
  List<InvestigationItem>? data;

  OpIpReportItem({
    this.hopapatient,
    this.patientNo,
    this.patientType,
    this.totalAmount,
    this.concessionAmount,
    this.requisitionAmount,
    this.data,
  });

  factory OpIpReportItem.fromJson(Map<String, dynamic> json) {
    var list = json['data'] as List;
    List<InvestigationItem> investigations =
        list.map((i) => InvestigationItem.fromJson(i)).toList();
    return OpIpReportItem(
      hopapatient: json['hopapatient'],
      patientNo: json['patientno'],
      patientType: json['patienttype'],
      totalAmount: (json['totalamount'] ?? 0).toDouble(),
      concessionAmount: (json['concessionamount'] ?? 0).toDouble(),
      requisitionAmount: (json['requisitionamount'] ?? 0).toDouble(),
      data: investigations,
    );
  }
}

class InvestigationItem {
  String? sectionName;
  int? code;
  int? inpatientNo;
  int? requisitionNo;
  String? requisitionDate;
  int? hosuInvestigation;
  String? investigationName;
  double? investigationrate;
  double? totalAmount;
  double? concessionAmount;
  double? requisitionAmount;
  int? noofinvestigation;

  InvestigationItem({
    this.sectionName,
    this.code,
    this.inpatientNo,
    this.requisitionNo,
    this.requisitionDate,
    this.hosuInvestigation,
    this.investigationName,
    this.investigationrate,
    this.totalAmount,
    this.concessionAmount,
    this.requisitionAmount,
    this.noofinvestigation,
  });

  factory InvestigationItem.fromJson(Map<String, dynamic> json) {
    return InvestigationItem(
        sectionName: json['sectionname'],
        code: json['code'],
        inpatientNo: json['inpatientno'],
        requisitionNo: json['requisitionno'],
        requisitionDate: json['requisitiondate'],
        hosuInvestigation: json['hosuinvestigation'],
        investigationName: json['investigationname'],
        investigationrate: json['investigationrate'] ?? 0.0,
        totalAmount: (json['totalamount'] ?? 0).toDouble(),
        concessionAmount: (json['concessionamount'] ?? 0).toDouble(),
        requisitionAmount: (json['requisitionamount'] ?? 0).toDouble(),
        noofinvestigation: json['noofinvestigation'] ?? 0);
  }
}
