import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:homes/Global_Widgets/Cards/Patient_Card/patient_card_mini/patient_card_helper_op_ip.dart';
import 'package:homes/Global_Widgets/Buttons/floating_action_button/Common_Floatingactionbutton.dart';
import 'package:homes/Global_Widgets/Custom_TextFields/Custom_Textfield.dart';
import 'package:homes/utils/date_converters/Date_Converter.dart';
import 'package:homes/Models/IP_Billing_Models/IP_Patient_Card_Model.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/Models/OP_BillScreen_Models/Patient_Bill_Card_Model.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/Global_Widgets/CustomBottomsheet.dart';
import 'package:homes/Global_Widgets/Custom_TextFields/Advance_Refund_Textfield.dart';
import 'package:homes/utils/date_formaters/min_max_date_formater.dart';
import 'package:homes/utils/input_formaters/digit_only_formater.dart';
import 'package:homes/utils/input_formaters/maximum_value_formater.dart';
import 'package:provider/provider.dart';

void advanceSplitUpSheet({
  required BuildContext context,
  required TextStyle textStyle,
  required TextStyle labelstyle,
  required TextEditingController noOfCourseController,
  required TextEditingController durationGapController,
  required List<TextEditingController> tableRemarksController,
  required List<TextEditingController> tableamountControllers,
  required List<TextEditingController> tabledateControllers,
  required InpatientCardModel? ipPatientData,
  required PatientBillingCardModel? opPatientData,
  required Function(String changeSplitUp) cancelSplitUp,
  required String patientType,
  required LoginModel user,
  required Function(
    List<TextEditingController> tableRemarksController,
    List<TextEditingController> tableamountControllers,
    List<TextEditingController> tabledateControllers,
  ) updateClicked,
}) {
  final FocusNode noOfCourseFocusnode = FocusNode();
  final FocusNode durationGapFocusnode = FocusNode();

  void clearTableFields() {
    tabledateControllers.clear();
    tableamountControllers.clear();
    tableRemarksController.clear();
  }

  final List<FocusNode> dateFocusNodes = [];
  final List<FocusNode> amountFocusNodes = [];
  final List<FocusNode> remarksFocusNodes = [];

  CustomBottomSheet.show(
    context: context,
    headerIcon: Icons.account_balance_wallet,
    headerText: 'Advance Split Up',
    gapbtheadbody: 10,
    onClose: () {
      clearTableFields();

      for (var fn in dateFocusNodes) {
        fn.dispose();
      }
      for (var fn in amountFocusNodes) {
        fn.dispose();
      }
      for (var fn in remarksFocusNodes) {
        fn.dispose();
      }
      noOfCourseController.clear();
      durationGapController.clear();
      cancelSplitUp('no');
      Navigator.pop(context);
    },
    builder: (context, scrollController) {
      return Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
          right: 8,
          top: 0,
        ),
        child: StatefulBuilder(builder: (context, setState) {
          int noOfCourses = int.tryParse(noOfCourseController.text) ?? 0;
          int gapDays = int.tryParse(durationGapController.text) ?? 0;

          bool shouldRegenerate = noOfCourses > 0 &&
              gapDays > 0 &&
              (tabledateControllers.length != noOfCourses ||
                  tabledateControllers.isEmpty);

          if (shouldRegenerate) {
            clearTableFields();

            dateFocusNodes.clear();
            amountFocusNodes.clear();
            remarksFocusNodes.clear();

            // ✅ Regenerate ALL lists
            DateTime currentDate = DateTime.parse(CoreConsts.currentdate);
            for (int i = 0; i < noOfCourses; i++) {
              DateTime date = currentDate.add(Duration(days: gapDays * i));

              tabledateControllers
                  .add(TextEditingController(text: formatDateToDDMMYYYY(date)));
              tableamountControllers
                  .add(TextEditingController()); // ✅ Empty amount

              tableRemarksController
                  .add(TextEditingController()); // ✅ Empty remarks

              dateFocusNodes.add(FocusNode());
              amountFocusNodes.add(FocusNode());
              remarksFocusNodes.add(FocusNode());
            }
          }
          // Make sure lists have the same length as noOfCourses
          while (dateFocusNodes.length < noOfCourses) {
            dateFocusNodes.add(FocusNode());
          }
          while (amountFocusNodes.length < noOfCourses) {
            amountFocusNodes.add(FocusNode());
          }
          while (remarksFocusNodes.length < noOfCourses) {
            remarksFocusNodes.add(FocusNode());
          }

          double calculatedTotal = 0;
          for (var controller in tableamountControllers) {
            double val = double.tryParse(controller.text) ?? 0;
            calculatedTotal += val;
          }

          return Stack(
            children: [
              SingleChildScrollView(
                scrollDirection: Axis.vertical,
                child: Column(
                  children: [
                    const SizedBox(height: 10),
                    if(ipPatientData != null || opPatientData != null)
                     Padding(
                padding: const EdgeInsets.only(left: 8, right: 8, top: 12),
                child: showPatientCardOpIp(
                  user: user,
                  patientType: patientType,
                  ipPatientData: ipPatientData,
                  opPatientData: opPatientData,
                  showPatientInfo: false,
                  showpatientHistory: false,
                  showBlockScreen: false,
                  showUnblockScreen: false,
                  whichScreen: 'Advance/Refund',
                  clearAfterBlock: () {
                     
                  },
                  dobNotDefinedCloseDialogue: () {
                    
                  },
                ),
              ),
               const SizedBox(height: 15),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        RefNumberTextField(
                          height: 38,
                          isEditable: true,
                          controller: noOfCourseController,
                          hintText: 'No Of Courses',
                          textStyle: textStyle,
                          labelText: 'No Of Courses :',
                          prefixIcon: Icons.menu_book,
                          labelStyle: labelstyle,
                          focusNode: noOfCourseFocusnode,
                          onsubmitted: (_) {
                            FocusScope.of(context)
                                .requestFocus(durationGapFocusnode);
                            setState(() {}); // update table
                          },
                          inputFormatters: [
                            OnlyDigitsFormatter(),
                            maxValueFormatter(31)
                          ],
                          onChanged: (_) {
                            setState(
                                () {}); // ✅ Just rebuild - no generateTable needed
                          },
                        ),
                        const SizedBox(width: 5),
                        RefNumberTextField(
                          height: 38,
                          borderColor: Colors.blueGrey.shade700,
                          isEditable: true,
                          focusNode: durationGapFocusnode,
                          controller: durationGapController,
                          hintText: 'Interval (Days)',
                          prefixIcon: Icons.calendar_month,
                          textStyle: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            color: Color.fromARGB(255, 6, 87, 9),
                          ),
                          labelText: 'Interval (Days) :',
                          labelStyle: labelstyle,
                          inputFormatters: [
                            

                            OnlyDigitsFormatter(),
                            LengthLimitingTextInputFormatter(3),
                          ],
                          onChanged: (_) {
                            clearTableFields();
                            setState(
                                () {}); // ✅ Just rebuild - no generateTable needed
                          },
                        ),
                      ],
                    ),

                    // Table
                    noOfCourses > 0 && gapDays > 0
                        ? Padding(
                            padding: const EdgeInsets.only(
                              left: 8,
                              bottom: 50,
                              top: 15,
                            ),
                            child: Table(
                              border:
                                  TableBorder.all(color: Colors.grey.shade400),
                              columnWidths: const {
                                0: FlexColumnWidth(2), // Date
                                1: FlexColumnWidth(2), // Amount
                                2: FlexColumnWidth(3), // Remarks
                              },
                              children: [
                                // Header Row
                                TableRow(
                                  decoration:
                                      BoxDecoration(color: Colors.grey.shade50),
                                  children: const [
                                    Padding(
                                      padding:
                                          EdgeInsets.only(top: 3, bottom: 3),
                                      child: Text('Date',
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                              fontWeight: FontWeight.w600,
                                              fontSize: 12)),
                                    ),
                                    Padding(
                                      padding: EdgeInsets.only(
                                          top: 3, bottom: 3, right: 6),
                                      child: Text('Amount',
                                          textAlign: TextAlign.end,
                                          style: TextStyle(
                                              fontWeight: FontWeight.w600,
                                              fontSize: 12)),
                                    ),
                                    Padding(
                                      padding: EdgeInsets.only(
                                          top: 3, bottom: 3, left: 6),
                                      child: Text('Remarks',
                                          style: TextStyle(
                                              fontWeight: FontWeight.w600,
                                              fontSize: 12)),
                                    ),
                                  ],
                                ),
                                // Data Rows - ✅ NOW 100% SAFE
                                for (int i = 0; i < noOfCourses; i++)
                                  TableRow(
                                    children: [
                                      Padding(
                                          padding: const EdgeInsets.all(4.0),
                                          child: CustomTextField(
                                            focusNode: dateFocusNodes[i],
                                            label: 'Date',
                                            controller: tabledateControllers[i],
                                            contentpadding:
                                                const EdgeInsets.symmetric(
                                                    horizontal: 6,
                                                    vertical: 12),
                                            textAlign: TextAlign.center,
                                            textFontWeight: FontWeight.bold,
                                            textfontsize: 14,
                                            inputFormatters: [
                                              MinMaxDateFormatter(
                                                minDate: null, // optional
                                                maxDate: null, // optional
                                              ),
                                            ],
                                            onSubmitted: (_) {
                                              if (i < noOfCourses - 1) {
                                                FocusScope.of(context)
                                                    .requestFocus(
                                                        dateFocusNodes[i + 1]);
                                              } else {
                                                dateFocusNodes[i]
                                                    .unfocus(); // last row
                                              }
                                            },
                                          )),
                                      Padding(
                                        padding: const EdgeInsets.all(4.0),
                                        child: CustomTextField(
                                          focusNode: amountFocusNodes[i],
                                          label: 'Amount (Rs)',
                                          controller: tableamountControllers[i],
                                          contentpadding:
                                              const EdgeInsets.symmetric(
                                                  horizontal: 6, vertical: 12),
                                          textAlign: TextAlign.right,
                                          textFontWeight: FontWeight.bold,
                                          textfontsize: 14,
                                          labelAlignment: Alignment.centerRight,
                                          inputFormatters: [
                                            FilteringTextInputFormatter
                                                .digitsOnly,
                                            maxValueFormatter(100000000000)
                                          ],
                                          onChanged: (_) {
                                            setState(
                                                () {}); // ✅ Safe live update
                                          },
                                          onSubmitted: (_) {
                                            if (i < noOfCourses - 1) {
                                              FocusScope.of(context)
                                                  .requestFocus(
                                                      amountFocusNodes[i + 1]);
                                            } else {
                                              amountFocusNodes[i]
                                                  .unfocus(); // last row
                                            }
                                          },
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.all(4.0),
                                        child: CustomTextField(
                                          focusNode: remarksFocusNodes[i],
                                          label: 'Remarks',
                                          controller: tableRemarksController[i],
                                          contentpadding:
                                              const EdgeInsets.symmetric(
                                                  horizontal: 6, vertical: 12),
                                          textAlign: TextAlign.left,
                                          textFontWeight: FontWeight.bold,
                                          textfontsize: 12,
                                          onSubmitted: (_) {
                                            if (i < noOfCourses - 1) {
                                              FocusScope.of(context)
                                                  .requestFocus(
                                                      remarksFocusNodes[i + 1]);
                                            } else {
                                              remarksFocusNodes[i]
                                                  .unfocus(); // last row
                                            }
                                          },
                                        ),
                                      ),
                                    ],
                                  ),

                                // ✅ TOTAL ROW (separate row)
                                TableRow(
                                  decoration: BoxDecoration(
                                    color: Colors.grey.shade200,
                                  ),
                                  children: [
                                    // Date column
                                    const SizedBox(),

                                    // Amount column
                                    Padding(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 6, horizontal: 6),
                                      child: Text(
                                        '₹ ${calculatedTotal.round()}',
                                        textAlign: TextAlign.end,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 18,
                                          color: Color.fromARGB(255, 5, 82, 7),
                                        ),
                                      ),
                                    ),

                                    // Remarks column
                                    const SizedBox(),
                                  ],
                                ),
                              ],
                            ),
                          )
                        : const SizedBox(),
                  ],
                ),
              ),
              Positioned(
                  bottom: 16,
                  right: 10,
                  child: commonFloatingActionButton(
                      context: context,
                      height: 40,
                      width: 60,
                      herotag: 'Update',
                      buttonTextFontSize: 11,
                      SizedBoxheight_between_topicon_and_text: 0,
                      buttonname: 'Update',
                      topicon: Icons.save,
                      topiconsize: 20,
                      buttoncolor:
                          Provider.of<ColorNotifier>(context).selectedColor,
                      onPressed: () {
                        updateClicked(
                          tabledateControllers,
                          tableamountControllers,
                          tableRemarksController,
                        );

                        Navigator.pop(context);
                      })),
            ],
          );
        }),
      );
    },
  );
}
