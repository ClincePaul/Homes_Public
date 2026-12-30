class Patient {
  final String firstname;
  final String lastname;
  final int? hopapatient;
  final int? hoparegistrationform;
  final String dateofbirth;
  final String mobilenumber;
  final String? landphone;
  final String housename;
  final String countryname;
  final String street;
  final String postoffice;
  final String districtname;
  final String statename;
  final String aadharno;
  final String bloodgroup;
  final String displayValue;
  final String? imageurl;
  final String? email;
  final String passportno;
  final String abhaid;
  final String whatsappno;
  final String gender;
  final int? editflag;
  final String? pin;
  final String? remarks;
  final String? allergies;
  final String? mcrregistrationno;
  final int? age;
  final int? district;
  final int? state;
  final int? country;
  final String? houseno;
  
  final String? rationcard;
  final String? panCardno;
  final int? foreginpatient;
  final int? patientid;

  final int? insurance;
  final int? religion;
  final int? individualstatus;

  final int? occupation;
  final int? panchayat;
  final int? ward;

  final String? fatherOrHusbandcontroller;
  final String? fathOrHusNamecontroller;
  final String? religioncontroller;
  final String? parishController;
  final String? occupationController;
  final String? martialStatusController;
  final String? insuranceController;
  final String? panchayatController;
  final String? wardController;
  final String? cardtypecontroller;
  final String? cardTypeDataValue;
  final String? membernameController;

  final String? availability;
  final int? anualincome;
  final String? headoffamily;

  Patient({
    required this.firstname,
    required this.lastname,
    this.hopapatient,
    this.hoparegistrationform,
    required this.dateofbirth,
    required this.mobilenumber,
    this.landphone,
    required this.housename,
    required this.countryname,
    required this.street,
    required this.postoffice,
    required this.districtname,
    required this.statename,
    required this.aadharno,
    required this.bloodgroup,
    this.imageurl,
    this.email,
    required this.passportno,
    required this.abhaid,
    required this.whatsappno,
    required this.gender,
    this.editflag,
    this.pin,
    this.remarks,
    this.allergies,
    this.mcrregistrationno,
    required this.displayValue,
    this.age,
    this.district,
    this.state,
    this.country,
    this.houseno,
    
    this.foreginpatient,
    this.patientid,
    this.religion,
    this.individualstatus,
    this.insurance,
    this.occupation,
    this.panchayat,
    this.ward,
    this.fatherOrHusbandcontroller,
    this.fathOrHusNamecontroller,
    this.religioncontroller,
    this.parishController,
    this.occupationController,
    this.wardController,
    this.panchayatController,
    this.martialStatusController,
    this.insuranceController,
    this.rationcard,
    this.cardtypecontroller,
    this.cardTypeDataValue,
    this.membernameController,

    this.availability,
    this.anualincome,
    this.headoffamily,
    this.panCardno,
  });

  factory Patient.fromJson(Map<String, dynamic> json) {
    return Patient(
        firstname: json['firstname'] ?? '',
        lastname: json['lastname'] ?? '',
        hopapatient: json['hopapatient'],
        hoparegistrationform: json['hoparegistrationform'],
        dateofbirth: json['dateofbirth'] ?? '',
        mobilenumber: json['mobilenumber'] ?? '',
        landphone: json['landphone'] ?? '',
        housename: json['housename'] ?? '',
        countryname: json['countryname'] ?? '',
        street: json['street'] ?? '',
        postoffice: json['postoffice'] ?? '',
        districtname: json['districtname'] ?? '',
        statename: json['statename'] ?? '',
        aadharno: json['aadharno'] ?? '',
        bloodgroup: json['bloodgroup'] ?? "",
        imageurl: json['imageurl'] ?? '',
        email: json['email'] ?? '',
        passportno: json['passportno'] ?? '',
        abhaid: json['abhaid'] ?? '',
        whatsappno: json['whatsappno'] ?? '',
        gender: json['gender'] ?? '',
        editflag: json['editflag'] ?? 2,
        pin: json['pin'] ?? '',
        houseno: json['houseno'] ?? '',
        
        mcrregistrationno: json['mcrregistrationno'] ?? '',
        remarks: json['remarks'] ?? '',
        allergies: json['allergies'] ?? '',
        displayValue: json['displayvalue'] ?? '',
        age: json['age'] ?? 0,
        patientid: json['patientid'] ?? 0,
        state: json['state'],
        district: json['district'],
        foreginpatient: json['foreginpatient'] ?? 0,
        religion: json['religion'] ?? 0,
        individualstatus: json['individualstatus'] ?? 0,
        insurance: json['hosucreditgeneral'] ?? 0,
        occupation: json['occupation'] ?? 0,
        panchayat: json['panchayat'] ?? 0,
        ward: json['ward'] ?? 0,
        fatherOrHusbandcontroller: json['fatherhusband'] ?? '',
        fathOrHusNamecontroller: json['fatherhusbandname'] ?? '',
        religioncontroller: json['religionname'] ?? '',
        parishController: json['parishname'] ?? '',
        wardController: json['wardname'] ?? '',
        panchayatController: json['panchayathname'] ?? '',
        martialStatusController: json['individualstatusname'] ?? '',
        insuranceController: json['insurancename'] ?? '',
        occupationController: json['occupationname'] ?? '',
        rationcard: json['rationcard'] ?? '',
        panCardno: json['pancardno'] ?? '',
        cardtypecontroller: json['cardtypename'] ?? '',
        cardTypeDataValue: json['cardtype'] ?? '',
        membernameController: json['membername'] ?? '',
        
        anualincome: json['anualincome'] ?? '',
        availability: json['availability'] ?? '',
        headoffamily: json['headoffamily'] ??'',
        );
  }
}
