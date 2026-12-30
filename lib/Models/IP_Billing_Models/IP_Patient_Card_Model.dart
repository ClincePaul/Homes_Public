// Define the Credit model 
class Credit {
  final int hopapatient;
  final int hopacredit;
  final String creditid;
  final String credittype;
  final String creditpackagedivision;
  final String permanentcredit;
  final int? hosudepartment;
  final String? departmentwise;
  final DateTime fromdate;
  final DateTime todate;
  final double balancecreditamount;
  final double creditutilised;
  final String creditexceedingstatus;
  final double balanceadditionalcreditceiling;
  final double additionalcreditutilised;
 final String departmentpackagedivision;
 final String? color;
  final List<int> investigationlist; // Changed to List<int>
 final String? restrictiononumber;
 final int? balancenumber;
 
 
  Credit({
    required this.hopapatient,
    required this.hopacredit,
    required this.creditid,
    required this.credittype,
    required this.creditpackagedivision,
    required this.permanentcredit,
    this.color,
    this.departmentwise,
    this.hosudepartment,
    required this.fromdate,
    required this.todate,
    required this.departmentpackagedivision,
    required this.balancecreditamount,
    required this.creditutilised,
    required this.creditexceedingstatus,
    required this.balanceadditionalcreditceiling,
    required this.additionalcreditutilised,
    required this.investigationlist,
    this.balancenumber,
    this.restrictiononumber,
  });
 
  factory Credit.fromJson(Map<String, dynamic> json) {
    return Credit(
      hopapatient: json['hopapatient'],
      hopacredit: json['hopacredit'],
      creditid: json['creditid'],
      color: json['color'],
      credittype: json['credittype'],
      departmentpackagedivision: json['departmentpackagedivision'],
      departmentwise: json['departmentwise'],
      creditpackagedivision: json['creditpackagedivision'],
      hosudepartment: json['hosudepartment'],
      permanentcredit: json['permanentcredit'],
      fromdate: DateTime.parse(json['fromdate']),
      todate: DateTime.parse(json['todate']),
      balancecreditamount: (json['balancecreditamount'] as num).toDouble(),
      creditutilised: (json['creditutilised'] as num).toDouble(),
      creditexceedingstatus: json['creditexceedingstatus'],
      restrictiononumber: json['restrictiononumber'] ?? "N",
      balancenumber: json['balancenumber'],
      balanceadditionalcreditceiling:
          (json['balanceadditionalcreditceiling'] as num).toDouble(),
      additionalcreditutilised:
          (json['additionalcreditutilised'] as num).toDouble(),
      investigationlist: json['investigationlist'] != null &&
              json['investigationlist'].isNotEmpty
          ? (json['investigationlist'] as String)
              .split(', ')
              .map((id) => int.parse(id))
              .toList()
          : [], // Empty list if null or empty string
    );
  }
 
  Map<String, dynamic> toJson() {
    return {
      'hopapatient': hopapatient,
      'hopacredit': hopacredit,
      'departmentwise': departmentwise,
      'color' : color,
      'hosudepartment': hosudepartment,
      'departmentpackagedivision' : departmentpackagedivision,
      'creditid': creditid,
      'credittype': credittype,
      'creditpackagedivision': creditpackagedivision,
      'permanentcredit': permanentcredit,
      'fromdate': fromdate.toIso8601String(),
      'todate': todate.toIso8601String(),
      'balancecreditamount': balancecreditamount,
      'creditutilised': creditutilised,
      'creditexceedingstatus': creditexceedingstatus,
      'balanceadditionalcreditceiling': balanceadditionalcreditceiling,
      'additionalcreditutilised': additionalcreditutilised,
      'investigationlist': investigationlist.isNotEmpty
          ? investigationlist.join(', ')
          : '', // Empty string if list is empty
    };
  }
}
 
// Define the Concession model 
class Concession {
  final int hopapatient;
  final int hopaconcession;
  final String permanentconcession;
  final int hosudepartmentcategory;
  final DateTime fromdate;
  final DateTime todate;
  final String departmentwise;
  final double balanceconcessionamount;
  final double concessionamountprovided;
  final String? color;
  final String concessionprovidednature;
  final double balanceinpatientconcessionamount;
  final double balanceoutpatientconcessionamount;
  final double? balancepharmacyconcessionamount;
  final String admittedstatus;
  final String? concessionname;
  final String amountorpercentage;
 
