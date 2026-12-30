import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:homes/Controllers/Advance_Screen_Controllers/advance_refund_table.dart';
import 'package:homes/Controllers/IP_Billing_Controllers/Patient_Bill_Search_Controller.dart';
import 'package:homes/Controllers/OP_Billing_Controllers/PatientBill_Search_Controller.dart';
import 'package:homes/Controllers/Registration_Screen_Controllers/additional_info_dialoguebox.dart';
import 'package:homes/Global_Widgets/Appbars/CommonAppbar.dart';
import 'package:homes/Global_Widgets/Buttons/Custom_Button.dart';
import 'package:homes/Global_Widgets/CircularProgressindicators/Square_Shape_Bubble.dart';
import 'package:homes/Global_Widgets/Custom_Footers/Navigation_functions.dart';
import 'package:homes/Global_Widgets/PaymentMethodTable/paymentmethodTableStore.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:homes/View/AdvanceOrRefund_Folder/Advance/Advance_Screen.dart';
import 'package:homes/constants/footer_codes.dart';
import 'package:homes/Global_Widgets/Custom_TextFields/Advance_Refund_Textfield.dart';
import 'package:homes/Global_Widgets/Dialogue_Boxes/error_dialogue_boxes_helper_method.dart';
import 'package:homes/Global_Widgets/Emptywidget.dart';
import 'package:homes/Global_Widgets/Screen_header.dart';
import 'package:homes/Models/Advance_Models/adv_ref_table_model.dart';
import 'package:homes/Models/IP_Billing_Models/IP_Patient_Card_Model.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/Models/OP_BillScreen_Models/Patient_Bill_Card_Model.dart';
import 'package:homes/View/AdvanceOrRefund_Folder/advance_refund_table.dart';
import 'package:homes/View/AdvanceOrRefund_Folder/advance_view_model.dart';
import 'package:homes/View/Base_Page.dart';
import 'package:homes/View/Registration_Folder/Additional_Info_Folder/additional_info_dialoguebox.dart';
import 'package:homes/utils/input_formaters/backspace_inputformaters.dart';
import 'package:flutter_material_design_icons/flutter_material_design_icons.dart';
import 'package:provider/provider.dart';

import '../../Global_Widgets/Cards/Patient_Card/patient_card_mini/patient_card_helper_op_ip.dart';

class AdvanceRefundMainScreen extends StatefulWidget {
  final LoginModel user;
  final String patientId;
  const AdvanceRefundMainScreen({
    super.key,
    required this.user,
    required this.patientId,
  });

  @override
  State<AdvanceRefundMainScreen> createState() =>
      _AdvanceRefundMainScreenState();
}

class _AdvanceRefundMainScreenState extends State<AdvanceRefundMainScreen> {
  final TextEditingController patientTypeController = TextEditingController();
  final TextEditingController patientIdController = TextEditingController();

  InpatientCardModel? ipPatientData;
  PatientBillingCardModel? opPatientData;
  List<AdvanceDetails> advanceTableModel = [];
  List<RefundDetails> refundTableModel = [];
  String? _lastPatientType;
  final FocusNode patientIdFocusNode = FocusNode();
  final FocusNode patientSearchFocusnode = FocusNode();
  final ScrollController _scrollController = ScrollController();

  bool showAdvanceOption = false;
  bool showRefundOption = false;
  bool showAdvanceSave = false;
  bool showRefundSave = false;
  bool showPatientHistory = false;
  bool showpatientinfo = false;
  bool showblockscreen = false;
  bool showunblockscreen = false;
  bool showEditDetailsOption = false;

  AdvanceDetails? advanceDetailsData;
  bool showadvancewidget = false;

