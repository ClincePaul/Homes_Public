
class BedData {
  bool? success;
  int? httpStatus;
  String? message;
  BedDataDetails? data;

  BedData({this.success, this.httpStatus, this.message, this.data});

  factory BedData.fromJson(Map<String, dynamic> json) {
    return BedData(
      success: json['success'],
      httpStatus: json['httpstatus'],
      message: json['message'],
      data: json['data'] != null ? BedDataDetails.fromJson(json['data']) : null,
    );
  }
}

class BedDataDetails {
  List<Bed>? data;

  BedDataDetails({this.data});

  factory BedDataDetails.fromJson(Map<String, dynamic> json) {
    var list = json['data'] as List<dynamic>;
    List<Bed> dataList = list.map((i) => Bed.fromJson(i)).toList();
    return BedDataDetails(data: dataList);
  }
}

class Bed {
  String? treelevel1;
  String? treelevel2;
  String? treelevel3;
  int? hosubed;
  String? bedno;
  String? bedstatus;
  String? bedcategoryname;
  String? patientname;
  int? patientno;
  int? ageyear;
  int? agemonth;
  int? ageday;
  String? sex;
  String? wardname;
  String? admitteddate;
  String? street;
  String? postoffice;
  String? housename;
  String? landphoneno;
  String? mobilephoneno;
  String? doctorname;
  int? hopapatient;
  int? hosuward;
  int? hosubedcategory;
  String? temporarybed;
  int? hosusection;
  String? sectionname;
  int? hosublock;
  String? blockname;
  int? dueceiling;
  int? dueexeedinglimit;
  int? billingbedcategory;
  String? billingbedcategoryname;
  String? clinicalunit;
  String? age;
  String? lastvisitdate;
  String? photourl;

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
  final String? bednumber;
  final String? wardnumber;
  final int? hopapatientBlocking;
  final String? fatherorhusband;
  final String? admitteddays;

  Bed({
    this.treelevel1,
    this.treelevel2,
    this.treelevel3,
    this.hosubed,
    this.bedno,
    this.clinicalunit,
    this.bedstatus,
    this.bedcategoryname,
    this.patientname,
    this.patientno,
    this.ageyear,
    this.agemonth,
    this.ageday,
    this.sex,
    this.wardname,
    this.admitteddate,
    this.street,
    this.postoffice,
    this.housename,
    this.landphoneno,
    this.mobilephoneno,
    this.doctorname,
    this.hopapatient,
    this.hosuward,
    this.hosubedcategory,
    this.temporarybed,
    this.hosusection,
    this.sectionname,
    this.hosublock,
    this.blockname,
    this.dueceiling,
    this.dueexeedinglimit,
    this.billingbedcategory,
    this.billingbedcategoryname,
    this.age,
    this.lastvisitdate,
    this.photourl,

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

    this.bednumber,
    this.wardnumber,
   this.hopapatientBlocking,
   this.admitteddays,
   this.fatherorhusband,
  });

  factory Bed.fromJson(Map<String, dynamic> json) {
    return Bed(
      treelevel1: json['treelevel1'],
      treelevel2: json['treelevel2'],
      treelevel3: json['treelevel3'],
      hosubed: json['hosubed'],
      clinicalunit: json['clinicalunit'],
      bedno: json['bedno'],
      bedstatus: json['bedstatus'],
      age: json['age'],
      photourl: json['photourl'],
      lastvisitdate: json['lastvisiteddate'],
      bedcategoryname: json['bedcategoryname'],
      patientname: json['patientname'],
      patientno: json['patientno'],
      ageyear: json['ageyear'],
      agemonth: json['agemonth'],
      ageday: json['ageday'],
      sex: json['sex'],
      wardname: json['wardname'],
      admitteddate: json['admitteddate'],
      street: json['street'],
      postoffice: json['postoffice'],
      housename: json['housename'],
      landphoneno: json['landphoneno'],
      mobilephoneno: json['mobilephoneno'],
      doctorname: json['doctorname'],
      hopapatient: json['hopapatient'],
      hosuward: json['hosuward'],
      hosubedcategory: json['hosubedcategory'],
      temporarybed: json['temporarybed'],
      hosusection: json['hosusection'],
      sectionname: json['sectionname'],
      hosublock: json['hosublock'],
      blockname: json['blockname'],
      dueceiling: json['dueceiling'],
      dueexeedinglimit: json['dueexeedinglimit'],
      billingbedcategory: json['billingbedcategory'],
      billingbedcategoryname: json['billingbedcategoryname'],


      lastvisistconsultantname:json['lastvisistconsultantname'] ?? '',
      concession: json['concession'] ?? '',
      credit:json['credit'] ?? '',
      creditcolor:json['creditcolor'] ?? '',
      concessioncolor:json['concessioncolor'] ?? '',
      admittedstatus: json['admittedstatus'] ?? 0,
      admittedstatuscolor:json['admittedstatuscolor'] ?? '',
      inpatientno:json['inpatientno'] ?? '',
      mlcstatus:json['mlcstatus'] ?? 0,
      mlcstatuscolor:json['mlcstatuscolor'] ?? '',
      bednumber: json['bednumber'] ?? '',
      wardnumber: json['wardnumber'] ??'',
     hopapatientBlocking: json['hopapatientblocking'] ?? '',
     admitteddays: json['admissiondays'] ?? '',
     fatherorhusband: json['fatherhusband'] ?? '',
    );
  }
}