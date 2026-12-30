import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:homes/View/dynamic_report_Folder/view/dynamic_report_form/dynamic_report_field_types/report_text_field_config.dart';
import 'package:homes/utils/input_formaters/backspace_inputformaters.dart';
import 'package:homes/utils/input_formaters/uppercase_letter_only_formater.dart';

class DynamicFieldTypes {
  static const String date = 'date';
  static const String dropdown = 'dropdown';
  static const String text = 'text';
  static const String number = 'number';
  static const String none = '';
}

DynamicIconConfig fetchIconsForDynamicReport({
  required String fieldType,
  required VoidCallback onTextFieldCleared
}) {
  switch (fieldType.toLowerCase()) {
    case DynamicFieldTypes.dropdown:
      return DynamicIconConfig(
        icon: Icons.arrow_drop_down_outlined,
        size: 28,
        inputFormatters: [
          BackspaceSyncFormatter(onCleared: () {  
            onTextFieldCleared();
        },)
        ],
      );

    case DynamicFieldTypes.date:
      return const DynamicIconConfig(
        icon: Icons.calendar_month,
        size: 20,
      );

    case DynamicFieldTypes.text:
      return DynamicIconConfig(
        icon: Icons.text_fields,
        size: 18,
         inputFormatters: [
          UppercaseLettersWithSpecialFormatter()
        ],
      );

    case DynamicFieldTypes.number:
      return DynamicIconConfig(
        icon: Icons.pin,
        size: 18,
        inputFormatters: [
          FilteringTextInputFormatter.digitsOnly,
        ],
      );

    case DynamicFieldTypes.none:
      return const DynamicIconConfig(
        icon: Icons.edit_square,
        size: 18,
      );

    default:
      return const DynamicIconConfig(
        icon: Icons.edit_square,
        size: 18,
      );
  }
}
