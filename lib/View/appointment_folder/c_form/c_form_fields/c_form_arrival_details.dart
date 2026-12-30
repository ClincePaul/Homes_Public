import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:homes/Global_Widgets/Buttons/Custom_Button.dart';
import 'package:homes/Global_Widgets/Custom_TextFields/Advance_Refund_Textfield.dart';
import 'package:homes/Global_Widgets/Date_Pickers/Custom_Datepicker.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/utils/input_formaters/no_entry_formater.dart';
import 'package:flutter_material_design_icons/flutter_material_design_icons.dart';

class CFormArrivalDetails extends StatefulWidget {
  final TextEditingController arrivedFromCountryController;
  final TextEditingController arrivedFromCityController;
  final TextEditingController arrivedFromPlaceController;
  final TextEditingController arrivalDateInIndiaController;
  final TextEditingController dateOfArrivalInHospitalController;
  final TextEditingController stayDurationInIndiaController;
  final TextEditingController stayDurationInHospitalController;
  final TextEditingController noOfCertificateController;
  final Function(bool? isEmploymentInIndia) employedInIndiaOrNot;
  final FocusNode arrivedFromCountryFocusnode;
  final FocusNode nextFocusNode;
  final TextStyle labelStyle;
  final TextStyle hintStyle;
  final TextStyle textStyle;
  final double textFieldHeight;
  final Color borderColor;
  final bool isEmploymentInIndiaValue;

  const CFormArrivalDetails({
    super.key,
    required this.arrivedFromCountryController,
    required this.arrivedFromCityController,
    required this.arrivedFromPlaceController,
    required this.arrivalDateInIndiaController,
    required this.dateOfArrivalInHospitalController,
    required this.stayDurationInIndiaController,
    required this.stayDurationInHospitalController,
    required this.noOfCertificateController,
    required this.arrivedFromCountryFocusnode,
    required this.nextFocusNode,
    required this.textFieldHeight,
    required this.hintStyle,
    required this.labelStyle,
    required this.textStyle,
    required this.borderColor,
    required this.employedInIndiaOrNot,
    required this.isEmploymentInIndiaValue,
  });

  @override
  State<CFormArrivalDetails> createState() => _CFormArrivalDetailsState();
}

class _CFormArrivalDetailsState extends State<CFormArrivalDetails> {
  final FocusNode arrivedfromCityFocusnode = FocusNode();
  final FocusNode arrivedfromPlaceFocusnode = FocusNode();
  final FocusNode noOFCertificateFocusnode = FocusNode();
  final FocusNode durationOfStayInIndiaFocusnode = FocusNode();
  final FocusNode durationOfStayInHospitalFocusnode = FocusNode();

  @override
  void initState() {
    super.initState();

    final currentDate =
        DateTime.tryParse(CoreConsts.currentdate) ?? DateTime(2000); // fallback

    String formattedDate = '${currentDate.day.toString().padLeft(2, '0')}/'
        '${currentDate.month.toString().padLeft(2, '0')}/'
        '${currentDate.year}';
    widget.dateOfArrivalInHospitalController.text = formattedDate;
  }

