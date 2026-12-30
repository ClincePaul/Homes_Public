import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:homes/Controllers/Block_Controllers/UnBlock_Patient/un_block_save_controller.dart';
import 'package:homes/Global_Widgets/Cards/Patient_Card/Patient_BookingCard.dart';
import 'package:homes/Global_Widgets/CircularProgressindicators/Square_Shape_Bubble.dart';
import 'package:homes/Global_Widgets/Custom_TextFields/Advance_Refund_Textfield.dart';
import 'package:homes/Global_Widgets/Custom_TextFields/Custom_Textfield.dart';
import 'package:homes/utils/date_converters/Date_Converter.dart';
import 'package:homes/Global_Widgets/Dialogue_Boxes/error_dialogue_boxes_helper_method.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/utils/textfield_validators/textfield_validator.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/constants/color_consts.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';

class ReleaseBlockView extends StatefulWidget {
  final PatientCard patient;
  final LoginModel user;
  const ReleaseBlockView(
      {super.key, required this.patient, required this.user});

  @override
  State<ReleaseBlockView> createState() => ReleaseBlockViewState();
}

class ReleaseBlockViewState extends State<ReleaseBlockView> {
  final TextEditingController blockedBy = TextEditingController();
  final TextEditingController blockenddate = TextEditingController();
  final TextEditingController unBlockingReasonController =
      TextEditingController();
  final TextEditingController blockedCategory = TextEditingController();
  final TextEditingController oldBlockedReasonController =
      TextEditingController();

  final FocusNode unBlockFocusNode = FocusNode();
  bool _guardunBlockingreason = false;

  final TextStyle _labelStyle = const TextStyle(
      fontSize: 10.3, color: Color(0xFF455A64), fontWeight: FontWeight.w500);

  final TextStyle _textStyle = const TextStyle(
    fontSize: 13, // Customize text font size inside the TextField
    color: Color(0xFF455A64), // Customize color
    fontWeight: FontWeight.bold, // Customize text weight
  );


@override
void initState() {
  super.initState();

  WidgetsBinding.instance.addPostFrameCallback((_) {
    FocusScope.of(context).requestFocus(unBlockFocusNode);
  });

  final blockCount = widget.patient.hopapatientblocking ?? 0;
  final blockDetails = widget.patient.patientBlockDetails;

  if (blockCount > 0 && blockDetails != null && blockDetails.isNotEmpty) {
    final block = blockDetails.first;

    blockedBy.text = block['blockentryuseridname']?.toString() ?? '';
    blockedCategory.text = block['blockingnaturename']?.toString() ?? '';
    oldBlockedReasonController.text = block['blockreason']?.toString() ?? '';

    final blockEntryDateStr = block['blockentrydate'];

    final blockEntryDate = blockEntryDateStr != null
        ? DateTime.tryParse(blockEntryDateStr)
        : null;

    blockenddate.text = blockEntryDate != null
        ? formatDateTimeToDDMMYYYYHHMM12(blockEntryDate)
        : '';
  }
}


