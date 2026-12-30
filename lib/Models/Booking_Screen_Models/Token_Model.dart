
import 'package:homes/Models/Booking_Screen_Models/Doctor_Model.dart';

class Token {
  int? tokenNo;
  String? bookingTypes;
  double? selectiveToken;
  double? onlineToken;
  double? ageRestriction;
  double? mrngOrEvng;
  String? subcategory;
  DateTime? bookingDate;
  String? fakebookingDate;
  double? weekdays;
  String? availableTokens;
  double? tokenNTime;
  String? reportingTime;
  String? consultationTime;
  double? duration;
  double? amount;
  double? hosuHospital;
  double? hosuFinancialYear;
  double? hosuDoctor;
  String? bookingType;
  String? patientName;
  double? totalAmount;
  double? cancelTokenNo;
  double? postponeTokenNo;
  String? creditDueCash;
  String? paidStatus;
  String? cancelStatus;
  double? hosuInvestigation;
  double? investigationRate;
  DateTime? accountDate;
  double? hosuDepartment;
  double? hosuSubDepartment;
  double? noOfInvestigation;
  String? timePeriod;
  String? tokenColor;
  double? entryUserId;
  String? message;
  int? hocobookingcode;
  Doctor? doctordetails;
  final int resgistartioninvestigation;
  final int? passivetokenenable;
  final int? passivetoken;
  final String? passivetokencolor;

  Token({
    this.tokenNo,
    this.bookingTypes,
    this.selectiveToken,
    this.onlineToken,
    this.ageRestriction,
    this.mrngOrEvng,
    this.subcategory,
    this.bookingDate,
    this.fakebookingDate,
    this.weekdays,
    this.availableTokens,
    this.tokenNTime,
    this.reportingTime,
    this.consultationTime,
    this.duration,
    this.amount,
    this.hosuHospital,
    this.hosuFinancialYear,
    this.hosuDoctor,
    this.bookingType,
    this.patientName,
    this.totalAmount,
    this.cancelTokenNo,
    this.postponeTokenNo,
    this.creditDueCash,
    this.paidStatus,
    this.cancelStatus,
    this.hosuInvestigation,
    this.investigationRate,
    this.accountDate,
    this.hosuDepartment,
    this.hosuSubDepartment,
    this.noOfInvestigation,
    this.timePeriod,
    this.tokenColor,
    this.entryUserId,
    this.message,
    this.hocobookingcode,
    this.doctordetails,
    this.passivetoken,
    this.passivetokenenable,
    this.passivetokencolor,
    required this.resgistartioninvestigation,
  });

  factory Token.fromJson(Map<String, dynamic> json) {
    return Token(
      tokenNo: json['tokenno'],
      bookingTypes: json['bookingtypes'],
      message: json['message'],
      selectiveToken: (json['selectivetoken'] as num?)?.toDouble(),
      onlineToken: (json['onlinetoken'] as num?)?.toDouble(),
      ageRestriction: (json['agerestriction'] as num?)?.toDouble(),
      mrngOrEvng: (json['mrngorevng'] as num?)?.toDouble(),
      subcategory: json['subcategory'],
      bookingDate: json['bookingdate'] != null
          ? DateTime.parse(json['bookingdate'])
          : null,
      fakebookingDate:json['bookingdate'],
      weekdays: (json['weekdays'] as num?)?.toDouble(),
      availableTokens: json['availabletokens'],
      tokenNTime: (json['tokenntime'] as num?)?.toDouble(),
      reportingTime: json['reportingtime'],
      consultationTime: json['consultationtime'],
      duration: (json['duration'] as num?)?.toDouble(),
      amount: (json['amount'] as num?)?.toDouble(),
      hosuHospital: (json['hosuhospital'] as num?)?.toDouble(),
      hosuFinancialYear: (json['hosufinancialyear'] as num?)?.toDouble(),
      hosuDoctor: (json['hosudoctor'] as num?)?.toDouble(),
      bookingType: json['bookingtype'],
      patientName: json['patientname'],
      totalAmount: (json['totalamount'] as num?)?.toDouble(),
      cancelTokenNo: (json['canceltokenno'] as num?)?.toDouble(),
      postponeTokenNo: (json['postponetokenno'] as num?)?.toDouble(),
      creditDueCash: json['creditduecash'],
      paidStatus: json['paidstatus'],
      cancelStatus: json['cancelstatus'],
      hosuInvestigation: (json['hosuinvestigation'] as num?)?.toDouble(),
      investigationRate: (json['investigationrate'] as num?)?.toDouble(),
      accountDate: json['accountdate'] != null
          ? DateTime.parse(json['accountdate'])
          : null,
      hosuDepartment: (json['hosudepartment'] as num?)?.toDouble(),
      hosuSubDepartment: (json['hosusubdepartment'] as num?)?.toDouble(),
      noOfInvestigation: (json['noofinvestigation'] as num?)?.toDouble(),
      timePeriod: json['timeperiod'],
      tokenColor: json['tokencolor'],
      entryUserId: (json['entryuserid'] as num?)?.toDouble(),
      hocobookingcode: json['hocobookingcode'],
      resgistartioninvestigation: json['resgistartioninvestigation'],
      passivetoken: json['passivetoken'] ?? 0,
      passivetokenenable: json['passivetokenenable'] ?? 0,
      passivetokencolor: json['passivetokencolor'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'tokenno': tokenNo,
      'message':message,
      'bookingtypes': bookingTypes,
      'selectivetoken': selectiveToken,
      'onlinetoken': onlineToken,
      'agerestriction': ageRestriction,
      'mrngorevng': mrngOrEvng,
      'subcategory': subcategory,
      'bookingdate': bookingDate?.toIso8601String(),
      'weekdays': weekdays,
      'availabletokens': availableTokens,
      'tokenntime': tokenNTime,
      'reportingtime': reportingTime,
      'consultationtime': consultationTime,
      'duration': duration,
      'amount': amount,
      'hosuhospital': hosuHospital,
      'hosufinancialyear': hosuFinancialYear,
      'hosudoctor': hosuDoctor,
      'bookingtype': bookingType,
      'patientname': patientName,
      'totalamount': totalAmount,
      'canceltokenno': cancelTokenNo,
      'postponetokenno': postponeTokenNo,
      'creditduecash': creditDueCash,
      'paidstatus': paidStatus,
      'cancelstatus': cancelStatus,
      'hosuinvestigation': hosuInvestigation,
      'investigationrate': investigationRate,
      'accountdate': accountDate?.toIso8601String(),
      'hosudepartment': hosuDepartment,
      'hosusubdepartment': hosuSubDepartment,
      'noofinvestigation': noOfInvestigation,
      'timeperiod': timePeriod,
      'tokencolor': tokenColor,
      'entryuserid': entryUserId,
      'hocobookingcode':hocobookingcode,
      'resgistartioninvestigation':resgistartioninvestigation,
      'passivetoken':passivetoken,
      'passivetokenenable':passivetokenenable,
      'passivetokencolor':passivetokencolor,
    };
  }
}

class TokenModel {
  final int? displaytext;
  final bool? selected;
  final String? date;
  final int? year;
  final List<BookingData>? data;
  final List<BookingDataMessage>? bookingdata;

