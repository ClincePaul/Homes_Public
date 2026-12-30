import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/Custom_TextFields/Advance_Refund_Textfield.dart';
import 'package:homes/Global_Widgets/Date_Pickers/Custom_Datepicker.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/utils/input_formaters/no_entry_formater.dart';

class CFormOtherDetails extends StatefulWidget {
  final TextEditingController visitPurposeController;
  final TextEditingController nextDestinationPlaceController;
  final TextEditingController nextDestinationCityController;
  final TextEditingController nextDestinationCountryController;
  final TextEditingController dateOfDepartureController;
  final FocusNode purposeOfVisitFocusnode;
  final FocusNode nextFocusNode;

  final TextStyle labelStyle;
  final TextStyle hintStyle;
  final TextStyle textStyle;
  final double textFieldHeight;
  final Color borderColor;

  const CFormOtherDetails({
    super.key,
    required this.visitPurposeController,
    required this.nextDestinationCityController,
    required this.nextDestinationCountryController,
    required this.nextDestinationPlaceController,
    required this.dateOfDepartureController,
    required this.purposeOfVisitFocusnode,
    required this.nextFocusNode,
    required this.textFieldHeight,
    required this.hintStyle,
    required this.labelStyle,
    required this.textStyle,
    required this.borderColor,
  });

  @override
  State<CFormOtherDetails> createState() => _CFormOtherDetailsState();
}

class _CFormOtherDetailsState extends State<CFormOtherDetails> {

  final FocusNode nextDestinationPlaceFocusNode = FocusNode();
  final FocusNode nextDestinationCityFocusNode = FocusNode();
  final FocusNode nextDestinationCountryFocusNode = FocusNode();

  @override
  void dispose() {
    nextDestinationPlaceFocusNode.dispose();
    nextDestinationCityFocusNode.dispose();
    nextDestinationCountryFocusNode.dispose();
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
              'Other Details',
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
                          focusNode: widget.purposeOfVisitFocusnode,
                          onsubmitted: (name) {
                            nextDestinationPlaceFocusNode.requestFocus();
                          },
                          hintText: 'Purpose of Visit', // Pass custom hint text
                          labelText: 'Purpose of Visit: ',
                          labelStyle: widget.labelStyle,
                          textStyle: widget.textStyle,
                          hintStyle: widget.hintStyle,
                          borderColor: widget.borderColor,
                          prefixIcon: Icons.message_outlined,
                          prefixIconColor: Colors.black54,
                          controller: widget.visitPurposeController,
                        ),

                         
                         RefNumberTextField(
                          height: widget.textFieldHeight,
                          isEditable: true,
                          enableTap: true,
                          onTap: () async {
                            final currentDate =
                                DateTime.tryParse(CoreConsts.currentdate) ??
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
                              widget.dateOfDepartureController.text =
                                  formattedDate;
                            }
                          },
                         controller: widget.dateOfDepartureController,
                          hintText:
                              'Expected Date of Departure', // Pass custom hint text
                          labelText: 'Expected Date of Departure: ',
                          labelStyle: widget.labelStyle,
                          textStyle: widget.textStyle,
                          hintStyle: widget.hintStyle,
                          borderColor: widget.borderColor,
                          prefixIcon: Icons.calendar_month,
                          prefixIconColor: Colors.black54,
                          inputFormatters: [NoInputFormatter()],
                        ),
                        
                      ],
                    ),
                  ),
                ),
                const SizedBox(
                  height: 8,
                ),
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Padding(
                    padding: EdgeInsets.only(left: 8, top: 5, bottom: 3),
                    child: Text(
                      'Next Destination',
                      style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87),
                    ),
                  ),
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
                          focusNode:nextDestinationPlaceFocusNode,
                          onsubmitted: (name) {
                            nextDestinationCityFocusNode.requestFocus();
                          },
                          controller: widget.nextDestinationPlaceController,
                          hintText: 'Place', // Pass custom hint text
                          labelText: 'Place: ',
                          labelStyle: widget.labelStyle,
                          textStyle: widget.textStyle,
                          hintStyle: widget.hintStyle,
                          height: widget.textFieldHeight,
                          borderColor: widget.borderColor,
                          prefixIcon: Icons.place,
                          prefixIconColor: Colors.black54,
                        ),
                        RefNumberTextField(
                          isEditable: true,
                          focusNode: nextDestinationCityFocusNode,
                          onsubmitted: (name) {
                            nextDestinationCountryFocusNode.requestFocus();
                          },
                          controller: widget.nextDestinationCityController,
                          hintText: 'City', // Pass custom hint text
                          labelText: 'City: ',
                          labelStyle: widget.labelStyle,
                          textStyle: widget.textStyle,
                          hintStyle: widget.hintStyle,
                          height: widget.textFieldHeight,
                          borderColor: widget.borderColor,
                          prefixIcon: Icons.place,
                          prefixIconColor: Colors.black54,
                        ),
                        RefNumberTextField(
                          isEditable: true,
                          onTap: () {},
                          controller: widget.nextDestinationCountryController,
                          focusNode: nextDestinationCountryFocusNode,
                          hintText: 'Country', // Pass custom hint text
                          labelText: 'Country: ',
                          labelStyle: widget.labelStyle,
                          textStyle: widget.textStyle,
                          hintStyle: widget.hintStyle,
                          height: widget.textFieldHeight,
                          borderColor: widget.borderColor,
                          prefixIcon: Icons.public,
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
        ),
      ],
    );
  }
}
