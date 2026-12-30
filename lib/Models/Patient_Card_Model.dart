
class PatientCardModel {
  final int dataListId;
  final String registrationDate;
  final String patientName;
  final String age;
  final String patientType;
  final String gender;
  final String? phoneNumber; // Make phoneNumber nullable
  final String? place; // Make place nullable
  final String pid;
  final String? hoppid; // Make hoppid nullable
  final String? lastVisited; // Make lastVisited nullable
  final String? address;
  final String? imageUrl;
  final String? postoffice;
  final String? lastvisiteddate;
  final String? patienttype;
  final bool? tokenstatus;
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
  final int? registrationstatus;
  final String? bookingtypename;
  final String? bookingremarks;
  final String? bookedby;
  final String? hopapatientforappointmentchartOnly;
  final int? tokenNo;
  final String? consultationTime;
  final String? tokenColor;
  final String? patientAlreadyLinkedMessage;
  final List<Map<String, dynamic>>? consultationdetails;
  final List<Map<String, dynamic>>? admissiondetails;
  final List<Map<String, dynamic>>? bookingdetails;
  final List<Map<String, dynamic>>? patientBlockingDetails;
  final List<Map<String , dynamic>>? tokenarry;

  PatientCardModel({
    this.lastVisited,
    required this.dataListId,
    required this.registrationDate,
    required this.patientName,
    required this.age,
    required this.patientType,
    required this.gender,
    this.phoneNumber,
    this.imageUrl,
    this.place,
    this.patienttype,
    required this.pid,
    this.hoppid,
    this.address,
    this.consultationdetails,
    this.admissiondetails,
    this.bookingdetails,
    this.postoffice,
    this.lastvisiteddate,
    this.tokenstatus,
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
  this.discardmessage,
    this.wardnumber,
     this.bednumber,
     this.registrationstatus,

     this.admittedate,
     this.admittedconsultant,
     this.hopapatientblocking,
     this.patientBlockingDetails,
     this.tokenarry,
     this.bookingtypename,
     this.bookingremarks,
     this.bookedby,
     this.hopapatientforappointmentchartOnly, 
     this.tokenNo,
     this.consultationTime,
     this.tokenColor,
     this.patientAlreadyLinkedMessage,
  });


  factory PatientCardModel.fromJson(Map<String, dynamic> json) {
    var leftContent = json['leftcontent'] as List<dynamic>;
    var registrationDate =
        leftContent.isNotEmpty ? leftContent[0]['value'] ?? '' : '';

    var profileContent = json['profilecontent'] as List<dynamic>;
    var patientInfo = profileContent.isNotEmpty ? profileContent[0] : {};
    var rightContent = json['rightcontent'] as List<dynamic>;
    var centerContent = json['centercontent'] as List<dynamic>;
    

    // Extract consultationdetails safely as a List<Map<String, dynamic>> or null
    var consultationdetails = patientInfo['consultationdetails'];
    List<Map<String, dynamic>>? consultationList;

    if (consultationdetails is List) {
      consultationList = consultationdetails
          .map((item) => Map<String, dynamic>.from(item))
          .toList();
    }



    var admissiondetails = patientInfo['admissiondetails'];
    List<Map<String, dynamic>>? admissionList;

    if (admissiondetails is List) {
      admissionList = admissiondetails
          .map((item) => Map<String, dynamic>.from(item))
          .toList();
    }

     var  bookingdetails= patientInfo['bookingdetails'];
    List<Map<String, dynamic>>? bookingList;

    if (bookingdetails is List) {
      bookingList = bookingdetails
          .map((item) => Map<String, dynamic>.from(item))
          .toList();
    }

    var tokenholdconsultantdetails = patientInfo['tokenarry'];
    List<Map<String, dynamic>>? tokenholdconsultantList;

    if (tokenholdconsultantdetails is List) {
      tokenholdconsultantList = tokenholdconsultantdetails
          .map((item) => Map<String, dynamic>.from(item))
          .toList();
    }


    var patientBlockingDetails = patientInfo['patientblockiing'];
    List<Map<String , dynamic>>? blockinglist;
    if(patientBlockingDetails is List){
      blockinglist = patientBlockingDetails.map((item) => Map<String , dynamic>.from(item)).toList();
    }

    return PatientCardModel(
      consultationdetails: consultationList, // Safe assignment
      bookingdetails:bookingList,
      patientBlockingDetails: blockinglist,
      admissiondetails: admissionList,
      tokenarry: tokenholdconsultantList,
      dataListId: json['datalistid'] ?? 0,
      registrationDate: registrationDate,
      patientName: patientInfo['patientname'] ?? '',
      patienttype:patientInfo['patienttype'] ?? '',
      age: patientInfo['age'] ?? '',
      imageUrl: patientInfo['photourl'] ?? '',
      lastvisiteddate:patientInfo['lastvisiteddate'] ?? '',
      tokenstatus:patientInfo['tokenstatus'] as bool?,
      postoffice :  patientInfo['postoffice'] ?? '',
      patientType: patientInfo['patienttype'] ?? '',
      gender: patientInfo['gender'] ?? '',
      address: patientInfo['housename'] ?? '',
      phoneNumber: patientInfo['mobileno'] ?? '',
      lastVisited: rightContent.isNotEmpty ? rightContent[0]['value'] : null,
      place: centerContent.isNotEmpty ? centerContent[1]['displaytext'] : null,
      pid: patientInfo['patientno'] ?? '',
      discardmessage: patientInfo['discardmessage'] ?? '',
      hopapatientforappointmentchartOnly: patientInfo['hopapatient']?.toString() ??  '',
      hoppid: json['hopapatient']?.toString(),
      lastvisistconsultantname: patientInfo['lastvisistconsultantname'] ?? '',
      concession: patientInfo['concession'] ?? '',
      credit: patientInfo['credit'] ?? '',
      creditcolor: patientInfo['creditcolor'] ?? '',
      concessioncolor: patientInfo['concessioncolor'] ?? '',
      admittedstatus: patientInfo['admittedstatus'] ?? 0,
      admittedstatuscolor: patientInfo['admittedstatuscolor'] ?? '',
      inpatientno: patientInfo['inpatientno'] ?? '',
      mlcstatus: patientInfo['mlcstatus'] ?? 0,
      registrationstatus: patientInfo['registrationstatus'] ?? 0,
      mlcstatuscolor: patientInfo['mlcstatuscolor'] ?? '',
      wardnumber: patientInfo['wardnumber'] ?? '',
      bednumber: patientInfo['bednumber'] ?? '',
      admittedate: patientInfo['admittedate'] ??'',
      admittedconsultant: patientInfo['admittedconsultant'] ?? '',
      hopapatientblocking: patientInfo['hopapatientblocking'] ?? 0,
      bookingtypename: patientInfo['bookingtypename'] ?? '',
      bookingremarks: patientInfo['bookingremarks'] ?? '',
      bookedby: patientInfo['bookedby'] ?? '',
      tokenNo: patientInfo['tokenno'] ?? 0,
      consultationTime: patientInfo['consultationtime'] ?? '',
      patientAlreadyLinkedMessage: patientInfo['displaymessage'] ?? '',
      tokenColor: patientInfo['bookingcolor']
    );
  }
}


