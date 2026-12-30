import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:homes/Controllers/Due_Controllers/Due_DropDown_Controller.dart';
import 'package:homes/Global_Widgets/CircularProgressindicators/Square_Shape_Bubble.dart';
import 'package:homes/Global_Widgets/Custom_TextFields/Advance_Refund_Textfield.dart';
import 'package:homes/Global_Widgets/Date_Pickers/Custom_Datepicker.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/View/due_entry_due_collection_folder/due_entry/widgets/due_entry_form/form_controllers.dart';
import 'package:homes/View/due_entry_due_collection_folder/due_entry/widgets/due_entry_form/right_section/pay_by_details_type_sheet.dart';
import 'package:homes/utils/date_converters/Date_Converter.dart';
import 'package:homes/utils/input_formaters/no_entry_formater.dart';

class PayByDetails extends StatefulWidget {
  final DueEntryFormControllers controllers;
  const PayByDetails({super.key , required this.controllers});

  @override
  State<PayByDetails> createState() => _PayByDetailsState();
}

class _PayByDetailsState extends State<PayByDetails> {
  final DueDropdownController _dropdownController = DueDropdownController();

  List<Map<String,dynamic>> _typeList = [];

  final TextStyle _labelStyle = const TextStyle(
      fontSize: 10.3, color: Color(0xFF455A64), fontWeight: FontWeight.w500);

  final TextStyle hintStyle = const TextStyle(
      fontSize: 10, color: Color(0xFF455A64), fontWeight: FontWeight.w400);

  final TextStyle _textStyle = const TextStyle(
    fontSize: 13, // Customize text font size inside the TextField
    color: Colors.black87, // Customize color
    fontWeight: FontWeight.bold, // Customize text weight
  );

  final Color borderColor = Colors.black54;
Future<void> loadTypeDropdown() async {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (_) => const Center(child: CustomProgressIndicator()),
  );

  try {
    final model = await _dropdownController.fetchdata(context);
    
    if (model != null && model.isNotEmpty) {
  
        _typeList = model;
    
      
      // ✅ Open sheet in addPostFrameCallback - runs AFTER dialog closes
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        
        payByDetailsTypeSheet(
          context: context,
          headerIcon: Icons.apps,
          list: _typeList,
          headingTest: 'Select Type',
          onSelected: (dataValue, displayValue, sheetContext) {
            setState(() {
              widget.controllers.typeController.text = displayValue;
              widget.controllers.typeDataValue = int.tryParse(dataValue) ?? 0;
            });
          },
          height: 450,
          showSearchBar: false,
        );
      });
    } else {
      _typeList = [];
    }
  } catch (e) {
    debugPrint("Error: $e");
    _typeList = [];
  } finally {
    if (Navigator.of(context, rootNavigator: true).canPop()) {
      Navigator.of(context, rootNavigator: true).pop();
    }
  }
}
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 6, top: 6, bottom: 8),
          child: Text(
            'Pay By Details',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: Colors.blueGrey.shade700,
              letterSpacing: 0.5,
            ),
          ),
        ),
        SizedBox(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              RefNumberTextField(
                isEditable: true,
                enableTap: true,
                hintText: 'Date', // Pass custom hint text
                controller: widget.controllers.dateController,
                labelText: 'Date:',
                hintStyle: hintStyle,
                labelStyle: _labelStyle,
                textStyle: _textStyle,
                requiredMark: true,
                borderColor:widget.controllers.dateController.text.isEmpty ? Colors.red :borderColor,
                 prefixIconColor: widget.controllers.typeController.text.isEmpty ? Colors.red :  null,
                prefixIcon: Icons.calendar_month,
                 inputFormatters: [
                  NoInputFormatter()
                ],
                onTap: () async{
                   final currentDate = DateTime.parse(CoreConsts.currentdate);

                    final DateTime? picked = await showCustomDatePicker(
                      context,
                      initialDate: currentDate,
                      firstDate: DateTime(currentDate.year - 100,
                          currentDate.month, currentDate.day),
                      lastDate: DateTime(currentDate.year + 100,
                          currentDate.month, currentDate.day),
                    );

                    if (picked != null) {
                      final formatted = formatDateToDDMMYYYY(picked);
                          //"${picked.year}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}";

                      widget.controllers.dateController.text = formatted;
                    }
                },
              ),
              RefNumberTextField(
                isEditable: true,
                enableTap: true,
                hintText: 'Type', // Pass custom hint text
                controller: widget.controllers.typeController,
                labelText: 'Type:',
                hintStyle: hintStyle,
                requiredMark: true,
                labelStyle: _labelStyle,
                textStyle: _textStyle,
                borderColor: widget.controllers.typeController.text.isEmpty ? Colors.red :  borderColor,
                prefixIconColor: widget.controllers.typeController.text.isEmpty ? Colors.red :  null,
                prefixIcon: Icons.arrow_drop_down,
                 size:28,
                inputFormatters: [
                  NoInputFormatter()
                ],
                onTap: () {
                  loadTypeDropdown();
                },
              ),
              RefNumberTextField(
                isEditable: true,
                hintText: 'Person', // Pass custom hint text
                controller: widget.controllers.personController,
                labelText: 'Person:',
                hintStyle: hintStyle,
                labelStyle: _labelStyle,
                textStyle: _textStyle,
                borderColor: borderColor,
                prefixIcon: Icons.person,
              ),
              const SizedBox(
                width: 6,
              )
            ],
          ),
        ),
        const SizedBox(
          height: 10,
        ),
        SizedBox(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              RefNumberTextField(
                isEditable: true,
                hintText: 'Phone', // Pass custom hint text
                controller: widget.controllers.phoneController,
                labelText: 'Phone:',
                hintStyle: hintStyle,
                labelStyle: _labelStyle,
                textStyle: _textStyle,
                borderColor: borderColor,
                prefixIcon: Icons.phone,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly
                ],
              ),
              RefNumberTextField(
                isEditable: true,
                hintText: 'Remarks', // Pass custom hint text
                controller: widget.controllers.remarksController,
                labelText: 'Remarks:',
                hintStyle: hintStyle,
                labelStyle: _labelStyle,
                textStyle: _textStyle,
                borderColor: borderColor,
                flex: 2,
                prefixIcon: Icons.message,
              ),
              const SizedBox(
                width: 6,
              )
            ],
          ),
        ),
        const SizedBox(
          height: 5,
        ),
      ],
    );
  }
}
