import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:homes/Controllers/dynamic_report_controllers/dynamic_report_save_html_view_ctrl.dart';
import 'package:homes/Controllers/dynamic_report_controllers/dynamicform_fields_controller.dart';
import 'package:homes/Controllers/dynamic_report_controllers/report_main_dropdown.dart';
import 'package:homes/Global_Widgets/Appbars/CommonAppbar.dart';
import 'package:homes/Global_Widgets/CircularProgressindicators/Square_Shape_Bubble.dart';
import 'package:homes/Global_Widgets/Dialogue_Boxes/error_dialogue_boxes_helper_method.dart';
import 'package:homes/Global_Widgets/Screen_header.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/Models/dynamic_report_models/dynamic_html_report_model.dart';
import 'package:homes/Models/dynamic_report_models/dynamicform_fields_model.dart';
import 'package:homes/View/Registration_Folder/Additional_Info_Folder/additional_info_dialoguebox.dart';
import 'package:homes/View/appointment_folder/Common_methods.dart';
import 'package:homes/View/dynamic_report_Folder/providers/dynamic_for_save_data_method.dart';
import 'package:homes/View/dynamic_report_Folder/view/dynamic_report_form/dynamic_form_containers/report_header_fields.dart';
import 'package:homes/View/dynamic_report_Folder/view/dynamic_report_form/dynamic_report_form_base.dart';
import 'package:homes/View/dynamic_report_Folder/view/dynamic_report_form/dynamic_report_html_view/html_view.dart';
import 'package:homes/View/dynamic_report_Folder/view/dynamic_report_form/dynamic_selected_values_container.dart/report_selected_values.dart';
import 'package:homes/View/dynamic_report_Folder/view/json_formater.dart';
import 'package:homes/constants/color_consts.dart';
import 'package:provider/provider.dart';

class FullReportMain extends StatefulWidget {
  final LoginModel user;

  const FullReportMain({
    super.key,
    required this.user,
  });

  @override
  State<FullReportMain> createState() => _FullReportMainState();
}

class _FullReportMainState extends State<FullReportMain> {
  final TextEditingController reportTypeController = TextEditingController();
  final TextEditingController patientIdController = TextEditingController();
  final DynamicFormFieldsCtrl dynamicFormCtrl = DynamicFormFieldsCtrl();
  final ReportMainDropdownController controller =
      ReportMainDropdownController();

  int? selectedMainDropDownDataValue;
  int? reportTypeDataValue;
  String? selectedDisplayValue;
  List<Map<String, dynamic>> dropdownList = [];
  HospitalReportResponse? dynamicFormresponseModel;
  String htmlReportData = '';
  final ScrollController _scrollController = ScrollController();
  final GlobalKey _reportKey = GlobalKey();

  Future<void> loadDropdown() async {
    try {
      final data = await controller.fetchMainDropdownData();
      setState(() {
        dropdownList = data;
      });
    } catch (e) {
      debugLog('Dropdown Load Error: $e');
    }
  }

  Future<void> loadDynamicFormFields({
    required int reportTypeDataValue,
  }) async {
    try {
      await dynamicFormCtrl.fetchHospitalReport(
        context: context,
        reportTypeDataValue: reportTypeDataValue,
      );
      if (!mounted) return;
      setState(() {
        dynamicFormresponseModel = dynamicFormCtrl.responseModel;
      });
    } catch (e) {
      //
    }
  }

  void onRefreshPressed() {
    if (reportTypeController.text.isNotEmpty) {
      Provider.of<DynamicFormMethod>(
        context,
        listen: false,
      ).clear();
      setState(() {
        dropdownList = [];
        reportTypeController.clear();
        reportTypeDataValue = null;
        patientIdController.clear();
        dynamicFormresponseModel = null;
        htmlReportData = '';
      });
    }
  }

