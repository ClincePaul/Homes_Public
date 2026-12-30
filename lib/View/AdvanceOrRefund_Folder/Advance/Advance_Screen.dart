import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:homes/Controllers/Advance_Screen_Controllers/AdvanceScreen_Particular_Controller.dart';
import 'package:homes/Controllers/Advance_Screen_Controllers/AdvanceScreen_Save_Controller.dart';
import 'package:homes/Global_Widgets/Buttons/Custom_Button.dart';
import 'package:homes/Global_Widgets/Common_Print/Advance_print_helper.dart';
import 'package:homes/Global_Widgets/Custom_TextFields/Advance_Refund_Textfield.dart';
import 'package:homes/Global_Widgets/PaymentMethodTable/Payment_Methode_Table.dart';
import 'package:homes/Global_Widgets/PaymentMethodTable/paymentmethodTableStore.dart';
import 'package:homes/utils/date_converters/Date_Converter.dart';
import 'package:homes/Global_Widgets/No_to_WordConverter.dart';
import 'package:homes/Models/Advance_Models/Advance_Particular_Model.dart';
import 'package:homes/Models/IP_Billing_Models/IP_Patient_Card_Model.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/Models/OP_BillScreen_Models/Patient_Bill_Card_Model.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:homes/Providers/Starting_Page_Provider.dart';
import 'package:homes/constants/color_consts.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/View/AdvanceOrRefund_Folder/Advance/advance_split_up_sheet.dart';
import 'package:homes/View/AdvanceOrRefund_Folder/Advance/particular_selection_sheet.dart';
import 'package:homes/View/AdvanceOrRefund_Folder/Advance/table_detail_function.dart';
import 'package:homes/View/AdvanceSearch_Folder/Advance_Search/AdvanceSearch_helperClasses.dart'
    as custom;
import 'package:homes/utils/input_formaters/backspace_inputformaters.dart';
import 'package:homes/utils/input_formaters/maximum_value_formater.dart';
import 'package:homes/utils/input_formaters/no_entry_formater.dart';
import 'package:flutter_material_design_icons/flutter_material_design_icons.dart';
import 'package:provider/provider.dart';

class AdvanceSubScreen extends StatefulWidget {
  final LoginModel user;
  final bool showAdvanceSave;
  final InpatientCardModel? ipPatientData;
  final PatientBillingCardModel? opPatientData;
  final String patientType;

  const AdvanceSubScreen({
    super.key,
    required this.user,
    required this.showAdvanceSave,
    this.ipPatientData,
    this.opPatientData,
    required this.patientType,
  });

  @override
  State<AdvanceSubScreen> createState() => _AdvanceSubScreenState();
}

class _AdvanceSubScreenState extends State<AdvanceSubScreen> {
  final TextEditingController particularController = TextEditingController();
  final TextEditingController todayReceivingAmount = TextEditingController();
  final TextEditingController amountInWordsController = TextEditingController();
  final TextEditingController receivedFromController = TextEditingController();
  final TextEditingController mainRemarksController = TextEditingController();
  //controllers in bottom sheet

  final TextEditingController noOfCourseController = TextEditingController();
  final TextEditingController durationGapController = TextEditingController();

  List<TextEditingController> tabledateControllers = [];
  List<TextEditingController> tableamountControllers = [];
  List<TextEditingController> tableRemarksController = [];

  final FocusNode amountFocusnode = FocusNode();
  final FocusNode receivedFromFocusnode = FocusNode();
  final FocusNode mainRemarksFocusnode = FocusNode();

  final TextStyle _labelStyle = const TextStyle(
      fontSize: 10.5, color: Color(0xFF455A64), fontWeight: FontWeight.w500);

  final TextStyle _hintStyle = const TextStyle(
      fontSize: 10.5,
      color: Color.fromARGB(255, 100, 115, 122),
      fontWeight: FontWeight.w500);

  final TextStyle _textStyle = const TextStyle(
    fontSize: 12.4, // Customize text font size inside the TextField
    color: Colors.black, // Customize color
    fontWeight: FontWeight.bold, // Customize text weight
  );
  late Future<List<Investigation>> _futureInvestigations;
  final InvestigationController _controller = InvestigationController();
  Investigation? selectedInvestigation;
  String selectedSplitUpValue = 'no';

  int sectiondata = 0;
  int finanacialyeardata = 0;
  bool _guardSaving = false;

