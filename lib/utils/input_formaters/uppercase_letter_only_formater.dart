import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Allows letters (auto-uppercase), space, dot, and backslash only
class UppercaseLettersWithSpecialFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final newText = newValue.text;

    // Filter + uppercase
    final filtered = newText
        .toUpperCase()
        .characters
        .where((char) {
          return RegExp(r'[A-Z]').hasMatch(char) ||
              char == ' ' ||
              char == '.' ||
              char == '/';
        })
        .join();

    // Calculate new cursor position
    int selectionIndex = newValue.selection.baseOffset;

    // Prevent overflow if text got shorter after filtering
    if (selectionIndex > filtered.length) {
      selectionIndex = filtered.length;
    }

    return TextEditingValue(
      text: filtered,
      selection: TextSelection.collapsed(offset: selectionIndex),
    );
  }
}


// class SafeUpperCaseTextFormatter extends TextInputFormatter {
//   @override
//   TextEditingValue formatEditUpdate(
//       TextEditingValue oldValue, TextEditingValue newValue) {
//     final upper = newValue.text.toUpperCase();
//     return TextEditingValue(
//       text: upper,
//       selection: newValue.selection,
//     );
//   }
// }
