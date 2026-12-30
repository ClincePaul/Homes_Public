import 'dart:io';
import 'package:flutter/material.dart';
import 'package:homes/Controllers/Registration_Screen_Controllers/registration_screen_controller.dart';
import 'package:homes/Global_Widgets/Custom_TextFields/Advance_Refund_Textfield.dart';
import 'package:homes/Global_Widgets/Date_Pickers/Custom_Datepicker.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/View/appointment_folder/c_form/helpers/Images_widget.dart';
import 'package:homes/View/appointment_folder/c_form/helpers/empty_widget.dart';
import 'package:homes/View/appointment_folder/c_form/helpers/file_picker.dart';
import 'package:homes/constants/network_image_constants.dart';
import 'package:homes/utils/input_formaters/no_entry_formater.dart';
import 'package:flutter_material_design_icons/flutter_material_design_icons.dart';

class CFormPassportDetails extends StatefulWidget {
  final TextEditingController passportNoController;
  final TextEditingController passportplaceOfIssueController;
  final TextEditingController passportdateOfIssueController;
  final TextEditingController passportExpiryDateController;
  final List<String> passportCopyImageUrls;
  final FocusNode passportNoFocusNode;
  final FocusNode nextFocusNode;
  final TextStyle labelStyle;
  final TextStyle hintStyle;
  final TextStyle textStyle;
  final double textFieldHeight;
  final Color borderColor;

  const CFormPassportDetails({
    super.key,
    required this.passportNoController,
    required this.passportplaceOfIssueController,
    required this.passportdateOfIssueController,
    required this.passportExpiryDateController,
    required this.passportCopyImageUrls,
    required this.passportNoFocusNode,
    required this.nextFocusNode,
    required this.textFieldHeight,
    required this.hintStyle,
    required this.labelStyle,
    required this.textStyle,
    required this.borderColor,
  });

  @override
  State<CFormPassportDetails> createState() => _CFormPassportDetailsState();
}

class _CFormPassportDetailsState extends State<CFormPassportDetails> {
  final FocusNode passportplaceOfIssueFocusNode = FocusNode();
  final PatientRegistrationController controller =
      PatientRegistrationController();
  int selectedPassportImageIndex = 0;