  @override
  void initState() {
    super.initState();
    final result = updateAvailableRightsCommon(
      ScreenCodes.advance,
      widget.user,
      showAdvanceOption: showAdvanceOption,
      showAdvanceSave: showAdvanceSave,
      showRefundOption: showRefundOption,
      showRefundSave: showRefundSave,
      patienthistoryavailable: showPatientHistory,
      patientinfoavailable: showpatientinfo,
      showBlockScreen: showblockscreen,
      showUnBlockScreen: showunblockscreen,
      showedit_details_in_patientcard: showEditDetailsOption,
    );
    availableRights = result.availableRights;
    showAdvanceOption = result.showAdvanceOption ?? false;
    showAdvanceSave = result.showAdvanceSave ?? false;
    showRefundOption = result.showRefundOption ?? false;
    showRefundSave = result.showRefundSave ?? false;
    showpatientinfo = result.patientinfoavailable ?? false;
    showPatientHistory = result.patienthistoryavailable ?? false;
    showblockscreen = result.showBlockScreen ?? false;
    showunblockscreen = result.showUnBlockScreen ?? false;
    showEditDetailsOption = result.showedit_details_in_patientcard ?? false;
  }

  Future<List<Map<String, dynamic>>> fetchApiData(
      int callingCode, bool isWard) async {
    try {
      final result = await AdditionalInfoDialoguebox()
          .fetchAddInfos(context, callingCode, isWard);

      // result is already List<Map<String,dynamic>>
      if (result.isNotEmpty) {
        return result;
      } else {
        // Return empty list if no data found
        return [];
      }
    } catch (e) {
      debugLog('Error fetching API data: $e');
      return []; // Safe fallback
    }
  }

  bool _isLoading = false;

