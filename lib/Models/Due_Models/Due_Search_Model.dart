import 'package:homes/Global_Widgets/notifications/core_consts.dart';

class PatientDetailsResponse {
  final List<PatientDetail> patientDetails;

  PatientDetailsResponse({required this.patientDetails});

  factory PatientDetailsResponse.fromJson(Map<String, dynamic> json) {
    return PatientDetailsResponse(
      patientDetails: (json['patientdetails'] as List)
          .map((e) => PatientDetail.fromJson(e))
          .toList(),
    );
  }
}

class PatientDetail { 
  final String? patientName;
  final String? age;
  final String? sex;
  final int? ageYear;
  final int? ageMonth;
  final int? ageDay;
  final int? hopapatient;
  final int? patientNo;

  final String? mobileNo;
  final String? houseName;
  final String? pin;
  final String? postOffice;
  final String? street;
  final String? dateOfBirth;

  final int? hosuConsultant;
  final String? consultantName;
  final String? consultationDate;

  final String? concessionName;
  final String? concessionNature;
  final String? creditDueCash;

  final int? hopaConcession;
  final int? hosuConcession;

  final String? admittedStatus;

  final int? registrationDoctor;
  final String? patientAge;

  final int? inpatient;
  final int? hosuWard;
  final String? wardName;

  final int? hosuBed;
  final String? bedNumber;

  final int? admittedConsultant;
  final String? admittedDate;
  final String? admittedConsultantName;

  final int? hopapatientBlocking;

  // Existing fields
  final int? hosuDoctor;
  final int? hosuClinicalUnit;
  final String? landPhoneNo;
  final String? collectionnature;
  final String? posting;
  final String? payByPerson;
  final int? hocoOutpatient;
  final String? concessionCategory;
  final String? clinicalUnitName;
  final int? duecollection;

  final List<DueDetail> dueDetails;

  PatientDetail({
    this.patientName = '',
    this.age = '',
    this.sex = '',
    this.ageYear = 0,
    this.ageMonth = 0,
    this.ageDay = 0,
    this.hopapatient = 0,
    this.patientNo = 0,
    this.mobileNo = '',
    this.houseName = '',
    this.pin = '',
    this.postOffice = '',
    this.street = '',
    this.dateOfBirth = '',
    this.hosuConsultant = 0,
    this.consultantName = '',
    this.consultationDate = '',
    this.concessionName = '',
    this.concessionNature = '',
    this.creditDueCash = '',
    this.hopaConcession = 0,
    this.hosuConcession = 0,
    this.admittedStatus = '',
    this.registrationDoctor = 0,
    this.patientAge = '',
    this.inpatient = 0,
    this.hosuWard = 0,
    this.wardName = '',
    this.hosuBed = 0,
    this.bedNumber = '',
    this.admittedConsultant = 0,
    this.admittedDate = '',
    this.admittedConsultantName = '',
    this.hopapatientBlocking = 0,
    this.posting,
    this.collectionnature,
    this.duecollection,
    this.hosuDoctor = 0,
    this.hosuClinicalUnit = 0,
    this.landPhoneNo = '',
    this.payByPerson = '',
    this.hocoOutpatient = 0,
    this.concessionCategory = '',
    this.clinicalUnitName = '',
    this.dueDetails = const [],
  });

  factory PatientDetail.fromJson(Map<String, dynamic> json) {
    return PatientDetail(
       patientName: json['patientname'] ?? '',
      age: json['age'] ?? '',
      sex: json['sex'] ?? '',

      ageYear: json['ageyear'] ?? 0,
      ageMonth: json['agemonth'] ?? 0,
      ageDay: json['ageday'] ?? 0,

      hopapatient: json['hopapatient'] ?? 0,
      patientNo: json['patientno'] ?? 0,

      mobileNo: json['mobileno'] ?? '',
      houseName: json['housename'] ?? '',
      pin: json['pin'] ?? '',
      postOffice: json['postoffice'] ?? '',
      street: json['street'] ?? '',
      dateOfBirth: json['dateofbirth'] ?? '',

      hosuConsultant: json['hosuconsultant'] ?? 0,
      consultantName: json['consultantname'] ?? '',
      consultationDate: json['consultationdate'] ?? '',

      concessionName: json['concessionname'] ?? '',
      concessionNature: json['concessionnature'] ?? '',
      creditDueCash: json['creditduecash'] ?? '',

      hopaConcession: json['hopaconcession'] ?? 0,
      hosuConcession: json['hosuconcession'] ?? 0,

      admittedStatus: json['admittedstatus'] ?? '',

      registrationDoctor: json['registrationdoctor'] ?? 0,
      patientAge: json['patientage'] ?? '',

      inpatient: json['inpatient'] ?? 0,
      hosuWard: json['hosuward'] ?? 0,
      wardName: json['wardname'] ?? '',

      hosuBed: json['hosubed'] ?? 0,
      bedNumber: json['bednumber'] ?? '',

      admittedConsultant: json['admittedconsultant'] ?? 0,
      admittedDate: json['admitteddate'] ?? '',
      admittedConsultantName: json['admittedconsultantname'] ?? '',

      hopapatientBlocking: json['hopapatientblocking'] ?? 0,

      duecollection: json['duecollection'],
      collectionnature: json['collectionnature'],
      posting: json['posting'],
      hosuDoctor: json['hosudoctor'] ?? 0,
      hosuClinicalUnit: json['hosuclinicalunit'] ?? 0,
      landPhoneNo: json['landphoneno'] ?? '',
      payByPerson: json['paybyperson'] ?? '',
      hocoOutpatient: json['hocooutpatient'] ?? 0,
      concessionCategory: json['concessioncategory'] ?? '',
      clinicalUnitName: json['clinicalunitname'] ?? '',
      dueDetails: (json['duedetails'] as List<dynamic>?)
              ?.map((e) => DueDetail.fromJson(e))
              .toList() ??
          [],
    );
  }
}

