class AdvanceRefundReportModel {
  final bool? success;
  final int? httpstatus;
  final String? message;
  final AdvanceRefundData? data;

  AdvanceRefundReportModel({
    this.success,
    this.httpstatus,
    this.message,
    this.data,
  });

  factory AdvanceRefundReportModel.fromJson(Map<String, dynamic> json) {
    return AdvanceRefundReportModel(
      success: json['success'],
      httpstatus: json['httpstatus'],
      message: json['message'],
      data: json['data'] != null
          ? AdvanceRefundData.fromJson(json['data'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'httpstatus': httpstatus,
      'message': message,
      'data': data?.toJson(),
    };
  }
}

class AdvanceRefundData {
  final int? hopapatient;
  final double? totaladvanceamount;
  final double? totalrefundamount;
  final double? refundableamount;
  final List<AdvanceRefundItem>? data;

  AdvanceRefundData({
    this.hopapatient,
    this.totaladvanceamount,
    this.totalrefundamount,
    this.refundableamount,
    this.data,
  });

  factory AdvanceRefundData.fromJson(Map<String, dynamic> json) {
    return AdvanceRefundData(
      hopapatient: json['hopapatient'],
      totaladvanceamount:
          (json['totaladvanceamount'] as num?)?.toDouble(),
      totalrefundamount:
          (json['totalrefundamount'] as num?)?.toDouble(),
      refundableamount:
          (json['refundableamount'] as num?)?.toDouble(),
      data: json['data'] != null
          ? List<AdvanceRefundItem>.from(
              json['data'].map(
                (x) => AdvanceRefundItem.fromJson(x),
              ),
            )
          : [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'hopapatient': hopapatient,
      'totaladvanceamount': totaladvanceamount,
      'totalrefundamount': totalrefundamount,
      'refundableamount': refundableamount,
      'data': data?.map((e) => e.toJson()).toList(),
    };
  }
}

class AdvanceRefundItem {
  final int? advrefno;
  final String? advancedate;
  final int? inpatientno;
  final String? investigationname;
  final String? advanceentryusername;
  final String? refundentryusername;
  final int? refundrefno;
  final String? refundstatus;
  final String? advancetype;
  final String? refunddate;
  final double? advanceamount;
  final double? refundamount;

  AdvanceRefundItem({
    this.advrefno,
    this.advancedate,
    this.inpatientno,
    this.investigationname,
    this.advanceentryusername,
    this.refundentryusername,
    this.refundrefno,
    this.refundstatus,
    this.advancetype,
    this.refunddate,
    this.advanceamount,
    this.refundamount,
  });

  factory AdvanceRefundItem.fromJson(Map<String, dynamic> json) {
    return AdvanceRefundItem(
      advrefno: json['advrefno'],
      advancedate: json['advancedate'],
      inpatientno: json['inpatientno'],
      investigationname: json['investigationname'],
      advanceentryusername: json['advanceentryusername'],
      refundentryusername: json['refundentryusername'],
      refundrefno: json['refundrefno'],
      refundstatus: json['refundstatus'],
      advancetype: json['advancetype'],
      refunddate: json['refunddate'],
      advanceamount:
          (json['advanceamount'] as num?)?.toDouble(),
      refundamount:
          (json['refundamount'] as num?)?.toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'advrefno': advrefno,
      'advancedate': advancedate,
      'inpatientno': inpatientno,
      'investigationname': investigationname,
      'advanceentryusername': advanceentryusername,
      'refundentryusername': refundentryusername,
      'refundrefno': refundrefno,
      'refundstatus': refundstatus,
      'advancetype': advancetype,
      'refunddate': refunddate,
      'advanceamount': advanceamount,
      'refundamount': refundamount,
    };
  }
}