// credit_model.dart
class Credit {
  final String departmentname;
  final double balancecreditamount;
  final DateTime fromdate;
  final DateTime todate;
  final int balancenumber;

  Credit({
    required this.departmentname,
    required this.balancecreditamount,
    required this.fromdate,
    required this.todate,
    required this.balancenumber,
  });

  factory Credit.fromJson(Map<String, dynamic> json) {
    return Credit(
      departmentname: json['departmentname'] ?? '',
      balancecreditamount: (json['balancecreditamount'] ?? 0).toDouble(),
      fromdate: DateTime.parse(json['fromdate']),
      todate: DateTime.parse(json['todate']),
      balancenumber: json['balancenumber']
    );
  }
}


class DataModel {
  final String packagename;
  final List<Credit> creditarray;

  DataModel({required this.packagename, required this.creditarray});

  factory DataModel.fromJson(Map<String, dynamic> json) {
    var list = json['creditarray'] as List<dynamic>? ?? [];
    List<Credit> credits = list.map((e) => Credit.fromJson(e)).toList();

    return DataModel(
      packagename: json['packagename'] ?? '',
      creditarray: credits,
    );
  }
}

class ResponseModel {
  final bool success;
  final int httpstatus;
  final String message;
  final List<DataModel> data;

  ResponseModel({
    required this.success,
    required this.httpstatus,
    required this.message,
    required this.data,
  });

  factory ResponseModel.fromJson(Map<String, dynamic> json) {
    // Since your API might return multiple data items in future, we wrap in a list
    var dataItem = json['data'];
    List<DataModel> dataList = [];
    
    if (dataItem is Map<String, dynamic>) {
      dataList.add(DataModel.fromJson(dataItem));
    } else if (dataItem is List) {
      dataList = dataItem.map((e) => DataModel.fromJson(e)).toList();
    }

    return ResponseModel(
      success: json['success'] ?? false,
      httpstatus: json['httpstatus'] ?? 0,
      message: json['message'] ?? '',
      data: dataList,
    );
  }
}
