// lib/models/refund.dart
class Refund {
  final int code;
  final String departmentname;
  final String subdepartmentname;
  final String investigationname;
  final String advancetype;
  final int receiptno;
  final String receiptdate;
  final double advanceamount;
  final int hopapatient;
  final int patientno;
  final String cancelstatus;

  Refund({
    required this.code,
    required this.departmentname,
    required this.subdepartmentname,
    required this.investigationname,
    required this.advancetype,
    required this.receiptno,
    required this.receiptdate,
    required this.advanceamount,
    required this.hopapatient,
    required this.patientno,
    required this.cancelstatus,
  });

  // Factory method to create a Refund from JSON
  factory Refund.fromJson(Map<String, dynamic> json) {
    return Refund(
      code: json['code'] != null ? json['code'] as int : 0,  // Safely handle null and use default value
      departmentname: json['departmentname'] ?? '',  // Default empty string if null
      subdepartmentname: json['subdepartmentname'] ?? '',  // Default empty string if null
      investigationname: json['investigationname'] ?? '',  // Default empty string if null
      advancetype: json['advancetype'] ?? '',  // Default empty string if null
      receiptno: json['receiptno'] != null ? json['receiptno'] as int : 0,  // Safely handle null and use default value
      receiptdate: json['receiptdate'] ?? '',  // Default empty string if null
      advanceamount: json['advanceamount'] != null ? (json['advanceamount'] as num).toDouble() : 0.0,  // Safely handle null and use default value
      hopapatient: json['hopapatient'] != null ? json['hopapatient'] as int : 0,  // Safely handle null and use default value
      patientno: json['patientno'] != null ? json['patientno'] as int : 0,  // Safely handle null and use default value
      cancelstatus: json['cancelstatus'] ?? '',  // Default empty string if null
    );
  }
}
