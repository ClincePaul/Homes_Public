class FutureBookedMsgModel {
  final bool success;
  final int httpStatus;
  final String message;
  final BookingDataWrapper? data;

  FutureBookedMsgModel({
    required this.success,
    required this.httpStatus,
    required this.message,
    this.data,
  });

  factory FutureBookedMsgModel.fromJson(Map<String, dynamic> json) {
    return FutureBookedMsgModel(
      success: json['success'] ?? false,
      httpStatus: json['httpstatus'] ?? 0,
      message: json['message'] ?? '',
      data: json['data'] != null
          ? BookingDataWrapper.fromJson(json['data'])
          : null,
    );
  }
}

class BookingDataWrapper {
  final List<BookingData> bookingdata;

  BookingDataWrapper({
    required this.bookingdata,
  });

  factory BookingDataWrapper.fromJson(Map<String, dynamic> json) {
    return BookingDataWrapper(
      bookingdata: (json['bookingdata'] as List<dynamic>? ?? [])
          .map((e) => BookingData.fromJson(e))
          .toList(),
    );
  }
}

class BookingData {
  final String bookingstatus;
  final List<BookingDetails> bookingdetails;

  BookingData({
    required this.bookingstatus,
    required this.bookingdetails,
  });

  factory BookingData.fromJson(Map<String, dynamic> json) {
    return BookingData(
      bookingstatus: json['bookingstatus'] ?? '',
      bookingdetails: (json['bookingdetails'] as List<dynamic>? ?? [])
          .map((e) => BookingDetails.fromJson(e))
          .toList(),
    );
  }
}

class BookingDetails {
  final String appointmentdate;
  final String doctorname;
  final int hosudoctor;
  final String clinicalunit;
  final int refNo;
  final int receipNo;
  final String receiptdate;
  final int userId;
  final String appointmentusername;
  final String imageurl;
  final String bookingtype;
  final String bookingtypename;
  final String bookingtypecolour;
  final int hocobooking;
  final String hosuhospitalname;
  final int? hocoregistration;
  final String? postponeuser;
  final String? postponereason;
  final String? previousbookingdate;
  final int? postponeabilitystatus;
  final int? onlineCancelStatus;

  BookingDetails({
    required this.appointmentdate,
    required this.doctorname,
    required this.hosudoctor,
    required this.clinicalunit,
    required this.refNo,
    required this.receipNo,
    required this.receiptdate,
    required this.userId,
    required this.appointmentusername,
    required this.imageurl,
    required this.bookingtype,
    required this.bookingtypename,
    required this.bookingtypecolour,
    required this.hocobooking,
    required this.hosuhospitalname,
    this.hocoregistration,
    this.postponereason,
    this.postponeuser,
    this.previousbookingdate,
    this.postponeabilitystatus,
    this.onlineCancelStatus,
  });

  factory BookingDetails.fromJson(Map<String, dynamic> json) {
    return BookingDetails(
      appointmentdate: json['appointmentdate'] ?? '',
      doctorname: json['doctorname'] ?? '',
      hosudoctor: json['hosudoctor'] ?? 0,
      clinicalunit: json['clinicalunit'] ?? '',
      refNo: json['Ref# No'] ?? 0,
      receipNo: json['ReceipNo'] ?? 0,
      receiptdate: json['receiptdate'] ?? '',
      userId: json['UserID'] ?? 0,
      appointmentusername: json['appointmentusername'] ?? '',
      imageurl: json['imageurl'] ?? '',
      bookingtype: json['bookingtype'] ?? '',
      bookingtypename: json['bookingtypename'] ?? '',
      bookingtypecolour: json['bookingtypecolour'] ?? '',
      hocobooking: json['hocobooking'] ?? 0,
      hosuhospitalname: json['hosuhospitalname'] ?? '',
      hocoregistration: json['hocoregistration'] ?? '',
      postponereason: json['postponereason'] ?? '',
      postponeuser: json['postponeuser'] ?? '',
      previousbookingdate: json['previousbookingdate'] ?? '',
      postponeabilitystatus: json['postponeabilitystatus'] ?? 0,
      onlineCancelStatus: json['onlinecancelstatus']
    );
  }
}
