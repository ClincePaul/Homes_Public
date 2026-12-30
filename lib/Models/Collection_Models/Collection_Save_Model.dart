class CollectionSaveModel {
  final int code;
  final int hosuHospital;
  final int hoSuFinancialYear;
  final int hoPaPatient;
  final int hoCoOutPatient;
  final String billType;
  final String collectionNature;
  final String dueAmount;
  final String dueCollected;
  final String payByDate;
  final String telephoneNo; // varchar(20)
  final String dueRemarks; // varchar(200)
  final int entryUserId;
  final String payByType; // char(1)
  final String payByPerson; // varchar(50)
  final String posting; // char(1)

  CollectionSaveModel({
    required this.code,
    required this.hosuHospital,
    required this.hoSuFinancialYear,
    required this.hoPaPatient,
    required this.hoCoOutPatient,
    required this.billType,
    required this.collectionNature,
    required this.dueAmount,
    required this.dueCollected,
    required this.payByDate,
    required this.telephoneNo,
    required this.dueRemarks,
    required this.entryUserId,
    required this.payByType,
    required this.payByPerson,
    required this.posting,
  });

  // Factory method to create from JSON
  factory CollectionSaveModel.fromJson(Map<String, dynamic> json) {
    return CollectionSaveModel(
      code: json['code'],
      hosuHospital: json['hosuHospital'],
      hoSuFinancialYear: json['hoSuFinancialYear'],
      hoPaPatient: json['hoPaPatient'],
      hoCoOutPatient: json['hoCoOutPatient'],
      billType: json['billType'],
      collectionNature: json['collectionNature'],
      dueAmount: json['dueAmount'],
      dueCollected: json['dueCollected'],
      payByDate: json['payByDate'],
      telephoneNo: json['telephoneNo'],
      dueRemarks: json['dueRemarks'],
      entryUserId: json['entryUserId'],
      payByType: json['payByType'],
      payByPerson: json['payByPerson'],
      posting: json['posting'],
    );
  }

  // Method to convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'group': {
        'option': 'flhocoduedetails1',
        'code': code,
        'hosuhospital': hosuHospital,
        'hosufinancialyear': hoSuFinancialYear,
        'hopapatient': hoPaPatient,
        'hocooutpatient': hoCoOutPatient,
        'billtype': billType,
        'collectionnature': collectionNature,
        'dueamount': dueAmount,
        'duecollected': dueCollected,
        'paybydate': payByDate,
        'telephoneno': telephoneNo,
        'dueremarks': dueRemarks,
        'entryuserid': entryUserId,
        'paybytype': payByType,
        'paybyperson': payByPerson,
        'posting': posting,
      }
    };
  }
}
