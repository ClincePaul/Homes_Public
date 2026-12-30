class DynamicHTMLReportModel {
  final bool? success;
  final int? httpstatus;
  final String? message;
  final DynamicHTMLReportData? data;

  DynamicHTMLReportModel({
    this.success,
    this.httpstatus,
    this.message,
    this.data,
  });

  factory DynamicHTMLReportModel.fromJson(Map<String, dynamic> json) {
    return DynamicHTMLReportModel(
      success: json['success'],
      httpstatus: json['httpstatus'],
      message: json['message'],
      data: json['data'] != null
          ? DynamicHTMLReportData.fromJson(json['data'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'httpstatus': httpstatus,
      'message': message,
      'data': data?.toJson(),
    };
  }
}

class DynamicHTMLReportData {
  final int? code;
  final String? message;
  final bool? refresh;
  final dynamic detailapi;
  final dynamic detailpage;
  final DynamicHTMLResponse? response;

  DynamicHTMLReportData({
    this.code,
    this.message,
    this.refresh,
    this.detailapi,
    this.detailpage,
    this.response,
  });

  factory DynamicHTMLReportData.fromJson(Map<String, dynamic> json) {
    return DynamicHTMLReportData(
      code: json['code'],
      message: json['message'],
      refresh: json['refresh'],
      detailapi: json['detailapi'],
      detailpage: json['detailpage'],
      response: json['response'] != null
          ? DynamicHTMLResponse.fromJson(json['response'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'code': code,
      'message': message,
      'refresh': refresh,
      'detailapi': detailapi,
      'detailpage': detailpage,
      'response': response?.toJson(),
    };
  }
}

class DynamicHTMLResponse {
  final List<EditArrayModel>? editArray;

  DynamicHTMLResponse({
    this.editArray,
  });

  factory DynamicHTMLResponse.fromJson(Map<String, dynamic> json) {
    return DynamicHTMLResponse(
      editArray: json['editArray'] != null
          ? (json['editArray'] as List)
              .map((e) => EditArrayModel.fromJson(e))
              .toList()
          : [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'editArray': editArray?.map((e) => e.toJson()).toList(),
    };
  }
}

class EditArrayModel {
  final int? lisucontent;
  final String? componentname;
  final String? value;

  EditArrayModel({
    this.lisucontent,
    this.componentname,
    this.value,
  });

  factory EditArrayModel.fromJson(Map<String, dynamic> json) {
    return EditArrayModel(
      lisucontent: json['lisucontent'],
      componentname: json['componentname'],
      value: json['value'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'lisucontent': lisucontent,
      'componentname': componentname,
      'value': value,
    };
  }
}