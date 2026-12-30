import 'package:homes/Models/Patient_Card_Model.dart';

// class ChartPatientsData {
//   final bool? success;
//   final int? httpstatus;
//   final String? message;
//   final PatientCardModel? data;

//   ChartPatientsData({
//     this.success,
//     this.httpstatus,
//     this.message,
//     this.data,
//   });

//   factory ChartPatientsData.fromJson(Map<String, dynamic> json) {
//     return ChartPatientsData(
//       success: json['success'],
//       httpstatus: json['httpstatus'],
//       message: json['message'],
//       data: json['data'] != null
//           ? PatientCardModel.fromJson(json['data'])
//           : null,
//     );
//   }
// }


class ChartPatientsData {
  final bool? success;
  final int? httpstatus;
  final String? message;
  final List<PatientCardModel>? data; // ✅ LIST

  ChartPatientsData({
    this.success,
    this.httpstatus,
    this.message,
    this.data,
  });

 factory ChartPatientsData.fromJson(Map<String, dynamic> json) {
  return ChartPatientsData(
    success: json['success'],
    httpstatus: json['httpstatus'],
    message: json['message'],
    data: (json['data']?['profilecontent'] as List?)
        ?.map((e) => PatientCardModel.fromJson({
              // ✅ FAKE WRAPPER to match your model
              "profilecontent": [e],
              "leftcontent": [],
              "rightcontent": [],
              "centercontent": [],
            }))
        .toList() ?? [],
  );
}
}