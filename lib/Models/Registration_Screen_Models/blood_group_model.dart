class BloodGroup {
  final int datavalue;
  final String displayvalue;

  BloodGroup({
    required this.datavalue,
    required this.displayvalue,
  });

  factory BloodGroup.fromJson(Map<String, dynamic> json) {
    return BloodGroup(
      datavalue: json['datavalue'] ?? 0,
      displayvalue: json['displayvalue'] ?? '',
    );
  }
}