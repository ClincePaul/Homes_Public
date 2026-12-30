class HospitalCentreResponse {
  final bool success;
  final int httpStatus;
  final String message;
  final HospitalCentreData data;

  HospitalCentreResponse({
    required this.success,
    required this.httpStatus,
    required this.message,
    required this.data,
  });

  factory HospitalCentreResponse.fromJson(Map<String, dynamic> json) {
    return HospitalCentreResponse(
      success: json['success'] ?? false,
      httpStatus: json['httpstatus'] ?? 0,
      message: json['message'] ?? '',
      data: HospitalCentreData.fromJson(json['data'] ?? {}),
    );
  }
}

class HospitalCentreData {
  final List<HospitalCentreModel> hospitals;

  HospitalCentreData({
    required this.hospitals,
  });

  factory HospitalCentreData.fromJson(Map<String, dynamic> json) {
    return HospitalCentreData(
      hospitals: (json['data'] as List? ?? [])
          .map((e) => HospitalCentreModel.fromJson(e))
          .toList(),
    );
  }
}

class HospitalCentreModel {
  final int code;
  final String hospitalName;
  final String address;
  final String hospitalLogo;

  HospitalCentreModel({
    required this.code,
    required this.hospitalName,
    required this.address,
    required this.hospitalLogo,
  });

  factory HospitalCentreModel.fromJson(Map<String, dynamic> json) {
    return HospitalCentreModel(
      code: json['code'] ?? 0,
      hospitalName: json['hospitalname'] ?? '',
      address: json['address'] ?? '',
      hospitalLogo: json['hospitallogo'] ?? '',
    );
  }
}