  final List<int> investigationlist; // Changed to List<int>
 
  Concession({
    required this.hopapatient,
    required this.hopaconcession,
    required this.permanentconcession,
    required this.hosudepartmentcategory,
    required this.fromdate,
    required this.todate,
    required this.departmentwise,
    required this.balanceconcessionamount,
    required this.concessionamountprovided,
    required this.concessionprovidednature,
    required this.balanceinpatientconcessionamount,
    required this.balanceoutpatientconcessionamount,
    this.balancepharmacyconcessionamount,
    required this.admittedstatus,
    this.concessionname,
    this.color,
    required this.investigationlist, // Changed to List<int>
    required this.amountorpercentage,
  });
 
  factory Concession.fromJson(Map<String, dynamic> json) {
    return Concession(
      hopapatient: json['hopapatient'],
      hopaconcession: json['hopaconcession'],
      permanentconcession: json['permanentconcession'],
      fromdate: DateTime.parse(json['fromdate']),
      hosudepartmentcategory: json['hosudepartmentcategory'],
      todate: DateTime.parse(json['todate']),
      color: json['color'],
      departmentwise: json['departmentwise'],
      balanceconcessionamount:
          (json['balanceconcessionamount'] as num).toDouble(),
      concessionamountprovided:
          (json['concessionamountprovided'] as num).toDouble(),
      concessionprovidednature: json['concessionprovidednature'],
      balanceinpatientconcessionamount:
          (json['balanceinpatientconcessionamount'] as num).toDouble(),
      balanceoutpatientconcessionamount:
          (json['balanceoutpatientconcessionamount'] as num).toDouble(),
      balancepharmacyconcessionamount:
          (json['balancepharmacyconcessionamount'] as num?)?.toDouble() ?? 0,
      amountorpercentage: json['amountorpercentage'],
      admittedstatus: json['admittedstatus'],
      concessionname: json['concessionname'],
      investigationlist: json['investigationlist'] != null &&
              json['investigationlist'].isNotEmpty
          ? (json['investigationlist'] as String)
              .split(', ')
              .map((id) => int.parse(id))
              .toList()
          : [], // Empty list if null or empty string
    );
  }
 
  Map<String, dynamic> toJson() {
    return {
      'hopapatient': hopapatient,
      'hopaconcession': hopaconcession,
      'permanentconcession': permanentconcession,
      'hosudepartmentcategory': hosudepartmentcategory,
      'fromdate': fromdate.toIso8601String(),
      'color' : color,
      'todate': todate.toIso8601String(),
      'departmentwise': departmentwise,
      'balanceconcessionamount': balanceconcessionamount,
      'concessionamountprovided': concessionamountprovided,
      'concessionprovidednature': concessionprovidednature,
      'balanceinpatientconcessionamount': balanceinpatientconcessionamount,
      'balanceoutpatientconcessionamount': balanceoutpatientconcessionamount,
      'balancepharmacyconcessionamount': balancepharmacyconcessionamount,
      'admittedstatus': admittedstatus,
      'concessionname': concessionname,
      'investigationlist': investigationlist.isNotEmpty
          ? investigationlist.join(', ')
          : '', // Empty string if list is empty
    };
  }
}

