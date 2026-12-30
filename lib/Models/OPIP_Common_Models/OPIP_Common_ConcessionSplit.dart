// concession_model.dart
import 'package:homes/Global_Widgets/notifications/core_consts.dart';

class Concession {
  final double balanceconcessionamount;
  final String amountorpercentage;
  final String? departmentname;
  final DateTime? fromdate;
  final DateTime? todate;

  Concession({
    required this.balanceconcessionamount,
    required this.amountorpercentage,
    this.departmentname,
    this.fromdate,
    this.todate,
  });

  factory Concession.fromJson(Map<String, dynamic> json) {
    return Concession(
      balanceconcessionamount:
          (json['balanceconcessionamount'] ?? 0).toDouble(),
      amountorpercentage: json['amountorpercentage'],
      departmentname: json['departmentname'],
      fromdate: DateTime.tryParse(json['fromdate'] ?? '') ?? DateTime.parse(CoreConsts.currentdate),
      todate: DateTime.tryParse(json['todate'] ?? '') ?? DateTime.parse(CoreConsts.currentdate),
    );
  }
}
                
class ConcessionDataModel {
  final String departmentcatgeory;
  final List<Concession> concessionarray;

  ConcessionDataModel({
    required this.departmentcatgeory,
    required this.concessionarray,
  });

  factory ConcessionDataModel.fromJson(Map<String, dynamic> json) {
    var list = json['creditarray'] as List<dynamic>? ?? [];
    List<Concession> concessionList =
        list.map((e) => Concession.fromJson(e)).toList();

    return ConcessionDataModel(
      departmentcatgeory: json['departmentcatgeory'] ?? '',
      concessionarray: concessionList,
    );
  }
}

class ConcessionResponseModel {
  final bool success;
  final int httpstatus;
  final String message;
  final List<ConcessionDataModel> data;

  ConcessionResponseModel({
    required this.success,
    required this.httpstatus,
    required this.message,
    required this.data,
  });

  factory ConcessionResponseModel.fromJson(Map<String, dynamic> json) {
    var dataItem = json['data'];
    List<ConcessionDataModel> dataList = [];

    if (dataItem is Map<String, dynamic>) {
      dataList.add(ConcessionDataModel.fromJson(dataItem));
    } else if (dataItem is List) {
      dataList = dataItem.map((e) => ConcessionDataModel.fromJson(e)).toList();
    }

    return ConcessionResponseModel(
      success: json['success'] ?? false,
      httpstatus: json['httpstatus'] ?? 0,
      message: json['message'] ?? '',
      data: dataList,
    );
  }
}
