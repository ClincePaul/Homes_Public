import 'package:flutter/material.dart';

Future<DateTime?> showCustomDatePicker(
  BuildContext context, {
  required DateTime initialDate,
  DateTime? firstDate,
  DateTime? lastDate,
}) {
  return showDatePicker(
    context: context,
    initialDate: initialDate,
    firstDate: firstDate ?? DateTime(2000),
    lastDate: lastDate ?? DateTime(3000),
    builder: (context, child) {
      return Theme(
        data: Theme.of(context).copyWith(
          colorScheme: const ColorScheme.light(
            primary: Colors.blue,
            onPrimary: Colors.white,
            onSurface: Colors.black,
            surface: Colors.white,
          ),
          dialogBackgroundColor: Colors.white,
          datePickerTheme: const DatePickerThemeData(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.zero,
            ),
            elevation: 4,
          ),
        ),
        child: Builder(
          builder: (context) {
            return Material(
              type: MaterialType.transparency,
              child: ClipRRect(
                borderRadius: BorderRadius.zero,
                child: child!,
              ),
            );
          },
        ),
      );
    },
  );
}

