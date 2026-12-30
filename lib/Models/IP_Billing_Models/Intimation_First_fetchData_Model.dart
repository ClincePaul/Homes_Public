// lib/models/patient_model.dart

class PatientModel {
  final bool success;
  final int httpStatus;
  final String message;
  final Data data;

  PatientModel({required this.success, required this.httpStatus, required this.message, required this.data});

  factory PatientModel.fromJson(Map<String, dynamic> json) {
    return PatientModel(
      success: json['success'],
      httpStatus: json['httpstatus'],
      message: json['message'],
      data: Data.fromJson(json['data']),
    );
  }
}

class Data {
  final List<PatientDetails> patientDetails;
  final List<dynamic> provisionDetails;

  Data({required this.patientDetails, required this.provisionDetails});

  factory Data.fromJson(Map<String, dynamic> json) {
    var patientDetailsList = json['patientdetails'] as List;
    List<PatientDetails> patientDetails = patientDetailsList.map((i) => PatientDetails.fromJson(i)).toList();

    return Data(
      patientDetails: patientDetails,
      provisionDetails: json['provisonaldetails'] as List,
    );
  }
}

class PatientDetails {
  final int hopaPatient;
  final int patientNo;
  final int inpatientNo;
  final String admittedDate;
  final String admittedStatus;
  final String patientName;
  final String wardName;
  final String bedNo;

  PatientDetails({
    required this.hopaPatient,
    required this.patientNo,
    required this.inpatientNo,
    required this.admittedDate,
    required this.admittedStatus,
    required this.patientName,
    required this.wardName,
    required this.bedNo,
  });

  factory PatientDetails.fromJson(Map<String, dynamic> json) {
    return PatientDetails(
      hopaPatient: json['hopapatient'],
      patientNo: json['patientno'],
      inpatientNo: json['inpatientno'],
      admittedDate: json['admitteddate'],
      admittedStatus: json['admittedstatus'],
      patientName: json['patientname'],
      wardName: json['wardname'],
      bedNo: json['bedno'],
    );
  }
}