  void scrollToReportSection() {
    final context = _reportKey.currentContext;
    if (context != null) {
      Scrollable.ensureVisible(
        context,
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppbar(
        user: widget.user,
        name: widget.user.data?.userdata.username ?? '',
        dept: widget.user.data?.userdata.department ?? '',
        showActions: true,
        showbaseButton: true,
        baseFunction: () {
          _performbackaction();
        },
      ),
      body: WillPopScope(
        onWillPop: () async {
          _performbackaction();
          return false;
        },
        child: SafeArea(
          child: Column(
            children: [
              const ScreenHeader(
                screenname: 'Reports',
                icon: Icons.description,
              ),
              const SizedBox(
                height: 3,
              ),
              ReportHeaderFields(
                reportTypeController: reportTypeController,
                patientIdController: patientIdController,
                onRefreshTap: () {
                  onRefreshPressed();
                },
                onReportTap: () async {
                  showDialog(
                    context: context,
                    barrierDismissible: false,
                    builder: (context) {
                      return const Center(
                        child: CustomProgressIndicator(),
                      );
                    },
                  );
                  try {
                    await loadDropdown();
                    if (mounted) {
                      Navigator.pop(context);
                    }
                    showaddinfoDialogue(
                      showSearchBar: false,
                      context: context,
                      dataList: dropdownList,
                      icon: Icons.description,
                      heading: 'Report',
                      height: 350,
                      selectedValues: (displayValue, dataValue) async {
                        setState(() {
                          reportTypeController.text = displayValue;
                          reportTypeDataValue = int.tryParse(dataValue ?? '');
                        });

                        if (reportTypeDataValue != null) {
                          await Future.delayed(
                              const Duration(milliseconds: 80));
                          showDialog(
                            context: context,
                            barrierDismissible: false,
                            builder: (context) =>
                                const Center(child: CustomProgressIndicator()),
                          );
                          try {
                            await loadDynamicFormFields(
                              reportTypeDataValue: reportTypeDataValue!,
                            );
                          } catch (e) {
                            //
                          } finally {
                            if (mounted) {
                              Navigator.pop(context);
                            }
                          }
                        }
                      },
                    );
                  } catch (e) {
                    if (mounted) {
                      Navigator.pop(context);
                    }
                  }
                },
              ),
              Expanded(
                  child: SingleChildScrollView(
                controller: _scrollController,
                child: Column(
                  children: [
                    if (dynamicFormresponseModel != null) ...[
                      const SizedBox(
                        height: 8,
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: FullReportDynamicForm(
                          dynamicFormresponseModelDatas:
                              dynamicFormresponseModel!,
                        ),
                      ),
                      Container(
                        key: _reportKey,
                        child: Padding(
                          padding:EdgeInsets.only(
                              top: htmlReportData.isNotEmpty ? 10 : 4, left: 8, right: 8, bottom: 6),
                          child: FullReportSelectedvalues(
                            fetchReportPressed: () {
                              final formProvider =
                                  Provider.of<DynamicFormMethod>(context,
                                      listen: false);
                              final details = formProvider.details;
                              validateStepperDuplicates(details);
                            },
                          ),
                        ),
                      ),
                    // if (htmlReportData.isNotEmpty)
                      //  SizedBox(
                      //   height: 300,
                      //   child: HtmlView(htmlReportData:htmlReportData))
                    ] else ...[
                      const SizedBox(
                        height: 50,
                      ),
                      Center(
                        child: showemptywidget(
                            'No report found',
                            Icons.receipt_long_outlined,
                            'Kindly select a report to begin'),
                      )
                    ]
                  ],
                ),
              )),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> validateStepperDuplicates(
    List<Map<String, dynamic>> details,
  ) async {
    final Map<int, List<String>> stepperMap = {};
    for (final section in details) {
      final sectionName = section['sectionName'] ?? '';
      section.forEach((key, value) {
        if (key == 'sectionName') return;
        if (!key.toString().startsWith('stepper')) return;
        final stepper = int.tryParse(value.toString());
        if (stepper == null) return;
        stepperMap.putIfAbsent(stepper, () => []);
        stepperMap[stepper]!.add("$sectionName → $key");
      });
    }
    final duplicates =
        stepperMap.entries.where((e) => e.value.length > 1).toList();

    if (duplicates.isNotEmpty) {
      CoreConsts().showCustomSnackBar(
        leading: FontAwesomeIcons.arrowUpRightFromSquare,
        context: context,
        showCloseIcon: true,
        borderColor: ColorConstants.brightOrange2,
        message: "Duplicate Report Order Detected",
        subMessage:
            "One or more fields already use this display order. Please choose a different order to continue.",
        color: Colors.orangeAccent.shade700,
        duration: 4,
      );
      return;
    }
    final formattedJson = formatReportJson(details);
    final DynamicReportSaveHtmlView htmlViewController =
        DynamicReportSaveHtmlView();
    final DynamicHTMLReportModel? response =
        await htmlViewController.subitDynamicReportSaveData(
      context: context,
      reportJsonData: formattedJson, //details,
      hosuReport: reportTypeDataValue ?? 0,
      hosuReportName: reportTypeController.text,
      patientId: patientIdController.text,
    );

    if (response != null) {
      final editArray = response.data?.response?.editArray;

      if (editArray != null && editArray.isNotEmpty) {
        final contentItem = editArray.firstWhere(
          (e) => e.componentname == 'Content',
        );

        setState(() {
          htmlReportData = contentItem.value ?? '';
        });

        WidgetsBinding.instance.addPostFrameCallback((_) {
          scrollToReportSection();
        });
      }

      if (context.mounted) {
        CoreConsts().showCustomSnackBar(
          leading: Icons.check_circle,
          context: context,
          showCloseIcon: true,
          borderColor: Colors.green,
          message: "Report Generated Successfully",
          subMessage: "The HTML report has been generated successfully.",
          color: Colors.green,
          duration: 3,
        );
      }
    } else {
      debugPrint(
        'Failed to generate HTML report',
      );
    }
  }

  void _performbackaction() {
    if (reportTypeController.text.isNotEmpty ||
        patientIdController.text.isNotEmpty) {
      showLeaveWithoutConsultingDialog.show(
        context: context,
        confirmButtonColor: Colors.white,
        headerBackgroundColor: Colors.red.shade600,
        heading: 'Leave Report Screen?',
        message:
            'You have entered data on this screen. Are you sure you want to leave?',
        cancelButtonText: 'No',
        confirmButtonText: 'Yes',
        headingTextColor: Colors.white,
        cancelbuttoncolor: Colors.red.shade600,
        confirmbuttontextcolor: Colors.grey.shade700,
        cancelButtonTextcolor: Colors.white,
        onConfirm: () {
          Navigator.pop(context);
        },
      );
    } else {
      Navigator.pop(context);
    }
  }
}
