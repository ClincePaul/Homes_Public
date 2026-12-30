// import 'dart:convert';
// import 'package:flutter/material.dart';

// LoginModel loginModelFromJson(String str) =>
//     LoginModel.fromJson(json.decode(str));

// String loginModelToJson(LoginModel data) => json.encode(data.toJson());

// class LoginModel extends ChangeNotifier {
//   bool success;
//   int httpstatus;
//   String message;
//   Data? data;

//   LoginModel({
//     required this.success,
//     required this.httpstatus,
//     required this.message,
//     required this.data,

//   });

//   factory LoginModel.fromJson(Map<String, dynamic> json) => LoginModel(
//         success: json["success"],
//         httpstatus: json["httpstatus"],
//         message: json["message"],
//         data: Data.fromJson(json["data"]),
//       );

//   Map<String, dynamic> toJson() => {
//         "success": success,
//         "httpstatus": httpstatus,
//         "message": message,
//         "data": data?.toJson(),

//       };
// }

// class realavailableoptiondetails{

//    String? availablerights;
//    String? rightstype;
//    bool visible;
//    String? icon;
//    String? color;
//    bool? rights;

//    realavailableoptiondetails({
//      this.availablerights,
//      this.rightstype,
//     required this.visible,
//      this.icon,
//      this.color,
//     this.rights

//   });

//   factory realavailableoptiondetails.fromJson(Map<String, dynamic> json)=> realavailableoptiondetails(
//          availablerights: json["availablerights"],
//          rightstype: json["rightcode"],
//          visible: json["visible"],
//          icon: json['icon'],
//          color: json['color'],
//          rights:json['rights']

//   );

//   Map<String, dynamic> toJson() => {
//         "availablerights": availablerights,
//         "rightcode": rightstype,
//         "visible": visible,
//         "icon": icon,
//         "color":color,
//         "rights":rights
//       };

// //for printing in the screen ---------------------------------------------------
//   //      @override
//   // String toString() {
//   //   return 'Right(availablerights: $availablerights, rightstype: $rightstype, visible: $visible, icon: $icon, color: $color, rights: $rights)';
//   // }

//   }

// // realavailableoption  is for  === advances searches ,
// class realavailableoptions {
//   String name;
//   String? icon;
//   String? type;
//   String? color;
//   List<realavailableoptiondetails>? availableoptiondetails;

//   realavailableoptions({
//     required this.name,
//     this.icon,
//     this.type,
//     this.color,
//     this.availableoptiondetails

//   });

//   factory realavailableoptions.fromJson(Map<String, dynamic> json) =>
//       realavailableoptions(
//         name: json["name"],
//         icon: json["icon"],
//         type: json["optiondetailcode"],
//         color: json["color"],
//         // availableoptiondetails: (json['availableoptiondetail'] as List)
//         //     .map((option) => realavailableoptiondetails.fromJson(option))
//         //     .toList(),
//           availableoptiondetails: (json['availableoptiondetail'] as List?)
//                 ?.map((option) => realavailableoptiondetails.fromJson(option))
//                 .toList() ??
//             [],
//       );

//   Map<String, dynamic> toJson() => {
//         "name": name,
//         "icon": icon,
//         "optiondetailcode": type,
//         "color": color,
//       };
// }

// class optionsavailabless {
//   String name;
//   String? icon;
//   String type;
//   String? color;
//   bool visibility;
//   List<realavailableoptions>? availableoptionss;

//   optionsavailabless({
//     required this.name,
//     this.icon,
//     this.color,
//     required this.type,
//     this.availableoptionss,
//     required this.visibility
//   });

//   factory optionsavailabless.fromJson(Map<String, dynamic> json) => optionsavailabless(
//         name: json["name"],
//         icon: json["icon"],
//         type: json["optioncode"],
//         color: json["color"],
//         visibility: json['visibility'],
//        availableoptionss: (json['availableoptions'] as List?)
//     ?.map((option) => realavailableoptions.fromJson(option))
//     .toList() ?? [],
//       );

