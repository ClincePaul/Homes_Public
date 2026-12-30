
// Main model class
class ResponseModel {
  final bool success;
  final int httpStatus;
  final String message;
  final Data data;

  ResponseModel({
    required this.success,
    required this.httpStatus,
    required this.message,
    required this.data,
  });

  factory ResponseModel.fromJson(Map<String, dynamic> json) {
    return ResponseModel(
      success: json['success'],
      httpStatus: json['httpstatus'],
      message: json['message'],
      data: Data.fromJson(json['data']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'httpstatus': httpStatus,
      'message': message,
      'data': data.toJson(),
    };
  }
}

// Data model class
class Data {
  final List<PatientData> data;

  Data({required this.data});

  factory Data.fromJson(Map<String, dynamic> json) {
    var list = json['data'] as List;
    List<PatientData> patientDataList = list.map((i) => PatientData.fromJson(i)).toList();
    return Data(data: patientDataList);
  }

  Map<String, dynamic> toJson() {
    return {
      'data': data.map((i) => i.toJson()).toList(),
    };
  }
}

// PatientData model class
class PatientData {
  final int hopapatient;
  final String patientName;
  final int age;
  final String sex;
  final int patientNo;
  final int receiptNo;
  final DateTime receiptDate;
  final double receiptAmount;
  final String duplicateornot;
  final List<ItemDetails> itemDetails;

  PatientData({
    required this.hopapatient,
    required this.patientName,
    required this.age,
    required this.sex,
    required this.patientNo,
    required this.receiptNo,
    required this.receiptDate,
    required this.receiptAmount,
    required this.itemDetails,
    required this.duplicateornot
  });

  factory PatientData.fromJson(Map<String, dynamic> json) {
    var list = json['itemdetails'] as List;
    List<ItemDetails> itemDetailsList = list.map((i) => ItemDetails.fromJson(i)).toList();
    return PatientData(
      hopapatient: json['hopapatient'],
      patientName: json['patientname'],
      age: json['age'],
      sex: json['sex'],
      patientNo: json['patientno'],
      receiptNo: json['receiptno'],
      receiptDate: DateTime.parse(json['receiptdate']),
      receiptAmount: json['receiptamount'].toDouble(),
      itemDetails: itemDetailsList, duplicateornot: json['duplicatecopy'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'hopapatient': hopapatient,
      'patientname': patientName,
      'age': age,
      'sex': sex,
      'patientno': patientNo,
      'receiptno': receiptNo,
      'receiptdate': receiptDate.toIso8601String(),
      'receiptamount': receiptAmount,
      'itemdetails': itemDetails.map((i) => i.toJson()).toList(),
    };
  }
}

// ItemDetails model class
class ItemDetails {
  final int noOfInvestigation;
  final int hosuInvestigation;
  final String investigationName;
  final double amount;
  final double concessionAmount;
  final int investigationrate;
 

  ItemDetails({
    required this.noOfInvestigation,
    required this.hosuInvestigation,
    required this.investigationName,
    required this.amount,
    required this.concessionAmount,
    required this.investigationrate,

  
  });

  factory ItemDetails.fromJson(Map<String, dynamic> json) {
    return ItemDetails(
      noOfInvestigation: json['noofinvestigation'],
      hosuInvestigation: json['hosuinvestigation'],
      investigationName: json['investigationname'],
      amount: json['amount'].toDouble(),
      concessionAmount: json['concessionamount'].toDouble(),
      investigationrate:json['investigationrate']
 
      
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'noofinvestigation': noOfInvestigation,
      'hosuinvestigation': hosuInvestigation,
      'investigationname': investigationName,
      'amount': amount,
      'concessionamount': concessionAmount,
      'investigationrate':investigationrate,
     
    };
  }
}