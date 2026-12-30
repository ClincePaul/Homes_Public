import 'dart:convert';

MonthModel monthModelFromJson(String str) => MonthModel.fromJson(json.decode(str));

String monthModelToJson(MonthModel data) => json.encode(data.toJson());

class MonthModel {
  bool success;
  int httpstatus;
  String message;
  MonthData data;

  MonthModel({
    required this.success,
    required this.httpstatus,
    required this.message,
    required this.data,
  });

  factory MonthModel.fromJson(Map<String, dynamic> json) => MonthModel(
    success: json["success"],
    httpstatus: json["httpstatus"],
    message: json["message"],
    data: MonthData.fromJson(json["data"]),
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "httpstatus": httpstatus,
    "message": message,
    "data": data.toJson(),
  };
}

class MonthData {
  String monthname;
  int year;
  List<Monthdatum> monthdata;

  MonthData({
    required this.monthname,
    required this.year,
    required this.monthdata,
  });

  factory MonthData.fromJson(Map<String, dynamic> json) => MonthData(
    monthname: json["monthname"],
    year: json["year"],
    monthdata: List<Monthdatum>.from(json["monthdata"].map((x) => Monthdatum.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "monthname": monthname,
    "year": year,
    "monthdata": List<dynamic>.from(monthdata.map((x) => x.toJson())),
  };
}

class Monthdatum {
  int displaytext;
  int selected;
  String patientdetails;
  DateTime? date;
  List<ValueDatum>? data;

  Monthdatum({
    required this.displaytext,
    required this.selected,
    required this.patientdetails,
    this.date,
    this.data,
  });

  factory Monthdatum.fromJson(Map<String, dynamic> json) => Monthdatum(
    displaytext: json["displaytext"],
    selected: json["selected"],
    patientdetails: json["patientdetails"],
    date: json["date"] == null ? null : DateTime.parse(json["date"]),
    data: json["data"] == null ? [] : List<ValueDatum>.from(json["data"]!.map((x) => ValueDatum.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "displaytext": displaytext,
    "selected": selected,
    "patientdetails": patientdetails,
    "date": date?.toIso8601String(),
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
  };
}

class ValueDatum {
  String key;
  int value;
  String color;

  ValueDatum({
    required this.key,
    required this.value,
    required this.color,
  });

  factory ValueDatum.fromJson(Map<String, dynamic> json) => ValueDatum(
    key: json["key"],
    value: json["value"],
    color: json["color"],
  );

  Map<String, dynamic> toJson() => {
    "key": key,
    "value": value,
    "color": color,
  };
}
