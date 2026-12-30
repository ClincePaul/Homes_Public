
class DoctorsList {
  bool success;
  int httpStatus;
  String message;
  DoctorData data;

  DoctorsList({
    required this.success,
    required this.httpStatus,
    required this.message,
    required this.data,
  });

  factory DoctorsList.fromJson(Map<String, dynamic> json) {
    return DoctorsList(
      success: json['success'] ?? false,
      httpStatus: json['httpstatus'] ?? 0,
      message: json['message'] ?? '',
      data: DoctorData.fromJson(json['data']),
    );
  }
}

class DoctorData {
  String title;
  List<Doctor> allDoctorList;

  DoctorData({
    required this.title,
    required this.allDoctorList,
  });

  factory DoctorData.fromJson(Map<String, dynamic> json) {
    var list = json['alldoctorlist'] as List<dynamic>? ?? [];
    List<Doctor> doctors = list.map((e) => Doctor.fromJson(e)).toList();

    return DoctorData(
      title: json['title'] ?? '',
      allDoctorList: doctors,
    );
  }
}

class Doctor { 
  String username;
  String gender;
  int age;
  String mobileno;
  String idcardno;
  String? qualification; // nullable, optional field
  String imageurl;
  String clinicalunit;
  String userdescription;
  String commondata1;
  int hosuconsultant;
  int reviewstar;
  String about;
  String? experience; // optional
  String iconname;
  bool disabled;
  int tokenno;
  String? registrationno; // optional
  bool consultation;
  bool admission;
  int recentlyvisited;
  List<Day> opdays;
  List<Day> consultationdays;
  String display;
  String color;
  String statusicon;
  String consultationremarks;
  int currenttoken;
  String displayenglish;
  String displaymalayalam;
  int hosuclinicalunit;
  final String? leavemessage;
  final bool? leavestatus;
  List<dynamic> symptoms; // Assuming empty list of dynamic as per sample
  final String? agecategory;
  final String? gendergroupname;
  final String? currentTokenColor;
  final String? currentTokenStatus;

  Doctor({
    required this.username,
    required this.gender,
    required this.age,
    required this.mobileno,
    required this.idcardno,
    this.qualification,
    required this.imageurl,
    required this.clinicalunit,
    required this.userdescription,
    required this.commondata1,
    required this.hosuconsultant,
    required this.reviewstar,
    required this.about,
    this.experience,
    required this.iconname,
    required this.disabled,
    required this.tokenno,
    this.registrationno,
    required this.consultation,
    required this.admission,
    required this.recentlyvisited,
    required this.opdays,
    required this.consultationdays,
    required this.display,
    required this.color,
    required this.statusicon,
    required this.consultationremarks,
    required this.currenttoken,
    required this.displayenglish,
    required this.displaymalayalam,
    required this.hosuclinicalunit,
    required this.symptoms,
    this.leavemessage,
    this.leavestatus,
    this.agecategory,
    this.gendergroupname,
    this.currentTokenColor,
    this.currentTokenStatus,
  });

  factory Doctor.fromJson(Map<String, dynamic> json) {
    var opDaysList = (json['opdays'] as List<dynamic>?) ?? [];
    var consultationDaysList = (json['consultationdays'] as List<dynamic>?) ?? [];
    var symptomsList = (json['symptoms'] as List<dynamic>?) ?? [];

    return Doctor(
      username: json['username'] ?? '',
      gender: json['gender'] ?? '',
      age: json['age'] ?? 0,
      mobileno: json['mobileno'] ?? '',
      idcardno: json['idcardno'] ?? '',
      qualification: json['qualification'], // nullable
      imageurl: json['imageurl'] ?? '',
      clinicalunit: json['clinicalunit'] ?? '',
      userdescription: json['userdescription'] ?? '',
      commondata1: json['commondata1'] ?? '',
      hosuconsultant: json['hosuconsultant'] ?? 0,
      reviewstar: json['reviewstar'] ?? 0,
      about: json['about'] ?? '',
      experience: json['experience'], // nullable
      iconname: json['iconname'] ?? '',
      disabled: json['disabled'] ?? false,
      tokenno: json['tokenno'] ?? 0,
      registrationno: json['registrationno'], // nullable
      consultation: json['consultation'] ?? false,
      admission: json['admission'] ?? false,
      recentlyvisited: json['recentlyvisited'] ?? 0,
      opdays: opDaysList.map((e) => Day.fromJson(e)).toList(),
      consultationdays: consultationDaysList.map((e) => Day.fromJson(e)).toList(),
      display: json['display'] ?? '',
      color: json['color'] ?? '',
      statusicon: json['statusicon'] ?? '',
      consultationremarks: json['consultationremarks'] ?? '',
      currenttoken: json['currenttoken'] ?? 0,
      displayenglish: json['displayenglish'] ?? '',
      displaymalayalam: json['displaymalayalam'] ?? '',
      hosuclinicalunit: json['hosuclinicalunit'] ?? 0,
      leavemessage: json['leavemessage'] ?? '',
      leavestatus: json['leavestatus'] ?? false ,
      gendergroupname: json['gendergroupname'] ?? '',
      agecategory: json['agecategory'] ?? '',
      symptoms: symptomsList, // just keep as list of dynamic for now
      currentTokenColor: json['currenttokencolor'] ?? '',
      currentTokenStatus: json['currenttokenstatus'] ?? '',
    );
  }
}

class Day {
  String day;

  Day({required this.day});

  factory Day.fromJson(Map<String, dynamic> json) {
    return Day(day: json['day'] ?? '');
  }
}
