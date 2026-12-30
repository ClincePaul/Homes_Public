import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/Buttons/Custom_Button.dart';
import 'package:homes/Global_Widgets/Date_Pickers/Scrolling_DatePicker.dart';
import 'package:homes/Global_Widgets/Dialogue_Boxes/Big_Dialoguebox.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/theme/base/app_fontsize.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

Widget footerindicator(BuildContext context) {
  return Container(
    height: 42,
    color: Colors.grey.shade200,
    child: Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Padding(
          padding:
              const EdgeInsets.only(left: 10, right: 10, top: 3, bottom: 3),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    height: MediaQuery.of(context).size.width < 600 ? 10 : 12,
                    width: MediaQuery.of(context).size.width < 600 ? 10 : 12,
                    color: const Color.fromARGB(255, 0, 112, 169),
                  ),
                  const SizedBox(
                    width: 5,
                  ),
                  Text(
                    'Cash bills',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.blueGrey.shade700,
                      fontStyle: FontStyle.italic,
                      fontSize: FontSizes.body(context) - 1,
                    ),
                  ),
                ],
              ),
              const SizedBox(
                height: 3,
              ),
              Row(
                children: [
                  Container(
                    height: MediaQuery.of(context).size.width < 600 ? 10 : 12,
                    width: MediaQuery.of(context).size.width < 600 ? 10 : 12,
                    color: const Color.fromARGB(255, 169, 0, 113),
                  ),
                  const SizedBox(
                    width: 5,
                  ),
                  Text(
                    'Credit bills',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.blueGrey.shade700,
                      fontStyle: FontStyle.italic,
                      fontSize: FontSizes.body(context) - 1,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const Spacer(),
        Padding(
          padding:
              const EdgeInsets.only(left: 10, top: 3, bottom: 3, right: 10),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Row(
                children: [
                  Container(
                    height: MediaQuery.of(context).size.width < 600 ? 10 : 12,
                    width: MediaQuery.of(context).size.width < 600 ? 10 : 12,
                    color: const Color.fromARGB(255, 19, 148, 23),
                  ),
                  const SizedBox(
                    width: 5,
                  ),
                  Text(
                    'Active bills',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.blueGrey.shade700,
                      fontStyle: FontStyle.italic,
                      fontSize: FontSizes.body(context) - 1,
                    ),
                  ),
                ],
              ),
              const SizedBox(
                height: 3,
              ),
              Row(
                children: [
                  Container(
                    height: MediaQuery.of(context).size.width < 600 ? 10 : 12,
                    width: MediaQuery.of(context).size.width < 600 ? 10 : 12,
                    color: Colors.grey,
                  ),
                  const SizedBox(
                    width: 5,
                  ),
                  Text(
                    'Canceled bills ',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.blueGrey.shade700,
                      fontStyle: FontStyle.italic,
                      fontSize: FontSizes.body(context) - 1,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

// below is the common date selection widget used inside the op and ip previous bill section-------------

String? fromDateStr;
String? toDateStr;

Widget buildDateRangePopup({
  required BuildContext context,
  required void Function(bool clear) onCancel,
  required void Function(String fromdate, String todate)
      onApply, // <-- This is the function passed from caller
}) {
  return SlideUpDialog(
    borderColor:
        Provider.of<ColorNotifier>(context, listen: false).selectedColor,
    borderWidth: 5,
    height: 248,
    width: 320,
    children: [
      const SizedBox(height: 5),
      Padding(
        padding: const EdgeInsets.only(left: 10, top: 5),
        child: Align(
          alignment: Alignment.topLeft,
          child: Text(
            "Specify Date Interval",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.black,
              fontSize: FontSizes.body(context),
            ),
          ),
        ),
      ),
      const SizedBox(
        height: 4,
      ),
      Padding(
        padding: const EdgeInsets.only(left: 40, right: 40),
        child: Divider(
          thickness: 1,
          color: Colors.blueGrey.shade200,
        ),
      ),
      const SizedBox(
        height: 7,
      ),
      Padding(
        padding: const EdgeInsets.only(top: 4, bottom: 4, left: 12, right: 12),
        child: StatefulBuilder(
          builder: (BuildContext context, StateSetter setModalState) {
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                GestureDetector(
                  onTap: () async {
                    final picked = await CustomDatePicker.show(
                      context,
                      initialDate: DateTime.parse(CoreConsts.currentdate),
                      firstDate: DateTime(1900),
                      lastDate: DateTime(6000),
                    );

                    if (picked != null) {
                      setModalState(() {
                        fromDateStr = DateFormat('dd/MM/yyyy').format(picked);
                      });
                    }
                  },
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    margin: const EdgeInsets.only(bottom: 10),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey),
                      borderRadius: BorderRadius.circular(3),
                    ),
                    child: Text(
                      fromDateStr != null
                          ? 'From: $fromDateStr'
                          : 'Select Start Date',
                      style: TextStyle(
                          fontSize: FontSizes.body(context),
                          fontWeight: FontWeight.bold,
                          color: Colors.blueGrey.shade800),
                    ),
                  ),
                ),
                const SizedBox(
                  height: 4,
                ),
                GestureDetector(
                  onTap: () async {
                    final picked = await CustomDatePicker.show(
                      context,
                      initialDate: DateTime.parse(CoreConsts.currentdate),
                      firstDate: DateTime(1900),
                      lastDate: DateTime(6000),
                    );

                    if (picked != null) {
                      setModalState(() {
                        toDateStr = DateFormat('dd/MM/yyyy').format(picked);
                      });
                    }
                  },
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey),
                      borderRadius: BorderRadius.circular(3),
                    ),
                    child: Text(
                      toDateStr != null ? 'To: $toDateStr' : 'Select End Date',
                      style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: FontSizes.body(context),
                          color: Colors.blueGrey.shade800),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CustomButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                        fromDateStr = '';
                        toDateStr = '';
                        onCancel(false);
                      },
                      text: 'Cancel',
                      padding: const EdgeInsets.only(left: 7, right: 10),
                      icon: Icons.arrow_back_outlined,
                      backgroundColor: Colors.blueGrey.shade300,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(0)),
                      fontSize: FontSizes.body(context),
                    ),
                    CustomButton(
                      onPressed: () {
                        Navigator.of(context).pop();

                        if (fromDateStr != null && toDateStr != null) {
                          onApply(fromDateStr!, toDateStr!);
                        } else {
                          debugLog('Date(s) not selected');
                        }
                      },
                      text: 'Apply',
                      icon: Icons.backup_rounded,
                      iconSize: 18,
                      backgroundColor:
                          Provider.of<ColorNotifier>(context, listen: false)
                              .selectedColor,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(0)),
                      fontSize: FontSizes.body(context),
                    ),
                  ],
                )
              ],
            );
          },
        ),
      ),
    ],
  );
}
