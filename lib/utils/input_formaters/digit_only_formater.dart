import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class OnlyDigitsFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final newText = newValue.text;

    // Keep only digits
    final filtered = newText.characters.where((char) {
      return RegExp(r'\d').hasMatch(char);
    }).join();

    // Preserve cursor position
    int selectionIndex = newValue.selection.baseOffset;

    // Adjust if text became shorter after filtering
    if (selectionIndex > filtered.length) {
      selectionIndex = filtered.length;
    }

    return TextEditingValue(
      text: filtered,
      selection: TextSelection.collapsed(offset: selectionIndex),
    );
  }
}