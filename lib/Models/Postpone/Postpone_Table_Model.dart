// models/token_model.dart

class PostponeTokenTableModel {
  final int code;
  final int tokenNo;
  final String bookingTypes;
  final int morningOrEvening;
  final bool disabledToken;
  final bool bookedStatus;
  final String bookingDate;
  final String? reportingTo;
  final String? reportingTime;
  final int? duration;
  final String? bookingTypeName;
  final String? patientName;
  final double totalAmount;
  final int cancelTokenNo;
  final String paidStatus;
  final int hopaPatient;
  final int patientId;
  final String color;
  final String? patientAddress;
  String postponeDate; //
  int? postponeToken;
  String? postponeConsultationTime;
  final String? postponeReportingTime;
  String editStatus;
  final String? age;
  final String? sex;
  //final String? photourl;
  final String? postoffice;
  final String? housename;
  final String? mobileno;
  final String? lastvisiteddate;
  final String? lastvisistconsultantname;
  String? leavemessage;
  int resgistartioninvestigation;
  final int consultationtype;
   final int? passivetoken;
  final int? passivetokenenable;

  PostponeTokenTableModel ({
    required this.code,
    required this.tokenNo,
    required this.bookingTypes,
    required this.morningOrEvening,
    required this.disabledToken,
    required this.bookedStatus,
    required this.bookingDate,
    this.reportingTo,
    this.reportingTime,
    this.duration,
    this.bookingTypeName,
    this.patientName,
    required this.totalAmount,
    required this.cancelTokenNo,
    required this.paidStatus,
    required this.hopaPatient,
    required this.patientId,
    required this.color,
    this.patientAddress,
    required this.postponeDate,
    this.postponeToken,
    this.postponeConsultationTime,
    this.postponeReportingTime,
    required this.editStatus,
    this.age,
    this.sex,
   // this.photourl,
    this.postoffice,
    
    this.housename,
    this.mobileno,
    this.lastvisiteddate,
     this.lastvisistconsultantname,
    this.leavemessage,
    required this.resgistartioninvestigation,
    required this.consultationtype,
    this.passivetoken,
    this.passivetokenenable,


  });

  factory PostponeTokenTableModel .fromJson(Map<String, dynamic> json) {
    return PostponeTokenTableModel (
      code: json['code'],
      tokenNo: json['tokenno'],
      bookingTypes: json['bookingtypes'],
      morningOrEvening: json['morningoreveng'],
      disabledToken: json['disabledtoken'],
      bookedStatus: json['bookedstatus'],
      bookingDate: json['bookingdate'],
      reportingTo: json['reportingto'],
      reportingTime: json['reportingtime'],
      duration: json['duration'],
      bookingTypeName: json['bookingtypename'],
      patientName: json['patientname'],
      totalAmount: (json['totalamount'] as num).toDouble(),
      cancelTokenNo: json['canceltokenno'],
      paidStatus: json['paidstatus'],
      hopaPatient: json['hopapatient'],
      patientId: json['patientid'],
      color: json['color'],
      patientAddress: json['patientaddress'],
      postponeDate: json['postponedate'],
      postponeToken: json['postponetoken'],
      postponeConsultationTime: json['postponeconsultationtime'],
      postponeReportingTime: json['postponereportingtime'],
      editStatus: json['editstatus'],
      age: json['age'],
      sex: json['sex'],
     // photourl: json['photourl'],
      postoffice: json['postoffice'],
      housename:json['patientaddress'],
      mobileno: json['mobileno'],
      lastvisiteddate: json['lastvisiteddate'],
      lastvisistconsultantname: json['lastvisistconsultantname'],
      leavemessage: json['leavemessage'],
      consultationtype: json['consultationtype'],
      resgistartioninvestigation: json['resgistartioninvestigation'],
      passivetokenenable: json['passivetokenenable'],
      passivetoken: json['passivetoken']
    );
  }

}

class TokensArrayModel {
  final int keyId;
  final String tokenType;
  final String iconName;
  final bool disabledTokens;
  final String reportingTo;
  final String reportingTime;
  final String? consultationtypename;
  final double? receiptAmount;
  final List<PostponeTokenTableModel>? tokenArr; // optional

  TokensArrayModel({
    required this.keyId,
    required this.tokenType,
    required this.iconName,
    required this.disabledTokens,
    required this.reportingTo,
    required this.reportingTime,
    this.consultationtypename,
    this.tokenArr,
    this.receiptAmount,
  });

  factory TokensArrayModel.fromJson(Map<String, dynamic> json) {
    return TokensArrayModel(
      keyId: json['keyid'],
      tokenType: json['tokentype'],
      iconName: json['iconname'],
      disabledTokens: json['disabledtokens'],
      reportingTo: json['reportingto'],
      reportingTime: json['reportingtime'],
      consultationtypename: json['consultationtypename'],
      receiptAmount: json['receiptamount'],
      tokenArr: json['tokenArr'] != null
          ? (json['tokenArr'] as List)
              .map((e) => PostponeTokenTableModel.fromJson(e))
              .toList()
          : null,
    );
  }
}



class PostponeResponse {
  final bool success;
  final int httpStatus;
  final String message;
  final String title;
  final List<TokensArrayModel> tokensArray;

  PostponeResponse({
    required this.success,
    required this.httpStatus,
    required this.message,
    required this.title,
    required this.tokensArray,
  });

  factory PostponeResponse.fromJson(Map<String, dynamic> json) {
    return PostponeResponse(
      success: json['success'],
      httpStatus: json['httpstatus'],
      message: json['message'],
      title: json['data']['title'],
      tokensArray: (json['data']['tokensArray'] as List)
          .map((e) => TokensArrayModel.fromJson(e))
          .toList(),
    );
  }
}
