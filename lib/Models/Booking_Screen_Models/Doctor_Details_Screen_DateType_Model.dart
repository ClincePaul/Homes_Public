class DataModel {
  final bool success;
  final int httpStatus;
  final String message;
  final Data data;

  DataModel({required this.success, required this.httpStatus, required this.message, required this.data});

  factory DataModel.fromJson(Map<String, dynamic> json) {
    return DataModel(
      success: json['success'],
      httpStatus: json['httpstatus'],
      message: json['message'],
      data: Data.fromJson(json['data']),
    );
  }
}

class Data {
  final List<DateItem> items;

  Data({required this.items});

  factory Data.fromJson(Map<String, dynamic> json) {
    var list = json['data'] as List;
    List<DateItem> itemsList = list.map((i) => DateItem.fromJson(i)).toList();
    return Data(items: itemsList);
  }
}

class DateItem {
  final int dataValue;
  final String displayValue;

  DateItem({required this.dataValue, required this.displayValue});

  factory DateItem.fromJson(Map<String, dynamic> json) {
    return DateItem(
      dataValue: json['datavalue'],
      displayValue: json['displayvalue'],
    );
  }
}
