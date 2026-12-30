class Token {
  final bool success;
  final int httpStatus;
  final String message;
  final Data data;

  Token({required this.success, required this.httpStatus, required this.message, required this.data});

  factory Token.fromJson(Map<String, dynamic> json) {
    return Token(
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
  final String dataValue; // Change dataValue to String
  final String displayValue;

  Item({required this.dataValue, required this.displayValue});

  factory Item.fromJson(Map<String, dynamic> json) {
    return Item(
      dataValue: json['datavalue'].toString(), // No need for tryParse, just convert to String
      displayValue: json['displayvalue'].toString(),
    );
  }
}