  @override
  void dispose() {
    passportplaceOfIssueFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Align(
          alignment: Alignment.centerLeft,
          child: Padding(
            padding: EdgeInsets.only(left: 8, top: 15, bottom: 6),
            child: Text(
              'Passport Details',
              style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(left: 8, right: 8),
          child: Container(
            decoration: BoxDecoration(
                border: Border.all(width: 1.1, color: Colors.black45)),
            padding: const EdgeInsets.only(top: 8, bottom: 12),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(
                          right: 10,
                        ),
                        child: SizedBox(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              RefNumberTextField(
                                height: widget.textFieldHeight,
                                isEditable: true,
                                focusNode: widget.passportNoFocusNode,
                                onsubmitted: (name) {
                                  passportplaceOfIssueFocusNode.requestFocus();
                                },
                                hintText:
                                    'Passport No', // Pass custom hint text
                                labelText: 'Passport No: ',
                                labelStyle: widget.labelStyle,
                                textStyle: widget.textStyle,
                                hintStyle: widget.hintStyle,
                                borderColor: widget.borderColor,
                                prefixIcon: MdiIcons.passport,
                                prefixIconColor: Colors.black54,
                                controller: widget.passportNoController,
                              ),
                              RefNumberTextField(
                                height: widget.textFieldHeight,
                                isEditable: true,
                                focusNode: passportplaceOfIssueFocusNode,
                                controller:
                                    widget.passportplaceOfIssueController,
                                hintText:
                                    'Place of Issue', // Pass custom hint text
                                labelText: 'Place of Issue: ',
                                labelStyle: widget.labelStyle,
                                textStyle: widget.textStyle,
                                hintStyle: widget.hintStyle,
                                borderColor: widget.borderColor,
                                prefixIcon: Icons.location_on,
                                prefixIconColor: Colors.black54,
                                onsubmitted: (name) {
                                   widget.nextFocusNode.requestFocus();
                                },
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: 8,
                      ),
                      Padding(
                        padding: const EdgeInsets.only(
                          right: 12,
                        ),
                        child: SizedBox(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              RefNumberTextField(
                                isEditable: true,
                                enableTap: true,
                                onTap: () async {
                                  final currentDate = DateTime.tryParse(
                                          CoreConsts.currentdate) ??
                                      DateTime(2000); // fallback

                                  final picked = await showCustomDatePicker(
                                    context,
                                    initialDate: currentDate,
                                    firstDate: DateTime(1900),
                                    lastDate: DateTime(
                                      currentDate.year + 200,
                                      currentDate.month,
                                      currentDate.day,
                                    ),
                                  );

                                  if (picked != null) {
                                    // Format the selected date to 'dd/MM/yyyy'
                                    String formattedDate =
                                        '${picked.day.toString().padLeft(2, '0')}/'
                                        '${picked.month.toString().padLeft(2, '0')}/'
                                        '${picked.year}';

                                    // Set the formatted date in the controller's text
                                    widget.passportdateOfIssueController.text =
                                        formattedDate;
                                  }
                                },
                                controller:
                                    widget.passportdateOfIssueController,
                                hintText:
                                    'Date of Issue', // Pass custom hint text
                                labelText: 'Date of Issue: ',
                                labelStyle: widget.labelStyle,
                                textStyle: widget.textStyle,
                                hintStyle: widget.hintStyle,
                                height: widget.textFieldHeight,
                                borderColor: widget.borderColor,
                                prefixIcon: Icons.calendar_month,
                                prefixIconColor: Colors.black54,
                                inputFormatters: [NoInputFormatter()],
                              ),
                              RefNumberTextField(
                                isEditable: true,
                                enableTap: true,
                                onTap: () async {
                                  final currentDate = DateTime.tryParse(
                                          CoreConsts.currentdate) ??
                                      DateTime(2000); // fallback

                                  final picked = await showCustomDatePicker(
                                    context,
                                    initialDate: currentDate,
                                    firstDate: DateTime(1900),
                                    lastDate: DateTime(
                                      currentDate.year + 200,
                                      currentDate.month,
                                      currentDate.day,
                                    ),
                                  );

                                  if (picked != null) {
                                    // Format the selected date to 'dd/MM/yyyy'
                                    String formattedDate =
                                        '${picked.day.toString().padLeft(2, '0')}/'
                                        '${picked.month.toString().padLeft(2, '0')}/'
                                        '${picked.year}';

                                    // Set the formatted date in the controller's text
                                    widget.passportExpiryDateController.text =
                                        formattedDate;
                                  }
                                },
                                controller: widget.passportExpiryDateController,
                                hintText:
                                    'Expiry Date', // Pass custom hint text
                                labelText: 'Expiry Date: ',
                                labelStyle: widget.labelStyle,
                                textStyle: widget.textStyle,
                                hintStyle: widget.hintStyle,
                                height: widget.textFieldHeight,
                                borderColor: widget.borderColor,
                                prefixIcon: Icons.calendar_month,
                                prefixIconColor: Colors.black54,
                                inputFormatters: [NoInputFormatter()],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 0, right: 8),
                  child: Container(
                    height: 150,
                    width: 160,
                    decoration: BoxDecoration(
                      border: Border.all(
                        width: 1,
                        color: widget.borderColor,
                      ),
                    ),
                    child: widget.passportCopyImageUrls.isEmpty
                        ? InkWell(
                            onTap: pickPassportCopy,
                            child: buildEmptyPassportUpload(
                              forVisa: false
                            ),
                          )
                        : ImagesWidget(
                            imageUrls: widget.passportCopyImageUrls,
                            selectedIndex: selectedPassportImageIndex,
                            getImageUrl: getPassportImageUrl,
                            onImageSelected: (index) {
                              setState(() {
                                selectedPassportImageIndex = index;
                              });
                            },
                            onAddImage: pickPassportCopy,
                            onDeleteImage: (index) {
                              setState(() {
                                widget.passportCopyImageUrls.removeAt(index);

                                if (widget.passportCopyImageUrls.isEmpty) {
                                  selectedPassportImageIndex = 0;
                                } else if (selectedPassportImageIndex >=
                                    widget.passportCopyImageUrls.length) {
                                  selectedPassportImageIndex =
                                      widget.passportCopyImageUrls.length - 1;
                                }
                              });
                            },
                          ),
                  ),
                ),

                //               CustomButton(onPressed: (){
                //                  debugLog('Passport Copy Images:');

                // for (int i = 0; i < passportCopyImageUrls.length; i++) {
                //   debugLog(
                //     'Image ${i + 1}: ${passportCopyImageUrls[i]}',
                //   );
                // }

                //               })
              ],
            ),
          ),
        ),
        const SizedBox(
          height: 8,
        ),
      ],
    );
  }

  String getPassportImageUrl(String imageUrl) {
    return '${NetworkImageConstants.regImgViewer}$imageUrl';
  }

  Future<void> pickPassportCopy() async {
    final File? pickedFile = await FilePickerHelper.pickFile();

    if (pickedFile == null) {
      coreconst(
        context,
        'No Image Selected',
        'You haven’t selected a passport image.',
      );
      return;
    }

    try {
      // Upload selected image
      final String imageUrl = await controller.uploadImage(pickedFile);

      if (!mounted) return;

      setState(() {
        // Add instead of replacing
        widget.passportCopyImageUrls.add(imageUrl);

        // Automatically show the newly added image
        selectedPassportImageIndex = widget.passportCopyImageUrls.length - 1;
      });

      debugLog('Passport image URL: $imageUrl');
    } catch (e) {
      debugLog('Passport upload error: $e');

      if (!mounted) return;

      coreconst(
        context,
        'Upload Failed',
        'Unable to upload passport image. Please try again.',
      );
    }
  }


}
