class HospitalReportResponse {
  final bool success;
  final int httpStatus;
  final String message;
  final ReportData data;

  HospitalReportResponse({
    required this.success,
    required this.httpStatus,
    required this.message,
    required this.data,
  });

  factory HospitalReportResponse.fromJson(Map<String, dynamic> json) {
    return HospitalReportResponse(
      success: json['success'] ?? false,
      httpStatus: json['httpstatus'] ?? 0,
      message: json['message'] ?? '',
      data: ReportData.fromJson(json['data']),
    );
  }
}

class ReportData {
  final int hosuReport;
  final String reportName;
  final List<ReportSection> detail;

  ReportData({
    required this.hosuReport,
    required this.reportName,
    required this.detail,
  });

  factory ReportData.fromJson(Map<String, dynamic> json) {
    return ReportData(
      hosuReport: json['hosureport'] ?? 0,
      reportName: json['reportname'] ?? '',
      detail: (json['detail'] as List<dynamic>? ?? [])
          .map((e) => ReportSection.fromJson(e))
          .toList(),
    );
  }
}

class ReportSection {
  final String sectionName;
  final int? sectioncode;
  final int? stepperStartValue;
  final int? stepperEndValue;
  final List<SectionDetail> sectionDetails;

  ReportSection({
    required this.sectionName,
    this.sectioncode,
    this.stepperStartValue,
    this.stepperEndValue,
    required this.sectionDetails,
  });

  factory ReportSection.fromJson(Map<String, dynamic> json) {
    return ReportSection(
      sectionName: json['sectionname'] ?? '',
      sectioncode: json['sectioncode'] ?? '',
      stepperStartValue: json['stepperstartvalue'],
      stepperEndValue: json['stepperendvalue'],
      sectionDetails: (json['sectiondetails'] as List<dynamic>? ?? [])
          .map((e) => SectionDetail.fromJson(e))
          .toList(),
    );
  }
}

class SectionDetail {
  final int? hosuReportDetail;
  final int? hosuReport;
  final String? displayValue;
  final String? labelText;
  final int? sort;
  final bool? isDropdown;
  final String? dropdownApi;
  final bool? stepper;
  final int? stepperDisplayValue;
  final String? fieldType;
  final String? allowedFormat;

  SectionDetail({
    this.hosuReportDetail,
    this.hosuReport,
    this.displayValue,
    this.labelText,
    this.sort,
    this.isDropdown,
    this.dropdownApi,
    this.stepper,
    this.stepperDisplayValue,
    this.fieldType,
    this.allowedFormat,
  });

  factory SectionDetail.fromJson(Map<String, dynamic> json) {
    return SectionDetail(
      hosuReportDetail: json['hosureportdetail'] ?? 0,
      hosuReport: json['hosureport'] ?? 0,
      displayValue: json['displayvalue'] ?? '',
      labelText: json['labelText'] ?? '',
      sort: json['sort'] ?? 0,
      isDropdown: json['isdropdown'] ?? false,
      dropdownApi: json['dropdownapi'] ?? '',
      stepper: json['stepper'] ?? false,
      stepperDisplayValue: json['stepperdisplayvalue'] ?? 0,
      fieldType: json['fieldtype'],
      allowedFormat: json['allowedformat'],
    );
  }
}