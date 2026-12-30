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

class CFormVisaDetails extends StatefulWidget {
  final TextEditingController issueDateController;
  final TextEditingController visanumberController;
  final TextEditingController visatypeController;
  final TextEditingController visaissuedateController;
  final TextEditingController visaexpiredateController;
  final TextEditingController placeofissueController;
  final TextEditingController visaSubTypeController;
  final FocusNode nextFocusNode;
  final FocusNode visaNoFocusnode;
  final List<String> visaCopyImageUrls;
  final TextStyle labelStyle;
  final TextStyle hintStyle;
  final TextStyle textStyle;
  final double textFieldHeight;
  final Color borderColor;

  const CFormVisaDetails({
    super.key,
    required this.issueDateController,
    required this.visanumberController,
    required this.visatypeController,
    required this.visaissuedateController,
    required this.visaexpiredateController,
    required this.placeofissueController,
    required this.visaSubTypeController,
    required this.visaCopyImageUrls,
    required this.nextFocusNode,
    required this.visaNoFocusnode,
    required this.textFieldHeight,
    required this.hintStyle,
    required this.labelStyle,
    required this.textStyle,
    required this.borderColor,
  });

  @override
  State<CFormVisaDetails> createState() => _CFormVisaDetailsState();
}

class _CFormVisaDetailsState extends State<CFormVisaDetails> {
  final FocusNode visatypeFocusNode = FocusNode();
  final FocusNode visasubtypeFocusNode = FocusNode();
  final FocusNode visaPlaceofissueFocusNode = FocusNode();

  final PatientRegistrationController controller =
      PatientRegistrationController();
  int selectedVisaImageIndex = 0;
  @override
  void dispose() {
    visatypeFocusNode.dispose();
    visasubtypeFocusNode.dispose();
    visaPlaceofissueFocusNode.dispose();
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
              'Visa Details',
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
            child: Column(
              children: [
                Row(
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
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  RefNumberTextField(
                                    isEditable: true,
                                    focusNode: widget.visaNoFocusnode,
                                    onsubmitted: (name) {
                                      visatypeFocusNode.requestFocus();
                                    },
                                    controller: widget.visanumberController,
                                    hintText:
                                        'Visa No', // Pass custom hint text
                                    labelText: 'Visa No: ',
                                    labelStyle: widget.labelStyle,
                                    textStyle: widget.textStyle,
                                    hintStyle: widget.hintStyle,
                                    height: widget.textFieldHeight,
                                    borderColor: widget.borderColor,
                                    prefixIcon: Icons.badge,
                                    prefixIconColor: Colors.black54,
                                  ),
                                  RefNumberTextField(
                                    isEditable: true,
                                    focusNode: visatypeFocusNode,
                                    controller: widget.visatypeController,
                                    hintText: 'e.g. e-visa/ Normal',
                                    labelText: 'Visa Type:',
                                    labelStyle: widget.labelStyle,
                                    textStyle: widget.textStyle,
                                    hintStyle: widget.hintStyle,
                                    height: widget.textFieldHeight,
                                    borderColor: widget.borderColor,
                                    prefixIcon: Icons.merge,
                                    prefixIconColor: Colors.black54,
                                    onsubmitted: (name) {
                                      visaPlaceofissueFocusNode.requestFocus();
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
                              right: 10,
                            ),
                            child: SizedBox(
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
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
                                        widget.visaissuedateController.text =
                                            formattedDate;
                                      }
                                    },
                                    controller: widget.visaissuedateController,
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
                                        widget.visaexpiredateController.text =
                                            formattedDate;
                                      }
                                    },
                                    controller: widget.visaexpiredateController,
                                    hintText:
                                        'Valid Till', // Pass custom hint text
                                    labelText: 'Valid Till: ',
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
                        child: widget.visaCopyImageUrls.isEmpty
                            ? InkWell(
                                onTap: pickVisaCopy,
                                child: buildEmptyPassportUpload(forVisa: true),
                              )
                            : ImagesWidget(
                                imageUrls: widget.visaCopyImageUrls,
                                selectedIndex: selectedVisaImageIndex,
                                getImageUrl: getPassportImageUrl,
                                onImageSelected: (index) {
                                  setState(() {
                                    selectedVisaImageIndex = index;
                                  });
                                },
                                onAddImage: pickVisaCopy,
                                onDeleteImage: (index) {
                                  setState(() {
                                    widget.visaCopyImageUrls.removeAt(index);

                                    if (widget.visaCopyImageUrls.isEmpty) {
                                      selectedVisaImageIndex = 0;
                                    } else if (selectedVisaImageIndex >=
                                        widget.visaCopyImageUrls.length) {
                                      selectedVisaImageIndex =
                                          widget.visaCopyImageUrls.length - 1;
                                    }
                                  });
                                },
                              ),
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.only(
                    right: 10,
                  ),
                  child: SizedBox(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        RefNumberTextField(
                          isEditable: true,
                          controller: widget.placeofissueController,
                          focusNode: visaPlaceofissueFocusNode,
                          onsubmitted: (name) {
                            visasubtypeFocusNode.requestFocus();
                          },
                          hintText: 'Place of Issue', // Pass custom hint text
                          labelText: 'Place of Issue: ',
                          labelStyle: widget.labelStyle,
                          textStyle: widget.textStyle,
                          hintStyle: widget.hintStyle,
                          height: widget.textFieldHeight,
                          borderColor: widget.borderColor,
                          prefixIcon: Icons.location_on,
                          prefixIconColor: Colors.black54,
                        ),
                        RefNumberTextField(
                          isEditable: true,
                          controller: widget.visaSubTypeController,
                          focusNode: visasubtypeFocusNode,
                          hintText:
                              'e.g. Tourist, Medical, Medical Attendant', // Pass custom hint text
                          labelText: 'Visa Subtype: ',
                          labelStyle: widget.labelStyle,
                          textStyle: widget.textStyle,
                          hintStyle: widget.hintStyle,
                          height: widget.textFieldHeight,
                          borderColor: widget.borderColor,
                          prefixIcon: Icons.merge,
                          prefixIconColor: Colors.black54,
                          onsubmitted: (name) {
                            widget.nextFocusNode.requestFocus();
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(
          height: 8,
        )
      ],
    );
  }

  String getPassportImageUrl(String imageUrl) {
    return '${NetworkImageConstants.regImgViewer}$imageUrl';
  }

  Future<void> pickVisaCopy() async {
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
        widget.visaCopyImageUrls.add(imageUrl);

        // Automatically show the newly added image
        selectedVisaImageIndex = widget.visaCopyImageUrls.length - 1;
      });

      debugLog('visa image URL: $imageUrl');
    } catch (e) {
      debugLog('visa upload error: $e');

      if (!mounted) return;

      coreconst(
        context,
        'Upload Failed',
        'Unable to upload passport image. Please try again.',
      );
    }
  }
}
