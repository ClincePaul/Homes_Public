class PatientInvestigationResponse {
  bool success;
  int httpStatus;
  String message;
  List<PatientInvestigation> data;

  PatientInvestigationResponse({
    required this.success,
    required this.httpStatus,
    required this.message,
    required this.data,
  });

  factory PatientInvestigationResponse.fromJson(Map<String, dynamic> json) {
    return PatientInvestigationResponse(
      success: json['success'] ?? false,
      httpStatus: json['httpstatus'] ?? 0,
      message: json['message'] ?? '',
      data: json['data']?['data'] != null
          ? List<PatientInvestigation>.from(
              json['data']['data'].map((x) => PatientInvestigation.fromJson(x)))
          : [],
    );
  }
}

class PatientInvestigation {
  int? hopaPatient;
  String? patientNo;
  double? totalAmount;
  double? concessionAmount;
  double? requisitionamount;
  String? patientType;
  List<SecondryFilteredClass>? secondryFilteredClass;
  List<SecondryFilteredClassIp>? secondryFilteredClassIp;

  PatientInvestigation({
    this.hopaPatient,
    this.patientNo,
    this.totalAmount,
    this.concessionAmount,
    this.requisitionamount,
    this.patientType,
    this.secondryFilteredClass,
    this.secondryFilteredClassIp,
  });

  factory PatientInvestigation.fromJson(Map<String, dynamic> json) {
    String patientType = json['patienttype'] ?? '';

    List<SecondryFilteredClass>? normalList;
    List<SecondryFilteredClassIp>? ipList;

    if (json['data'] != null) {
      if (patientType == 'IP') {
        // ✅ IP FLOW
        ipList = List<SecondryFilteredClassIp>.from(
          json['data'].map((x) => SecondryFilteredClassIp.fromJson(x)),
        );
      } else {
        // ✅ OP (or others)
        normalList = List<SecondryFilteredClass>.from(
          json['data'].map((x) => SecondryFilteredClass.fromJson(x)),
        );
      }
    }

    return PatientInvestigation(
      hopaPatient: json['hopapatient'] ?? 0,
      patientNo: json['patientno'] ?? '',
      totalAmount: (json['totalamount'] ?? 0).toDouble(),
      concessionAmount: (json['concessionamount'] ?? 0).toDouble(),
      requisitionamount: (json['requisitionamount'] ?? 0).toDouble(),
      patientType: patientType,

      // 🔥 assign conditionally
      secondryFilteredClass: normalList,
      secondryFilteredClassIp: ipList,
    );
  }
}

class SecondryFilteredClassIp {
  String? inpatientno;
  double? totalAmount;
  double? concessionAmount;
  double? requisitionamount;
  List<SecondryFilteredClass>? secondryFilteredClass;

  SecondryFilteredClassIp({
    this.inpatientno,
    this.totalAmount,
    this.concessionAmount,
    this.requisitionamount,
    this.secondryFilteredClass,
  });

  factory SecondryFilteredClassIp.fromJson(Map<String, dynamic> json) {
    return SecondryFilteredClassIp(
      inpatientno: json['inpatientno'] ?? '',
      totalAmount: (json['totalamount'] ?? 0).toDouble(),
      concessionAmount: (json['concessionamount'] ?? 0).toDouble(),
      requisitionamount: (json['requisitionamount'] ?? 0).toDouble(),
      secondryFilteredClass: json['data'] != null
          ? List<SecondryFilteredClass>.from(
              json['data'].map((x) => SecondryFilteredClass.fromJson(x)))
          : [],
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'inpatientno': inpatientno,
      'totalamount': totalAmount,
      'concessionamount': concessionAmount,
      'receiptamount': requisitionamount,
      'data': secondryFilteredClass?.map((x) => x.toJson()).toList(),
    };
  }
}

class SecondryFilteredClass {
  //int? hosuDepartment;
  String? name;
  double? totalAmount;
  double? concessionAmount;
  double? requisitionamount;
  List<ThirdOpening>? thirdOpening;

  SecondryFilteredClass({
    //this.hosuDepartment,
    this.name,
    this.totalAmount,
    this.concessionAmount,
    this.requisitionamount,
    this.thirdOpening,
  });

  factory SecondryFilteredClass.fromJson(Map<String, dynamic> json) {
    return SecondryFilteredClass(
      //hosuDepartment: json['hosudepartment'] ?? 0,
      name: json['name'] ?? '',
      totalAmount: (json['totalamount'] ?? 0).toDouble(),
      concessionAmount: (json['concessionamount'] ?? 0).toDouble(),
      requisitionamount: (json['requisitionamount'] ?? 0).toDouble(),
      thirdOpening: json['data'] != null
          ? List<ThirdOpening>.from(
              json['data'].map((x) => ThirdOpening.fromJson(x)))
          : [],
    );
  }
  Map<String, dynamic> toJson() {
    return {
      //'hosudepartment': hosuDepartment,
      'name': name,
      'totalamount': totalAmount,
      'concessionamount': concessionAmount,
      'receiptamount': requisitionamount,
      'data': thirdOpening?.map((x) => x.toJson()).toList(),
    };
  }
}

class ThirdOpening {
  final String? requisitionno;
  final double? totalamount;
  final double? concessionamount;
  final double? requisitionamount;
  List<FourthOpening>? investigations;

  ThirdOpening({
    this.requisitionno,
    this.totalamount,
    this.concessionamount,
    this.requisitionamount,
    this.investigations,
  });

  factory ThirdOpening.fromJson(Map<String, dynamic> json) {
    return ThirdOpening(
      requisitionno: json['requisitionno']?.toString(),
      totalamount: json['totalamount'] ?? 0.0,
      concessionamount: json['totalconcessionamount'] ?? 0.0,
      requisitionamount: (json['requisitionamount'] ?? 0.0),
      investigations: json['data'] != null
          ? List<FourthOpening>.from(
              json['data'].map((x) => FourthOpening.fromJson(x)))
          : [],
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'requisitionno': requisitionno,
      'totalamount': totalamount,
      'concessionamount': concessionamount,
      'requisitionamount': requisitionamount,
      'data': investigations?.map((x) => x.toJson()).toList(),
    };
  }
}

class FourthOpening {
  int? code;
  String? requisitionDate;
  String? investigationName;
  double? concessionAmount;
  double? totalAmount;
  double? requisitionamount;
  String? requisitionstatus;

  FourthOpening({
    this.code,
    this.requisitionDate,
    this.investigationName,
    this.concessionAmount,
    this.totalAmount,
    this.requisitionamount,
    this.requisitionstatus,
  });

  factory FourthOpening.fromJson(Map<String, dynamic> json) {
    return FourthOpening(
      code: json['code'] ?? 0,
      requisitionDate: json['requisitiondate'] ?? '',
      investigationName: json['investigationname'] ?? '',
      concessionAmount: (json['concessionamount'] ?? 0).toDouble() ?? 0.0,
      totalAmount: (json['totalamount'] ?? 0).toDouble() ?? 0.0,
      requisitionamount: (json['requisitionamount'] ?? 0).toDouble() ?? 0.0,
      requisitionstatus: json['requisitionstatus'] ?? '',
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'code': code,
      'requisitiondate': requisitionDate,
      'investigationname': investigationName,
      'concessionamount': concessionAmount,
      'totalamount': totalAmount,
      'totalreceiptamount': requisitionamount,
      'requisitionstatus': requisitionstatus,
    };
  }
}
