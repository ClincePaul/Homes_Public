import 'package:flutter/material.dart';
import 'package:homes/Controllers/dynamic_report_controllers/dynamic_report_dropdown_url_ctrl.dart';
import 'package:homes/Global_Widgets/CircularProgressindicators/Square_Shape_Bubble.dart';
import 'package:homes/Global_Widgets/Custom_TextFields/Advance_Refund_Textfield.dart';
import 'package:homes/Global_Widgets/Date_Pickers/Custom_Datepicker.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Models/dynamic_report_models/dynamicform_fields_model.dart';
import 'package:homes/View/Registration_Folder/Additional_Info_Folder/additional_info_dialoguebox.dart';
import 'package:homes/View/dynamic_report_Folder/providers/dynamic_for_save_data_method.dart';
import 'package:homes/View/dynamic_report_Folder/view/dynamic_report_form/dynamic_form_containers/report_no_data.dart';
import 'package:homes/View/dynamic_report_Folder/view/dynamic_report_form/dynamic_report_field_types/report_field_datas.dart';
import 'package:homes/View/dynamic_report_Folder/widgets/main_report_bottomsheet.dart';
import 'package:homes/View/dynamic_report_Folder/widgets/stepper_textfield.dart';
import 'package:homes/utils/date_converters/Date_Converter.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class DynamicReportRightContainer extends StatefulWidget {
  final ReportSection? rightContainerValues;
  const DynamicReportRightContainer({
    super.key,
    required this.rightContainerValues,
  });
  @override
  State<DynamicReportRightContainer> createState() =>
      DynamicReportRightContainerState();
}