//   Map<String, dynamic> toJson() => {
//         "name": name,
//         "icon": icon,
//         "optioncode": type,
//         "color":color,
//         "visibility" :visibility,
//         "availableoptions": availableoptionss
//             ?.map((option) => option.toJson())
//             .toList(),
//       };

//            @override
//   String toString() {
//     return 'Right(availablerights: $name, rightstype: $icon, visible: $visibility, rights: $availableoptionss)';
//   }
// }

// class Data {
//   String title;
//   Userdata userdata;
//   List<optionsavailabless>? optionsavailables;
//   List<Section>? sections;
//   List<Financialyear>? Financialyears;

//   Data({
//     required this.title,
//     required this.userdata,
//     required this.optionsavailables,
//     this.sections,
//     this.Financialyears,
//   });

//   factory Data.fromJson(Map<String, dynamic> json) => Data(
//         title: json["title"],
//         userdata: Userdata.fromJson(json["userdata"]),

//          optionsavailables: (json['optionsavailable'] as List?)
//     ?.map((e) => optionsavailabless.fromJson(e))
//     .toList() ?? [],

//             sections: (json['sections'] as List ?)?.map((sectionelements) =>Section.fromJson(sectionelements) ).toList() ?? [],

//             Financialyears: (json['financialyear'] as List?)?.map((Financialyearelements) => Financialyear.fromJson(Financialyearelements) ).toList() ?? []
//       );

//   Map<String, dynamic> toJson() => {
//         "title": title,
//         "userdata": userdata.toJson(),
//          "optionsavailable": optionsavailables?.map((option) => option.toJson()).toList(),
//          "sections":sections?.map((sectionelements)=>sectionelements.toJson()).toList(),
//          "financialyear":Financialyears?.map((Financialyearelements)=>Financialyearelements.toJson()).toList(),
//       };
// }

// class Userdata {
//   bool loginstatus;
//   int? suuser;
//   String username;
//   String? designation;
//   String? department;
//   String? userstatus;
//   String? aliasname;
//   int? sufinancialyear;
//   int? acsusection;
//   int? acsusectiondetail;
//   int? hrenemp;
//   int hosuconsultant;
//   String? photo;
//   String? deviceid;
//   String? locationname;
//   String? dbdetailapi;
//   String? qualification;
//   String? experience;
//   String? achievement;
//   String? mobileno;
//   String? registrationno;
//   String? printername;
//   int? hosuclinicalunit;
//   int? userid;
//   int? stewardshipcategory;
//   List<printers>? printerarray;

//   Userdata({
//     required this.loginstatus,
//     this.suuser,
//     required this.username,
//     this.designation,
//     this.department,
//     this.userstatus,
//     this.sufinancialyear,
//     this.acsusection,
//     this.acsusectiondetail,
//     this.hrenemp,
//     this.userid,
//     required this.hosuconsultant,
//     this.photo,
//     this.deviceid,
//     this.locationname,
//     this.dbdetailapi,
//     this.qualification,
//     this.experience,
//     this.achievement,
//     this.mobileno,
//     this.registrationno,
//     this.printername,
//     this.hosuclinicalunit,
//     this.stewardshipcategory,
//     this.printerarray,
//   });

