import 'package:flutter/services.dart';


class MinMaxDateFormatter extends TextInputFormatter {
  final DateTime? minDate;
  final DateTime? maxDate;

  MinMaxDateFormatter({this.minDate, this.maxDate});

  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {

    String digits = newValue.text.replaceAll(RegExp(r'[^0-9]'), '');

    if (digits.length > 8) {
      digits = digits.substring(0, 8);
    }

    // 🔹 DAY CHECK (first 2 digits)
    if (digits.length >= 2) {
      int? day = int.tryParse(digits.substring(0, 2));
      if (day == null || day < 1 || day > 31) {
        return oldValue;
      }
    }

    // 🔹 MONTH CHECK (digits 3 & 4)
    if (digits.length >= 4) {
      int? month = int.tryParse(digits.substring(2, 4));
      if (month == null || month < 1 || month > 12) {
        return oldValue;
      }
    }

    String formatted = '';

    if (digits.length >= 1) {
      formatted += digits.substring(0, digits.length >= 2 ? 2 : digits.length);
    }

    if (digits.length >= 3) {
      formatted += '/' +
          digits.substring(2, digits.length >= 4 ? 4 : digits.length);
    }

    if (digits.length >= 5) {
      formatted += '/' +
          digits.substring(4, digits.length >= 8 ? 8 : digits.length);
    }

    // 🔹 FULL DATE VALIDATION
    if (digits.length == 8) {
      final day = int.parse(digits.substring(0, 2));
      final month = int.parse(digits.substring(2, 4));
      final year = int.parse(digits.substring(4, 8));

      DateTime? enteredDate;

      try {
        enteredDate = DateTime(year, month, day);

        // Prevent invalid dates like 31/02/2024
        if (enteredDate.day != day ||
            enteredDate.month != month ||
            enteredDate.year != year) {
          return oldValue;
        }
      } catch (_) {
        return oldValue;
      }

      if (minDate != null && enteredDate.isBefore(minDate!)) {
        return oldValue;
      }

      if (maxDate != null && enteredDate.isAfter(maxDate!)) {
        return oldValue;
      }
    }

    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
  }
}
