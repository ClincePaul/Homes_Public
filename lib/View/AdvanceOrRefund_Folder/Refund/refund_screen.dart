import 'package:flutter/material.dart';
import 'package:homes/Controllers/Refund_Screen_Controllers/refund_save_controller.dart';
import 'package:homes/Global_Widgets/Buttons/Custom_Button.dart';
import 'package:homes/Global_Widgets/Cards/Patient_Card/patient_card_mini/patient_card_helper_op_ip.dart';
import 'package:homes/Global_Widgets/Common_Print/Advance_print_helper.dart';
import 'package:homes/Global_Widgets/Custom_TextFields/Advance_Refund_Textfield.dart';
import 'package:homes/utils/date_converters/Date_Converter.dart';
import 'package:homes/Global_Widgets/Search_bars/Filter_SearchBar.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/Models/Advance_Models/adv_ref_table_model.dart';
import 'package:homes/Models/IP_Billing_Models/IP_Patient_Card_Model.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/Models/OP_BillScreen_Models/Patient_Bill_Card_Model.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:homes/Providers/Starting_Page_Provider.dart';
import 'package:homes/constants/color_consts.dart';
import 'package:homes/utils/input_formaters/digit_only_formater.dart';
import 'package:homes/utils/input_formaters/no_entry_formater.dart';
import 'package:homes/utils/input_formaters/uppercase_letter_only_formater.dart';
import 'package:provider/provider.dart';

class RefundSubScreen extends StatefulWidget {
  final AdvanceDetails? advanceDetails;
  final LoginModel user;
  final bool showRefundSave;
  final InpatientCardModel? ipPatientData;
  final PatientBillingCardModel? opPatientData;
  final String patientType;

  const RefundSubScreen({
    super.key,
    this.advanceDetails,
    required this.user,
    required this.showRefundSave,
    required this.ipPatientData,
    required this.opPatientData,
    required this.patientType,
  });

  @override
  State<RefundSubScreen> createState() => _RefundSubScreenState();
}

class _RefundSubScreenState extends State<RefundSubScreen> {
  final TextEditingController advanceDateController = TextEditingController();
  final TextEditingController particularController = TextEditingController();
  final TextEditingController advanceAmountController = TextEditingController();
  final TextEditingController refundToController = TextEditingController();
  final TextEditingController refundAmountController = TextEditingController();
  final TextEditingController remarksController = TextEditingController();
  final FocusNode refundToFocusnode = FocusNode();
  final FocusNode refundAmountFocusnode = FocusNode();
  final FocusNode remarksFocusnode = FocusNode();

  final TextStyle _labelStyle = const TextStyle(
      fontSize: 10.5, color: Color(0xFF455A64), fontWeight: FontWeight.w500);
  final TextStyle _hintStyle = const TextStyle(
      fontSize: 10.5,
      color: Color.fromARGB(255, 100, 115, 122),
      fontWeight: FontWeight.w500);

  final TextStyle _textStyle = const TextStyle(
    fontSize: 13, // Customize text font size inside the TextField
    color: Colors.black, // Customize color
    fontWeight: FontWeight.bold, // Customize text weight
  );
  double textFieldHeight = 38;
  bool guardRefundSave = false;
  int sectiondata = 0;
  int finanacialyeardata = 0;

  @override
  void initState() {
    super.initState();

    // Automatically give focus to refundToFocusnode when widget opens
    WidgetsBinding.instance.addPostFrameCallback((_) {
      FocusScope.of(context).requestFocus(refundToFocusnode);
      fetchAndAssignAdvanceData();
      assignPatientName();
    });
    refundToController.addListener(_onTextChanged);
    refundAmountController.addListener(_onTextChanged);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    sectiondata =
        context.watch<startingpageprovider>().selectedsection!.toInt();
    finanacialyeardata =
        context.watch<startingpageprovider>().selectedfinancialyear!.toInt();
  }

  void assignPatientName() {
    String name = '';
    if (widget.patientType == "IP") {
      name = widget.ipPatientData?.patientname ?? '';
    } else if (widget.patientType == "OP") {
      name = widget.opPatientData?.patientName ?? '';
    }
    refundToController.text = name;
  }

  void _checkRefundAmount() {
    // Get the current values from the controllers
    double advanceAmount = double.tryParse(advanceAmountController.text) ?? 0;
    double refundAmount = double.tryParse(refundAmountController.text) ?? 0;

    // If refund amount exceeds advance amount, update refund amount
    if (refundAmount > advanceAmount) {
      // Restrict refund amount to the value of advance amount
      refundAmountController.text = advanceAmount.round().toString();
      // Move the cursor to the end of the text field
      refundAmountController.selection =
          TextSelection.collapsed(offset: refundAmountController.text.length);
    }
  }

  void _onTextChanged() {
    setState(() {}); // rebuild UI when text changes
  }

  void fetchAndAssignAdvanceData() {
    advanceDateController.text = widget.advanceDetails?.advanceDate != null
        ? formatDateTimeToDDMMYYYYHHMM12(widget.advanceDetails!.advanceDate)
        : '';
    particularController.text = widget.advanceDetails?.investigationName ?? '';
    advanceAmountController.text =
        widget.advanceDetails?.advanceAmount.round().toString() ?? '';
  }

