class TypeDropdownModel {
  final List<Typedata> data;
  TypeDropdownModel({required this.data});
  factory TypeDropdownModel.fromjson(Map<String, dynamic> json) {
    return TypeDropdownModel(
        data: (json['data'] as List)
            .map((data) => Typedata.fromjson(data))
            .toList());
  }
}

class Typedata {
  String datavalue;
  String displayvalue;
  Typedata({required this.datavalue, required this.displayvalue});

  factory Typedata.fromjson(Map<String, dynamic> json) {
    return Typedata(
        datavalue: json['datavalue'], displayvalue: json['displayvalue']);
  }
}
