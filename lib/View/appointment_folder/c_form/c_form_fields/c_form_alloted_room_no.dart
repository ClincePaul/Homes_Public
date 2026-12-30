import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/Custom_TextFields/Advance_Refund_Textfield.dart';

class CFormAllotedRoomNo extends StatefulWidget {
  final TextEditingController allotedRoomNoController;
  final FocusNode allottedRoomNoFocusnode;
  final FocusNode nextFocusNode;
  final TextStyle labelStyle;
  final TextStyle hintStyle;
  final TextStyle textStyle;
  final double textFieldHeight;
  final Color borderColor;

  const CFormAllotedRoomNo({
    super.key,
    required this.allotedRoomNoController,
    required this.allottedRoomNoFocusnode,
    required this.nextFocusNode,
    required this.textFieldHeight,
    required this.hintStyle,
    required this.labelStyle,
    required this.textStyle,
    required this.borderColor,
  });

  @override
  State<CFormAllotedRoomNo> createState() => _CFormAllotedRoomNoState();
}

class _CFormAllotedRoomNoState extends State<CFormAllotedRoomNo> {

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Align(
          alignment: Alignment.centerLeft,
          child: Padding(
            padding: EdgeInsets.only(left: 8, top: 15, bottom: 6),
            child: Text(
              'For Office Use',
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
                          focusNode: widget.allottedRoomNoFocusnode,
                          hintText: 'Allotted Room No', // Pass custom hint text
                          labelText: 'Allotted Room No: ',
                          labelStyle: widget.labelStyle,
                          textStyle: widget.textStyle,
                          hintStyle: widget.hintStyle,
                          borderColor: widget.borderColor,
                          prefixIcon: Icons.message,
                          prefixIconColor: Colors.black54,
                          controller: widget.allotedRoomNoController,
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
