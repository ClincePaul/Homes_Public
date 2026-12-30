class Investigation {
  final int hosuInvestigation;
  final int hosuDepartment;
  final int hosuSubDepartment;
  final String investigationName;
  final String investigationType;
  final String collectionType;

  Investigation({
    required this.hosuInvestigation,
    required this.hosuDepartment,
    required this.hosuSubDepartment,
    required this.investigationName,
    required this.investigationType,
    required this.collectionType,
  });

  factory Investigation.fromJson(Map<String, dynamic> json) {
    return Investigation(
      hosuInvestigation: json['hosuinvestigation'],
      hosuDepartment: json['hosudepartment'],
      hosuSubDepartment: json['hosusubdepartment'],
      investigationName: json['investigationname'],
      investigationType: json['investigationtype'],
      collectionType: json['collectiontype'],
    );
  }

  static List<Investigation> fromJsonList(List<dynamic> jsonList) {
    return jsonList.map((json) => Investigation.fromJson(json)).toList();
  }
}
