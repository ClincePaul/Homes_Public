import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:homes/Global_Widgets/Buttons/Custom_Button.dart';
import 'package:homes/Global_Widgets/Custom_TextFields/Advance_Refund_Textfield.dart';
import 'package:homes/utils/input_formaters/backspace_inputformaters.dart';

class ReportHeaderFields extends StatelessWidget {
  final TextEditingController reportTypeController;
  final TextEditingController patientIdController;
  final VoidCallback onReportTap;
  final VoidCallback onRefreshTap;

  ReportHeaderFields({
    super.key,
    required this.reportTypeController,
    required this.patientIdController,
    required this.onReportTap,
    required this.onRefreshTap,
    // default grey
  });
  final TextStyle labelStyle = const TextStyle(
    fontSize: 11,
    color: Color(0xFF455A64),
    fontWeight: FontWeight.w500,
  );
  final TextStyle textStyle = const TextStyle(
    fontSize: 12,
    color: Colors.black,
    fontWeight: FontWeight.bold,
  );
  final TextStyle hintStyle = const TextStyle(
    fontSize: 11,
    color: Colors.grey,
    fontWeight: FontWeight.w400,
  );
  final Color borderColor = const Color(0xFF616161);
  final double textfieldheight = 34;
  final FocusNode _reportFocusNode = FocusNode();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          RefNumberTextField(
            height: textfieldheight,
            isEditable: true,
            enableTap: true,
            hintText: 'Report', // Pass custom hint text
            focusNode: _reportFocusNode,
            hintStyle: hintStyle,
            controller: reportTypeController,
            labelText: 'Report',
            labelStyle: labelStyle,
            textStyle: textStyle,
            prefixIcon: Icons.description,
            suffixIcon: Icons.arrow_drop_down,
            suffixiconSize: 26,
            borderColor: borderColor,
            inputFormatters: [
              BackspaceSyncFormatter(
                dontallowsingleCharacter: true,
                onCleared: () async {
                  FocusManager.instance.primaryFocus?.unfocus();
                  await Future.delayed(
                      Duration.zero); // ensures focus cycle breaks
                  onRefreshTap();
                },
              ),
            ],
            onTap: () async {
              onReportTap();
            },
          ),
          RefNumberTextField(
            height: textfieldheight,
            isEditable: reportTypeController.text.isEmpty ? false : true,
            hintText: 'Patient ID...', // Pass custom hint text
            hintStyle: hintStyle,
            controller: patientIdController,
            labelText: 'Patient ID',
            labelStyle: labelStyle,
            textStyle: textStyle,
            prefixIcon: FontAwesomeIcons.userTie,
            prefixIconColor: reportTypeController.text.isEmpty
                ? Colors.grey.shade300
                : Colors.black,
            borderColor: borderColor,
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
            ],
          ),
          const SizedBox(
            width: 8,
          ),
          Padding(
            padding: const EdgeInsets.only(top: 20),
            child: CustomButton(
                icon: Icons.refresh,
                text: 'Refresh',
                fontSize: 11,
                buttonSize: const Size(75, 34),
                backgroundColor: Colors.grey.shade100,
                borderColor: Colors.black12,
                textColor: Colors.black,
                iconcolor: Colors.black,
                padding:
                    const EdgeInsets.only(left: 1, right: 1, top: 0, bottom: 0),
                onPressed: () {
                  onRefreshTap();
                }),
          ),
          const SizedBox(
            width: 8,
          ),
        ],
      ),
    );
  }
}
