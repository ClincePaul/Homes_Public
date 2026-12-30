class TokenHistoryModel {
  final bool? success;
  final int? httpstatus;
  final String? message;
  final TokenHistoryData? data;

  TokenHistoryModel({
    this.success,
    this.httpstatus,
    this.message,
    this.data,
  });

  factory TokenHistoryModel.fromJson(Map<String, dynamic> json) {
    return TokenHistoryModel(
      success: json['success'],
      httpstatus: json['httpstatus'],
      message: json['message'],
      data:
          json['data'] != null ? TokenHistoryData.fromJson(json['data']) : null,
    );
  }
}

class TokenHistoryData {
  final List<TokenDate>? dates;

  TokenHistoryData({this.dates});

  factory TokenHistoryData.fromJson(Map<String, dynamic> json) {
    return TokenHistoryData(
      dates: json['dates'] != null
          ? List<TokenDate>.from(
              json['dates'].map((x) => TokenDate.fromJson(x)))
          : null,
    );
  }
}

class TokenDate {
  final String? yearname;
  final String? monthname;
  final List<TokenTypeDetails>? tokentypedetails;
  final List<TokenDetails>? tokendetails;


  TokenDate({this.yearname, this.monthname, this.tokendetails , this.tokentypedetails});

  factory TokenDate.fromJson(Map<String, dynamic> json) {
    return TokenDate(
      yearname: json['yearname'],
      monthname: json['monthname'],
      tokendetails: json['tokendetails'] != null
          ? List<TokenDetails>.from(
              json['tokendetails'].map((x) => TokenDetails.fromJson(x)))
          : null,
          
        tokentypedetails: json['tokentypedetails'] != null
          ? List<TokenTypeDetails>.from(
              json['tokentypedetails'].map((x) => TokenTypeDetails.fromJson(x)))
          : null,
    );
  }
}



class TokenTypeDetails{
  final String? tokentypename;
  final String? bookingtype;
  final String? bookingtypecolor;
  final double? bookingamount;

  TokenTypeDetails({
    this.tokentypename,
    this.bookingtype,
    this.bookingtypecolor,
    this.bookingamount,
  });

  factory TokenTypeDetails.fromJson(Map<String, dynamic> json) {
    return TokenTypeDetails(
      tokentypename: json['tokentypename'],
      bookingtype: json['bookingtype'],
      bookingtypecolor: json['bookingtypecolor'],
      bookingamount: json['bookingamount'] ?? 0.0,
    );
  }
}






class TokenDetails {
  final String? tokendate;
  final int? hosuconsultant;
  final String? displaytext;
  final List<TokenType>? tokentypes;

  TokenDetails({
    this.tokendate,
    this.hosuconsultant,
    this.displaytext,
    this.tokentypes,
  });

  factory TokenDetails.fromJson(Map<String, dynamic> json) {
    return TokenDetails(
      tokendate: json['tokendate'],
      hosuconsultant: json['hosuconsultant'],
      displaytext: json['displaytext'],
      tokentypes: json['tokentypes'] != null
          ? List<TokenType>.from(
              json['tokentypes'].map((x) => TokenType.fromJson(x)))
          : null,
    );
  }
}

class TokenType {
  final String? tokentype;
  final int? tokencount;
  final String? tokencolor;
  final int? totalcount;

  TokenType({
    this.tokentype,
    this.tokencount,
    this.tokencolor,
    this.totalcount,
  });

  factory TokenType.fromJson(Map<String, dynamic> json) {
    return TokenType(
      tokentype: json['tokentype'],
      tokencount: json['tokencount'],
      tokencolor: json['tokencolor'],
      totalcount: json['totalcount'],
    );
  }
}
