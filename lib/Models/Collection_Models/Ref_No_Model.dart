class RefnoDueModel {
  final int code;
  final int patientNo;
  final int hocoOutpatient;
  final String billType;
  final String collectionNature;
  final double dueAmount;
  final double dueAmountCollected;
  final String payByDate;
  final String telephoneNo;
  final int entryUserId;
  final String patientName;
  final int ageYear;
  final String? sex;
  final String patientDetails;
  final int consultationDoctor;
  final int hosuClinicalUnit;

  final String consultantName;
  final String clinicalUnitName;
  final double billAmount;
  final int hopaPatient;
  final int dueNo;
  final String? mobilePhoneNo;
  final String? landPhoneNo;
  final String? street;
  final String payByPerson;
  final String payByType;

  RefnoDueModel({
    required this.code,
    required this.patientNo,
    required this.hocoOutpatient,
    required this.billType,
    required this.collectionNature,
    required this.dueAmount,
    required this.dueAmountCollected,
    required this.payByDate,
    required this.telephoneNo,
    required this.entryUserId,
    required this.patientName,
    required this.ageYear,
    this.consultantName = '',
    this.clinicalUnitName = '',
    this.sex,
    required this.patientDetails,
    required this.consultationDoctor,
    required this.hosuClinicalUnit,
    required this.billAmount,
    required this.hopaPatient,
    required this.dueNo,
    this.mobilePhoneNo,
    this.landPhoneNo,
    this.street,
    required this.payByPerson,
    required this.payByType,
  });

  factory RefnoDueModel.fromJson(Map<String, dynamic> json) {
    return RefnoDueModel(
      code: json['code'],
      patientNo: json['patientno'],
      hocoOutpatient: json['hocooutpatient'],
      billType: json['billtype'],
      collectionNature: json['collectionnature'],
      dueAmount: (json['dueamount'] ?? 0).toDouble(),
      dueAmountCollected: (json['dueamountcollected'] ?? 0).toDouble(),
      payByDate: json['paybydate'],
      telephoneNo: json['telephoneno'],
      entryUserId: json['entryuserid'],
      patientName: json['patientname'],
      ageYear: json['ageyear'],
      sex: json['sex'],
      patientDetails: json['patientdetails'],
      consultationDoctor: json['consultationdoctor'],
      hosuClinicalUnit: json['hosuclinicalunit'],
      billAmount: (json['billamount'] ?? 0).toDouble(),
      hopaPatient: json['hopapatient'],
      dueNo: json['dueno'],
      consultantName: json['consultantname'] ?? '',
      clinicalUnitName: json['clinicalunitname'] ?? '',
      mobilePhoneNo: json['mobilephoneno'],
      landPhoneNo: json['landphoneno'],
      street: json['street'],
      payByPerson: json['paybyperson'],
      payByType: json['paybytype'],
    );
  }
}