class InpatientCardModel {
  final int? code;
  final String? receiptdate;
  final int? receiptno;
  final int? hosuconcession;
  final int? hosuauthorisor;
  final int? hopaprovisional;
  final int? hosudoctor;
  final int? patientno;
  final int? inpatientno;
  final String? requisitionstatus;
  final DateTime? accountdate;
  final DateTime? requisitiondate;
  final String? creditduecash;
  final int? hosucredit;
  final double? totalamount;
  final double? concessionamount;
  final double? requisitionamount;
  final int? entryuserid;
  final String? remarks;
  final int? hosuward;
  final int? hosubedcategory;
  final int? hosubed;
  final String? admitteddate;
  final String? patientname;
  final int? ageyear;
  final String? sex;
  final String? street;
  final int? billingbedcategory;
  final String? investigationprocedure;
  final int? hosuhospital;
  final int? hosufinancialyear;
  final int? agemonth;
  final int? ageday;
  final int? hoenrequisition;
  final String? cancelstatus;
  final int? canceluserid;
  final DateTime? canceldate;
  final String? cancelreason;
  final String? concessionnature;
  final int? hopaconcession;
  final int? hopacredit;
  final String? departmentwiseconcession;
  final String? permanentcredit;
  final DateTime? creditfromdate;
  final DateTime? credittodate;
  final String? permanentconcession;
  final DateTime? concessionfromdate;
  final DateTime? concessiontodate;
  final int? hopacorequisition;
  final String? creditclaimstatus;
  final int? patientcode;
  final String? credittype;
  final String? mobileno;
  final String? housename;
  final List<Credit>? credit; // Nullable List
  final List<Concession>? concession; // Nullable List
  final int? hopapatient;
  final String? image;
  final String? displayage;
  final String? postoffice;
  final String? lastvisitdate;
  final String? age;
  final String? discardmessage;
  final String? lastvisistconsultantname;
  final String? concessioncompany;
  final String? creditcompany;
  final String? creditcolor;
  final String? concessioncolor;
  final int? admittedstatus;
  final String? admittedstatuscolor;
  final int? mlcstatus;
  final String? mlcstatuscolor;
  final String? wardnumber;
  final String? bednumber;
  final int? hopapatientblocking;
  final int? pasustaff;

  final String? admittedconsultant;
  final int? admittedconsultantcode;
  final String? billCategory;
  final String? bedCategory;

    final List<Map<String, dynamic>>? consultationdetails;
  final List<Map<String, dynamic>>? admissiondetails;
  final List<Map<String, dynamic>>? bookingdetails;
  final List<Map<String, dynamic>>? patientBlockingDetails;

  InpatientCardModel({
    this.code,
    this.receiptno,
    this.receiptdate,
    this.hosuconcession,
    this.hosuauthorisor,
    this.hopaprovisional,
    this.hosudoctor,
    this.patientno,
    this.inpatientno,
    this.requisitionstatus,
    this.accountdate,
    this.requisitiondate,
    this.creditduecash,
    this.hosucredit,
    this.totalamount,
    this.concessionamount,
    this.requisitionamount,
    this.entryuserid,
    this.remarks,
    this.street,
    this.hosuward,
    this.hosubedcategory,
    this.hosubed,
    this.admitteddate,
    this.patientname,
    this.ageyear,
    this.sex,
    this.billingbedcategory,
    this.investigationprocedure,
    this.hosuhospital,
    this.hosufinancialyear,
    this.agemonth,
    this.ageday,
    this.hoenrequisition,
    this.cancelstatus,
    this.canceluserid,
    this.canceldate,
    this.cancelreason,
    this.concessionnature,
    this.hopaconcession,
    this.hopacredit,
    this.departmentwiseconcession,
    this.permanentcredit,
    this.creditfromdate,
    this.credittodate,
    this.permanentconcession,
    this.concessionfromdate,
    this.concessiontodate,
    this.hopacorequisition,
    this.creditclaimstatus,
    this.patientcode,
    this.credittype,
    this.credit,
    this.concession,
    this.housename,
    this.mobileno,
    this.hopapatient,
    this.image,
    this.displayage,
    this.postoffice,
    this.lastvisitdate,
    this.age,
    this.discardmessage,
    this.lastvisistconsultantname,
    this.concessioncompany,
    this.creditcompany,
    this.creditcolor,
    this.concessioncolor,
    this.admittedstatus,
    this.admittedstatuscolor,
   this.mlcstatus,
    this.mlcstatuscolor,
      this.wardnumber,
     this.bednumber,
     this.pasustaff,
     
     this.admittedconsultant,
    this.consultationdetails,
    this.admissiondetails,
    this.bookingdetails,
    this.hopapatientblocking,
    this.patientBlockingDetails,
    this.admittedconsultantcode,
    this.billCategory,
    this.bedCategory,
  });

