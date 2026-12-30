import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/Common_Print/Advance_print_helper.dart';
import 'package:homes/Models/Login_Screen_Model.dart';

Widget buildOpIpReportTableCell(
  String text, {
  Alignment alignment = Alignment.centerLeft,
  bool isHeader = false,
  Color? bgColor,
  required double width,
  Color? textColor,
}) {
  return Container(
    width: width,
    padding: EdgeInsets.symmetric(
      horizontal: 8,
      vertical: isHeader ? 5 : 12,
    ),
    alignment: alignment,
    decoration: BoxDecoration(
      border: Border.all(
        color: Colors.grey.shade300,
        width: 0.8,
      ),
      color: bgColor ?? (isHeader ? Colors.grey.shade100 : Colors.white),
    ),
    child: SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Text(
        text,
        style: TextStyle(
            fontWeight: isHeader ? FontWeight.w500 : FontWeight.bold,
            fontSize: isHeader ? 11 : 12,
            color: textColor ?? Colors.black),
      ),
    ),
  );
}

//===============================================================================================
Widget buildCheckboxCell({
  bool isChecked = false,
  Color? bgColor,
  required double width,
}) {
  return Container(
      width: width,
      padding: const EdgeInsets.all(12),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        border: Border.all(
          color: Colors.grey.shade300,
          width: 0.8,
        ),
        color: bgColor ?? Colors.white,
      ),
      child: Container(
          width: 16,
          height: 16,
          decoration: BoxDecoration(
            color: isChecked ? Colors.green : Colors.red,
            border: Border.all(
              color: isChecked ? Colors.green : Colors.red,
              width: 2,
            ),
            borderRadius: BorderRadius.circular(0),
          ),
          child: isChecked
              ? const Icon(
                  Icons.check,
                  size: 12,
                  color: Colors.white,
                )
              : const Icon(
                  Icons.horizontal_rule,
                  size: 12,
                  color: Colors.white,
                )));
}

//=======================================for print========================================
Widget buildPrintCell({
  Color? bgColor,
  required double width,
  required bool showbutton,
  required int printCode,
  required LoginModel user,
  required BuildContext parentcontext,
  required bool printforadvance,
}) {
  return Container(
    width: width,
    padding: const EdgeInsets.all(11),
    alignment: Alignment.center,
    decoration: BoxDecoration(
      border: Border.all(
        color: Colors.grey.shade300,
        width: 0.8,
      ),
      color: bgColor ?? Colors.white,
    ),
    child: showbutton
        ? InkWell(
            onTap: () {
              if (printforadvance == true && printCode != 0) {
                commonCodeBasedJspPrinting(
                    location: '',
                    automaticprinting: false,
                    user: user,
                    context: parentcontext,
                    code: printCode,
                    fromAdvance: true);
              } else if (printCode != 0 && printforadvance == false) {
                commonCodeBasedJspPrinting(
                    location: '',
                    automaticprinting: false,
                    user: user,
                    context: parentcontext,
                    code: printCode,
                    fromAdvance: false);
              }
            },
            child: const Icon(
              Icons.remove_red_eye,
              size: 19,
              color: Colors.black54,
            ),
          )
        : const Icon(
            Icons.visibility_off,
            size: 19,
            color: Colors.black12,
          ),
  );
}