  TokenModel({
    this.displaytext,
    this.selected,
    this.date,
    this.data,
    this.year,
    this.bookingdata,
  });

  factory TokenModel.fromJson(Map<String, dynamic> json) {
    return TokenModel(
      displaytext: json['displaytext'],
      selected: json['selected'],
      date: json['date'],
      year: json['year'],
      data: (json['data'] as List?)
          ?.map((item) => BookingData.fromJson(item))
          .toList(),
      bookingdata: (json['bookingdata'] as List?)
          ?.map((item) => BookingDataMessage.fromJson(item))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'displaytext': displaytext,
      'selected': selected,
      'date': date,
      'year': year,
      'data': data?.map((e) => e.toJson()).toList(),
      'bookingdata': bookingdata?.map((e) => e.toJson()).toList(),
    };
  }
}

class BookingDataMessage {
  final int displaytext;
  final int selected;
  final String patientdetails;
  final String date;
  final String message;

  BookingDataMessage({
    required this.displaytext,
    required this.selected,
    required this.patientdetails,
    required this.date,
    required this.message,
  });

  factory BookingDataMessage.fromJson(Map<String, dynamic> json) {
    return BookingDataMessage(
      displaytext: json['displaytext'],
      selected: json['selected'],
      patientdetails: json['patientdetails'],
      date: json['date'],
      message: json['message'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'displaytext': displaytext,
      'selected': selected,
      'patientdetails': patientdetails,
      'date': date,
      'message': message,
    };
  }
}

class BookingData {
  final String bookingtypes;
  final String bookingname;
  final int tokenntime;
  final int reportingtime;
  final int duration;
  final bool expand;
  final String bookingstatus;
  final List<Token> tokenarray;

  BookingData({
    required this.bookingtypes,
    required this.bookingname,
    required this.tokenntime,
    required this.reportingtime,
    required this.duration,
    required this.expand,
    required this.bookingstatus,
    required this.tokenarray, 
  });

  factory BookingData.fromJson(Map<String, dynamic> json) {
    return BookingData(
      bookingtypes: json['bookingtypes'],
      bookingname: json['bookingname'],
      tokenntime: json['tokenntime'],
      reportingtime: json['reportingtime'],
      duration: json['duration'],
      expand: json['expand'],
      bookingstatus: json['bookingstatus'],
      tokenarray: (json['tokenarray'] as List?)
              ?.map((item) => Token.fromJson(item))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'bookingtypes': bookingtypes,
      'bookingname': bookingname,
      'tokenntime': tokenntime,
      'reportingtime': reportingtime,
      'duration': duration,
      'expand': expand,
      'bookingstatus' : bookingstatus,
      'tokenarray': tokenarray.map((e) => e.toJson()).toList(),
    };
  }
}