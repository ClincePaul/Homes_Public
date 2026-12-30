// patient_search_model.dart

class PatientSearchModel {
  bool success;
  int httpstatus;
  String message;
  SearchData data;

  PatientSearchModel({
    required this.success,
    required this.httpstatus,
    required this.message,
    required this.data,
  });

  factory PatientSearchModel.fromJson(Map<String, dynamic> json) {
    return PatientSearchModel(
      success: json['success'],
      httpstatus: json['httpstatus'],
      message: json['message'],
      data: SearchData.fromJson(json['data']),
    );
  }
}

class SearchData {
  List<SearchItem> search;

  SearchData({required this.search});

  factory SearchData.fromJson(Map<String, dynamic> json) {
    return SearchData(
      search: List<SearchItem>.from(
        json['search'].map((item) => SearchItem.fromJson(item)),
      ),
    );
  }
}

class SearchItem {
  String searchlabel;
  String searchicon;
  String searchtype;

  SearchItem({
    required this.searchlabel,
    required this.searchicon,
    required this.searchtype,
  });

  factory SearchItem.fromJson(Map<String, dynamic> json) {
    return SearchItem(
      searchlabel: json['searchlabel'],
      searchicon: json['searchicon'],
      searchtype: json['searchtype'],
    );
  }
}