  factory InpatientCardModel.fromJson(Map<String, dynamic> json) {
    var creditList = (json['credit'] as List?)
        ?.map((i) => Credit.fromJson(i as Map<String, dynamic>))
        .toList();
    var concessionList = (json['concession'] as List?)
        ?.map((i) => Concession.fromJson(i as Map<String, dynamic>))
        .toList();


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



    return InpatientCardModel(
      code: json['code'],
      receiptno: json['receiptno'],
      receiptdate: json['receiptdate'],
      hosuconcession: json['hosuconcession'],
      hosuauthorisor: json['hosuauthorisor'],
      hopaprovisional: json['hopaprovisional'],
      hosudoctor: json['hosudoctor'],
      patientno: json['patientno'],
      inpatientno: json['inpatientno'],
      requisitionstatus: json['requisitionstatus'],
      accountdate: json['accountdate'] != null ? DateTime.parse(json['accountdate']) : null,
      requisitiondate: json['requisitiondate'] != null ? DateTime.parse(json['requisitiondate']) : null,
      creditduecash: json['creditduecash'],
      hosucredit: json['hosucredit'],
      totalamount: (json['totalamount'] as num?)?.toDouble(),
      concessionamount: (json['concessionamount'] as num?)?.toDouble(),
      requisitionamount: (json['requisitionamount'] as num?)?.toDouble(),
      entryuserid: json['entryuserid'],
      remarks: json['remarks'],
      hosuward: json['hosuward'],
      hosubedcategory: json['hosubedcategory'],
      hosubed: json['hosubed'],
      pasustaff: json['pasustaff'],
      //admitteddate: json['admitteddate'] != null ? DateTime.parse(json['admitteddate']) : null,
      patientname: json['patientname'],
      ageyear: json['ageyear'],
      sex: json['sex'],
      age: json['age'],
      street: json['street'],
      displayage:json['age'],
      postoffice: json['postoffice'],
      lastvisitdate: json['lastvisiteddate'],
      billingbedcategory: json['billingbedcategory'],
      investigationprocedure: json['investigationprocedure'],
      hosuhospital: json['hosuhospital'],
      hosufinancialyear: json['hosufinancialyear'],
      agemonth: json['agemonth'],
      ageday: json['ageday'],
      hoenrequisition: json['hoenrequisition'],
      cancelstatus: json['cancelstatus'],
      canceluserid: json['canceluserid'],
      discardmessage: json['discardmessage'],
      canceldate: json['canceldate'] != null ? DateTime.parse(json['canceldate']) : null,
      cancelreason: json['cancelreason'],
      concessionnature: json['concessionnature'],
      hopaconcession: json['hopaconcession'],
      hopacredit: json['hopacredit'],
      departmentwiseconcession: json['departmentwiseconcession'],
      permanentcredit: json['permanentcredit'],
      creditfromdate: json['creditfromdate'] != null ? DateTime.parse(json['creditfromdate']) : null,
      credittodate: json['credittodate'] != null ? DateTime.parse(json['credittodate']) : null,
      permanentconcession: json['permanentconcession'],
      concessionfromdate: json['concessionfromdate'] != null ? DateTime.parse(json['concessionfromdate']) : null,
      concessiontodate: json['concessiontodate'] != null ? DateTime.parse(json['concessiontodate']) : null,
      hopacorequisition: json['hopacorequisition'],
      creditclaimstatus: json['creditclaimstatus'],
      patientcode: json['patientcode'],
      credittype: json['credittype'],
      billCategory: json['billcategory'],
      bedCategory: json['bedcategory'],
      credit: creditList,
      concession: concessionList,
      mobileno:json['mobileno'],
      housename:json['housename'],
      hopapatient : json['hopapatient'],
      image: json['photourl'],
         consultationdetails: consultationList,
    admissiondetails: admissionList,
    bookingdetails: bookingList,

      lastvisistconsultantname: json['lastvisistconsultantname'] ?? '',
      concessioncompany: json['concessioncompany'] ?? '',
      creditcompany: json['creditcompany'] ?? '',
      creditcolor: json['creditcolor'] ?? '',
      concessioncolor: json['concessioncolor'] ?? '',
      admittedstatus: json['admittedstatus'] ?? 0,
      admittedstatuscolor: json['admittedstatuscolor'] ?? '',
      
      mlcstatus: json['mlcstatus'] ?? 0,
      mlcstatuscolor: json['mlcstatuscolor'] ?? '',
      wardnumber: json['wardnumber'] ??  '',
      bednumber: json['bednumber'] ?? '',
      admitteddate: json['admittedate'] ??  '',
      admittedconsultant: json['admittedconsultant'] ?? '',
      hopapatientblocking: json['hopapatientblocking'] ?? 0,
      patientBlockingDetails: blockinglist,
      admittedconsultantcode: json['admittedconsultantcode'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'code': code,
      'hosuconcession': hosuconcession,
      'hosuauthorisor': hosuauthorisor,
      'hopaprovisional': hopaprovisional,
      'hosudoctor': hosudoctor,
      'patientno': patientno,
      'inpatientno': inpatientno,
      'requisitionstatus': requisitionstatus,
      'accountdate': accountdate?.toIso8601String(),
      'requisitiondate': requisitiondate?.toIso8601String(),
      'creditduecash': creditduecash,
      'hosucredit': hosucredit,
      'totalamount': totalamount,
      'concessionamount': concessionamount,
      'requisitionamount': requisitionamount,
      'entryuserid': entryuserid,
      'remarks': remarks,
      'hosuward': hosuward,
      'hosubedcategory': hosubedcategory,
      'hosubed': hosubed,
      //'admitteddate': admitteddate?.toIso8601String(),
      'patientname': patientname,
      'ageyear': ageyear,
      'sex': sex,
      'billingbedcategory': billingbedcategory,
      'investigationprocedure': investigationprocedure,
      'hosuhospital': hosuhospital,
      'hosufinancialyear': hosufinancialyear,
      'agemonth': agemonth,
      'ageday': ageday,
      'hoenrequisition': hoenrequisition,
      'cancelstatus': cancelstatus,
      'canceluserid': canceluserid,
      'canceldate': canceldate?.toIso8601String(),
      'cancelreason': cancelreason,
      'concessionnature': concessionnature,
      'hopaconcession': hopaconcession,
      'hopacredit': hopacredit,
      'departmentwiseconcession': departmentwiseconcession,
      'permanentcredit': permanentcredit,
      'creditfromdate': creditfromdate?.toIso8601String(),
      'credittodate': credittodate?.toIso8601String(),
      'permanentconcession': permanentconcession,
      'concessionfromdate': concessionfromdate?.toIso8601String(),
      'concessiontodate': concessiontodate?.toIso8601String(),
      'hopacorequisition': hopacorequisition,
      'creditclaimstatus': creditclaimstatus,
      'patientcode': patientcode,
      'credittype': credittype,
      'credit': credit?.map((c) => c.toJson()).toList(),
      'concession': concession?.map((c) => c.toJson()).toList(),
      'housename':housename,
      'mobileno':mobileno,
      'hopapatient' : hopapatient,
      'image':image,
      'street':street,
      'lastvisiteddate':lastvisitdate,
      'postoffice':postoffice,
      'age':displayage,
       'consultationdetails':consultationdetails,
       'admissiondetails':admissiondetails,
       'bookingdetails':bookingdetails,

      'lastvisistconsultantname' : lastvisistconsultantname,
      'concessioncompany' : concessioncompany,
      'creditcompany' : creditcompany,
      'creditcolor' : creditcolor,
      'concessioncolor' : concessioncolor,
      'admittedstatus' : admittedstatus,
      'admittedstatuscolor' : admittedstatuscolor,
      
      'mlcstatus' : mlcstatus,
      'mlcstatuscolor' : mlcstatuscolor,
      'wardnumber':wardnumber,
      'bednumber':bednumber,
      'admittedate':admitteddate,
      'admittedconsultant':admittedconsultant,
      'discardmessage':discardmessage,
      'patientblockiing' : patientBlockingDetails,
      'hopapatientblocking' : hopapatientblocking,
      'admittedconsultantcode':admittedconsultantcode
    };
  }
}
