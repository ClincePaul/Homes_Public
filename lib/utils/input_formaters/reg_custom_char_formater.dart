
import 'package:flutter/services.dart';
class CustomCharFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    final text = newValue.text;

    final buffer = StringBuffer();
    int newCursorPosition = newValue.selection.baseOffset;
    int removedBeforeCursor = 0;

    for (int i = 0; i < text.length; i++) {
      final char = text[i];
      bool isValid = false;

      // Allow dot or slash only at 3rd position (index 2)
      if (i == 2 && (char == '.' || char == '/')) {
        isValid = true;
      }
      // Allow letters everywhere else
      else if (RegExp(r'[a-zA-Z]').hasMatch(char)) {
        isValid = true;
      }

      if (isValid) {
        buffer.write(char);
      } else {
        // Track removed chars before cursor
        if (i < newValue.selection.baseOffset) {
          removedBeforeCursor++;
        }
      }
    }

    final filteredText = buffer.toString();

    // Adjust cursor position properly
    int selectionIndex = newCursorPosition - removedBeforeCursor;

    if (selectionIndex < 0) selectionIndex = 0;
    if (selectionIndex > filteredText.length) {
      selectionIndex = filteredText.length;
    }

    return TextEditingValue(
      text: filteredText,
      selection: TextSelection.collapsed(offset: selectionIndex),
    );
  }
}