class Postponecalendardata {
  final bool? success;
  final int? httpstatus;
  final String? message;
  final PostponeData? data;

  Postponecalendardata({
    this.success,
    this.httpstatus,
    this.message,
    this.data,
  });

  factory Postponecalendardata.fromJson(Map<String, dynamic> json) {
    return Postponecalendardata(
      success: json['success'],
      httpstatus: json['httpstatus'],
      message: json['message'],
      data: json['data'] != null ? PostponeData.fromJson(json['data']) : null,
    );
  }
}

class PostponeData {
  final int? hosuconsultant;
  final String? monthname;
  final int? year;
  final List<MonthData>? monthdata;

  PostponeData({
    this.hosuconsultant,
    this.monthname,
    this.year,
    this.monthdata,
  });

  factory PostponeData.fromJson(Map<String, dynamic> json) {
    var list = json['monthdata'] as List?;
    List<MonthData> monthList =
        list != null ? list.map((i) => MonthData.fromJson(i)).toList() : [];

    return PostponeData(
      hosuconsultant: json['hosuconsultant'],
      monthname: json['monthname'],
      year: json['year'],
      monthdata: monthList,
    );
  }
}

class MonthData {
  final int? displaytext;
  final int? selected;
  final String? daywisedata;
  final String? date;
  final List<DayData>? data;

  MonthData({
    this.displaytext,
    this.selected,
    this.daywisedata,
    this.date,
    this.data,
  });

  factory MonthData.fromJson(Map<String, dynamic> json) {
    var list = json['data'] as List?;
    List<DayData> dataList =
        list != null ? list.map((i) => DayData.fromJson(i)).toList() : [];

    return MonthData(
      displaytext: json['displaytext'],
      selected: json['selected'],
      daywisedata: json['daywisedata'],
      date: json['date'],
      data: dataList,
    );
  }
}

class DayData {
  final String? key;
  final int? value;
  final String? color;
  final String? bookingtype;

  DayData({
    this.key,
    this.value,
    this.color,
    this.bookingtype,
  });

  factory DayData.fromJson(Map<String, dynamic> json) {
    return DayData(
      key: json['key'],
      value: json['value'],
      color: json['color'],
      bookingtype: json['bookingtype'],
    );
  }
}
