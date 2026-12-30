import 'package:flutter/services.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';

class DateInputFormatter extends TextInputFormatter {
 final DateTime today = DateTime.tryParse(CoreConsts.currentdate) ?? DateTime(2000, 1, 1);

  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    String digits = newValue.text.replaceAll(RegExp(r'\D'), '');

    if (digits.length > 8) {
      digits = digits.substring(0, 8);
    }

    StringBuffer buffer = StringBuffer();
    int selectionOffset = newValue.selection.baseOffset;

    int used = 0;
    for (int i = 0; i < digits.length; i++) {
      buffer.write(digits[i]);
      used++;
      if ((used == 2 || used == 4) && used != digits.length) {
        buffer.write('/');
        if (i < selectionOffset) selectionOffset++;
      }
    }

    String formatted = buffer.toString();

    // Partial validation
    try {
      final parts = formatted.split('/');

      // Day check (1-31)
      if (parts.length >= 1 && parts[0].length == 2) {
        final day = int.parse(parts[0]);
        if (day < 1 || day > 31) return oldValue;
      }

      // Month check (1-12)
      if (parts.length >= 2 && parts[1].length == 2) {
        final month = int.parse(parts[1]);
        if (month < 1 || month > 12) return oldValue;
      }

      // Full date check (not in future)
      if (parts.length == 3 &&
          parts[0].length == 2 &&
          parts[1].length == 2 &&
          parts[2].length == 4) {
        final day = int.parse(parts[0]);
        final month = int.parse(parts[1]);
        final year = int.parse(parts[2]);

        final inputDate = DateTime(year, month, day);
        final todayDate = DateTime(today.year, today.month, today.day);

        if (inputDate.isAfter(todayDate)) return oldValue;
      }
    } catch (_) {
      return oldValue;
    }

    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(
        offset: selectionOffset.clamp(0, formatted.length),
      ),
    );
  }
}
