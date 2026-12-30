import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/Dialogue_Boxes/Big_Dialoguebox.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:homes/constants/color_consts.dart';
import 'package:homes/theme/base/app_fontsize.dart';
import 'package:provider/provider.dart';

// import your required files here

void showCancellationDialog({
  required BuildContext context,
  required Map<String, dynamic> detail,
}) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return SlideUpDialog(
        borderColor:
            Provider.of<ColorNotifier>(context, listen: false).selectedColor,
        borderWidth: 3,
        height: 260,
        width: 450,
        backgroundcolor: ColorConstants.dialogueboxcolor,
        children: [
          const SizedBox(height: 10),

          Text(
            'Cancellation Details',
            style: TextStyle(
              fontSize: FontSizes.subHeading(context),
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: Divider(
              thickness: 1,
              color: Colors.blueGrey.shade200,
            ),
          ),

          // TABLE
          Padding(
            padding: const EdgeInsets.all(12),
            child: Table(
              border: TableBorder.all(
                color: Colors.blueGrey.shade100,
                width: 1,
              ),
              columnWidths: const {
                0: FlexColumnWidth(1),
                1: FlexColumnWidth(1),
              },
              children: [
                TableRow(
                  decoration:
                      BoxDecoration(color: Colors.grey.shade100),
                  children: [
                    _tableHeader("User ID", context, Alignment.centerRight),
                    _tableHeader("Date", context, Alignment.center),
                  ],
                ),
                TableRow(
                  children: [
                    _tableValue(
                      detail['canceluserid']?.toString() ?? '-',
                      context,
                      Alignment.centerRight,
                    ),
                    _tableValue(
                      detail['canceldate'] ?? '-',
                      context,
                      Alignment.center,
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 3),

          Align(
            alignment: Alignment.centerLeft,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Text(
                "Reason",
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: Colors.blueGrey.shade800,
                  fontSize: 12,
                ),
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(12),
            child: Container(
              width: double.infinity,
              height: 70,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.blueGrey.shade200),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                detail['cancelreason'] ?? 'No reason provided.',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.blueGrey.shade900,
                  fontSize: 12,
                ),
              ),
            ),
          ),
        ],
      );
    },
  );
}




Widget _tableHeader(String text, BuildContext context, Alignment alignment) {
  return Padding(
    padding: const EdgeInsets.all(4),
    child: Align(
      alignment: alignment,
      child: Text(
        text,
        style: TextStyle(
          fontWeight: FontWeight.w500,
          color: Colors.blueGrey.shade700,
          fontSize: FontSizes.body(context) - 1,
        ),
      ),
    ),
  );
}

Widget _tableValue(String text, BuildContext context, Alignment alignment) {
  return Padding(
    padding: const EdgeInsets.all(8),
    child: Align(
      alignment: alignment,
      child: Text(
        text,
        style: TextStyle(
          fontWeight: FontWeight.bold,
          color: Colors.blueGrey.shade900,
          fontSize: FontSizes.body(context),
        ),
      ),
    ),
  );
}