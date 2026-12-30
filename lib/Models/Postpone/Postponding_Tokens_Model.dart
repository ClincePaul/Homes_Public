

class FetchedTokenResponse { //
  final bool success;
  final int httpStatus;
  final String message;
  final String title;
  final String leavemessage;
  final List<PostpondingToken> tokenArr;

  FetchedTokenResponse({
    required this.success,
    required this.httpStatus,
    required this.message,
    required this.title,
    required this.tokenArr,
    required this.leavemessage,
  });

  factory FetchedTokenResponse.fromJson(Map<String, dynamic> json) {
    final data = json['data'] ?? {};
    final tokenList = (data['tokenArr'] as List<dynamic>?)
            ?.map((e) => PostpondingToken.fromJson(e))
            .toList() ??
        [];

    return FetchedTokenResponse(
      success: json['success'] ?? false,
      httpStatus: json['httpstatus'] ?? 500,
      message: json['message'] ?? '',
      title: data['title'] ?? '',
      leavemessage: data['leavemessage'] ?? '',
      tokenArr: tokenList,
    );
  }  
}





class PostpondingToken {
  final int tokenNo;
  final String postponeDate;
  final String bookingType;
  final String postponeReportingTime;
  final String postponeConsultationTime;
  final String? leavemessage;
  final String? consultationTypeName;
  final double? receiptAmount;
  final int? resgistartioninvestigation;
  final int? passivetoken;
  final int? passivetokenenable;
  final String? passivetokencolor;

  PostpondingToken({
    required this.tokenNo,
    required this.postponeDate,
    required this.bookingType,
    required this.postponeReportingTime,
    required this.postponeConsultationTime,
    this.leavemessage,
    required this.consultationTypeName,
    required this.receiptAmount,
    this.resgistartioninvestigation,
    this.passivetoken,
    this.passivetokenenable,
    this.passivetokencolor,
  });

  factory PostpondingToken.fromJson(Map<String, dynamic> json) {
    return PostpondingToken(
      tokenNo: json['tokenno'] ?? 0,
      postponeDate: json['postponedate'] ?? '',
      bookingType: json['bookingtype'] ?? '',
      postponeReportingTime: json['postponereportingtime'] ?? '',
      postponeConsultationTime: json['postponeconsultationtime'] ?? '',
      leavemessage: json['leavemessage'] ?? '',
      consultationTypeName: json['consultationtypename'] ?? '',
      receiptAmount: json['receiptamount'] ?? '',
      resgistartioninvestigation: json['resgistartioninvestigation'] ?? 0,
      passivetoken: json['passivetoken'] ?? 0,
      passivetokenenable: json['passivetokenenable'] ?? 0,
      passivetokencolor: json['passivetokencolor'] ?? ''
    );
  }
}