  @override
  void dispose() {
    // Dispose TextEditingControllers
    blockedBy.dispose();
    blockenddate.dispose();
    unBlockingReasonController.dispose();
    blockedCategory.dispose();
    oldBlockedReasonController.dispose();

    // Dispose FocusNode
    unBlockFocusNode.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          const SizedBox(
            height: 12,
          ),
          Container(
            decoration: BoxDecoration(
                border: Border.all(width: 1, color: Colors.black26),
                color: Colors.grey.shade100),
            child: Padding(
              padding: const EdgeInsets.all(6),
              child: Column(
                children: [
                  const Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Block Details',
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 11,
                            color: Color(0xFF616161)),
                      )),
                  const SizedBox(
                    height: 6,
                  ),
                  SizedBox(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        RefNumberTextField(
                          isEditable: false,
                          hintText: 'Blocked By', // Pass custom hint text
                          controller: blockedBy,
                          labelText: 'Blocked By :',
                          labelStyle: _labelStyle,
                          textStyle: _textStyle,
                          prefixIcon: Icons.person_4_rounded,
                          custamizeLeftPadding: 0,
                        ),
                        RefNumberTextField(
                          isEditable: false,
                          hintText: 'Blocked Category', // Pass custom hint text
                          controller: blockedCategory,
                          labelText: 'Blocked Category :',
                          labelStyle: _labelStyle,
                          textStyle: _textStyle,
                          prefixIcon: Icons.type_specimen,
                          custamizeLeftPadding: 6,
                        ),
                        RefNumberTextField(
                          isEditable: false,
                          hintText: 'Blocked UpTo', // Pass custom hint text
                          controller: blockenddate,
                          labelText: 'Blocked UpTo :',
                          labelStyle: _labelStyle,
                          textStyle: _textStyle,
                          prefixIcon: Icons.calendar_month,
                          custamizeLeftPadding: 6,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        RefNumberTextField(
                          height: 60,
                          isEditable: false,
                          hintText: 'Block Reason', // Pass custom hint text
                          controller: oldBlockedReasonController,
                          labelText: 'Block Reason :',
                          labelStyle: _labelStyle,
                          textStyle: _textStyle,
                          prefixIcon: Icons.message,
                          custamizeLeftPadding: 0,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const Divider(
            thickness: 1,
            color: Color(0xFFB0BEC5),
          ),
          const Divider(
            thickness: 1,
            color: Color(0xFFB0BEC5),
          ),
          const SizedBox(height: 3),
          const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Un-Block Patient',
                style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                    color: Color.fromARGB(255, 20, 10, 158)),
              )),
          const SizedBox(height: 8),
          Align(
            alignment: AlignmentGeometry.centerLeft,
            child: Text(
              'Reason for Un-Blocking',
              style: _labelStyle,
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 6, bottom: 8),
            child: CustomTextField(
              label: "Enter Reason here",
              controller: unBlockingReasonController,
              prefixIcon: Icons.message,
              maxLines: 4,
              prefixiconcolor: ColorConstants.brightRed,
              validateField: (string) {
                return TextFieldValidator.validateName(string);
              },
              isRequired: true,
              focusNode: unBlockFocusNode,
            ),
          )
        ],
      ),
    );
  }

  void saveUnBlockPatientData() async {
    if (_guardunBlockingreason) return;
    _guardunBlockingreason = true;

    // Show loading dialog
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const Center(
        child: CustomProgressIndicator(),
      ),
    );

    // Let Flutter render the dialog first
    await Future.delayed(Duration.zero);

    try {
      // 1️⃣ Validation: Category
      if (unBlockingReasonController.text.isEmpty) {
        FocusScope.of(context).requestFocus(unBlockFocusNode);

        coreconst(
          context,
          'Un-Blocking Reason Not Entered',
          'Please enter a reason before saving.',
        );
        return;
      }

      final UnBlockPatientSaveController blocksavecontroller =
          UnBlockPatientSaveController();

      final resultAfterUnBlock = await blocksavecontroller.saveUnBlockData(
        context: context,
        hopapatient: widget.patient.hopapatint,
        hopapatientblockingcode: widget.patient.hopapatientblocking ?? 0,
        unblockentryuserid: widget.user.data?.userdata.suuser ?? 0,
        unblockreason: unBlockingReasonController.text,
      );

      // 3️⃣ Success handling
      if (resultAfterUnBlock != null && context.mounted) {
        CoreConsts().showCustomSnackBar(
          leading: FontAwesomeIcons.circleCheck,
          context: context,
          showCloseIcon: true,
          borderColor: ColorConstants.successColor,
          message: 'Save Success!',
          subMessage: 'Data saved successfully.',
          color: ColorConstants.successColor,
          duration: 3,
        );

        setState(() {
          blockedBy.clear();
          blockenddate.clear();
          unBlockingReasonController.clear();
          blockedCategory.clear();
          oldBlockedReasonController.clear();
        });
      }
         Navigator.pop(
  context,
  {
    'patientId': widget.patient.patientId, // or your selected patient id
  },
);
    } catch (e) {
      debugLog('Error saving un-block patient data: $e');
    } finally {
      _guardunBlockingreason = false;
      // Close loading indicator if still open
      if (context.mounted) {
        Navigator.of(context).pop();
      }
    }
  }

  void performUnBlockbackaction() {
    if (unBlockingReasonController.text.isEmpty) {
      Navigator.pop(context);
    } else {
      showLeaveWithoutConsultingDialog.show(
        context: context,
        confirmButtonColor: Colors.white,
        headerBackgroundColor: Colors.red.shade600,
        heading: 'Leave Un-Block Screen?',
        message:
            'You have unsaved data in the current screen. Do you want to Leave?',
        cancelButtonText: 'No',
        confirmButtonText: 'Yes',
        headingTextColor: Colors.white,
        cancelbuttoncolor: Colors.red.shade600,
        confirmbuttontextcolor: Colors.grey.shade700,
        cancelButtonTextcolor: Colors.white,
        onConfirm: () {
          Navigator.pop(context);
        },
      );
    }
  }
}
