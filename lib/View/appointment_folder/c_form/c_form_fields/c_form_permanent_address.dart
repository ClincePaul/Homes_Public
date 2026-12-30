import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:homes/Global_Widgets/Custom_TextFields/Advance_Refund_Textfield.dart';
import 'package:flutter_material_design_icons/flutter_material_design_icons.dart';

class CFormPermanentAddress extends StatefulWidget {
  final TextEditingController addressController;
  final TextEditingController cityController;
  final TextEditingController countryController;
  final TextEditingController phoneNoController;
  final TextStyle labelStyle;
  final TextStyle hintStyle;
  final TextStyle textStyle;
  final double textFieldHeight;
  final Color borderColor;
  final FocusNode nextFocusNode;

  const CFormPermanentAddress({
    super.key,
    required this.addressController,
    required this.cityController,
    required this.countryController,
    required this.textFieldHeight,
    required this.phoneNoController,
    required this.nextFocusNode,
    required this.hintStyle,
    required this.labelStyle,
    required this.textStyle,
    required this.borderColor,
  });

  @override
  State<CFormPermanentAddress> createState() => _CFormPermanentAddressState();
}

class _CFormPermanentAddressState extends State<CFormPermanentAddress> {
  // Permanent Address Details
  final FocusNode addressFocusNode = FocusNode();
  final FocusNode cityFocusNode = FocusNode();
  final FocusNode countryFocusNode = FocusNode();
  final FocusNode phoneNoFocusNode = FocusNode();

  @override
  void dispose() {
    addressFocusNode.dispose();
    cityFocusNode.dispose();
    countryFocusNode.dispose();
    phoneNoFocusNode.dispose();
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
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  Text(
                    'Permanent Address ',
                    style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87),
                  ),
                  Text(
                    '(Address in the country where you reside permanently)',
                    style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color: Color.fromARGB(255, 89, 109, 119)),
                  ),
                ],
              ),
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
                          controller: widget.addressController,
                          height: widget.textFieldHeight,
                          focusNode: addressFocusNode,
                          onsubmitted: (name) {
                            cityFocusNode.requestFocus();
                          },
                          isEditable: true,
                          hintText: 'Address', // Pass custom hint text
                          labelText: 'Address: ',
                          labelStyle: widget.labelStyle,
                          textStyle: widget.textStyle,
                          hintStyle: widget.hintStyle,
                          borderColor: widget.borderColor,
                          prefixIcon: MdiIcons.passport,
                          prefixIconColor: Colors.black54,
                        ),
                        RefNumberTextField(
                          height: widget.textFieldHeight,
                          focusNode: cityFocusNode,
                          onsubmitted: (name) {
                            countryFocusNode.requestFocus();
                          },
                          isEditable: true,
                          controller: widget.cityController,
                          hintText: 'City', // Pass custom hint text
                          labelText: 'City: ',
                          labelStyle: widget.labelStyle,
                          textStyle: widget.textStyle,
                          hintStyle: widget.hintStyle,
                          borderColor: widget.borderColor,
                          prefixIcon: Icons.location_on,
                          prefixIconColor: Colors.black54,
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
                          onsubmitted: (name) {
                            phoneNoFocusNode.requestFocus();
                          },
                          controller: widget.countryController,
                          focusNode: countryFocusNode,
                          hintText: 'Country', // Pass custom hint text
                          labelText: 'Country: ',
                          labelStyle: widget.labelStyle,
                          textStyle: widget.textStyle,
                          hintStyle: widget.hintStyle,
                          height: widget.textFieldHeight,
                          borderColor: widget.borderColor,
                          prefixIcon: Icons.public,
                          prefixIconColor: Colors.black54,
                        ),
                        RefNumberTextField(
                          isEditable: true,
                          onTap: () {},
                          controller: widget.phoneNoController,
                          focusNode: phoneNoFocusNode,
                          hintText: 'Phone No', // Pass custom hint text
                          labelText: 'Phone No: ',
                          labelStyle: widget.labelStyle,
                          textStyle: widget.textStyle,
                          hintStyle: widget.hintStyle,
                          height: widget.textFieldHeight,
                          borderColor: widget.borderColor,
                          prefixIcon: Icons.phone,
                          prefixIconColor: Colors.black54,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly
                          ],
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
