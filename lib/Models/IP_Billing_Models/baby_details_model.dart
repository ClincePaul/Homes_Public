class BabyDetailsModel {
  final bool success;
  final int httpStatus;
  final String message;
  final BabyData data;

  BabyDetailsModel({
    required this.success,
    required this.httpStatus,
    required this.message,
    required this.data,
  });

  factory BabyDetailsModel.fromJson(Map<String, dynamic> json) {
    return BabyDetailsModel(
      success: json['success'],
      httpStatus: json['httpstatus'],
      message: json['message'],
      data: BabyData.fromJson(json['data']),
    );
  }
}

class BabyData {
  final int hopaPatient;
  final String? patientName;
  final int? age;
  final String? gender;
  final int? admittedConsultant;
  final String? admittedConsultantName;
  final String? displayMessage;

  BabyData({
    required this.hopaPatient,
    this.patientName,
    this.age,
    this.gender,
    this.admittedConsultant,
    this.admittedConsultantName,
    this.displayMessage,
  });

  factory BabyData.fromJson(Map<String, dynamic> json) {
    return BabyData(
      hopaPatient: json['hopapatient'],
      patientName: json['patientname'],
      age: json['age'],
      gender: json['gender'],
      admittedConsultant: json['admittedconsultant'],
      admittedConsultantName: json['admittedconsultantname'],
      displayMessage: json['displaymessage'],
    );
  }
}