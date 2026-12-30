import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:homes/Global_Widgets/Buttons/Custom_Button.dart';
import 'package:homes/Global_Widgets/Custom_TextFields/Custom_Textfield.dart';
import 'package:homes/Global_Widgets/Date_Pickers/Custom_Datepicker.dart';
import 'package:homes/Global_Widgets/Date_Pickers/Scrolling_DatePicker.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:homes/utils/input_formaters/backspace_inputformaters.dart';
import 'package:flutter_material_design_icons/flutter_material_design_icons.dart';
import 'package:provider/provider.dart';

class OpipAllReportSearches extends StatefulWidget {
  final ValueChanged<String?> onTypeChanged;
  final ValueChanged<DateTime?> onDateSearch;
  final ValueChanged<String> onInvestigationSearch;
  final ValueChanged<String> onRefNoSearch;
  final ValueChanged<String> onReqNoSearch;
  final ValueChanged<String> onAmountSearch;

  const OpipAllReportSearches({
    super.key,
    required this.onTypeChanged,
    required this.onDateSearch,
    required this.onInvestigationSearch,
    required this.onRefNoSearch,
    required this.onReqNoSearch,
    required this.onAmountSearch,
  });

  @override
  State<OpipAllReportSearches> createState() => _OpipAllReportSearchesState();
}

class _OpipAllReportSearchesState extends State<OpipAllReportSearches> {
  final investigationController = TextEditingController();
  final ipIdController = TextEditingController();
  final refNoController = TextEditingController();
  final reqNoController = TextEditingController();
  final amountController = TextEditingController();
  final dateController = TextEditingController();

  final investigationFocusNode = FocusNode();
  final ipIdFocusNode = FocusNode();
  final refNoFocusNode = FocusNode();
  final reqNoFocusNode = FocusNode();
  final amountFocusNode = FocusNode();
  final dateFocusNode = FocusNode();

  String? selectedType;

  @override
  void dispose() {
    investigationController.dispose();
    ipIdController.dispose();
    refNoController.dispose();
    reqNoController.dispose();
    amountController.dispose();
    dateController.dispose();

    investigationFocusNode.dispose();
    ipIdFocusNode.dispose();
    refNoFocusNode.dispose();
    reqNoFocusNode.dispose();
    amountFocusNode.dispose();
    dateFocusNode.dispose();
    super.dispose();
  }

  void _selectType(String type) {
    setState(() {
      if (selectedType == type) {
        selectedType = null;
      } else {
        selectedType = type;
      }
    });

    widget.onTypeChanged(selectedType);
  }