//   factory Userdata.fromJson(Map<String, dynamic> json) => Userdata(
//         loginstatus: json["loginstatus"] ?? false,
//         suuser: json["suuser"] ?? 0,
//         username: json["username"] ?? '',
//         designation: json["designation"] ?? '',
//         department: json["department"] ?? '',
//         sufinancialyear: json["sufinancialyear"] ?? 0,
//         acsusection: json["acsusection"] ?? 0,
//         acsusectiondetail: json["acsusectiondetail"] ?? 0,
//         hrenemp: json["hrenemp"] ?? 0,
//         hosuconsultant: json["hosuconsultant"] ?? 0,
//         photo: json["photo"] ?? '',
//         deviceid: json["deviceid"] ?? '',
//         locationname: json["locationname"] ?? '',
//         userid: json['userid'] ?? 0,
//         dbdetailapi: json["dbdetailapi"] ?? '',
//         qualification: json["qualification"] ?? '',
//         experience: json["experience"] ?? '',
//         achievement: json["achievement"] ?? '',
//         mobileno: json["mobileno"] ?? '',
//         registrationno: json["registrationno"] ?? '',
//         printername: json["printername"] ?? '',
//         hosuclinicalunit: json["hosuclinicalunit"] ?? 0,
//         stewardshipcategory: json["stewardshipcategory"] ?? 0,
//         printerarray: json['printerarray'] != null
//     ? (json['printerarray'] as List)
//         .map((e) => printers.fromJson(e))
//         .toList()
//     : [],

//       );

//   Map<String, dynamic> toJson() => {
//         "loginstatus": loginstatus,
//         "suuser": suuser,
//         "username": username,
//         "designation": designation,
//         "department": department,
//         "sufinancialyear": sufinancialyear,
//         "acsusection": acsusection,
//         "acsusectiondetail": acsusectiondetail,
//         "hrenemp": hrenemp,
//         "hosuconsultant": hosuconsultant,
//         "userid" : userid,
//         "photo": photo,
//         "deviceid": deviceid,
//         "locationname": locationname,
//         "dbdetailapi": dbdetailapi,
//         "qualification": qualification,
//         "experience": experience,
//         "achievement": achievement,
//         "mobileno": mobileno,
//         "registrationno": registrationno,
//         "printername": printername,
//         "hosuclinicalunit": hosuclinicalunit,
//         "stewardshipcategory": stewardshipcategory,
//         "printerarray":printerarray

//       };
// }

// //----------------------------------------------------------------------------------------------------------------
// class printers {
//   int lisuprinterno;
//   String PrinterName;
//   String displayvalue;

//    printers({
//     required this.lisuprinterno,
//     required this.PrinterName,
//     required this.displayvalue,
//   });

//   factory printers.fromJson(Map<String, dynamic> json) => printers(
//         lisuprinterno: json["lisuprinter"],
//         PrinterName: json["printername"],
//         displayvalue: json["displayvalue"],
//       );

//   Map<String, dynamic> toJson() => {
//         "lisuprinter": lisuprinterno,
//         "printername": PrinterName,
//         "displayvalue": displayvalue,
//       };
// }

// //-----------------------------------------------------------------------------------------------------------------

// class Section {
//   int sucompany;
//   String sectionname;
//   bool selected;

//   Section({
//     required this.sucompany,
//     required this.sectionname,
//     required this.selected,
//   });

//   factory Section.fromJson(Map<String, dynamic> json) => Section(
//         sucompany: json["sucompany"],
//         sectionname: json["sectionname"],
//         selected: json["selected"],
//       );

//   Map<String, dynamic> toJson() => {
//         "sucompany": sucompany,
//         "sectionname": sectionname,
//         "selected": selected,
//       };
// }

// class Financialyear{
//   int Sufinancialyear;
//   String Finanacialyearname;
//   bool selected;

//   Financialyear({
//     required this.Sufinancialyear,
//     required this.Finanacialyearname,
//     required this.selected,
//   });

//   factory Financialyear.fromJson(Map<String, dynamic> json) => Financialyear(
//         Sufinancialyear: json["sufinancialyear"],
//         Finanacialyearname: json["finanacialyearname"],
//         selected: json["selected"],
//       );

//   Map<String, dynamic> toJson() => {
//         "sufinancialyear": Sufinancialyear,
//         "finanacialyearname": Finanacialyearname,
//         "selected": selected,
//       };
// }



import 'dart:convert';
import 'package:flutter/material.dart';

LoginModel loginModelFromJson(String str) =>
    LoginModel.fromJson(json.decode(str));

