import 'package:flutter/material.dart';
import 'package:homes/View/dynamic_report_Folder/providers/dynamic_for_save_data_method.dart';
import 'package:homes/View/dynamic_report_Folder/view/dynamic_report_form/dynamic_form_containers/report_no_data.dart';
import 'package:homes/View/dynamic_report_Folder/view/dynamic_report_form/dynamic_report_field_types/report_field_datas.dart';
import 'package:homes/utils/date_converters/Date_Converter.dart';
import 'package:intl/intl.dart';
import 'package:homes/Controllers/dynamic_report_controllers/dynamic_report_dropdown_url_ctrl.dart';
import 'package:homes/Global_Widgets/CircularProgressindicators/Square_Shape_Bubble.dart';
import 'package:homes/Global_Widgets/Date_Pickers/Custom_Datepicker.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Models/dynamic_report_models/dynamicform_fields_model.dart';
import 'package:homes/View/Registration_Folder/Additional_Info_Folder/additional_info_dialoguebox.dart';
import 'package:homes/Global_Widgets/Custom_TextFields/Advance_Refund_Textfield.dart';
import 'package:provider/provider.dart';

class DynamicReportLeftContainer extends StatefulWidget {
  final List<ReportSection> leftContainerValues;

  const DynamicReportLeftContainer({
    super.key,
    required this.leftContainerValues,
  });

  @override
  State<DynamicReportLeftContainer> createState() =>
      DynamicReportLeftContainerState();
}

