class Users {
  final bool success;
  final int httpStatus;
  final String message;
  final Data data;

  Users({required this.success, required this.httpStatus, required this.message, required this.data});

  factory Users.fromJson(Map<String, dynamic> json) {
    return Users(
      success: json['success'],
      httpStatus: json['httpstatus'],
      message: json['message'],
      data: Data.fromJson(json['data']),
    );
  }
}

class Data {
  final List<Item> items;

  Data({required this.items});

  factory Data.fromJson(Map<String, dynamic> json) {
    var list = json['data'] as List;
    List<Item> itemsList = list.map((i) => Item.fromJson(i)).toList();
    return Data(items: itemsList);
  }
}

class Item {
  final int dataValue;
  final String displayValue;

  Item({required this.dataValue, required this.displayValue});

  factory Item.fromJson(Map<String, dynamic> json) {
    return Item(
      dataValue: json['datavalue'],
      displayValue: json['displayvalue'],
    );
  }
}