class DynamicReportRightContainerState
    extends State<DynamicReportRightContainer> {
  final Map<String, TextEditingController> _controllers = {};

  List<Map<String, dynamic>> dropdownctrlDatas = [];
  final Map<String, int> _stepperCache = {};
  final Map<String, dynamic> _fieldValueCache = {};

  String formatFieldName(String value) {
    return value
        .toLowerCase()
        .replaceAll(" ", "")
        .replaceAll("/", "")
        .replaceAll("-", "");
  }

  TextEditingController _getController(String fieldLabel) {
    if (!_controllers.containsKey(fieldLabel)) {
      _controllers[fieldLabel] = TextEditingController();
    }
    return _controllers[fieldLabel]!;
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
    for (var controller in _controllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final double screenwidth = MediaQuery.of(context).size.width;
    final double height = MediaQuery.of(context).size.height;

    if (widget.rightContainerValues == null) {
      return const DynamicReportNoData();
    }

    final sectionDetails = widget.rightContainerValues!.sectionDetails;
    final formProvider = Provider.of<DynamicFormMethod>(
      context,
      listen: false,
    );
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(3),
      decoration: const BoxDecoration(
        color: Color.fromARGB(255, 253, 253, 253),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 4, top: 2, left: 3),
            child: Text(
              widget.rightContainerValues?.sectionName ?? '',
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: sectionDetails.length,
              itemBuilder: (context, index) {
                final field = sectionDetails[index];

                final fieldLabel = field.labelText ?? '';
                final fieldKey = formatFieldName(fieldLabel);
                final controller = _getController(fieldLabel);

                final fieldConfig = fetchIconsForDynamicReport(
                  fieldType: field.fieldType ?? '',
                  onTextFieldCleared: () {},
                );

                bool allowONTap =
                    (field.fieldType == DynamicFieldTypes.dropdown ||
                        field.fieldType == DynamicFieldTypes.date);

                return Padding(
                  padding: const EdgeInsets.only(bottom: 3),
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        SizedBox(
                          width: screenwidth > 800
                              ? 400
                              : (screenwidth > 600 && screenwidth < 800)
                                  ? 170
                                  : 250,
                          child: Row(
                            children: [
                              RefNumberTextField(
                                controller: controller,
                                height: 34,
                                isEditable: true,
                                enableTap: allowONTap,
                                inputFormatters: fieldConfig.inputFormatters,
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
                                  fontWeight: FontWeight.w500,
                                ),
                                hintText: 'Enter ${field.labelText ?? ''}',
                                hintStyle: const TextStyle(
                                  fontSize: 11,
                                  color: Colors.grey,
                                ),

                                /// TAP HANDLER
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

                                            final reformatedDate =
                                                convertDDMMYYYYToISO(
                                                    formattedDate);

                                            controller.text = formattedDate;
                                            _fieldValueCache[fieldKey] =
                                                reformatedDate;

                                            final stepperValue = _stepperCache[
                                                    fieldKey] ??
                                                (field.stepperDisplayValue ??
                                                    widget.rightContainerValues!
                                                        .stepperStartValue ??
                                                    1);
                                            formProvider.updateSection(
                                              sectionName: widget
                                                      .rightContainerValues
                                                      ?.sectionName ??
                                                  '',
                                              sectionCode: widget
                                                      .rightContainerValues
                                                      ?.sectioncode ??
                                                  0,
                                              hosuReportDetail:
                                                  field.hosuReportDetail ?? 0,
                                              displayvalue:
                                                  field.displayValue ?? '',
                                              labelText: field.labelText ?? '',
                                              key: fieldKey,
                                              value: {
                                                "value":
                                                    _fieldValueCache[fieldKey],
                                                "stepper": field.stepper == true
                                                    ? stepperValue
                                                    : null,
                                              },
                                            );
                                          }
                                        }

                                        /// DROPDOWN
                                        else if (field.fieldType ==
                                                DynamicFieldTypes.dropdown &&
                                            (field.dropdownApi?.isNotEmpty ??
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

                                            // showaddinfoDialogue(
                                            //   showSearchBar: false,
                                            //   context: context,
                                            //   dataList: dropdownctrlDatas,
                                            //   icon: Icons.description,
                                            //   heading: field.labelText ?? '',
                                            //   height: height * 0.7,
                                            //   selectedValues: (displayValue,
                                            //       dataValue) async {
                                            //     controller.text = displayValue;
                                            //     _fieldValueCache[fieldKey] =
                                            //         dataValue;

                                            //     final stepperValue = _stepperCache[
                                            //             fieldKey] ??
                                            //         (field.stepperDisplayValue ??
                                            //             widget
                                            //                 .rightContainerValues!
                                            //                 .stepperStartValue ??
                                            //             1);
                                            //     formProvider.updateSection(
                                            //       sectionName: widget
                                            //               .rightContainerValues
                                            //               ?.sectionName ??
                                            //           '',
                                            //       sectionCode: widget
                                            //               .rightContainerValues
                                            //               ?.sectioncode ??
                                            //           0,
                                            //       hosuReportDetail:
                                            //           field.hosuReportDetail ??
                                            //               0,
                                            //       displayvalue:
                                            //           field.displayValue ?? '',
                                            //       labelText:
                                            //           field.labelText ?? '',
                                            //       key: fieldKey,
                                            //       value: {
                                            //         "value": _fieldValueCache[
                                            //             fieldKey],
                                            //         "stepper":
                                            //             field.stepper == true
                                            //                 ? stepperValue
                                            //                 : null,
                                            //       },
                                            //     );
                                            //   },
                                            // );

                                            showReportListSheet(
  context: context,
  list: dropdownctrlDatas,
  headingTest: field.labelText ?? '',
  headerIcon: Icons.description,
  height: height * 0.7,
  showSearchBar: false,

  onSelected: (
    dynamic dataValue,
    String displayValue,
    BuildContext sheetContext,
  ) async {
    controller.text = displayValue;
    _fieldValueCache[fieldKey] = dataValue;

    final stepperValue = _stepperCache[fieldKey] ??
        (field.stepperDisplayValue ??
            widget.rightContainerValues?.stepperStartValue ??
            1);

    formProvider.updateSection(
      sectionName:
          widget.rightContainerValues?.sectionName ?? '',
      sectionCode:
          widget.rightContainerValues?.sectioncode ?? 0,
      hosuReportDetail:
          field.hosuReportDetail ?? 0,
      displayvalue:
          field.displayValue ?? '',
      labelText:
          field.labelText ?? '',
      key: fieldKey,
      value: {
        "value": _fieldValueCache[fieldKey],
        "stepper":
            field.stepper == true
                ? stepperValue
                : null,
      },
    );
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

                                onChanged: (value) {
                                  _fieldValueCache[fieldKey] = value;
                                  final stepperValue =
                                      _stepperCache[fieldKey] ??
                                          (field.stepperDisplayValue ??
                                              widget.rightContainerValues!
                                                  .stepperStartValue ??
                                              1);

                                  formProvider.updateSection(
                                    sectionName: widget.rightContainerValues
                                            ?.sectionName ??
                                        '',
                                    sectionCode: widget.rightContainerValues
                                            ?.sectioncode ??
                                        0,
                                    hosuReportDetail:
                                        field.hosuReportDetail ?? 0,
                                    displayvalue: field.displayValue ?? '',
                                    labelText: field.labelText ?? '',
                                    key: fieldKey,
                                    value: {
                                      "value": _fieldValueCache[fieldKey],
                                      "stepper": field.stepper == true
                                          ? stepperValue
                                          : null,
                                    },
                                  );
                                },
                              ),
                            ],
                          ),
                        ),

                        /// STEPPER (FIXED - now saved properly too)
                        if (field.stepper == true)
                          Padding(
                            padding: const EdgeInsets.only(
                              left: 8,
                              top: 20,
                            ),
                            child: StepperTextfield(
                              startValue: widget.rightContainerValues!
                                      .stepperStartValue ??
                                  1,
                              endValue: widget
                                      .rightContainerValues!.stepperEndValue ??
                                  10,
                              displayValue: field.stepperDisplayValue ?? 0,
                              onChanged: (stepperValue) {
                                _stepperCache[fieldKey] = stepperValue;
                                final key = fieldKey;
                                _stepperCache[key] = stepperValue;
                                formProvider.updateSection(
                                  sectionName: widget
                                          .rightContainerValues?.sectionName ??
                                      '',
                                  sectionCode: widget
                                          .rightContainerValues?.sectioncode ??
                                      0,
                                  hosuReportDetail: field.hosuReportDetail ?? 0,
                                  displayvalue: field.displayValue ?? '',
                                  labelText: field.labelText ?? '',
                                  key: fieldKey,
                                  value: {
                                    "value": _fieldValueCache[fieldKey] ??
                                        controller
                                            .text, // or actual field value
                                    "stepper": stepperValue,
                                  },
                                );
                              },
                            ),
                          ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