String loginModelToJson(LoginModel data) => json.encode(data.toJson());

class LoginModel extends ChangeNotifier {
  bool success;
  int httpstatus;
  String message;
  Data? data;

  LoginModel({
    required this.success,
    required this.httpstatus,
    required this.message,
    required this.data,
  });

  factory LoginModel.fromJson(Map<String, dynamic> json) => LoginModel(
        success: json["success"],
        httpstatus: json["httpstatus"],
        message: json["message"],
        data: Data.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "httpstatus": httpstatus,
        "message": message,
        "data": data?.toJson(),
      };
}

class Data {
  String title;
  Userdata userdata;
  List<optionsavailabless>? optionsavailables;
  List<Section>? sections;
  List<Financialyear>? Financialyears;

  Data({
    required this.title,
    required this.userdata,
    required this.optionsavailables,
    this.sections,
    this.Financialyears,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
      title: json["title"],
      userdata: Userdata.fromJson(json["userdata"]),
      optionsavailables: (json['optionList'] as List?)
              ?.map((e) => optionsavailabless.fromJson(e))
              .toList() ??
          [],
      sections: (json['sections'] as List?)
              ?.map((sectionelements) => Section.fromJson(sectionelements))
              .toList() ??
          [],
      Financialyears: (json['financialyear'] as List?)
              ?.map((Financialyearelements) =>
                  Financialyear.fromJson(Financialyearelements))
              .toList() ??
          []);

  Map<String, dynamic> toJson() => {
        "title": title,
        "userdata": userdata.toJson(),
        "optionList":
            optionsavailables?.map((option) => option.toJson()).toList(),
        "sections": sections
            ?.map((sectionelements) => sectionelements.toJson())
            .toList(),
        "financialyear": Financialyears?.map(
            (Financialyearelements) => Financialyearelements.toJson()).toList(),
      };
}

class optionsavailabless {
  String name;
  String? icon;
  int type;
  String? color;
  bool visibility;
  List<realavailableoptions>? availableoptionss;

  optionsavailabless(
      {required this.name,
      this.icon,
      this.color,
      required this.type,
      this.availableoptionss,
      required this.visibility});

  factory optionsavailabless.fromJson(Map<String, dynamic> json) =>
      optionsavailabless(
        name: json["display"],
        icon: json["icon"],
        type: json["suoption"],
        color: json["color"],
        visibility: json['optionvisibility'],
        availableoptionss: (json['optiondetail'] as List?)
                ?.map((option) => realavailableoptions.fromJson(option))
                .toList() ??
            [],
      );

  Map<String, dynamic> toJson() => {
        "display": name,
        "icon": icon,
        "suoption": type,
        "color": color,
        "optionvisibility": visibility,
        "optiondetail":
            availableoptionss?.map((option) => option.toJson()).toList(),
      };

  @override
  String toString() {
    return 'Right(availablerights: $name, rightstype: $icon, visible: $visibility, rights: $availableoptionss)';
  }
}

class realavailableoptions {
  String name;
  String? icon;
  int? type;
  String? color;
  List<realavailableoptiondetails>? availableoptiondetails;

  realavailableoptions(
      {required this.name,
      this.icon,
      this.type,
      this.color,
      this.availableoptiondetails});

  factory realavailableoptions.fromJson(Map<String, dynamic> json) =>
      realavailableoptions(
        name: json["display"],
        icon: json["icon"],
        type: json["suoptiondetail"],
        color: json["color"],
        // availableoptiondetails: (json['availableoptiondetail'] as List)
        //     .map((option) => realavailableoptiondetails.fromJson(option))
        //     .toList(),
        availableoptiondetails: (json['userrights'] as List?)
                ?.map((option) => realavailableoptiondetails.fromJson(option))
                .toList() ??
            [],
      );