  @override
  void dispose() {
    arrivedfromCityFocusnode.dispose();
    arrivedfromPlaceFocusnode.dispose();
    durationOfStayInIndiaFocusnode.dispose();
    durationOfStayInHospitalFocusnode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    return Column(
      children: [
        const Align(
          alignment: Alignment.centerLeft,
          child: Padding(
            padding: EdgeInsets.only(left: 8, top: 15, bottom: 6),
            child: Text(
              'Arrival Details',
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
                          focusNode: widget.arrivedFromCountryFocusnode,
                          hintText:
                              'Arrived From-Country', // Pass custom hint text
                          labelText: 'Arrived From-Country: ',
                          labelStyle: widget.labelStyle,
                          textStyle: widget.textStyle,
                          hintStyle: widget.hintStyle,
                          borderColor: widget.borderColor,
                          prefixIcon: MdiIcons.mapMarkerPlus,
                          prefixIconColor: Colors.black54,
                          controller: widget.arrivedFromCountryController,
                          onsubmitted: (name) {
                            arrivedfromCityFocusnode.requestFocus();
                          },
                        ),
                        RefNumberTextField(
                          height: widget.textFieldHeight,
                          isEditable: true,
                          focusNode: arrivedfromCityFocusnode,
                          hintText: 'City', // Pass custom hint text
                          labelText: 'City: ',
                          labelStyle: widget.labelStyle,
                          textStyle: widget.textStyle,
                          hintStyle: widget.hintStyle,
                          borderColor: widget.borderColor,
                          prefixIcon: MdiIcons.mapMarkerPlus,
                          prefixIconColor: Colors.black54,
                          controller: widget.arrivedFromCityController,
                          onsubmitted: (name) {
                            arrivedfromPlaceFocusnode.requestFocus();
                          },
                        ),
                        RefNumberTextField(
                          height: widget.textFieldHeight,
                          isEditable: true,
                          focusNode: arrivedfromPlaceFocusnode,
                          hintText: 'Place', // Pass custom hint text
                          labelText: 'Place: ',
                          labelStyle: widget.labelStyle,
                          textStyle: widget.textStyle,
                          hintStyle: widget.hintStyle,
                          borderColor: widget.borderColor,
                          prefixIcon: MdiIcons.mapMarkerPlus,
                          prefixIconColor: Colors.black54,
                          controller: widget.arrivedFromPlaceController,
                          onsubmitted: (name) {
                            durationOfStayInIndiaFocusnode.requestFocus();
                          },
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(
                  height: 10,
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
                              widget.arrivalDateInIndiaController.text =
                                  formattedDate;
                            }
                          },
                          controller: widget.arrivalDateInIndiaController,
                          hintText:
                              'Date of Arrival in India', // Pass custom hint text
                          labelText: 'Date of Arrival in India: ',
                          labelStyle: widget.labelStyle,
                          textStyle: widget.textStyle,
                          hintStyle: widget.hintStyle,
                          borderColor: widget.borderColor,
                          prefixIcon: Icons.calendar_month,
                          prefixIconColor: Colors.black54,
                          inputFormatters: [NoInputFormatter()],
                        ),
                        RefNumberTextField(
                          isEditable: true,
                          focusNode: durationOfStayInIndiaFocusnode,
                          controller: widget.stayDurationInIndiaController,
                          hintText:
                              'Duration of Stay in India', // Pass custom hint text
                          labelText: 'Duration of Stay in India: ',
                          labelStyle: widget.labelStyle,
                          textStyle: widget.textStyle,
                          hintStyle: widget.hintStyle,
                          height: widget.textFieldHeight,
                          borderColor: widget.borderColor,
                          prefixIcon: Icons.timelapse,
                          prefixIconColor: Colors.black54,
                          onsubmitted: (name) {
                            durationOfStayInHospitalFocusnode.requestFocus();
                          },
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
                              widget.dateOfArrivalInHospitalController.text =
                                  formattedDate;
                            }
                          },
                          controller: widget.dateOfArrivalInHospitalController,
                          hintText:
                              'Date of Arrival at Hospital', // Pass custom hint text
                          labelText: 'Date of Arrival at Hospital: ',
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
                  height: 10,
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
                          focusNode: durationOfStayInHospitalFocusnode,
                          controller: widget.stayDurationInHospitalController,
                          hintText:
                              'Duration of Stay in Hospital', // Pass custom hint text
                          labelText: 'Duration of Stay in Hospital: ',
                          labelStyle: widget.labelStyle,
                          textStyle: widget.textStyle,
                          hintStyle: widget.hintStyle,
                          height: widget.textFieldHeight,
                          borderColor: widget.borderColor,
                          prefixIcon: Icons.timelapse,
                          prefixIconColor: Colors.black54,
                          onsubmitted: (name) {
                            noOFCertificateFocusnode.requestFocus();
                          },
                        ),
                        RefNumberTextField(
                          focusNode: noOFCertificateFocusnode,
                          isEditable: true,
                          controller: widget.noOfCertificateController,
                          hintText:
                              'No. of certificate in registration', // Pass custom hint text
                          labelText: 'No. of certificate in registration: ',
                          labelStyle: widget.labelStyle,
                          textStyle: widget.textStyle,
                          hintStyle: widget.hintStyle,
                          height: widget.textFieldHeight,
                          borderColor: widget.borderColor,
                          prefixIcon: Icons.timelapse,
                          prefixIconColor: Colors.black54,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly
                          ],
                          onsubmitted: (name) {
                            widget.nextFocusNode.requestFocus();
                          },
                        ),
                        SizedBox(
                          width: screenWidth < 600 ? 8 : 15,
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Employment in India',
                                style: widget.labelStyle),
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                SizedBox(
                                  width: screenWidth < 600 ? 64 : 70,
                                  child: CustomButton(
                                    height: widget.textFieldHeight,
                                    borderColor: Colors.black45,
                                    backgroundColor: widget
                                            .isEmploymentInIndiaValue
                                        ? const Color.fromARGB(255, 13, 175, 19)
                                        : Colors.transparent,
                                    text: 'Yes',
                                    fontSize: screenWidth < 600 ? 10 :14,
                                    textColor: widget.isEmploymentInIndiaValue
                                        ? Colors.white
                                        : Colors.black,
                                    onPressed: () {
                                      widget.employedInIndiaOrNot(true);
                                    },
                                  ),
                                ),
                                SizedBox(
                                  width: screenWidth < 600 ? 4 : 8,
                                ),
                                SizedBox(
                                  width: screenWidth < 600 ? 60 : 70,
                                  child: CustomButton(
                                    height: widget.textFieldHeight,
                                    borderColor: Colors.black45,
                                    backgroundColor:
                                        !widget.isEmploymentInIndiaValue
                                            ? Colors.red
                                            : Colors.transparent,
                                    textColor: !widget.isEmploymentInIndiaValue
                                        ? Colors.white
                                        : Colors.black87,
                                    text: 'No',
                                    fontSize: screenWidth < 600 ? 10 :14,
                                    onPressed: () {
                                      widget.employedInIndiaOrNot(false);
                                    },
                                  ),
                                )
                              ],
                            )
                          ],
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
