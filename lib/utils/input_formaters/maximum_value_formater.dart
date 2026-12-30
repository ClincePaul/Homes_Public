import 'package:flutter/services.dart';

TextInputFormatter maxValueFormatter(int maxValue) {
  return TextInputFormatter.withFunction((oldValue, newValue) {
    // Allow empty input
    if (newValue.text.isEmpty) return newValue;

    // Only digits
    final int? value = int.tryParse(newValue.text);
    if (value == null) return oldValue;

    // Check max value
    if (value > maxValue) return oldValue;

    return newValue;
  });
}