  @override
  void initState() {
    super.initState();

    todayReceivingAmount.addListener(() {
      String amountText = todayReceivingAmount.text;
      setState(() {});
      if (amountText.isNotEmpty) {
        int? amount = int.tryParse(amountText);
        if (amount != null) {
          // Convert the number to words and update the second text field
          String words = convertToWords(amount);
          amountInWordsController.text = words;
        } else {
          amountInWordsController.clear(); // Clear if the input is invalid
        }
      } else {
        amountInWordsController
            .clear(); // Clear the second field if the first one is empty
      }
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    sectiondata =
        context.watch<startingpageprovider>().selectedsection!.toInt();
    finanacialyeardata =
        context.watch<startingpageprovider>().selectedfinancialyear!.toInt();
  }

  void clearallFields() {
    particularController.clear();
    selectedSplitUpValue = 'no';
    tabledateControllers = [];
    tableamountControllers = [];
    tableRemarksController = [];
    noOfCourseController.clear();
    durationGapController.clear();
    amountInWordsController.clear();
    todayReceivingAmount.clear();
    receivedFromController.clear();
    mainRemarksController.clear();
    selectedInvestigation = null;
  }

  @override
  void dispose() {
    particularController.dispose();
    todayReceivingAmount.dispose();
    amountInWordsController.dispose();
    receivedFromController.dispose();
    mainRemarksController.dispose();
    noOfCourseController.dispose();
    durationGapController.dispose();
    for (final controller in tabledateControllers) {
      controller.dispose();
    }
    for (final controller in tableamountControllers) {
      controller.dispose();
    }
    for (final controller in tableRemarksController) {
      controller.dispose();
    }
    amountFocusnode.dispose();
    receivedFromFocusnode.dispose();
    mainRemarksFocusnode.dispose();
    super.dispose();
  }

  Widget formWidget() {
    return Padding(
      padding: const EdgeInsets.only(right: 12, top: 8),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.only(left: 8),
            width: double.infinity,
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(3),
                topRight: Radius.circular(3),
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(5),
              child: Row(
                children: [
                  const Text(
                    'ADVANCE RECEIPT',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 11.5,
                      color: Color(0xFF37474F),
                    ),
                  ),
                  const Spacer(),
                  Icon(
                    MdiIcons.handCoin,
                    size: 20,
                    color: Provider.of<ColorNotifier>(context).selectedColor,
                  ),
                ],
              ),
            ),
          ),
          const Padding(
            padding: EdgeInsets.only(left: 12),
            child: Divider(
              thickness: 1,
            ),
          ),
          SizedBox(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                RefNumberTextField(
                  isEmptyBorder: true,
                  height: 38,
                  isEditable: true,
                  requiredMark: true,
                  hintText: 'Choose Particular', // Pass custom hint text
                  controller: particularController,
                  labelText: 'Particular(s) :',
                  labelStyle: _labelStyle,
                  hintStyle: _hintStyle,
                  textStyle: _textStyle,
                  prefixIcon: FontAwesomeIcons.vials,
                  suffixIcon: Icons.arrow_drop_down,
                  enableTap: true,
                  suffixiconSize: 30,
                  inputFormatters: [
                    BackspaceSyncFormatter(
                      dontallowsingleCharacter: true,
                      onCleared: () {
                        setState(() {
                          // clearAllFields();
                        });
                      },
                    ),
                  ],
                  onTap: () {
                    _futureInvestigations =
                        _controller.fetchInvestigations(context);
                    showInvestigationsDialog(
                      context: context,
                      futureInvestigations: _futureInvestigations,
                      oninvestigationSelected: (investigation) {
                        setState(() {
                          selectedInvestigation = investigation;
                          particularController.text =
                              selectedInvestigation?.investigationName ?? '';
                        });
                      },
                    );
                  },
                ),
                const SizedBox(
                  width: 10,
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Advance Split Up',
                      style: _labelStyle,
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        CustomButton(
                          onPressed: () {
                            setState(() {
                              selectedSplitUpValue = 'yes';
                              advanceSplitUpSheet(
                                context: context,
                                ipPatientData: widget.ipPatientData,
                                opPatientData: widget.opPatientData,
                                patientType: widget.patientType,
                                user: widget.user,
                                durationGapController: durationGapController,
                                labelstyle: _labelStyle,
                                textStyle: _textStyle,
                                noOfCourseController: noOfCourseController,
                                tableRemarksController: tableRemarksController,
                                tableamountControllers: tableamountControllers,
                                tabledateControllers: tabledateControllers,
                                cancelSplitUp: (changeSplitUp) {
                                  setState(() {
                                    selectedSplitUpValue = 'no';
                                  });
                                },
                                updateClicked: (tableRemarksController,
                                    tableamountControllers,
                                    tabledateControllers) {
                                  tableRemarksController =
                                      tableRemarksController;
                                  tableamountControllers =
                                      tableamountControllers;
                                  tabledateControllers = tabledateControllers;
                                },
                              );
                            });
                          },
                          text: 'Yes',
                          fontSize: 12,
                          icon: Icons.check_circle,
                          iconSize: 20,
                          backgroundColor: selectedSplitUpValue == 'yes'
                              ? Colors.green
                              : Colors.white,
                          borderColor: Colors.green,
                          textColor: selectedSplitUpValue == 'yes'
                              ? Colors.white
                              : Colors.green,
                        ),
                        const SizedBox(width: 8),
                        CustomButton(
                          onPressed: () {
                            setState(() {
                              selectedSplitUpValue = 'no';

                              if (noOfCourseController.text.isNotEmpty &&
                                  durationGapController.text.isNotEmpty) {
                                tableRemarksController.clear();
                                tableamountControllers.clear();
                                tabledateControllers.clear();
                                noOfCourseController.clear();
                                durationGapController.clear();

                                if (context.mounted) {
                                  CoreConsts().showCustomSnackBar(
                                    context: context,
                                    showCloseIcon: true,
                                    borderColor: ColorConstants.brightOrange2,
                                    message: "Advance Split-Up Cleared",
                                    subMessage:
                                        "All advance split-up fields have been reset successfully.",
                                    color: Colors.orangeAccent.shade700,
                                    duration: 4,
                                  );
                                }
                              }
                            });
                          },
                          text: 'No',
                          fontSize: 12,
                          icon: Icons.cancel,
                          iconSize: 20,
                          backgroundColor: selectedSplitUpValue == 'no'
                              ? Colors.red
                              : Colors.white,
                          borderColor: Colors.red,
                          textColor: selectedSplitUpValue == 'no'
                              ? Colors.white
                              : Colors.red,
                        ),
                      ],
                    ),
                  ],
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
                  height: 42,
                  isEditable: true,
                  controller: todayReceivingAmount, // Pass the controller
                  hintText: 'Enter Amount',
                  textStyle: _textStyle.copyWith(
                      fontSize: 18, color: const Color.fromARGB(255, 7, 65, 9)),
                  labelText: 'Amount:',
                  prefixIcon: Icons.currency_rupee,
                  labelStyle: _labelStyle,
                  hintStyle: _hintStyle,
                  prefixIconColor: const Color.fromARGB(255, 7, 65, 9),
                  requiredMark: true,
                  isEmptyBorder: todayReceivingAmount.text.isEmpty,
                  focusNode: amountFocusnode,
                  onsubmitted: (_) {
                    FocusScope.of(context).requestFocus(receivedFromFocusnode);
                  },
                  inputFormatters: [
                    FilteringTextInputFormatter
                        .digitsOnly, // Allow only numeric input
                    maxValueFormatter(10000000000)
                  ],
                ),
                const SizedBox(
                  width: 5,
                ),
                RefNumberTextField(
                  height: 43,
                  borderColor: Colors.blueGrey.shade700,
                  isEditable: true,
                  controller: amountInWordsController, // Pass the controller
                  hintText: 'Amount (Words)',
                  prefixIcon: Icons.currency_rupee,
                  prefixIconColor: const Color.fromARGB(255, 7, 65, 9),
                  textStyle: const TextStyle(
                    fontSize: 14.4,
                    fontWeight: FontWeight.bold,
                    color: Color.fromARGB(255, 6, 87, 9),
                  ), // Use the labelStyle, or default to bold if null
                  labelText: 'Amount (Words):',
                  labelStyle: _labelStyle,
                  hintStyle: _hintStyle,
                  inputFormatters: [NoInputFormatter()],
                ),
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
                  height: 38,
                  isEditable: true,
                  controller: receivedFromController, // Pass the controller
                  hintText: 'Received From',
                  prefixIcon: Icons.person,
                  labelStyle: _labelStyle,
                  hintStyle: _hintStyle,
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(
                        r'[a-zA-Z .]')), // Allow letters, spaces, and dot
                    custom.SafeUpperCaseTextFormatter(),
                  ],
                  textStyle: _textStyle,
                  labelText: 'Received From :',
                  focusNode: receivedFromFocusnode,
                  onsubmitted: (_) {
                    FocusScope.of(context).requestFocus(mainRemarksFocusnode);
                  },
                ),
              ],
            ),
          ),
          const SizedBox(
            height: 8,
          ),
          SizedBox(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                RefNumberTextField(
                  height: 38,
                  isEditable: true,
                  prefixIcon: Icons.message,
                  controller: mainRemarksController,
                  hintText: 'Remarks', // Pass custom hint text
                  labelText: 'Remarks:',
                  labelStyle: _labelStyle,
                  hintStyle: _hintStyle,
                  textStyle: _textStyle,
                  focusNode: mainRemarksFocusnode,
                  inputFormatters: [
                    custom.SafeUpperCaseTextFormatter(),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(
            height: 12,
          ),
        ],
      ),
    );
  }

  Widget paymentMethodTableWidget() {
    return PaymentmethodeTable(
      totalAmount: double.tryParse(todayReceivingAmount.text) ?? 0.0,
      onPaymentMethodCreated: (dynamic) {},
      text: false,
      button1: false,
      button2: (todayReceivingAmount.text.isNotEmpty &&
              particularController.text.isNotEmpty &&
              widget.showAdvanceSave)
          ? true
          : false,
      buttontext2name: 'Save',
      isCreditBill: false,
      onConfirmPressed: () {
        _performSaveAction(context);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    return Padding(
      padding: const EdgeInsets.only(left: 8, top: 12),
      child: screenWidth > 800
          ? Row(
              children: [
                Expanded(
                  flex: 3,
                  child: Container(
                      height: 400,
                      //width: screenWidth > 800 ? screenWidth * 0.8 : screenWidth,
                      decoration: BoxDecoration(
                          color: Colors.white,
                          border: Border.all(
                              width: 0.5, color: Colors.blueGrey.shade600)),
                      child: formWidget()),
                ),
                const SizedBox(
                  width: 6,
                ),
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: Container(
                    color: Colors.white,
                    height: 400,
                    width: 400,
                    child: Padding(
                      padding: const EdgeInsets.all(0),
                      child: paymentMethodTableWidget(),
                    ),
                  ),
                )
              ],
            )
          : Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: Container(
                      height: 400,
                      width:
                          screenWidth > 800 ? screenWidth * 0.8 : screenWidth,
                      decoration: BoxDecoration(
                          color: Colors.white,
                          border: Border.all(
                              width: 0.5, color: Colors.blueGrey.shade600)),
                      child: formWidget()),
                ),
                const SizedBox(
                  height: 5,
                ),
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: Container(
                    color: Colors.white,
                    height: 400,
                    width: 400,
                    child: Padding(
                      padding: const EdgeInsets.all(0),
                      child: paymentMethodTableWidget(),
                    ),
                  ),
                )
              ],
            ),
    );
  }

  void _performSaveAction(BuildContext contex) async {
    if (_guardSaving) return; // Guard: prevent multiple simultaneous calls
    _guardSaving = true;
    try {
      if (selectedInvestigation != null &&
          particularController.text.isNotEmpty &&
          todayReceivingAmount.text.isNotEmpty) {
        final paymentData = PaymentMethodStore().data;

        AdvanceSaveController savecontroller = AdvanceSaveController();

        final tableDetails = buildTableDetails(
          tableRemarksController: tableRemarksController,
          tableamountControllers: tableamountControllers,
          tabledateControllers: tabledateControllers,
        );
        Map<String, dynamic> patientJson = {};

        if (widget.patientType == 'OP') {
          patientJson = {
            "hopapatient": widget.opPatientData?.hoPaPatient ?? '',
            "receiptno": widget.ipPatientData?.receiptno ?? '', //-----------
            "receiptdate": extractDateOnly(
                (widget.opPatientData?.receiptDate ?? '').toString()),
            "accountdate": extractDateOnly(
              (widget.ipPatientData?.accountdate ?? '').toString(),
            ), //----------------
            "patientname": widget.opPatientData?.patientName ?? '',
            "patientdetails":
                widget.opPatientData?.houseName, // patientdetails in DB
            "age": widget.opPatientData?.fullage ?? '', // age in DB
            "sex": widget.opPatientData?.sex ?? '',
          };
        } else if (widget.patientType == 'IP') {
          patientJson = {
            "hopapatient": widget.ipPatientData?.hopapatient ?? '',
            "receiptno": widget.ipPatientData?.receiptno ?? '',
            "receiptdate": extractDateOnly(
                (widget.ipPatientData?.receiptdate ?? '').toString()),
            "accountdate": extractDateOnly(
                (widget.ipPatientData?.accountdate ?? '').toString()),
            "patientname":
                widget.ipPatientData?.patientname ?? '', // patientname in DB
            "patientdetails":
                widget.ipPatientData?.housename, // patientdetails in DB
            "age": widget.ipPatientData?.age ?? '', // age in DB
            "sex": widget.ipPatientData?.sex ?? '',
          };
        } else {}

        final sendingData = {
          "option": "fladvance1",
          "data": {
            "code": widget.ipPatientData?.code ?? '',
            "hosuhospital": sectiondata, // Dummy value, adjust accordingly
            "hosufinancialyear":
                finanacialyeardata, // Dummy value, adjust accordingly
            "inpatientno":
                widget.ipPatientData?.inpatientno ?? '', // inpatientno in DB
            "transactionno": '',
            "hosudepartment": selectedInvestigation?.hosuDepartment,
            "hosusubdepartment": selectedInvestigation
                ?.hosuSubDepartment, // Dummy value, adjust accordingly
            "hosuinvestigation": selectedInvestigation?.hosuInvestigation,
            "advancetype": widget.patientType == 'OP'
                ? 'O'
                : widget.patientType == 'IP'
                    ? 'I'
                    : '',
            ...patientJson,
            "advanceamount": todayReceivingAmount.text,
            "entryuserid": widget.user.data?.userdata.suuser,
            "remarks": mainRemarksController.text, // remarks in DB
            "flag": 1, // Dummy value, adjust accordingly
            "hopaprovisional": 0, // Dummy value, adjust accordingly
            "noofcourses": noOfCourseController.text, // noofcourses in DB
            "receivedfrom": receivedFromController.text, // receivedfrom in DB
            "detail": tableDetails,
            //"upi":paymentData.cardamount

            "cardamount": paymentData.cardamount,
            "upiamount": paymentData.upiamount,
            "netbankingamount": paymentData.netbankingamount,
            "cashamount": paymentData.cashamount,
            "cashpaymentmethod": paymentData.cashamount > 0 ? "C" : "",
            "upipaymentmethod": paymentData.upiamount > 0 ? "U" : "",
            "cardpaymentmethod": paymentData.cardamount > 0 ? "D" : "",
            "netbankingpaymentmethod":
                paymentData.netbankingamount > 0 ? "N" : "",
            "upitransactionid": paymentData.upitransactionid,
            "upibankname": paymentData.upibankname,
            "upiremarks": paymentData.upiremarks,
            "cardtransactionid": paymentData.cardtransactionid,
            "cardbankname": paymentData.cardbankname,
            "cardremarks": paymentData.cardremarks,
            "netbankingtransactionid": paymentData.netbankingtransactionid,
            "netbankingbankname": paymentData.netbankingbankname,
            "netbankingremarks": paymentData.netbankingremarks,
          }
        };

        print('patient json is  = ${patientJson}');

        final responseCode = await savecontroller.advanceSaving(
            context: context, sendingData: sendingData);

        // Handle response code
        if (responseCode != null) {
          clearallFields();
          CoreConsts().showCustomSnackBar(
            leading: FontAwesomeIcons.save,
            context: context,
            showCloseIcon: true,
            borderColor: ColorConstants.successColor,
            message: 'Data saved successfully',
            subMessage: "The data has been successfully saved.",
            color: ColorConstants.successColor,
            duration: 3,
          );
          commonCodeBasedJspPrinting(
              location: 'Advance/Refund',
              automaticprinting: true,
              user: widget.user,
              context: context,
              code: responseCode,
              fromAdvance: true);
        }
      }
    } catch (e) {
      CoreConsts().showCustomSnackBar(
        context: context,
        showCloseIcon: true,
        borderColor: ColorConstants.errorColor,
        message: 'Failed to save data',
        subMessage: 'Please try again.',
        color: ColorConstants.errorColor,
        duration: 3,
      );
    } finally {
      _guardSaving = false;
    }
  }
}
