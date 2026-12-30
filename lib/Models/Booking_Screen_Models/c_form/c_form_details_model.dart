import 'package:homes/Models/Booking_Screen_Models/c_form/c_form-image_model.dart';

class CFormDetailsModel {
  final int? code;
  final int? hopapatient;

  final String? permanentaddress;
  final String? permanentcity;
  final String? permanentcountry;
  final String? permanentphoneno;

  final String? indiaaddress;
  final String? indiacityordistrict;
  final String? indiastate;
  final String? indiapincode;
  final String? indiaphoneno;

  final String? passportno;
  final String? passportplaceofissue;
  final String? passportdateofissue;
  final String? passportexpirydate;

  final String? visano;
  final String? visatype;
  final String? visaissuedate;
  final String? visaexpirydate;
  final String? visasubtype;
  final String? visaplaceofissue;

  final String? arrivedfromcountry;
  final String? arrivedfromcity;
  final String? arrivedfromplace;
  final String? arrivaldateinindia;
  final String? dateofarrivalinhospital;
  final String? hospitalstayduration;
  final String? indiastayduration;
  final dynamic noofCertificate;
  final bool?  employedInIndia; 

  final String? visitpurpose;
  final String? departuredate;
  final String? nextdestinationplace;
  final String? nextdestinationcity;
  final String? nextdestinationcountry;

  final String? allottedroomno;
  final String? remarks;

  final int? editflag;

  final List<CFormFileModel> passportcopies;
  final List<CFormFileModel> visacopies;

  CFormDetailsModel({
    this.code,
    this.hopapatient,
    this.permanentaddress,
    this.permanentcity,
    this.permanentcountry,
    this.permanentphoneno,
    this.indiaaddress,
    this.indiacityordistrict,
    this.indiastate,
    this.indiapincode,
    this.indiaphoneno,
    this.passportno,
    this.passportplaceofissue,
    this.passportdateofissue,
    this.passportexpirydate,
    this.visano,
    this.visatype,
    this.visaissuedate,
    this.visaexpirydate,
    this.visasubtype,
    this.visaplaceofissue,
    this.arrivedfromcountry,
    this.arrivedfromcity,
    this.arrivedfromplace,
    this.arrivaldateinindia,
    this.dateofarrivalinhospital,
    this.hospitalstayduration,
    this.indiastayduration,
    this.noofCertificate,
    this.visitpurpose,
    this.departuredate,
    this.nextdestinationplace,
    this.nextdestinationcity,
    this.nextdestinationcountry,
    this.allottedroomno,
    this.remarks,
    this.editflag,
    this.employedInIndia,
    this.passportcopies = const [],
    this.visacopies = const [],
  });

  factory CFormDetailsModel.fromJson(Map<String, dynamic> json) {
    return CFormDetailsModel(
      code: json['code'],
      hopapatient: json['hopapatient'],

      permanentaddress: json['permanentaddress'],
      permanentcity: json['permanentcity'],
      permanentcountry: json['permanentcountry'],
      permanentphoneno: json['permanentphoneno'],

      indiaaddress: json['indiaaddress'],
      indiacityordistrict: json['indiacityordistrict'],
      indiastate: json['indiastate'],
      indiapincode: json['indiapincode'],
      indiaphoneno: json['indiaphoneno'],

      passportno: json['passportno'],
      passportplaceofissue: json['passportplaceofissue'],
      passportdateofissue: json['passportdateofissue'],
      passportexpirydate: json['passportexpirydate'],

      visano: json['visano'],
      visatype: json['visatype'],
      visaissuedate: json['visaissuedate'],
      visaexpirydate: json['visaexpirydate'],
      visasubtype: json['visasubtype'],
      visaplaceofissue: json['visaplaceofissue'],

      arrivedfromcountry: json['arrivedfromcountry'],
      arrivedfromcity: json['arrivedfromcity'],
      arrivedfromplace: json['arrivedfromplace'],
      arrivaldateinindia: json['arrivaldateinindia'],
      dateofarrivalinhospital: json['dateofarrivalinhospital'],
      hospitalstayduration: json['hospitalstayduration'],
      indiastayduration: json['indiastayduration'],
      noofCertificate: json['noofCertificate'],

      visitpurpose: json['visitpurpose'],
      departuredate: json['departuredate'],
      nextdestinationplace: json['nextdestinationplace'],
      nextdestinationcity: json['nextdestinationcity'],
      nextdestinationcountry: json['nextdestinationcountry'],

      allottedroomno: json['allottedroomno'],
      remarks: json['remarks'],

      editflag: json['editflag'],
      employedInIndia: json['employedinindia'] ?? false,

      passportcopies: (json['passportcopies'] as List? ?? [])
          .map((e) => CFormFileModel.fromJson(
                Map<String, dynamic>.from(e),
              ))
          .toList(),

      visacopies: (json['visacopies'] as List? ?? [])
          .map((e) => CFormFileModel.fromJson(
                Map<String, dynamic>.from(e),
              ))
          .toList(),
    );
  }
}