  void _searchPatientData() async {
    setState(() {
      PaymentMethodStore().clear();
      _isLoading = true;
    });
    try {
      final opController = PatientInfoBillingController();
      final ipController = InPatientSearchController();
      final advRefTableCtrl = AdvanceRefundTableController();
      final viewModel = PatientViewModel(
        opController,
        ipController,
      );
      if (patientTypeController.text == "OP") {
        final result = await viewModel.searchOpPatient(
          patientIdController.text,
          context,
        );
        if (result != null) {
          setState(() {
            opPatientData = result;
            ipPatientData = null; // clear the other type
          });
          //call table data api here from mvvm --------------------
        }
      } else if (patientTypeController.text == "IP") {
        final result = await viewModel.searchIPPatient(
          patientIdController.text,
          context,
        );
        if (result != null) {
          setState(() {
            ipPatientData = result;
            opPatientData = null; // clear the other type
          });
        }
      }
      if (ipPatientData?.hopapatient != null ||
          opPatientData?.hoPaPatient != null) {
        final hopaId = opPatientData?.hoPaPatient ?? ipPatientData?.hopapatient;
        final advResult =
            await advRefTableCtrl.fetchAdvRefTableData(hopaId ?? 0);
        if (advResult != null) {
          setState(() {
            advanceTableModel = advResult.data.advanceDetails;
            refundTableModel = advResult.data.refundDetails;
          });
        }
      }
      scrollToBottom();
    }
    finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  void clearAllFields() {
    patientTypeController.text = '';
    patientIdController.text = '';
    ipPatientData = null;
    opPatientData = null;
    advanceDetailsData = null;
    showadvancewidget = false;
  }

  void clearalldatas() {
    setState(() {
      ipPatientData = null;
      opPatientData = null;
      advanceDetailsData = null;
      showadvancewidget = false;
    });
  }

  final TextStyle _labelStyle = const TextStyle(
      fontSize: 10.5, color: Color(0xFF455A64), fontWeight: FontWeight.w500);

  final TextStyle _textStyle = const TextStyle(
    fontSize: 13, // Customize text font size inside the TextField
    color: Color(0xFF455A64), // Customize color
    fontWeight: FontWeight.bold, // Customize text weight
  );

  void scrollToBottom({Duration duration = const Duration(milliseconds: 400)}) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: duration,
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  void dispose() {
    patientSearchFocusnode.dispose();
    patientTypeController.dispose();
    patientIdController.dispose();
    patientIdFocusNode.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: patientTypeController.text == 'OP' ? const Color.fromARGB(255, 242, 247, 252) : patientTypeController.text == 'IP'? const Color.fromARGB(255, 255, 242, 244) : Colors.white,
      appBar: CommonAppbar(
        user: widget.user,
        name: widget.user.data?.userdata.username ?? '',
        dept: widget.user.data?.userdata.department ?? '',
        showActions: true,
        showbaseButton: true,
        optionCode:ScreenCodes.advance,
        baseFunction: () {
          _performbackaction();
        },
      ),
      body: SafeArea(
          child: SingleChildScrollView(
        controller: _scrollController,
        child: Column(
          children: [
            ScreenHeader(
              screenname: 'Advance',
              screennameColor: Colors.blueGrey.shade700,
              icon: MdiIcons.handCoin,
              iconSize: 16,
              secondTextIcon: MdiIcons.cashRefund,
              secondTextName: 'Refund',
              iconColor: Colors.blueGrey.shade700,
            ),
            
            
            Padding(
              padding: const EdgeInsets.only(right: 8, top: 5),
              child: SizedBox(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    RefNumberTextField(
                      isEmptyBorder: true,
                      height: 38,
                      isEditable: true,
                      hintText: 'Patient Type', // Pass custom hint text
                      controller: patientTypeController,
                      labelText: 'Patient Type :',
                      labelStyle: _labelStyle,
                      textStyle: TextStyle(
                        fontSize:
                            13, // Customize text font size inside the TextField
                        color: patientTypeController.text == 'OP'
                            ? Colors.blue
                            : const Color.fromARGB(
                                255, 219, 23, 9), // Customize color
                        fontWeight: FontWeight.bold, // Customize text weight
                      ),

                      prefixIcon: Icons.person,
                      suffixIcon: Icons.arrow_drop_down,
                      enableTap: true,
                      suffixiconSize: 30,
                      inputFormatters: [
                        BackspaceSyncFormatter(
                          dontallowsingleCharacter: true,
                          onCleared: () {
                            setState(() {
                              clearAllFields();
                            });
                          },
                        ),
                      ],
                      onTap: () async {
                        final dataList = await fetchApiData(68, false);
                        showaddinfoDialogue(
                          showSearchBar: false,
                          context: context,
                          dataList: dataList,
                          icon: Icons.person,
                          heading: 'Choose Patient Type',
                          height: 300,
                          selectedValues: (displayValue, dataValue) {
                            // Only clear if the value actually changed
                            if (_lastPatientType != null &&
                                _lastPatientType != displayValue) {
                              clearalldatas();
                            }

                            setState(() {
                              patientTypeController.text = displayValue;
                              _lastPatientType =
                                  displayValue; // update last selected value
                            });
                            WidgetsBinding.instance.addPostFrameCallback((_) {
                              FocusScope.of(context)
                                  .requestFocus(patientIdFocusNode);
                            });
                          },
                        );
                      },
                    ),
                    RefNumberTextField(
                      focusNode: patientIdFocusNode,
                      borderColor: Colors.blue,
                      height: 38,
                      isEditable: patientTypeController.text.isEmpty ? false : true,
                      hintText: 'Search Patient ID...', // Pass custom hint text
                      controller: patientIdController,
                      labelText: 'Patient ID :',
                      labelStyle: _labelStyle,
                      prefixIcon: Icons.search,
                      textStyle: _textStyle,
                      suffixIcon: Icons.send,
                      suffixiconSize: 18,
                      onSuffixTap: () {
                        _searchPatientData();
                      },
                      onsubmitted: (_) {
                        _searchPatientData();
                      },
                      onChanged: (_) {
                        clearalldatas();
                      },
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    ),
                  ],
                ),
              ),
            ),
            if (ipPatientData == null && opPatientData == null) ...[
              SizedBox(
                height: MediaQuery.of(context).size.height * 0.6,
                width: double.infinity,
                child: const Center(
                  child: EmptyWidget(
                    message: 'Search for a Patient to start',
                    messageTextColor: Colors.grey,
                    color: Color.fromARGB(255, 82, 94, 119),
                    main: "Enter Patient ID",
                    mainTextColor: Color.fromARGB(255, 82, 94, 119),
                    icon: FontAwesomeIcons.userTie,
                  ),
                ),
              )
            ] else if (_isLoading) ...[
              SizedBox(
                height: MediaQuery.of(context).size.height * 0.6,
                width: double.infinity,
                child: const Center(
                  child: CustomProgressIndicator(),
                ),
              )
            ] else ...[
              Padding(
                padding: const EdgeInsets.only(left: 8, right: 8, top: 12),
                child: showPatientCardOpIp(
                  user: widget.user,
                  patientType: patientTypeController.text,
                  ipPatientData: ipPatientData,
                  opPatientData: opPatientData,
                  showPatientInfo: showpatientinfo,
                  showpatientHistory: showPatientHistory,
                  showBlockScreen: showblockscreen,
                  showUnblockScreen: showunblockscreen,
                  showeditdetails: showEditDetailsOption,
                  whichScreen: 'Advance/Refund',
                  clearAfterBlock: () {
                    clearalldatas();
                  },
                  dobNotDefinedCloseDialogue: () {
                    clearalldatas();
                  },
                ),
              ),
              if ((ipPatientData?.hopapatientblocking ?? 0) == 0 &&
                  (opPatientData?.hopapatientblocking ?? 0) == 0) ...[
                if (showAdvanceOption)
                  Align(
                    alignment: Alignment.bottomRight,
                    child: Padding(
                      padding:
                          const EdgeInsets.only(top: 15, right: 10, left: 8),
                      child: SizedBox(
                        width: 150,
                        child: CustomButton(
                          onPressed: () {
                            setState(() {
                              showadvancewidget = true;
                            });
                            scrollToBottom();
                          },
                          text: 'Advance',
                          showVertically: true,
                          icon: MdiIcons.handCoin,
                          padding: const EdgeInsets.all(3),
                          backgroundColor:
                              Provider.of<ColorNotifier>(context).selectedColor,
                          fontSize: 12,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(2)),
                        ),
                      ),
                    ),
                  ),
                if (advanceTableModel.isNotEmpty || refundTableModel.isNotEmpty)
                  Padding(
                      padding: const EdgeInsets.only(
                        left: 8,
                        right: 8,
                      ),
                      child: AdvanceRefundTable(
                        advanceTableDetails: advanceTableModel,
                        refundTableDetails: refundTableModel,
                        user: widget.user,
                        showrefundsave: showRefundSave,
                        showrefundOption: showRefundOption,
                        ipPatientData: ipPatientData,
                        opPatientData: opPatientData,
                        patientType: patientTypeController.text,
                      )),
                if (showadvancewidget == true && showAdvanceOption == true) ...[
                  Align(
                    alignment: Alignment.bottomLeft,
                    child: AdvanceSubScreen(
                      user: widget.user,
                      showAdvanceSave: showAdvanceSave,
                      ipPatientData: ipPatientData,
                      opPatientData: opPatientData,
                      patientType: patientTypeController.text,
                    ),
                  ),
                ],
                const SizedBox(
                  height: 15,
                )
              ] else ...[
                const SizedBox(
                  height: 70,
                ),
                const EmptyWidget(
                  message:
                      ' This patient is currently blocked. \n Please unblock to continue',
                  messageTextColor: Color.fromARGB(255, 250, 120, 120),
                  color: Color(0xFFE57373),
                  main: 'Blocked patient',
                  mainTextColor: Color(0xFFD32F2F),
                  icon: Icons.no_accounts,
                  iconsize: 48,
                )
              ]
            ]
          ],
        ),
      )),
    );
  }

  void _performbackaction() {
    if (patientIdController.text.isEmpty) {
      Navigator.pushReplacement(
          context,
          MaterialPageRoute(
              builder: (context) =>
                  BasePage(user: widget.user, section: false)));
    } else {
      showLeaveWithoutConsultingDialog.show(
        context: context,
        confirmButtonColor: Colors.white,
        headerBackgroundColor: Colors.red.shade600,
        heading: 'Leave Advance/Refund Screen?',
        message:
            'You have unsaved data in the current screen. Do you want to Leave?',
        cancelButtonText: 'No',
        confirmButtonText: 'Yes',
        headingTextColor: Colors.white,
        cancelbuttoncolor: Colors.red.shade600,
        confirmbuttontextcolor: Colors.grey.shade700,
        cancelButtonTextcolor: Colors.white,
        onConfirm: () {
          Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                  builder: (context) =>
                      BasePage(user: widget.user, section: false)));
        },
      );
    }
  }
}
