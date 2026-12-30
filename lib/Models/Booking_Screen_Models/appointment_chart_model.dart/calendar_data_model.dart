class ChartCalendarData {
  final bool success;
  final int httpstatus;
  final String message;
  final CalendarData data;

  ChartCalendarData({
    required this.success,
    required this.httpstatus,
    required this.message,
    required this.data,
  });

  factory ChartCalendarData.fromJson(Map<String, dynamic> json) {
    return ChartCalendarData(
      success: json['success'],
      httpstatus: json['httpstatus'],
      message: json['message'],
      data: CalendarData.fromJson(json['data']),
    );
  }
}

class CalendarData {
  final int hosuconsultant;
  final String monthname;
  final int year;
  final List<MonthData> monthdata;

  CalendarData({
    required this.hosuconsultant,
    required this.monthname,
    required this.year,
    required this.monthdata,
  });

  factory CalendarData.fromJson(Map<String, dynamic> json) {
    return CalendarData(
      hosuconsultant: json['hosuconsultant'],
      monthname: json['monthname'],
      year: json['year'],
      monthdata: (json['monthdata'] as List)
          .map((e) => MonthData.fromJson(e))
          .toList(),
    );
  }
}

class MonthData {
  final int displayvalue;
  final String date;
  final String displaytext;
  final bool selected;
  final bool holiday;
  final bool consultation;
  final int? bookingcount;

  MonthData({
    required this.displayvalue,
    required this.date,
    required this.displaytext,
    required this.selected,
    required this.holiday,
    required this.consultation,
    this.bookingcount,
  });

  factory MonthData.fromJson(Map<String, dynamic> json) {
    return MonthData(
      displayvalue: json['displayvalue'],
      date: json['date'],
      displaytext: json['displaytext'],
      selected: json['selected'],
      holiday: json['holiday'],
      consultation: json['consultation'],
      bookingcount: json['bookingcount'],
    );
  }
}