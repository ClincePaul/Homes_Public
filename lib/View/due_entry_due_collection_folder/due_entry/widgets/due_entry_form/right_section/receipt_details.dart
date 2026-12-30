import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:homes/Global_Widgets/CustomBottomsheet.dart';
import 'package:homes/Global_Widgets/Custom_TextFields/Advance_Refund_Textfield.dart';
import 'package:homes/Global_Widgets/No_to_WordConverter.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/Models/Due_Models/Due_Search_Model.dart';
import 'package:homes/View/due_entry_due_collection_folder/due_entry/widgets/due_entry_form/right_section/due_table.dart';
import 'package:homes/View/due_entry_due_collection_folder/due_entry/widgets/due_entry_form/form_controllers.dart';
import 'package:homes/utils/date_converters/Date_Converter.dart';
import 'package:homes/utils/input_formaters/no_entry_formater.dart';

class ReceiptDetails extends StatefulWidget {
  final DueEntryFormControllers controllers;
  final PatientDetail? patientSearchedDetails;
  const ReceiptDetails(
      {super.key,
      required this.controllers,
      required this.patientSearchedDetails});

  @override
  State<ReceiptDetails> createState() => _ReceiptDetailsState();
}

class _ReceiptDetailsState extends State<ReceiptDetails> {
  final TextStyle _labelStyle = const TextStyle(
      fontSize: 10.3, color: Color(0xFF455A64), fontWeight: FontWeight.w500);

  final TextStyle _textStyle = const TextStyle(
    fontSize: 13, // Customize text font size inside the TextField
    color: Colors.black87, // Customize color
    fontWeight: FontWeight.bold, // Customize text weight
  );

  final TextStyle hintStyle = const TextStyle(
      fontSize: 10, color: Color(0xFF455A64), fontWeight: FontWeight.w400);

  final Color borderColor = Colors.black54;
  DueDetail? dueData;

  void _validateDueAmount(String value) {
    final amount =
        double.tryParse(widget.controllers.amountController.text) ?? 0;

    final due = double.tryParse(value) ?? 0;

    if (due > amount) {
      widget.controllers.dueController.text = amount.toStringAsFixed(0);

      widget.controllers.dueController.selection = TextSelection.collapsed(
        offset: widget.controllers.dueController.text.length,
      );
    }

    _onDueControllerChanged();
  }

  void _onDueControllerChanged() {
    String amountText = widget.controllers.dueController.text;

    if (amountText.isNotEmpty) {
      double? amount = double.tryParse(amountText);

      if (amount != null) {
        String words = convertToWords(amount.toInt());
        setState(() {
          widget.controllers.dueAmountInWords.value = words;
        });
      } else {
        setState(() {
          widget.controllers.dueAmountInWords.value = '';
        });
      }
    } else {
      setState(() {
        widget.controllers.dueAmountInWords.value = '';
      });
    }
  }

  void _showRecDialog() {
    final dueDetails = widget.patientSearchedDetails?.dueDetails ?? [];
    if (dueDetails.isNotEmpty) {
      CustomBottomSheet.show(
        headerIcon: Icons.request_quote,
        headerText: 'Rec# No',
        context: context,
        onClose: () {
          Navigator.pop(context);
        },
        backgroundColor: Colors.white,
        builder: (context, ScrollController) => FractionallySizedBox(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: DueDetailsPlutoTable(
              dueDetails: dueDetails,
              getbillrefno: (data) {
                widget.controllers.recNoController.text =
                    data.billReferenceNo.toString();
                widget.controllers.amountController.text =
                    data.totalAmount.round().toString();
                widget.controllers.dateController.text =
                    formatDateToDDMMYYYY(data.billDate);
                widget.controllers.personController.text = data.entryUserId;
                dueData = data;
                widget.controllers.selectedBillType.value = data.billType;
              },
            ),
          ),
        ),
      );
    } else {
      if (context.mounted) {
        CoreConsts().showCustomSnackBar(
          context: context,
          showCloseIcon: true,
          borderColor: Colors.orange,
          message: "Due Details Unavailable",
          subMessage: "There are no due details available for this patient.",
          color: Colors.orange,
          duration: 4,
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 5, top: 3, bottom: 2),
      child: Column(
        children: [
          SizedBox(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                RefNumberTextField(
                  isEditable: true,
                  enableTap: true,
                  requiredMark: true,
                  hintText: 'Rec# No', // Pass custom hint text
                  controller: widget.controllers.recNoController,
                  labelText: 'Rec# No:',
                  labelStyle: _labelStyle,
                  textStyle: _textStyle,
                  borderColor: widget.controllers.recNoController.text.isEmpty
                      ? Colors.red
                      : borderColor,
                  prefixIconColor:
                      widget.controllers.recNoController.text.isEmpty
                          ? Colors.red
                          : null,
                  prefixIcon: Icons.arrow_drop_down,
                  size: 28,
                  hintStyle: hintStyle,
                  onTap: () {
                    _showRecDialog();
                  },
                  inputFormatters: [NoInputFormatter()],
                ),
                RefNumberTextField(
                  isEditable: true,
                  hintText: 'Amount', // Pass custom hint text
                  controller: widget.controllers.amountController,
                  labelText: 'Amount:',
                  labelStyle: _labelStyle,
                  textStyle: _textStyle.copyWith(
                      color: const Color.fromARGB(255, 214, 8, 26)),
                  borderColor: widget.controllers.amountController.text.isEmpty
                      ? Colors.red
                      : borderColor,
                  prefixIcon: Icons.currency_rupee,
                  hintStyle: hintStyle,
                  requiredMark: true,
                  prefixIconColor: const Color.fromARGB(255, 214, 8, 26),
                  size: 16,
                  inputFormatters: [NoInputFormatter()],
                ),
                RefNumberTextField(
                  isEditable: true,
                  hintText: 'Due', // Pass custom hint text
                  controller: widget.controllers.dueController,
                  labelText: 'Due:',
                  labelStyle: _labelStyle,
                  textStyle: _textStyle,
                  borderColor: widget.controllers.dueController.text.isEmpty
                      ? Colors.red
                      : borderColor,
                  prefixIconColor: widget.controllers.dueController.text.isEmpty
                      ? Colors.red
                      : null,
                  prefixIcon: Icons.pending_actions,
                  hintStyle: hintStyle,
                  requiredMark: true,
                  onChanged: (value) {
                    _validateDueAmount(value);
                  },
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*')),
                  ],
                ),
              ],
            ),
          ),
          Padding(
            padding:
                const EdgeInsets.only(top: 3, bottom: 1, right: 2, left: 2),
            child: Align(
                alignment: AlignmentGeometry.bottomRight,
                child: ValueListenableBuilder<String>(
                  valueListenable: widget.controllers.dueAmountInWords,
                  builder: (context, words, child) {
                    return Text(
                      'Rs: $words',
                      style: _labelStyle,
                      overflow: TextOverflow.ellipsis,
                    );
                  },
                )),
          )
        ],
      ),
    );
  }
}
