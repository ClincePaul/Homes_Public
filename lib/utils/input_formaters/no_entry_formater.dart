import 'package:flutter/services.dart';

/// Blocks all user input — no typing allowed.
class NoInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    // Always return oldValue → blocks any user typing
    return oldValue;
  }
}