class DynamicReportLeftContainerState
    extends State<DynamicReportLeftContainer> {
  final Map<String, TextEditingController> _controllers = {};

  List<Map<String, dynamic>> dropdownctrlDatas = [];

  String formatFieldName(String value) {
    return value
        .toLowerCase()
        .replaceAll(" ", "")
        .replaceAll("/", "")
        .replaceAll("-", "");
  }

  TextEditingController _getController(
    String sectionName,
    String fieldLabel,
  ) {
    final key = "$sectionName-$fieldLabel";
    if (!_controllers.containsKey(key)) {
      _controllers[key] = TextEditingController();
    }
    return _controllers[key]!;
  }

  Future<void> loadDropdownData({
    required String dropDownApiUrl,
  }) async {
    try {
      final ReportDropDownController dropdownUrlCtrl =
          ReportDropDownController();

      final data = await dropdownUrlCtrl.fetchDropdownDatas(
        dropdownUrl: dropDownApiUrl,
      );

      setState(() {
        dropdownctrlDatas = data;
      });
    } catch (e) {
      debugLog('Dropdown Load Error: $e');
    }
  }

  @override
  void dispose() {
    for (var c in _controllers.values) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenwidth = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    final formProvider = Provider.of<DynamicFormMethod>(
      context,
      listen: false,
    );
    return SizedBox(
      width: double.infinity,
      child: widget.leftContainerValues.isEmpty
          ? const DynamicReportNoData()
          : ListView.builder(
              itemCount: widget.leftContainerValues.length,
              itemBuilder: (context, index) {
                final item = widget.leftContainerValues[index];

                return SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Padding(
                    padding: const EdgeInsets.only(
                        right: 6, left: 6, top: 5, bottom: 3),
                    child: Container(
                      height: 82,
                      margin: const EdgeInsets.only(bottom: 2),
                      padding: const EdgeInsets.only(
                          left: 5, right: 5, bottom: 6, top: 6),
                      decoration: BoxDecoration(
                        color: const Color.fromARGB(255, 251, 252, 252),
                        border: Border.all(color: Colors.black26),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.sectionName,
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Row(
                            children: item.sectionDetails.map((field) {
                              final fieldLabel = field.labelText ?? 'Unknown';

                              final fieldKey = formatFieldName(fieldLabel);

                              final controller = _getController(
                                item.sectionName,
                                fieldLabel,
                              );

                              final fieldConfig = fetchIconsForDynamicReport(
                                fieldType: field.fieldType ?? '',
                                onTextFieldCleared: () {},
                              );

                              bool allowONTap = (field.fieldType ==
                                      DynamicFieldTypes.dropdown ||
                                  field.fieldType == DynamicFieldTypes.date);

                              return SizedBox(
                                width: screenwidth > 800
                                    ? 190
                                    : (screenwidth > 600 && screenwidth < 800)
                                        ? 170
                                        : 140,
                                child: Row(
                                  children: [
                                    RefNumberTextField(
                                      controller: controller,
                                      height: 30,
                                      isEditable: true,
                                      enableTap: allowONTap,
                                      inputFormatters:
                                          fieldConfig.inputFormatters,
                                      prefixIcon: fieldConfig.icon,
                                      size: fieldConfig.size,
                                      labelText: field.labelText ?? '',
                                      labelStyle: const TextStyle(
                                        fontSize: 10,
                                        color: Color(0xFF455A64),
                                        fontWeight: FontWeight.w500,
                                      ),
                                      borderColor: Colors.grey,
                                      textStyle: const TextStyle(
                                        fontSize: 13,
                                        color: Colors.black,
                                      ),
                                      hintText:
                                          'Enter ${field.labelText ?? ''}',
                                      hintStyle: const TextStyle(
                                        fontSize: 11,
                                        color: Colors.grey,
                                      ),

                                      /// TAP
                                      onTap: allowONTap
                                          ? () async {
                                              /// DATE
                                              if (field.fieldType ==
                                                  DynamicFieldTypes.date) {
                                                final DateTime? picked =
                                                    await showCustomDatePicker(
                                                  context,
                                                  initialDate: DateTime.now(),
                                                  firstDate: DateTime(1900),
                                                  lastDate: DateTime(6000),
                                                );

                                                if (picked != null) {
                                                  final formattedDate =
                                                      DateFormat('dd/MM/yyyy')
                                                          .format(picked);

                                                  final iso =
                                                      convertDDMMYYYYToISO(
                                                          formattedDate);

                                                  controller.text =
                                                      formattedDate;

                                                  formProvider.updateSection(
                                                      sectionName:
                                                          item.sectionName,
                                                      sectionCode:
                                                          item.sectioncode ?? 0,
                                                      hosuReportDetail: field
                                                              .hosuReportDetail ??
                                                          0,
                                                      displayvalue:
                                                          field.displayValue ??
                                                              '',
                                                      labelText:
                                                          field.labelText ?? '',
                                                      key: fieldKey,
                                                      value: iso);
                                                }
                                              }

                                              /// DROPDOWN
                                              else if (field.fieldType ==
                                                      DynamicFieldTypes
                                                          .dropdown &&
                                                  (field.dropdownApi
                                                          ?.isNotEmpty ??
                                                      false)) {
                                                showDialog(
                                                  context: context,
                                                  barrierDismissible: false,
                                                  builder: (context) {
                                                    return const Center(
                                                      child:
                                                          CustomProgressIndicator(),
                                                    );
                                                  },
                                                );

                                                try {
                                                  await loadDropdownData(
                                                    dropDownApiUrl:
                                                        field.dropdownApi ?? '',
                                                  );

                                                  if (mounted) {
                                                    Navigator.pop(context);
                                                  }

                                                  showaddinfoDialogue(
                                                    showSearchBar: false,
                                                    context: context,
                                                    dataList: dropdownctrlDatas,
                                                    icon: Icons.description,
                                                    heading:
                                                        field.labelText ?? '',
                                                    height: height * 0.7,
                                                    selectedValues:
                                                        (displayValue,
                                                            dataValue) {
                                                      controller.text =
                                                          displayValue;

                                                      formProvider.updateSection(
                                                          sectionName:
                                                              item.sectionName,
                                                          sectionCode:
                                                              item.sectioncode ??
                                                                  0,
                                                          hosuReportDetail:
                                                              field.hosuReportDetail ??
                                                                  0,
                                                          displayvalue: field
                                                                  .displayValue ??
                                                              '',
                                                          labelText:
                                                              field.labelText ??
                                                                  '',
                                                          key: fieldKey,
                                                          value: dataValue);
                                                    },
                                                  );
                                                } catch (e) {
                                                  if (mounted) {
                                                    Navigator.pop(context);
                                                  }
                                                }
                                              }
                                            }
                                          : null,

                                      /// TEXT CHANGE
                                      onChanged: (value) {
                                        formProvider.updateSection(
                                          sectionName: item.sectionName,
                                          sectionCode: item.sectioncode ?? 0,
                                          hosuReportDetail:
                                              field.hosuReportDetail ?? 0,
                                          displayvalue:
                                              field.displayValue ?? '',
                                          labelText: field.labelText ?? '',
                                          key: fieldKey,
                                          value: value,
                                        );
                                      },
                                    ),
                                  ],
                                ),
                              );
                            }).toList(),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
