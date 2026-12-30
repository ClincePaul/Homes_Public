import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:homes/Global_Widgets/Custom_TextFields/Advance_Refund_Textfield.dart';
import 'package:flutter_material_design_icons/flutter_material_design_icons.dart';

class CFormIndianAddress extends StatefulWidget {
  final TextEditingController indiaAddressController;
  final TextEditingController indiacityOrDistrictController;
  final TextEditingController indiaStateController;
  final TextEditingController indiaPinCodeController;
  final TextEditingController indiaPhoneNoController;
  final FocusNode indiaAddressFocusNode;
   final FocusNode nextFocusNode;
  final TextStyle labelStyle;
  final TextStyle hintStyle;
  final TextStyle textStyle;
  final double textFieldHeight;
  final Color borderColor;
  const CFormIndianAddress({
    super.key,
    required this.indiaAddressController,
    required this.indiacityOrDistrictController,
    required this.indiaStateController,
    required this.indiaPinCodeController,
    required this.indiaPhoneNoController,
    required this.indiaAddressFocusNode,
    required this.nextFocusNode,
    required this.textFieldHeight,
    required this.hintStyle,
    required this.labelStyle,
    required this.textStyle,
    required this.borderColor,
  });

  @override
  State<CFormIndianAddress> createState() => _CFormIndianAddressState();
}

class _CFormIndianAddressState extends State<CFormIndianAddress> {


final FocusNode indiacityOrDistrictFocusNode = FocusNode();
final FocusNode indiaStateFocusNode = FocusNode();
final FocusNode indiaPinCodeFocusNode = FocusNode();
final FocusNode indiaPhoneNoFocusNode = FocusNode();

@override
void dispose() {
  indiacityOrDistrictFocusNode.dispose();
  indiaStateFocusNode.dispose();
  indiaPinCodeFocusNode.dispose();
  indiaPhoneNoFocusNode.dispose();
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
              'Address/Reference In India',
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
                          controller: widget.indiaAddressController,
                          height: widget.textFieldHeight,
                          focusNode: widget.indiaAddressFocusNode,
                          onsubmitted: (name) {
                            indiacityOrDistrictFocusNode.requestFocus();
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
                          isEditable: true,
                          focusNode: indiacityOrDistrictFocusNode,
                          onsubmitted: (name) {
                            indiaStateFocusNode.requestFocus();
                          },
                          controller: widget.indiacityOrDistrictController,
                          hintText: 'City/District', // Pass custom hint text
                          labelText: 'City/District: ',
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
                          focusNode: indiaStateFocusNode,
                          onsubmitted: (name) {
                            indiaPinCodeFocusNode.requestFocus();
                          },
                          controller: widget.indiaStateController,
                          hintText: 'State', // Pass custom hint text
                          labelText: 'State: ',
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
                          focusNode: indiaPinCodeFocusNode,
                          onsubmitted: (name) {
                            indiaPhoneNoFocusNode.requestFocus();
                          },
                          controller: widget.indiaPinCodeController,
                          hintText: 'Pincode', // Pass custom hint text
                          labelText: 'Pincode: ',
                          labelStyle: widget.labelStyle,
                          textStyle: widget.textStyle,
                          hintStyle: widget.hintStyle,
                          height: widget.textFieldHeight,
                          borderColor: widget.borderColor,
                          prefixIcon: Icons.markunread_mailbox,
                          prefixIconColor: Colors.black54,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly
                          ],
                        ),
                         RefNumberTextField(
                          isEditable: true,
                          focusNode: indiaPhoneNoFocusNode,

                          controller: widget.indiaPhoneNoController,
                          hintText: 'Phone No', // Pass custom hint text
                          labelText: 'Phone No: ',
                          labelStyle: widget.labelStyle,
                          textStyle: widget.textStyle,
                          hintStyle: widget.hintStyle,
                          height: widget.textFieldHeight,
                          borderColor: widget.borderColor,
                          prefixIcon: Icons.phone,
                          prefixIconColor: Colors.black54,
                           onsubmitted: (name) {
                            widget.nextFocusNode.requestFocus();
                          },
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly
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