class DueDetail {
  final int code;
  final String? color;
  final int billReferenceNo;
  final String collectionnature;
  final String billType;
  final String billtypename;
  final int billNo;
  final DateTime billDate;
  final int hosuInvestigation;
  final String investigationName;
  final double investigationRate;
  final int noOfInvestigation;
  final double investigationCharge;
  final double receiptAmount;
  final int sort;
  final DateTime entryDate;
  final String entryUserId;
  final String paidStatus;
  final double concessionAmount;
  final double totalAmount;
  final double refundAmount;
  final double dueAmount;
  final double dueAmountCollected;
  final int hocoduedetails;

  DueDetail({
    this.code = 0,
    this.billReferenceNo = 0,
    this.billType = '',
    this.billNo = 0,
    this.collectionnature = '',
    this.billtypename = '',
    DateTime? billDate,
    this.color,
    this.hosuInvestigation = 0,
    this.investigationName = '',
    this.investigationRate = 0.0,
    this.noOfInvestigation = 0,
    this.investigationCharge = 0.0,
    this.receiptAmount = 0.0,
    this.sort = 0,
    DateTime? entryDate,
    this.entryUserId = '',
    this.paidStatus = '',
    this.concessionAmount = 0.0,
    this.totalAmount = 0.0,
    this.refundAmount = 0.0,
    this.dueAmount = 0.0,
    this.dueAmountCollected = 0.0,
    this.hocoduedetails = 0,
  })  : billDate = billDate ?? DateTime.parse(CoreConsts.currentdate),
        entryDate = entryDate ?? DateTime.parse(CoreConsts.currentdate);

  factory DueDetail.fromJson(Map<String, dynamic> json) {
    return DueDetail(
      code: json['code'] ?? 0,
      billReferenceNo: json['billreferenceno'] ?? 0,
      collectionnature: json['collectionnature'] ?? '',
      billType: json['billtype'] ?? '',
      color: json['color'],
      billtypename: json['billtypename'] ?? '',
      billNo: json['billno'] ?? 0,
      billDate: json['billdate'] != null
          ? DateTime.tryParse(json['billdate']) ?? DateTime.parse(CoreConsts.currentdate)
          : DateTime.parse(CoreConsts.currentdate),
      hosuInvestigation: json['hosuinvestigation'] ?? 0,
      investigationName: json['investigationname'] ?? '',
      investigationRate: (json['investigationrate'] as num?)?.toDouble() ?? 0.0,
      noOfInvestigation: json['noofinvestigation'] ?? 0,
      investigationCharge:
          (json['investigationcharge'] as num?)?.toDouble() ?? 0.0,
      receiptAmount: (json['receiptamount'] as num?)?.toDouble() ?? 0.0,
      sort: json['sort'] ?? 0,
      entryDate: json['entrydate'] != null
          ? DateTime.tryParse(json['entrydate']) ?? DateTime.parse(CoreConsts.currentdate)
          : DateTime.parse(CoreConsts.currentdate),
      entryUserId: json['entryuserid'] ?? '',
      paidStatus: json['paidstatus'] ?? '',
      concessionAmount: (json['concessionamount'] as num?)?.toDouble() ?? 0.0,
      totalAmount: (json['totalamount'] as num?)?.toDouble() ?? 0.0,
      refundAmount: (json['refundamount'] as num?)?.toDouble() ?? 0.0,
      dueAmount: (json['dueamount'] as num?)?.toDouble() ?? 0.0,
      dueAmountCollected:
          (json['dueamountcollected'] as num?)?.toDouble() ?? 0.0,
      hocoduedetails: json['hocoduedetails'] ?? 0,
    );
  }
}