  @override
  Widget build(BuildContext context) {
    Color selectedColor = Provider.of<ColorNotifier>(context).selectedColor;

    return Padding(
      padding: const EdgeInsets.only(left: 0, right: 5, bottom: 10),
      child: Row(
        children: [
          /// OP Button
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: CustomButton(
              onPressed: () => _selectType("OP"),
              icon: MdiIcons.receiptTextEdit,
              text: "OP",
              showVertically: false,
              iconSize: 16,
              fontSize: 11,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              backgroundColor:
                  selectedType == "OP" ? Colors.blue : Colors.blue.shade50,
              textColor: selectedType == "OP" ? Colors.white : Colors.blue,
              iconcolor: selectedType == "OP" ? Colors.white : Colors.blue,
              borderColor: Colors.blue,
            ),
          ),

          /// IP Button
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: CustomButton(
              onPressed: () => _selectType("IP"),
              icon: MdiIcons.ipNetwork,
              text: "IP",
              showVertically: false,
              iconSize: 16,
              fontSize: 11,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              backgroundColor:
                  selectedType == "IP" ? Colors.orange : Colors.orange.shade50,
              textColor: selectedType == "IP" ? Colors.white : Colors.orange,
              iconcolor: selectedType == "IP" ? Colors.white : Colors.orange,
              borderColor: Colors.orange,
            ),
          ),

          /// Date Search
          Expanded(
            child: SizedBox(
              height: 35,
              child: CustomTextField(
                controller: dateController,
                focusNode: dateFocusNode,
                label: "Search Date...",
                prefixIcon: Icons.calendar_month,
                borderColor: Colors.black54,
                readOnly: true,
                labelfontsize: 12,
                suffixIcon: dateController.text.isEmpty
                    ? null
                    : Icon(Icons.cancel, size: 20, color: selectedColor),
                suffixiconpressed: () {
                  dateController.clear();
                  widget.onDateSearch(null);
                  setState(() {});
                },

                // onTap: () async {
                //   final currentDate = DateTime.parse(CoreConsts.currentdate);

                //   final DateTime? picked = await CustomDatePicker.show(
                //     context,
                //     initialDate: currentDate,
                //     firstDate: DateTime(
                //       currentDate.year - 100,
                //       currentDate.month,
                //       currentDate.day,
                //     ),
                //     lastDate: DateTime(
                //       currentDate.year,
                //       currentDate.month,
                //       currentDate.day,
                //     ),
                //   );

                //   if (picked != null) {
                //     dateController.text =
                //         "${picked.day.toString().padLeft(2, '0')}/"
                //         "${picked.month.toString().padLeft(2, '0')}/"
                //         "${picked.year}";

                //     widget.onDateSearch(picked);

                //     setState(() {});
                //   }
                // },

                onTap: () async {
                  final currentDate = DateTime.parse(CoreConsts.currentdate);

                  final picked = await showCustomDatePicker(
                    context,
                    initialDate: currentDate,
                    firstDate: DateTime(currentDate.year - 100),
                    lastDate: DateTime(currentDate.year + 100),
                  );

                  if (picked != null) {
                    dateController.text =
                        "${picked.day.toString().padLeft(2, '0')}/"
                        "${picked.month.toString().padLeft(2, '0')}/"
                        "${picked.year}";

                    final parts = dateController.text.split('/');

                    final DateTime dateIs = DateTime(
                      int.parse(parts[2]), // year
                      int.parse(parts[1]), // month
                      int.parse(parts[0]), // day
                    );
                    widget.onDateSearch(dateIs);
                    investigationFocusNode.requestFocus();
                  }
                },
              ),
            ),
          ),

          const SizedBox(width: 10),

          /// Investigation
          Expanded(
            child: SizedBox(
              height: 35,
              child: CustomTextField(
                controller: investigationController,
                focusNode: investigationFocusNode,
                onSubmitted: (_){
                  refNoFocusNode.requestFocus();
                },
                label: "Search Investigation...",
                prefixIcon: Icons.search,
                borderColor: Colors.black54,
                labelfontsize: 12,
                onChanged: widget.onInvestigationSearch,
                suffixIcon: investigationController.text.isEmpty
                    ? null
                    : Icon(Icons.cancel, size: 20, color: selectedColor),
                suffixiconpressed: () {
                  investigationController.clear();
                  widget.onInvestigationSearch('');
                  setState(() {});
                },
              ),
            ),
          ),

          const SizedBox(width: 10),

          Expanded(
            child: SizedBox(
              height: 35,
              child: CustomTextField(
                controller: refNoController,
                focusNode: refNoFocusNode,
                onSubmitted: (_){
                  reqNoFocusNode.requestFocus();
                },
                label: "Search Ref#No...",
                prefixIcon: Icons.search,
                borderColor: Colors.black54,
                labelfontsize: 12,
                contentpadding: const EdgeInsets.only(bottom: 16),
                onChanged: widget.onRefNoSearch,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                suffixIcon: refNoController.text.isEmpty
                    ? null
                    : Icon(Icons.cancel, size: 20, color: selectedColor),
                suffixiconpressed: () {
                  refNoController.clear();
                  widget.onRefNoSearch('');
                  setState(() {});
                },
              ),
            ),
          ),

          const SizedBox(width: 10),

          /// Req#
          Expanded(
            child: SizedBox(
              height: 35,
              child: CustomTextField(
                controller: reqNoController,
                focusNode: reqNoFocusNode,
                onSubmitted: (_) {
                  amountFocusNode.requestFocus();
                },
                label: "Search Rec./Req...",
                prefixIcon: Icons.search,
                borderColor: Colors.black54,
                labelfontsize: 12,
                contentpadding: const EdgeInsets.only(bottom: 16),
                onChanged: widget.onReqNoSearch,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                suffixIcon: reqNoController.text.isEmpty
                    ? null
                    : Icon(Icons.cancel, size: 20, color: selectedColor),
                suffixiconpressed: () {
                  reqNoController.clear();
                  widget.onReqNoSearch('');
                  setState(() {});
                },
              ),
            ),
          ),

          const SizedBox(width: 10),

          /// Amount
          Expanded(
            child: SizedBox(
              height: 35,
              child: CustomTextField(
                controller: amountController,
                focusNode: amountFocusNode,
                label: "Search Amount...",
                prefixIcon: Icons.search,
                borderColor: Colors.black54,
                labelfontsize: 12,
                contentpadding: const EdgeInsets.only(bottom: 16),
                onChanged: widget.onAmountSearch,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                suffixIcon: amountController.text.isEmpty
                    ? null
                    : Icon(Icons.cancel, size: 20, color: selectedColor),
                suffixiconpressed: () {
                  amountController.clear();
                  widget.onAmountSearch('');
                  setState(() {});
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