  @override
  void dispose() {
    advanceDateController.dispose();
    particularController.dispose();
    advanceAmountController.dispose();
    refundToController.dispose();
    refundAmountController.dispose();
    remarksController.dispose();
    refundToFocusnode.dispose();
    refundAmountFocusnode.dispose();
    remarksFocusnode.dispose();
    refundToController.removeListener(_onTextChanged);
    refundAmountController.removeListener(_onTextChanged);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Column(
          children: [
            showPatientCardOpIp(
              user: widget.user,
              patientType: widget.patientType,
              ipPatientData: widget.ipPatientData,
              opPatientData: widget.opPatientData,
              showPatientInfo: false,
              showpatientHistory: false,
              showBlockScreen: false,
              showUnblockScreen: false,
              whichScreen: 'Advance/Refund',
              clearAfterBlock: () {},
              dobNotDefinedCloseDialogue: () {},
            ),
            const SizedBox(
              height: 15,
            ),
            Container(
              decoration: BoxDecoration(
                  color: Colors.white,
                  border:
                      Border.all(width: 0.5, color: Colors.blueGrey.shade600)),
              child: Column(
                children: [
                  AbsorbPointer(
                    child: Container(
                      color: Colors.grey.shade100,
                      child: Column(
                        children: [
                          const SizedBox(
                            height: 5,
                          ),
                          const Align(
                            alignment: Alignment.topLeft,
                            child: Padding(
                              padding: EdgeInsets.only(left: 10, bottom: 4),
                              child: Text(
                                'Advance Details',
                                style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.blueGrey,
                                    fontSize: 11),
                              ),
                            ),
                          ),
                          SizedBox(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                RefNumberTextField(
                                  height: textFieldHeight,
                                  isEditable: true,
                                  borderColor: Colors.grey.shade600,
                                  hintText: 'Date', // Pass custom hint text
                                  controller: advanceDateController,
                                  labelText: 'Date:',
                                  labelStyle: _labelStyle,
                                  textStyle: _textStyle.copyWith(
                                      color: Colors.grey.shade700),
                                  hintStyle: _hintStyle,
                                  inputFormatters: [
                                    NoInputFormatter(),
                                  ],
                                ),
                                const SizedBox(
                                  width: 10,
                                )
                              ],
                            ),
                          ),
                          const SizedBox(
                            height: 5,
                          ),
                          SizedBox(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                RefNumberTextField(
                                  height: textFieldHeight,
                                  isEditable: true,
                                  borderColor: Colors.grey.shade600,
                                  hintText:
                                      'Particular(s)', // Pass custom hint text
                                  controller: particularController,
                                  labelText: 'Particular(s):',
                                  labelStyle: _labelStyle,
                                  textStyle: _textStyle.copyWith(
                                      color: Colors.grey.shade700),
                                  hintStyle: _hintStyle,
                                ),
                                RefNumberTextField(
                                  height: textFieldHeight,
                                  isEditable: true,
                                  borderColor: Colors.grey.shade600,
                                  hintText:
                                      'Advance Amt', // Pass custom hint text
                                  controller: advanceAmountController,
                                  labelText: 'Advance Amt:',
                                  labelStyle: _labelStyle,
                                  textStyle: _textStyle.copyWith(
                                      color: Colors.grey.shade700),
                                  hintStyle: _hintStyle,
                                ),
                                const SizedBox(
                                  width: 10,
                                )
                              ],
                            ),
                          ),
                          const SizedBox(
                            height: 20,
                          )
                        ],
                      ),
                    ),
                  ),
                  const Divider(
                    thickness: 1,
                    color: Colors.black,
                  ),
                  const Divider(
                    thickness: 1,
                    color: Colors.black,
                  ),
                  const SizedBox(
                    height: 3,
                  ),
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Padding(
                      padding: EdgeInsets.only(
                        left: 10,
                        bottom: 4,
                      ),
                      child: Text(
                        'Refund Details',
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF455A64),
                            fontSize: 12.5),
                      ),
                    ),
                  ),
                  SizedBox(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        RefNumberTextField(
                          height: textFieldHeight,
                          isEditable: true,
                          requiredMark: true,
                          isEmptyBorder: true,
                          hintText: 'Refund To', // Pass custom hint text
                          controller: refundToController,
                          labelText: 'Refund To:',
                          labelStyle: _labelStyle,
                          textStyle: _textStyle,
                          hintStyle: _hintStyle,
                          focusNode: refundToFocusnode,
                          onsubmitted: (_) {
                            FocusScope.of(context)
                                .requestFocus(refundAmountFocusnode);
                          },
                          inputFormatters: [
                            UppercaseLettersWithSpecialFormatter()
                          ],
                        ),
                        RefNumberTextField(
                          height: textFieldHeight,
                          isEditable: true,
                          requiredMark: true,
                          isEmptyBorder: true,
                          hintText:
                              'Refund Amount (max ${advanceAmountController.text})', // Pass custom hint text
                          controller: refundAmountController,
                          labelText: 'Refund Amount:',
                          labelStyle: _labelStyle,
                          textStyle: _textStyle,
                          hintStyle: _hintStyle,
                          focusNode: refundAmountFocusnode,
                          onChanged: (value) {
                            _checkRefundAmount();
                          },
                          onsubmitted: (_) {
                            FocusScope.of(context)
                                .requestFocus(remarksFocusnode);
                          },
                          inputFormatters: [OnlyDigitsFormatter()],
                        ),
                        const SizedBox(
                          width: 10,
                        )
                      ],
                    ),
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                  SizedBox(
                    child: Row(
                      children: [
                        RefNumberTextField(
                          height: textFieldHeight,
                          isEditable: true,
                          hintText: 'Remarks', // Pass custom hint text
                          controller: remarksController,
                          labelText: 'Remarks:',
                          labelStyle: _labelStyle,
                          textStyle: _textStyle,
                          hintStyle: _hintStyle,
                          borderColor: Colors.black,
                          focusNode: remarksFocusnode,
                          inputFormatters: [UpperCaseTextFormatter()],
                        ),
                        const SizedBox(
                          width: 10,
                        )
                      ],
                    ),
                  ),
                  if (refundAmountController.text.isNotEmpty &&
                      refundToController.text.isNotEmpty &&
                      widget.showRefundSave)
                    Padding(
                      padding:
                          const EdgeInsets.only(top: 12, bottom: 8, right: 10),
                      child: Align(
                        alignment: Alignment.bottomRight,
                        child: SizedBox(
                          width: 100,
                          child: CustomButton(
                            onPressed: () {
                              _performSaveAction(context);
                            },
                            backgroundColor: Provider.of<ColorNotifier>(context)
                                .selectedColor,
                            text: 'Save',
                            icon: Icons.save,
                            showVertically: true,
                            fontSize: 12,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadiusGeometry.circular(2)),
                          ),
                        ),
                      ),
                    ),
                  const SizedBox(
                    height: 8,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _performSaveAction(BuildContext context) async {
    if (guardRefundSave) return;
    guardRefundSave = true;

    try {
      RefundSaveController controller = RefundSaveController();
      final AdvanceDetails? advanceData = widget.advanceDetails;
      final Map<String, dynamic> responseJson = {
        "flag": advanceData?.flag ?? 0,
        "voucherno": advanceData?.voucherno ?? 0,
        "voucherdate": advanceData?.advanceDate.toString() ?? '', //have to work
//------------------------------------------------------section 2-----------------------------------------------//
        "patientId": widget.patientType == 'OP'
            ? advanceData?.patientno ?? 0
            : advanceData?.inpatientno ?? 0,
        "name": advanceData?.patientname ?? 0,
        "age": advanceData?.age ?? 0,
        "sex": advanceData?.sex ?? '',
        "details": advanceData?.patientdetails ?? '',
        "doctor": advanceData?.doctorname ?? '',
        "clinicalunitname": advanceData?.clinicalunitname ?? '',
//------------------------------------------------------section 3-------------------------------------------------//
        "ipNo": advanceData?.inpatientno ?? 0,
        "Ward": advanceData?.wardname ?? '',
        "bedcatg": advanceData?.bedcategoryname ?? '',
        "bedno": advanceData?.bedno ?? '',
//-------------------------------------------------------section 4--------------------------------------------//
        "particular": advanceData?.investigationName.toString() ?? '',
        "advanceamount": advanceData?.advanceAmount.round() ?? 0,
        "refundto": refundToController.text,
        "refundamount": double.tryParse(refundAmountController.text) ?? 0.0,
        "remarks": remarksController.text,
//-------------------------------------------------------section 5----------------------------------------------//
        "hosuInvestigation": advanceData?.hosuInvestigation ?? 0,
        "hosuDepartment": advanceData?.hosuDepartment ?? 0,
        "hosuSubDepartment": advanceData?.hosuSubDepartment ?? 0,
        // codes: int.tryParse(_codecontroller.text) ?? 0,
//------------------------------------------additional datas below-------------------------------------------//
        "entryuserid": widget.user.data!.userdata.suuser!,
        "hocorefund": advanceData?.hocorefund ?? 0,
        "hosuhospital": sectiondata,
        "hosufinancialyear": finanacialyeardata,
        "sucompany": sectiondata,
        "hopapatient": advanceData?.hopapatient ?? 0,
        "transactionno": advanceData?.transactionno ?? 0,
        "accountdate": advanceData?.accountdate ?? 0,
        "advancetype": advanceData?.advancetype ?? '',
        "codes": advanceData?.code ?? 0,
        "hocoadvance": advanceData?.hocoadvance ?? 0,
      };

      // Retrieve values from your controllers
      final responseCode = await controller.submitRefundReceiptData(
        context: context,
        responseJsonData: responseJson,
      );

      // Handle response code
      if (responseCode != null) {
        CoreConsts().showCustomSnackBar(
          leading: Icons.check_circle,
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
          fromAdvance: false,
        );
      }
    } catch (e) {
      // show error message if needed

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
      guardRefundSave = false;
    }
  }
}
