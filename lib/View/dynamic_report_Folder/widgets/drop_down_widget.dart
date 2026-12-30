import 'package:flutter/material.dart';
import 'package:dropdown_button2/dropdown_button2.dart';

class ReportDropdownField extends StatefulWidget {
  final double height;
  final bool isEditable;
  final String hintText;
  final TextStyle? hintStyle;
  final String labelText;
  final TextStyle? labelStyle;
  final TextStyle? textStyle;
  final IconData? prefixIcon;
  final Color borderColor;
  final IconData suffixIcon;
  final double suffixiconSize;
  final List<Map<String, dynamic>> dropdownList;
  final dynamic selectedValue;
  final String? selectedDisplayValue;
  final Function() onDropdownLoad;
  final Function(dynamic dataValue, String displayValue) onSelectionChanged;

  const ReportDropdownField({
    super.key,
    required this.height,
    required this.isEditable,
    required this.hintText,
    this.hintStyle,
    required this.labelText,
    this.labelStyle,
    this.textStyle,
    this.prefixIcon,
    required this.borderColor,
    required this.suffixIcon,
    required this.suffixiconSize,
    required this.dropdownList,
    required this.selectedValue,
    this.selectedDisplayValue,
    required this.onDropdownLoad,
    required this.onSelectionChanged,
  });

  @override
  State<ReportDropdownField> createState() => _ReportDropdownFieldState();
}

class _ReportDropdownFieldState extends State<ReportDropdownField> {
  bool _isDropdownOpen = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.labelText.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(bottom: 6, left: 2),
            child: Text(
              widget.labelText,
              style: widget.labelStyle,
            ),
          ),

        DropdownButtonHideUnderline(
          child: DropdownButton2<dynamic>(
            isExpanded: true,
            value: widget.selectedValue,
            
            // ✅ FIXED: Use buttonStyleData + custom hint
            buttonStyleData: ButtonStyleData(
              width: double.infinity,
              height: widget.height,
              padding: EdgeInsets.zero, // Let hint handle padding
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(2),
                border: Border.all(
                  color: widget.borderColor, 
                  width: 1.2
                ),
              ),
            ),

            // ✅ CUSTOM HINT - Prefix icon ALWAYS visible
            hint: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                children: [
                  if (widget.prefixIcon != null) ...[
                    Icon(
                      widget.prefixIcon,
                      size: 18,
                      color: Colors.blueGrey.shade600,
                    ),
                    const SizedBox(width: 6),
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 5),
                      child: VerticalDivider(
                        thickness: 1,
                        color: Colors.grey,
                        width: 2,
                      ),
                    ),
                    const SizedBox(width: 6),
                  ],
                  Expanded(
                    child: Text(
                      widget.selectedDisplayValue ?? widget.hintText,
                      overflow: TextOverflow.ellipsis,
                      style: widget.selectedDisplayValue != null
                          ? (widget.textStyle ?? 
                              const TextStyle(
                                fontSize: 12.5,
                                color: Colors.black87,
                                fontWeight: FontWeight.w600,
                              ))
                          : (widget.hintStyle ?? 
                              const TextStyle(
                                fontSize: 12, 
                                color: Colors.grey
                              )),
                    ),
                  ),
                  Icon(
                    widget.suffixIcon,
                    size: widget.suffixiconSize,
                    color: Colors.blueGrey.shade600,
                  ),
                ],
              ),
            ),

            iconStyleData: IconStyleData(
              iconSize: 0, // Hide default icon - using custom in hint
            ),

            dropdownStyleData: DropdownStyleData(
              maxHeight: 280,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(0),
                border: Border.all(color: Colors.blue.shade100),
              ),
            ),

            menuItemStyleData: const MenuItemStyleData(
              height: 44,
              padding: EdgeInsets.symmetric(horizontal: 12),
            ),

            style: widget.textStyle ??
                const TextStyle(
                  fontSize: 12.5,
                  color: Colors.black87,
                  fontWeight: FontWeight.w600,
                ),

            items: widget.dropdownList.map((item) {
              return DropdownMenuItem<dynamic>(
                value: item['datavalue'],
                child: Text(
                  item['displayvalue'].toString(),
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 12.5),
                ),
              );
            }).toList(),

            onChanged: widget.isEditable
                ? (value) {
                    if (value != null) {
                      final selectedItem = widget.dropdownList.firstWhere(
                        (e) => e['datavalue'] == value,
                      );
                      widget.onSelectionChanged(
                        selectedItem['datavalue'],
                        selectedItem['displayvalue'].toString(),
                      );
                    }
                  }
                : null,

            onMenuStateChange: (isOpen) {
              setState(() => _isDropdownOpen = isOpen);
              if (isOpen && widget.dropdownList.isEmpty) {
                widget.onDropdownLoad();
              }
            },
          ),
        ),
      ],
    );
  }
}