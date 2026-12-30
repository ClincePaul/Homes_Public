
import 'package:homes/Global_Widgets/notifications/core_consts.dart';

class DateArryModel {
  int keyId;
  DateTime tokenDate;
  String displayText;
  int displayValue;
  bool selected;
  bool holiday;
  bool consultation;
  bool admission;

  // Variables to store day, month, and year
  int? day;
  int? month;
  int? year;

  DateArryModel({
    required this.keyId,
    required this.tokenDate,
    required this.displayText,
    required this.displayValue,
    required this.selected,
    required this.holiday,
    required this.consultation,
    required this.admission,
    this.day,
    this.month,
    this.year,
  });

  factory DateArryModel.fromJson(Map<String, dynamic> json) {
    DateTime? parsedDate;
    if (json['tokendate'] != null) {
      parsedDate = DateTime.tryParse(json['tokendate']);
    }

    return DateArryModel(
      keyId: json['keyid'] ?? 0,
      tokenDate: parsedDate ?? DateTime.parse(CoreConsts.currentdate),
      displayText: json['displaytext'] ?? '',
      displayValue: json['displayvalue'] ?? 0,
      selected: json['selected'] ?? false,
      holiday: json['holiday'] ?? false,
      consultation: json['consultation'] ?? false,
      admission: json['admission'] ?? false,
      day: parsedDate?.day,
      month: parsedDate?.month,
      year: parsedDate?.year,
    );
  }
}
