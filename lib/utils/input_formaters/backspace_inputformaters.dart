import 'package:flutter/services.dart';

class BackspaceSyncFormatter extends TextInputFormatter {
  final VoidCallback onCleared;
  final bool? dontallowsingleCharacter;

  BackspaceSyncFormatter({
    required this.onCleared,
    this.dontallowsingleCharacter,
  });

  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue,
      TextEditingValue newValue,
  ) {
    final int oldLength = oldValue.text.length;
    final int newLength = newValue.text.length;

    // Calculate how many characters were deleted
    final int deletedChars = oldLength - newLength;

    // If any deletion happened → allow
    if (deletedChars > 0) {
      // If fully cleared → trigger callback
      if (newValue.text.isEmpty) {
        onCleared();
      }

      // If dontallowsingleCharacter is true and only 1 character remains → clear
      if (dontallowsingleCharacter == true && newValue.text.length == 1) {
        onCleared();
        return const TextEditingValue(text: '');
      }

      return newValue;
    }

    // Block all insertions or replacement
    return oldValue;
  }
}