  Map<String, dynamic> toJson() => {
        "display": name,
        "icon": icon,
        "suoptiondetail": type,
        "color": color,
      };
}

class realavailableoptiondetails {
  String? availablerights;
  String? rightstype;
  bool visible;
  String? icon;
  String? color;
  bool? rights;

  realavailableoptiondetails(
      {this.availablerights,
      this.rightstype,
      required this.visible,
      this.icon,
      this.color,
      this.rights});

  factory realavailableoptiondetails.fromJson(Map<String, dynamic> json) =>
      realavailableoptiondetails(
          availablerights: json["availablerights"],
          rightstype: json["rightcode"],
          visible: json["visibility"],
          icon: json['icon'],
          color: json['color'],
          rights: json['rights']);

  Map<String, dynamic> toJson() => {
        "availablerights": availablerights,
        "rightcode": rightstype,
        "visibility": visible,
        "icon": icon,
        "color": color,
        "rights": rights
      };

//for printing in the screen ---------------------------------------------------
  //      @override
  // String toString() {
  //   return 'Right(availablerights: $availablerights, rightstype: $rightstype, visible: $visible, icon: $icon, color: $color, rights: $rights)';
  // }
}

class Userdata {
  bool loginstatus;
  int? suuser;
  String username;
  String? designation;
  String? department;
  String? userstatus;
  String? aliasname;
  int? sufinancialyear;
  int? acsusection;
  int? acsusectiondetail;
  int? hrenemp;
  int hosuconsultant;
  String? photo;
  String? deviceid;
  String? locationname;
  String? dbdetailapi;
  String? qualification;
  String? experience;
  String? achievement;
  String? mobileno;
  String? registrationno;
  String? printername;
  int? hosuclinicalunit;
  int? userid;
  int? stewardshipcategory;
  List<printers>? printerarray;
  String currentdate;

  Userdata({
    required this.loginstatus,
    this.suuser,
    required this.username,
    this.designation,
    this.department,
    this.userstatus,
    this.sufinancialyear,
    this.acsusection,
    this.acsusectiondetail,
    this.hrenemp,
    this.userid,
    required this.hosuconsultant,
    this.photo,
    this.deviceid,
    this.locationname,
    this.dbdetailapi,
    this.qualification,
    this.experience,
    this.achievement,
    this.mobileno,
    this.registrationno,
    this.printername,
    this.hosuclinicalunit,
    this.stewardshipcategory,
    this.printerarray,
    required this.currentdate,
  });

  factory Userdata.fromJson(Map<String, dynamic> json) => Userdata(
        loginstatus: json["loginstatus"] ?? false,
        suuser: json["suuser"] ?? 0,
        username: json["username"] ?? '',
        designation: json["designation"] ?? '',
        department: json["department"] ?? '',
        sufinancialyear: json["sufinancialyear"] ?? 0,
        acsusection: json["acsusection"] ?? 0,
        acsusectiondetail: json["acsusectiondetail"] ?? 0,
        hrenemp: json["hrenemp"] ?? 0,
        hosuconsultant: json["hosuconsultant"] ?? 0,
        photo: json["photo"] ?? '',
        deviceid: json["deviceid"] ?? '',
        locationname: json["locationname"] ?? '',
        userid: json['userid'] ?? 0,
        dbdetailapi: json["dbdetailapi"] ?? '',
        qualification: json["qualification"] ?? '',
        currentdate: json["currentdate"],
        experience: json["experience"] ?? '',
        achievement: json["achievement"] ?? '',
        mobileno: json["mobileno"] ?? '',
        registrationno: json["registrationno"] ?? '',
        printername: json["printername"] ?? '',
        hosuclinicalunit: json["hosuclinicalunit"] ?? 0,
        stewardshipcategory: json["stewardshipcategory"] ?? 0,
        printerarray: json['printerarray'] != null
            ? (json['printerarray'] as List)
                .map((e) => printers.fromJson(e))
                .toList()
            : [],
      );

