class DynamicReportFormModel {
  final List<Map<String, dynamic>> details;

  DynamicReportFormModel({
    required this.details,
  });

  Map<String, dynamic> toJson() {
    return {
      "details": details,
    };
  }

  factory DynamicReportFormModel.fromJson(
    Map<String, dynamic> json,
  ) {
    return DynamicReportFormModel(
      details: List<Map<String, dynamic>>.from(
        json["details"] ?? [],
      ),
    );
  }
}