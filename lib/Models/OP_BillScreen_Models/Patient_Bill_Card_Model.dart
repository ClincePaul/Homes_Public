class PatientBillingCardModel {
  final int? patientNo;
  final String? patientName;
  final String? houseName;
  final String? ageYear;
  final int? ageMonth;
  final int? ageDay;
  final String? mobileNo;
  final String? sex;
  final int? hosuDoctor; // Added field
  final int? hosuConcession;
  final int? hosuAuthorisor;
  final String? creditDueCash;
  final DateTime? receiptDate;
  final int? pasusStaff;
  final int? transactionNo;
  final double receiptAmount;
  final int? outpatientCode;
  final double totalAmount;
  final double concessionAmount; // Now non-nullable
  final String? investigationProcedure; // Added field
  final int? hosuHospital;
  final int? hosuFinancialYear;
  final int? entryUserId;
  final String? permanentConcession;
  final DateTime? concessionFromDate;
  final DateTime? concessionToDate;
  final String? concessionNature;
  final int? hopaConcession;
  final int? hopaCredit;
  final String? image;
  final String? concessionDepartmentWise;
  final String? packageActivated; // Added field
  final int? hoPaPatient; // Renamed field to match JSON
  final String? postoffice;
  final String? fullage;
  final String? lastvisitdate;

  final String? lastvisistconsultantname;
  final String? concession;
  final String? credit;
  final String? creditcolor;
  final String? concessioncolor;
  final int? admittedstatus;
  final String? admittedstatuscolor;
  final int? inpatientno;
  final int? mlcstatus;
  final String? mlcstatuscolor;
  final String? wardnumber;
  final String? bednumber;
  final String? admittedate;
  final String? admittedconsultant;
  final String? discardmessage;
  final int? hopapatientblocking;
  final int? hosucredit;
  final List<Map<String, dynamic>>? consultationdetails;
  final List<Map<String, dynamic>>? admissiondetails;
  final List<Map<String, dynamic>>? bookingdetails;
  final List<Map<String, dynamic>>? patientBlockingDetails;

  PatientBillingCardModel({
    this.patientNo,
    this.patientName,
    this.houseName,
    this.ageYear,
    this.ageMonth,
    this.ageDay,
    this.mobileNo,
    this.sex,
    this.hosuDoctor, // Added field
    this.hosuConcession,
    this.hosuAuthorisor,
    this.creditDueCash,
    this.receiptDate,
    this.pasusStaff,
    this.transactionNo,
    this.receiptAmount = 0.0,
    this.outpatientCode,
    this.totalAmount = 0.0,
    double? concessionAmount, // Nullable parameter
    this.investigationProcedure, // Added field
    this.hosuHospital,
    this.hosuFinancialYear,
    this.entryUserId,
    this.permanentConcession,
    this.concessionFromDate,
    this.concessionToDate,
    this.concessionNature,
    this.hopaConcession,
    this.hopaCredit,
    this.image,
    this.concessionDepartmentWise,
    this.packageActivated, // Added field
    this.hoPaPatient, // Renamed field to match JSON
    this.postoffice,
    this.fullage,
    this.lastvisitdate,
    this.lastvisistconsultantname,
    this.concession,
    this.credit,
    this.creditcolor,
    this.concessioncolor,
    this.admittedstatus,
    this.admittedstatuscolor,
    this.inpatientno,
    this.mlcstatus,
    this.mlcstatuscolor,
    this.consultationdetails,
    this.admissiondetails,
    this.bookingdetails,
    this.discardmessage,
      this.wardnumber,
     this.bednumber,
    this.admittedate,
     this.admittedconsultant,
     this.patientBlockingDetails,
     this.hopapatientblocking,
     this.hosucredit,
  }) : concessionAmount = concessionAmount ?? 0.00; // Default to 0.00 if null

  // Factory constructor to create a PatientBillingCardModel from JSON
  factory PatientBillingCardModel.fromJson(Map<String, dynamic> json) {
    List<Map<String, dynamic>>? consultationList;
    if (json['consultationdetails'] is List) {
      consultationList = (json['consultationdetails'] as List)
          .map((e) => Map<String, dynamic>.from(e))
          .toList();
    }

    List<Map<String, dynamic>>? admissionList;
    if (json['admissiondetails'] is List) {
      admissionList = (json['admissiondetails'] as List)
          .map((e) => Map<String, dynamic>.from(e))
          .toList();
    }

    List<Map<String, dynamic>>? bookingList;
    if (json['bookingdetails'] is List) {
      bookingList = (json['bookingdetails'] as List)
          .map((e) => Map<String, dynamic>.from(e))
          .toList();
    }


    var patientBlockingDetails = json['patientblockiing'];
    List<Map<String , dynamic>>? blockinglist;
    if(patientBlockingDetails is List){
      blockinglist = patientBlockingDetails.map((item) => Map<String , dynamic>.from(item)).toList();
    }

    return PatientBillingCardModel(
      patientNo: json['patientno'] as int?,
      fullage: json['ageyear'] as String,
      patientName: json['patientname'] as String?,
      lastvisitdate: json['lastvisitdate'] as String?,
      houseName: json['housename'] as String?,
      postoffice: json['postoffice'] as String?,
      ageYear: json['age'] as String?,
      ageMonth: json['agemonth'] as int?,
      ageDay: json['ageday'] as int?,
      mobileNo: json['mobileno'] as String?,
      sex: json['sex'] as String?,
      hosuDoctor: json['hosudoctor'] as int?, // Added field
      hosuConcession: json['hosuconcession'] as int?,
      hosuAuthorisor: json['hosuauthorisor'] as int?,
      creditDueCash: json['creditduecash'] as String?,
      receiptDate: json['receiptdate'] != null
          ? DateTime.tryParse(json['receiptdate'])
          : null,
      pasusStaff: json['pasustaff'] as int?,
      transactionNo: json['transactionno'] as int?,
      receiptAmount: (json['receiptamount'] as num?)?.toDouble() ?? 0.0,
      outpatientCode: json['outpatient_code'] as int?,
      totalAmount: (json['totalamount'] as num?)?.toDouble() ?? 0.0,
      concessionAmount: (json['concessionamount'] as num?)?.toDouble() ?? 0.00,
      investigationProcedure:
          json['investigationprocedure'] as String?, // Added field
      hosuHospital: json['hosuhospital'] as int?,
      hosuFinancialYear: json['hosufinancialyear'] as int?,
      hosucredit: json['hosucredit'] ?? 0,

      entryUserId: json['entryuserid'] as int?,
      discardmessage: json['discardmessage'] as String?,
      permanentConcession: json['permanentconcession'] as String?,
      concessionFromDate: json['concession_fromdate'] != null
          ? DateTime.tryParse(json['concession_fromdate'])
          : null,
      concessionToDate: json['concession_todate'] != null
          ? DateTime.tryParse(json['concession_todate'])
          : null,
      concessionNature: json['concessionnature'] as String?,
      hopaConcession: json['hopaconcession'] as int?,
      hopaCredit: json['hopacredit'] as int?,
      concessionDepartmentWise: json['concession_departmentwise'] as String?,
      packageActivated: json['packageactivated'] as String?, // Added field
      image: json['photourl'] as String?,
      hoPaPatient: json['hopapatient'] as int?, // Renamed field to match JSON
      consultationdetails: consultationList,
      admissiondetails: admissionList,
      bookingdetails: bookingList,

      lastvisistconsultantname: json['lastvisistconsultantname'] ?? '',
      concession: json['concession'] ?? '',
      credit: json['credit'] ?? '',
      creditcolor: json['creditcolor'] ?? '',
      concessioncolor: json['concessioncolor'] ?? '',
      admittedstatus: json['admittedstatus'] ?? 0,
      admittedstatuscolor: json['admittedstatuscolor'] ?? '',
      inpatientno: json['inpatientno'] ?? 0,
      mlcstatus: json['mlcstatus'] ?? 0,
      mlcstatuscolor: json['mlcstatuscolor'] ?? '',
      wardnumber: json['wardnumber'] ?? '',
      bednumber: json['bednumber'] ?? '',
      admittedate: json['admittedate'] ?? '',
      admittedconsultant: json['admittedconsultant'] ?? '',
      hopapatientblocking: json['hopapatientblocking'],
      patientBlockingDetails: blockinglist,
    );
  }

  // Method to convert a PatientBillingCardModel to JSON
  Map<String, dynamic> toJson() {
    return {
      'patientno': patientNo,
      'patientname': patientName,
      'housename': houseName,
      'age': ageYear,
      'agemonth': ageMonth,
      'ageday': ageDay,
      'mobileno': mobileNo,
      'sex': sex,
      'hosudoctor': hosuDoctor, // Added field
      'hosuconcession': hosuConcession,
      'hosuauthorisor': hosuAuthorisor,
      'creditduecash': creditDueCash,
      'receiptdate': receiptDate?.toIso8601String(),
      'pasustaff': pasusStaff,
      'transactionno': transactionNo,
      'receiptamount': receiptAmount,
      'outpatient_code': outpatientCode,
      'totalamount': totalAmount,
      'concessionamount': concessionAmount,
      'investigationprocedure': investigationProcedure, // Added field
      'hosuhospital': hosuHospital,
      'hosufinancialyear': hosuFinancialYear,
      'entryuserid': entryUserId,
      'permanentconcession': permanentConcession,
      'concession_fromdate': concessionFromDate?.toIso8601String(),
      'concession_todate': concessionToDate?.toIso8601String(),
      'concessionnature': concessionNature,
      'hopaconcession': hopaConcession,
      'hopacredit': hopaCredit,
      'concession_departmentwise': concessionDepartmentWise,
      'packageactivated': packageActivated, // Added field
      'hopapatient': hoPaPatient, // Renamed field to match JSON
      'image': image,
      'ageyear': fullage,
      'lastvisitdate': lastvisitdate,
      'consultationdetails': consultationdetails,
      'admissiondetails': admissiondetails,
      'bookingdetails': bookingdetails,

      'lastvisistconsultantname': lastvisistconsultantname,
      'concession': concession,
      'credit': credit,
      'creditcolor': creditcolor,
      'concessioncolor': concessioncolor,
      'admittedstatus': admittedstatus,
      'admittedstatuscolor': admittedstatuscolor,
      'inpatientno': inpatientno,
      'mlcstatus': mlcstatus,
      'mlcstatuscolor': mlcstatuscolor,
      'bednumber': bednumber,
      'wardnumber	': wardnumber,
      'admittedate':admittedate,
      'admittedconsultant':admittedconsultant,
      'discardmessage' : discardmessage,
      'hopapatientblocking' : hopapatientblocking,
      'patientblockiing' : patientBlockingDetails,
      'hosucredit':hosucredit,
    };
  }
}
