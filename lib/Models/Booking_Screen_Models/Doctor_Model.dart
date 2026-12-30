class Doctor {
  final String username;
  final String gender;
  final int age;
  final String? idCardNo;
  final String? qualification;
  final String? imageUrl; // Nullable imageUrl  
  final String clinicalUnit;
  final String? userDescription; // Nullable userDescription
  final String? commonData1; // Nullable commonData1
  final int? hosuconsultant;
  final int reviewStar;
  final String? about;
  final String? experience;
  final int? currenttoken;
  final int totalPatients;
  final String iconName;
  final bool disabled;
  final int tokenNo;
  final bool consultation;
  final bool admission;
  final String displayenglish;
  final String? displaymalayalam;
  final String consultationremarks;
  final String? leavemessage;
  final bool? leavestatus;
  final int? recentlyvisited;
  final List<String> opDays;
  final List<String> consultationdays;
  final String? gendergroupname; 
  final String? agecategory;
  final String? currentTokenColor;
  final String? currentTokenStatus;

  Doctor({
    required this.username,
    required this.gender,
    required this.age,
    this.idCardNo,
    this.imageUrl,
    required this.consultationdays,
    required this.clinicalUnit,
    this.userDescription,
    this.commonData1,
     this.hosuconsultant,
    required this.reviewStar,
    this.about,
    this.experience,
    required this.totalPatients,
    required this.iconName,
    required this.disabled,
    required this.tokenNo,
    required this.consultation,
    required this.admission,
    required this.opDays,
    this.qualification,
    this.currenttoken,
    required this.displayenglish,
   this.displaymalayalam,
    required this.consultationremarks,
    this.leavemessage,
     this.leavestatus,
     this.recentlyvisited,
     this.gendergroupname,
     this.agecategory,
     this.currentTokenColor,
     this.currentTokenStatus,
  });

  factory Doctor.fromJson(Map<String, dynamic> json) {
    // List<String> opDays = [];
    // if (json['opdays'] != null) {
    //   opDays = List<String>.from(json['opdays'].map((day) => day['day']));
    // }
    //  List<String> consultationdays = [];
    // if (json['consultationdays'] != null) {
    //   consultationdays = List<String>.from(json['consultationdays'].map((day) => day['day']));
    // }
    List<String> opDays = [];
final opDaysRaw = json['opdays'];
if (opDaysRaw is List) {
  opDays = opDaysRaw
      .map((e) => e is Map ? e['day']?.toString() ?? '' : e.toString())
      .where((e) => e.isNotEmpty)
      .toList();
}

List<String> consultationdays = [];
final consultationDaysRaw = json['consultationdays'];
if (consultationDaysRaw is List) {
  consultationdays = consultationDaysRaw
      .map((e) => e is Map ? e['day']?.toString() ?? '' : e.toString())
      .where((e) => e.isNotEmpty)
      .toList();
}

    return Doctor(
      username: json['username'] ?? '',
      gender: json['gender'] ?? '',
      age: json['age'] ?? 0,
      idCardNo: json['idcardno'] ?? '',
      imageUrl: json['imageurl'],
      displaymalayalam:json['displaymalayalam'],
      // Nullable field, can be null
      clinicalUnit: json['clinicalunit'] ?? '',
      userDescription: json['userdescription'],
      // Nullable field, can be null
      commonData1: json['commondata1'],
      // Nullable field, can be null
      hosuconsultant: json['hosuconsultant'] ?? 0,
      reviewStar: json['reviewstar'] ?? 0,
      about: json['about'] ?? '',
      experience:json['experience'] ??'',
      totalPatients: json['totalpatients'] ?? 0,
      iconName: json['iconname'] ?? '',
      disabled: json['disabled'] ?? false,
      tokenNo: json['tokenno'] ?? 0,
      consultation: json['consultation'] ?? false,
      admission: json['admission'] ?? false,
     // qualification: json['qualification'] ?? false,
      opDays: opDays,
      consultationdays: consultationdays,
      currenttoken: json['currenttoken'],
      displayenglish: json['displayenglish'],
      consultationremarks:json['consultationremarks'],
      qualification: json['qualification'],
      leavemessage: json['leavemessage'],
      leavestatus: json['leavestatus'],
      recentlyvisited: json['recentlyvisited'],
      gendergroupname: json['gendergroupname'],
   agecategory: json['agecategory'],
   currentTokenColor: json['currenttokencolor'],
   currentTokenStatus: json['currenttokenstatus']
    );
  }
}