  Map<String, dynamic> toJson() => {
        "loginstatus": loginstatus,
        "suuser": suuser,
        "username": username,
        "designation": designation,
        "department": department,
        "sufinancialyear": sufinancialyear,
        "acsusection": acsusection,
        "acsusectiondetail": acsusectiondetail,
        "hrenemp": hrenemp,
        "hosuconsultant": hosuconsultant,
        "userid": userid,
        "photo": photo,
        "deviceid": deviceid,
        "locationname": locationname,
        "dbdetailapi": dbdetailapi,
        "qualification": qualification,
        "experience": experience,
        "achievement": achievement,
        "mobileno": mobileno,
        "registrationno": registrationno,
        "printername": printername,
        "hosuclinicalunit": hosuclinicalunit,
        "stewardshipcategory": stewardshipcategory,
        "printerarray": printerarray,
        "currentdate":currentdate
      };
}

//----------------------------------------------------------------------------------------------------------------
class printers {
  int lisuprinterno;
  String PrinterName;
  String displayvalue;

  printers({
    required this.lisuprinterno,
    required this.PrinterName,
    required this.displayvalue,
  });

  factory printers.fromJson(Map<String, dynamic> json) => printers(
        lisuprinterno: json["lisuprinter"],
        PrinterName: json["printername"],
        displayvalue: json["displayvalue"],
      );

  Map<String, dynamic> toJson() => {
        "lisuprinter": lisuprinterno,
        "printername": PrinterName,
        "displayvalue": displayvalue,
      };
}

//-----------------------------------------------------------------------------------------------------------------

// class Section {
//   int sucompany;
//   String sectionname;
//   bool selected;
//   String? imageUrl;
//   String? hospitalAddress;
//   Section({
//     required this.sucompany,
//     required this.sectionname,
//     required this.selected,
//     this.imageUrl,
//     this.hospitalAddress,
//   });
//   factory Section.fromJson(Map<String, dynamic> json) => Section(
    
//         sucompany: json["sucompany"],
//         sectionname: json["sectionname"],
//         selected: json["selected"],
//         imageUrl: json['imageurl'],
//         hospitalAddress: json['address'],
//       );
 
//   Map<String, dynamic> toJson() => {
    
//         "sucompany": sucompany,
//         "sectionname": sectionname,
//          "selected": selected, 
//         "imageurl" : imageUrl,
//         "address" : hospitalAddress,       
//     };
// }

class Section {
  int sucompany;
  String sectionname;
  bool selected;
  String? imageUrl;
  String? address;

  Section({
    required this.sucompany,
    required this.sectionname,
    required this.selected,
    this.imageUrl,
    this.address,
  });

  factory Section.fromJson(Map<String, dynamic> json) {
    return Section(
      sucompany: (json["sucompany"] ?? 0) as int,
      sectionname: (json["sectionname"] ?? "") as String,

      // 🔥 SAFE BOOL PARSING (THIS FIXES CRASH)
      selected: json["selected"] == true ||
          json["selected"] == 1 ||
          json["selected"] == "true",

      imageUrl: json["imageurl"]?.toString(),
      address: json["address"]?.toString(),
    );
  }

  Map<String, dynamic> toJson() => {
        "sucompany": sucompany,
        "sectionname": sectionname,
        "selected": selected,
        "imageurl": imageUrl,
        "address": address,
      };
}


class Financialyear {
  int Sufinancialyear;
  String Finanacialyearname;
  bool selected;

  Financialyear({
    required this.Sufinancialyear,
    required this.Finanacialyearname,
    required this.selected,
  });

  factory Financialyear.fromJson(Map<String, dynamic> json) => Financialyear(
        Sufinancialyear: json["sufinancialyear"],
        Finanacialyearname: json["finanacialyearname"],
        selected: json["selected"],
      );

  Map<String, dynamic> toJson() => {
        "sufinancialyear": Sufinancialyear,
        "finanacialyearname": Finanacialyearname,
        "selected": selected,
      };
}
