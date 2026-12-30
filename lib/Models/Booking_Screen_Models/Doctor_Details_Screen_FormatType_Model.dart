
class FormateType {
  final bool success;
  final int httpStatus;
  final String message;
  final Data data;

  FormateType({required this.success, required this.httpStatus, required this.message, required this.data});

  factory FormateType.fromJson(Map<String, dynamic> json) {
    return FormateType(
      success: json['success'],
      httpStatus: json['httpstatus'],
      message: json['message'],
      data: Data.fromJson(json['data']),
    );
  }
}

class Data {
  final List<FormatItem> items;

  Data({required this.items});

  factory Data.fromJson(Map<String, dynamic> json) {
    var list = json['data'] as List;
    List<FormatItem> itemsList = list.map((i) => FormatItem.fromJson(i)).toList();
    return Data(items: itemsList);
  }

}

class FormatItem {
  final int dataValue;
  final String displayValue;

  FormatItem({required this.dataValue, required this.displayValue});

  factory FormatItem.fromJson(Map<String, dynamic> json) {
    return FormatItem(
      dataValue: json['datavalue'],
      displayValue: json['displayvalue'],
    );
  }
}
