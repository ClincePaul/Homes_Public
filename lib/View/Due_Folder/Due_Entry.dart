import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:homes/Controllers/BedScreen_Controllers/BedScreen_controller.dart';
import 'package:homes/Controllers/Due_Controllers/Due_Jasper_Controller.dart';
import 'package:homes/Global_Widgets/Appbars/CommonAppbar.dart';
import 'package:homes/Global_Widgets/Buttons/Custom_Icon_Button.dart';
import 'package:homes/Global_Widgets/Buttons/floating_action_button/Common_Floatingactionbutton.dart';
import 'package:homes/Global_Widgets/CustomBottomsheet.dart';
import 'package:homes/Global_Widgets/Custom_Footers/Custom_Footer.dart';
import 'package:homes/Global_Widgets/Custom_Footers/Navigation_functions.dart';
import 'package:homes/Global_Widgets/Custom_TextFields/Advance_Refund_Textfield.dart';
import 'package:homes/Global_Widgets/Custom_TextFields/Custom_Textfield.dart';
import 'package:homes/utils/date_converters/Date_Converter.dart';
import 'package:homes/Global_Widgets/Date_Pickers/Scrolling_DatePicker.dart';
import 'package:homes/Global_Widgets/Dialogue_Boxes/error_dialogue_boxes_helper_method.dart';
import 'package:homes/Global_Widgets/No_to_WordConverter.dart';
import 'package:homes/Models/Advance_Models/Advance_Particular_Model.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/theme/base/app_fontsize.dart';
import 'package:homes/Services/Http_Service.dart';
import 'package:homes/Global_Widgets/Common_Print/Common_Print_Screen.dart';
import 'package:homes/Controllers/printer_controllers/common_printing_function.dart';
import 'package:homes/View/AdvanceSearch_Folder/Advance_Search/AdvanceSearch_helperClasses.dart'
    as custom;
import 'package:homes/View/Base_Page.dart';
import 'package:homes/Providers/Starting_Page_Provider.dart';
import 'package:homes/Controllers/Due_Controllers/Due_DropDown_Controller.dart';
import 'package:homes/Controllers/Due_Controllers/Due_Patient_Search_Controller.dart';
import 'package:homes/Controllers/Due_Controllers/Due_Save_Controller.dart';
import 'package:homes/Models/Due_Models/Due_Save_Model.dart';
import 'package:homes/Models/Due_Models/Due_Search_Model.dart';
import 'package:homes/View/Bed_Folder/Bed_Screen.dart';
import 'package:homes/Models/Due_Models/Due_Type_Drop_Model.dart';
import 'package:homes/View/due_entry_due_collection_folder/due_entry/widgets/due_entry_form/right_section/due_table.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:homes/constants/footer_codes.dart';

class DueEntry extends StatefulWidget {
  final LoginModel user;
  final String? patientid;

  final List<realavailableoptiondetails> availableRights;

  const DueEntry({
    super.key,
    required this.user,
    required this.availableRights,
    this.patientid,
  });
  @override
  State<DueEntry> createState() => _AdvanceScreenState();
}

class _AdvanceScreenState extends State<DueEntry> {
  Investigation? selectedInvestigation;
  PatientDetail? patient;
  DueDetail? dueData;
  Typedata? _selectedType;

  TextEditingController patientIdController = TextEditingController();
  final TextEditingController refNumberController = TextEditingController();
  final TextEditingController _receiptController = TextEditingController();
  final TextEditingController _dueController = TextEditingController();
  final TextEditingController amountController = TextEditingController();
  final TextEditingController _dateController = TextEditingController();
  final TextEditingController _typeController = TextEditingController();
  final TextEditingController remarksController = TextEditingController();
  final TextEditingController _personController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _dueNoController = TextEditingController();
  final TextEditingController rcptDateController = TextEditingController();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController ageController = TextEditingController();
  final TextEditingController sexController = TextEditingController();
  final TextEditingController detailsController = TextEditingController();
  final TextEditingController doctorController = TextEditingController();
  final TextEditingController clinicalunitController = TextEditingController();
  final TextEditingController wordsController = TextEditingController();
  final DueDropdownController _dropdownController = DueDropdownController();
  final DueBillingInfoController controller = DueBillingInfoController();

  final FocusNode _patientidfocusnode = FocusNode();

  bool isoverlayvisibl = false;
  bool isPressed = true;
  bool _hasPrinted = false;
  bool enablebedview = false;
  bool _isLoadingTypes = true;

  int sectiondata = 17;
  int finanacialyeardata = 17;
  String? selectedValue;

  double parseAmount(String amount) => double.tryParse(amount) ?? 0.0;
  List<realavailableoptiondetails> availableRights = [];
  List<Typedata> _typeList = [];

  @override
  void initState() {
    super.initState();
    // _loadAvailableRights();
   // loadTypeDropdown();
    rcptDateController.text = DateTime.tryParse(CoreConsts.currentdate)
            ?.toIso8601String()
            .split('T')[0] ??
        '';
    // Add listener to the first text field to update the second text field in real-time
    _dueController.addListener(() {
      String amountText = _dueController.text;
      if (amountText.isNotEmpty) {
        int? amount = int.tryParse(amountText);
        if (amount != null) {
          // Convert the number to words and update the second text field
          String words = convertToWords(amount);
          wordsController.text = words;
        } else {
          wordsController.clear(); // Clear if the input is invalid
        }
      } else {
        wordsController
            .clear(); // Clear the second field if the first one is empty
      }
    });
    //_updateAvailableRights();
    final result = updateAvailableRightsCommon(
      ScreenCodes.dueEntry,
      widget.user,
      bedscreenavailable: enablebedview,
    );

    setState(() {
      availableRights = result.availableRights;
      enablebedview = result.bedscreenavailable ?? false;
    });

    if (widget.patientid != null && widget.patientid!.isNotEmpty) {
      patientIdController.text = widget.patientid!;
      _fetchDatas(patientIdController.text);
    }

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _patientidfocusnode.requestFocus();
    });
  }

  @override
  void dispose() {
    patientIdController.dispose();
    refNumberController.dispose();
    _receiptController.dispose();
    _dueController.dispose();
    amountController.dispose();
    _dateController.dispose();
    _typeController.dispose();
    remarksController.dispose();
    _personController.dispose();
    _phoneController.dispose();
    _dueNoController.dispose();
    rcptDateController.dispose();
    nameController.dispose();
    ageController.dispose();
    sexController.dispose();
    detailsController.dispose();
    doctorController.dispose();
    clinicalunitController.dispose();
    wordsController.dispose();
    _patientidfocusnode.dispose();
    super.dispose();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    sectiondata =
        context.watch<startingpageprovider>().selectedsection!.toInt();
    finanacialyeardata =
        context.watch<startingpageprovider>().selectedfinancialyear!.toInt();
  }

  void _fetchDatas(String Patientid) async {
    if (Patientid.isNotEmpty) {
      try {
        DuePatientSearchController advanceController =
            await DuePatientSearchController();

        var response = await advanceController.fetchDueReceipt(
            1, Patientid, context); //----------------------hereiam

        // Check if the response is empty or advanceList is empty
        if (response == null || response.patientDetails.isEmpty) {
          // Clear all the controllers if the data is empty
          _dueNoController.clear();
          nameController.clear();
          ageController.clear();
          sexController.clear();
          detailsController.clear();
          doctorController.clear();
          clinicalunitController.clear();
          patient = null;
          // Trigger UI update
          setState(() {});
          return; // Exit early since no data was found
        }
        var firstDue = response.patientDetails.first;
        patient = firstDue;
        nameController.text = firstDue.patientName.toString();
        ageController.text = firstDue.age.toString();
        sexController.text = firstDue.sex.toString();
        detailsController.text = firstDue.mobileNo.toString();
        doctorController.text = firstDue.consultantName.toString();
        clinicalunitController.text = firstDue.clinicalUnitName.toString();
        // Trigger UI update
        setState(() {});
      } catch (e) {
        // Handle any error here (network error, invalid pincode, etc.)
      }
    }
  }

  void _showRecDialog() {
    final dueDetails = patient?.dueDetails ?? [];
    CustomBottomSheet.show(
      headerIcon: Icons.request_quote,
      headerText: 'Rec# No',
      context: context,
      onClose: () {
        Navigator.pop(context);
      },
      backgroundColor: Colors.white,
      builder: (context, ScrollController) => FractionallySizedBox(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: DueDetailsPlutoTable(
            dueDetails: dueDetails,
            getbillrefno: (data) {
              _receiptController.clear();
              _dueController.clear();
              amountController.clear();
              _typeController.clear();
              setState(() {
                _selectedType = null;
                selectedValue = null;
              });
              _phoneController.clear();
              _personController.clear();
              _dateController.clear();
              remarksController.clear();
              _receiptController.text = data.billReferenceNo.toString();
              amountController.text = data.totalAmount.toString();
              // _dateController.text =
              //     data.billDate.toIso8601String().split('T')[0];
              _dateController.text = formatDateToDDMMYYYY(data.billDate);
              _personController.text = data.entryUserId;
              dueData = data;
              setState(() {
                selectedValue = items.firstWhere(
                  (p) => p.toLowerCase() == data.billtypename.toLowerCase(),
                  orElse: () => items.isNotEmpty ? items.first : '',
                );
              });
            },
          ),
        ),
      ),
    );
  }

  final List<String> items = [
    'BOOKING',
    'REGISTRATION',
    'IP',
    'OP',
    'PHARMACY',
  ];

  // Future<void> loadTypeDropdown() async {
  //   final model = await _dropdownController.fetchdata(context);
  //   if (model != null) {
  //     setState(() {
  //       _typeList = model.data;
  //       _isLoadingTypes = false;
  //     });
  //   } else {
  //     setState(() {
  //       _typeList = [];
  //       _isLoadingTypes = false;
  //     });
  //   }
  // }

  void clearcontrollers() {
    _receiptController.clear();
    _dueController.clear();
    amountController.clear();
    _typeController.clear();
    setState(() {
      _selectedType = null;
      selectedValue = null;
    });
    _phoneController.clear();
    _personController.clear();
    _dateController.clear();
    remarksController.clear();
    _dueNoController.clear();
    nameController.clear();
    ageController.clear();
    sexController.clear();
    detailsController.clear();
    doctorController.clear();
    clinicalunitController.clear();
  }

  void sendData() async {
    // Replace with your actual values or form data
    if (_dueController.text.isNotEmpty &&
        patientIdController.text.isNotEmpty &&
        amountController.text.isNotEmpty) {
      DueBillingInfo billingInfo = DueBillingInfo(
        code: dueData?.code ?? 0,
        hosuHospital: sectiondata,
        hoSuFinancialYear: finanacialyeardata,
        hoPaPatient: patient?.hopapatient ?? 0,
        hoCoOutPatient: patient?.hocoOutpatient ?? 0,
        billType: dueData?.billType ?? '',
        collectionNature: dueData?.collectionnature ?? '',
        dueAmount: _dueController.text,
        dueCollected: 0,
        payByDate: convertDDMMYYYYToISO(_dateController.text),
        telephoneNo: _phoneController.text,
        dueRemarks: remarksController.text,
        entryUserId: widget.user.data?.userdata.suuser ?? 0,
        payByType: _typeController.text,
        payByPerson: patient?.payByPerson ?? '',
        posting: '',
      );
      print('DUE BILLING INFO: ${billingInfo.toJson()}');
      final response = await controller.postBillingInfo(billingInfo);
      if (response != null) {
        CoreConsts().showCustomSnackBar(
            context: context,
            message: "Success",
            subMessage: "Data posted successfully.",
            color: Colors.green);
        patientIdController.clear();
        clearcontrollers();
        JasperReportController jasperController = JasperReportController();
        Uint8List? pdfData = await jasperController.fetchPdfReport(response);
        if (pdfData != null) {
          HTTPService.isLoading = false;
          if (!_hasPrinted) {
            _hasPrinted = true;
            printallPdf(
                pdfData: pdfData,
                context: context,
                targetPrinterName: HTTPService.defaultprinter,
                mobilePrinter: HTTPService.mobilePrinter);
          }
          if (!mounted) return;
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => InpatientAdvanceReceiptPrintScreen(
                pdfData: pdfData,
                user: widget.user,
                location: 'Due',
                printAutomaticallyFromInitState: true,
              ),
            ),
          );
        }
      } else {
        CoreConsts().showCustomSnackBar(
            context: context,
            message: "Save Failed",
            subMessage: "An error occurred while saving",
            color: Colors.red);
      }
    } else {
      if (patientIdController.text.isEmpty) {
        coreconst(context, "ID Not Entered", "Please make sure to enter ID.");
      } else if (_dueController.text.isEmpty) {
        coreconst(context, 'Due amount not entered',
            "Please enter due amount to proceed.");
      } else if (_receiptController.text.isEmpty) {
        coreconst(
            context, 'Rec# No Not Entered', "Please enter Rec# No to proceed ");
      } else if (amountController.text.isEmpty) {
        coreconst(
            context, 'Amount Not Entered', "Please make sure to enter Amount.");
      }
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
            if (patientIdController.text.isEmpty &&
                _receiptController.text.isEmpty &&
                amountController.text.isEmpty) {
              Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                      builder: (context) => BasePage(
                            user: widget.user,
                            section: false,
                          )));
              return false;
            } else {
              // showLeaveWithoutConsultingDialog(
              //     context: context,
              //     onLeavePressed: () {
              //       performBackAction(context, BasePage(
              //       user: widget.user,
              //       section: false,
              //     ),);
              //     });
              showLeaveWithoutConsultingDialog.show(
                context: context,
                confirmButtonColor: Colors.white,
                headerBackgroundColor: Colors.red.shade600,
                heading: 'Leave Due Entry Screen?',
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
                          builder: (context) => BasePage(
                                user: widget.user,
                                section: false,
                              )));
                },
              );
              return false;
            }
          },
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.only(
                  left: 10, right: 10, top: 14, bottom: 14),
              child: Stack(
                children: [
                  Column(
                    children: [
                      // Bill entering section ---------------------------------------------

                      Align(
                        alignment: Alignment.center,
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(
                            maxWidth: 900, // Maximum width of 900
                          ),
                          child: Container(
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: Provider.of<ColorNotifier>(context)
                                    .selectedColor,
                              ),
                              borderRadius: BorderRadius.circular(3),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Title section ---------------------------------------------
                                Container(
                                  width: double.infinity,
                                  decoration: BoxDecoration(
                                    color: Colors.grey[50],
                                    borderRadius: const BorderRadius.only(
                                      topLeft: Radius.circular(3),
                                      topRight: Radius.circular(3),
                                    ),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Row(
                                      children: [
                                        Text(
                                          'DUE ENTRY',
                                          style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize:
                                                FontSizes.subHeading(context),
                                            color: Colors.blueGrey.shade800,
                                          ),
                                        ),
                                        const Spacer(),
                                        Icon(
                                          Icons.request_quote,
                                          size: 24.0,
                                          color: Provider.of<ColorNotifier>(
                                                  context)
                                              .selectedColor,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                const SizedBox(
                                    height:
                                        15), // Spacer between title and input fields

                                // Ref#No section ---------------------------------------------

                                SizedBox(
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        child: Padding(
                                          padding:
                                              const EdgeInsets.only(left: 10),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                'Ref#No :',
                                                style: TextStyle(
                                                    fontWeight: FontWeight.bold,
                                                    color: Colors
                                                        .blueGrey.shade700,
                                                    fontSize: 13),
                                              ),
                                              const SizedBox(
                                                height: 5,
                                              ),
                                              SizedBox(
                                                height: 35,
                                                child: TextField(
                                                  controller:
                                                      refNumberController,
                                                  decoration: InputDecoration(
                                                    hintText: 'Enter Ref No',
                                                    hintStyle: TextStyle(
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        fontSize: 12,
                                                        fontStyle:
                                                            FontStyle.italic,
                                                        color: Colors
                                                            .grey.shade600),
                                                    border:
                                                        const OutlineInputBorder(
                                                      borderRadius: BorderRadius
                                                          .zero, // Sharp corners here
                                                    ),
                                                    enabledBorder:
                                                        OutlineInputBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              3), // Rounded corners
                                                      borderSide:
                                                          const BorderSide(
                                                              color:
                                                                  Colors.grey),
                                                    ),
                                                    focusedBorder:
                                                        OutlineInputBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              3), // Rounded corners
                                                      borderSide: BorderSide(
                                                        color: Provider.of<
                                                                    ColorNotifier>(
                                                                context)
                                                            .selectedColor,
                                                      ),
                                                    ),
                                                    contentPadding:
                                                        const EdgeInsets
                                                            .symmetric(
                                                      vertical: 0,
                                                      horizontal: 10.0,
                                                    ),
                                                  ),
                                                  style: const TextStyle(
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      fontSize: 14),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                      RefNumberTextField(
                                        onChanged: (value) {
                                          _fetchDatas(value);
                                          clearcontrollers();
                                        },
                                        height: 35,
                                        isEditable: true,
                                        focusNode: _patientidfocusnode,
                                        controller:
                                            patientIdController, // Pass the controller
                                        hintText: 'Enter Patient ID',

                                        textStyle: const TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 14,
                                            color: Colors.black),
                                        labelText: 'Patient ID :',
                                        labelStyle: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            color: Colors.blueGrey.shade700,
                                            fontSize: 13),
                                        isEmptyBorder:
                                            patientIdController.text.isEmpty,
                                        inputFormatters: [
                                          FilteringTextInputFormatter
                                              .digitsOnly, // Allow only numeric input
                                        ],
                                      ),
                                      const SizedBox(
                                        width: 10,
                                      ),
                                    ],
                                  ),
                                ),

                                const SizedBox(
                                  height: 14,
                                ),

                                SizedBox(
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      RefNumberTextField(
                                        isEditable: false,
                                        hintText:
                                            'Due No', // Pass custom hint text
                                        controller: _dueNoController,
                                        labelText: 'Due No:',
                                        textStyle: const TextStyle(
                                            fontWeight: FontWeight.bold,
                                            color: Colors.black,
                                            fontSize: 12),
                                        labelStyle: TextStyle(
                                          fontWeight: FontWeight
                                              .w500, // Customize weight
                                          fontSize: 12, // Customize font size
                                          color: Colors
                                              .blueGrey[600], // Customize color
                                        ),
                                      ),
                                      RefNumberTextField(
                                        isEditable: false,
                                        textStyle: const TextStyle(
                                            fontWeight: FontWeight.bold,
                                            color: Colors.black,
                                            fontSize: 12),
                                        hintText:
                                            'Date', // Pass custom hint text
                                        controller: rcptDateController,
                                        labelText: 'Date:',
                                        labelStyle: TextStyle(
                                          fontWeight: FontWeight
                                              .w500, // Customize weight
                                          fontSize: 12, // Customize font size
                                          color: Colors
                                              .blueGrey[600], // Customize color
                                        ),
                                      ),
                                      const SizedBox(
                                        width: 10,
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(
                                  height: 5,
                                ),
                                Divider(
                                  thickness: 1,
                                  color: Provider.of<ColorNotifier>(context)
                                      .selectedColor,
                                ),
                                Divider(
                                  thickness: 1,
                                  color: Provider.of<ColorNotifier>(context)
                                      .selectedColor,
                                ),

                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: SizedBox(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.only(
                                              left: 10, bottom: 10),
                                          child: Text(
                                            'Patient Details',
                                            style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                              fontSize:
                                                  FontSizes.subHeading(context),
                                              color: Colors.blueGrey,
                                            ),
                                          ),
                                        ),
                                        SizedBox(
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              RefNumberTextField(
                                                isEditable: false,

                                                hintText:
                                                    'Name', // Pass custom hint text
                                                controller: nameController,
                                                labelText: 'Name:',
                                                labelStyle: TextStyle(
                                                  fontWeight: FontWeight
                                                      .w500, // Customize weight
                                                  fontSize:
                                                      12, // Customize font size
                                                  color: Colors.blueGrey[
                                                      600], // Customize color
                                                ),
                                                textStyle: const TextStyle(
                                                  fontSize:
                                                      12, // Customize text font size inside the TextField
                                                  color: Colors.black,
                                                  fontWeight: FontWeight
                                                      .bold, // Customize text weight
                                                ),

                                                flex: 2,
                                              ),
                                              RefNumberTextField(
                                                isEditable: false,
                                                hintText:
                                                    'Age', // Pass custom hint text
                                                controller: ageController,
                                                labelText: 'Age:',
                                                labelStyle: TextStyle(
                                                  fontWeight: FontWeight
                                                      .w500, // Customize weight
                                                  fontSize:
                                                      12, // Customize font size
                                                  color: Colors.blueGrey[
                                                      600], // Customize color
                                                ),
                                                textStyle: const TextStyle(
                                                  fontSize:
                                                      12, // Customize text font size inside the TextField
                                                  color: Colors.black,
                                                  fontWeight: FontWeight
                                                      .bold, // Customize text weight
                                                ),
                                              ),
                                              RefNumberTextField(
                                                isEditable: false,
                                                hintText:
                                                    'Sex', // Pass custom hint text
                                                controller: sexController,
                                                labelText: 'Sex:',
                                                labelStyle: TextStyle(
                                                  fontWeight: FontWeight
                                                      .w500, // Customize weight
                                                  fontSize:
                                                      12, // Customize font size
                                                  color: Colors.blueGrey[
                                                      600], // Customize color
                                                ),
                                                textStyle: const TextStyle(
                                                  fontSize:
                                                      12, // Customize text font size inside the TextField
                                                  color: Colors.black,
                                                  fontWeight: FontWeight
                                                      .bold, // Customize text weight
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        const SizedBox(
                                          height: 12,
                                        ),
                                        SizedBox(
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              RefNumberTextField(
                                                isEditable: false,
                                                controller: detailsController,

                                                hintText:
                                                    'Mobile No', // Pass custom hint text
                                                labelText: 'Mobile No:',
                                                labelStyle: TextStyle(
                                                  fontWeight: FontWeight
                                                      .w500, // Customize weight
                                                  fontSize:
                                                      12, // Customize font size
                                                  color: Colors.blueGrey[
                                                      600], // Customize color
                                                ),
                                                textStyle: const TextStyle(
                                                  fontSize:
                                                      12, // Customize text font size inside the TextField
                                                  color: Colors.black,
                                                  fontWeight: FontWeight
                                                      .bold, // Customize text weight
                                                ),
                                              ),
                                              RefNumberTextField(
                                                isEditable: false,
                                                controller: doctorController,
                                                hintText:
                                                    'Doctor', // Pass custom hint text
                                                labelText: 'Doctor:',
                                                labelStyle: TextStyle(
                                                  fontWeight: FontWeight
                                                      .w500, // Customize weight
                                                  fontSize:
                                                      12, // Customize font size
                                                  color: Colors.blueGrey[
                                                      600], // Customize color
                                                ),
                                                textStyle: const TextStyle(
                                                  fontSize:
                                                      12, // Customize text font size inside the TextField
                                                  color: Colors.black,
                                                  fontWeight: FontWeight
                                                      .bold, // Customize text weight
                                                ),
                                              ),
                                              RefNumberTextField(
                                                isEditable: false,
                                                controller:
                                                    clinicalunitController,
                                                hintText:
                                                    'Unit', // Pass custom hint text
                                                labelText: 'Unit:',
                                                labelStyle: TextStyle(
                                                  fontWeight: FontWeight
                                                      .w500, // Customize weight
                                                  fontSize:
                                                      12, // Customize font size
                                                  color: Colors.blueGrey[600],
                                                  // Customize color
                                                ),
                                                textStyle: const TextStyle(
                                                  fontSize:
                                                      12, // Customize text font size inside the TextField
                                                  color: Colors.black,
                                                  fontWeight: FontWeight
                                                      .bold, // Customize text weight
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),

                                Divider(
                                  thickness: 1,
                                  color: Provider.of<ColorNotifier>(context)
                                      .selectedColor,
                                ),
                                Divider(
                                  thickness: 1,
                                  color: Provider.of<ColorNotifier>(context)
                                      .selectedColor,
                                ),
                                Container(
                                  child: Column(
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.only(
                                            left: 10, bottom: 5),
                                        child: Text(
                                          'Concession Details',
                                          style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize:
                                                FontSizes.heading(context),
                                            color: Colors.blueGrey,
                                          ),
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.only(
                                          left: 5,
                                        ),
                                        child: RichText(
                                            text: TextSpan(children: [
                                          TextSpan(
                                              text: "Category : ",
                                              style: TextStyle(
                                                fontWeight: FontWeight.w500,
                                                fontSize:
                                                    FontSizes.body(context),
                                                color: Colors.blueGrey[600],
                                              )),
                                          TextSpan(
                                              text:
                                                  patient?.concessionCategory ??
                                                      '',
                                              style: TextStyle(
                                                color: Colors.blueGrey[800],
                                                fontSize:
                                                    FontSizes.body(context),
                                                fontWeight: FontWeight.bold,
                                              ))
                                        ])),
                                      )
                                    ],
                                  ),
                                ),
                                const SizedBox(
                                  height: 5,
                                ),

                                Divider(
                                  thickness: 1,
                                  color: Provider.of<ColorNotifier>(context)
                                      .selectedColor,
                                ),
                                Divider(
                                  thickness: 1,
                                  color: Provider.of<ColorNotifier>(context)
                                      .selectedColor,
                                ),

                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: SizedBox(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.only(
                                              left: 10, bottom: 10),
                                          child: Text(
                                            'Bill/Receipt and Due Details',
                                            style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                              fontSize:
                                                  FontSizes.heading(context),
                                              color: Colors.blueGrey,
                                            ),
                                          ),
                                        ),
                                        Container(
                                          padding:
                                              const EdgeInsets.only(left: 10),
                                          alignment: Alignment.centerLeft,
                                          child: Text(
                                            'Section',
                                            style: TextStyle(
                                              fontWeight: FontWeight.w700,
                                              fontSize:
                                                  FontSizes.subHeading(context),
                                              color: Colors.blueGrey.shade700,
                                            ),
                                          ),
                                        ),
                                        const SizedBox(
                                          height: 8,
                                        ),
                                        Padding(
                                          padding:
                                              const EdgeInsets.only(left: 5),
                                          child: SizedBox(
                                            height: 30,
                                            child: ListView.builder(
                                              scrollDirection: Axis.horizontal,
                                              itemCount: items.length,
                                              itemBuilder: (context, index) {
                                                final item = items[index];
                                                final bool isSelected =
                                                    selectedValue == item;

                                                return GestureDetector(
                                                  onTap: () {
                                                    setState(() {
                                                      if (selectedValue ==
                                                          item) {
                                                        selectedValue = null;
                                                      } else {
                                                        selectedValue = item;
                                                      }
                                                    });
                                                  },
                                                  child: Container(
                                                    margin: const EdgeInsets
                                                        .symmetric(
                                                        horizontal: 6),
                                                    padding: const EdgeInsets
                                                        .symmetric(
                                                        horizontal: 12,
                                                        vertical: 2),
                                                    decoration: BoxDecoration(
                                                      color: isSelected
                                                          ? Provider.of<
                                                                      ColorNotifier>(
                                                                  context)
                                                              .selectedColor
                                                          : Colors.white,
                                                      border: Border.all(
                                                        color: Colors
                                                            .blueGrey.shade400,
                                                      ),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              0),
                                                    ),
                                                    child: Center(
                                                      child: Text(
                                                        item,
                                                        style: TextStyle(
                                                            fontSize:
                                                                FontSizes.body(
                                                                    context),
                                                            color: isSelected
                                                                ? Colors.white
                                                                : Colors
                                                                    .blueGrey
                                                                    .shade800,
                                                            fontWeight:
                                                                FontWeight
                                                                    .bold),
                                                      ),
                                                    ),
                                                  ),
                                                );
                                              },
                                            ),
                                          ),
                                        ),
                                        const SizedBox(
                                          height: 12,
                                        ),
                                        SizedBox(
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Expanded(
                                                child: Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                          left: 10),
                                                  child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Text(
                                                        'Rec# No :',
                                                        style: TextStyle(
                                                            fontWeight:
                                                                FontWeight.bold,
                                                            color: Colors
                                                                .blueGrey
                                                                .shade700,
                                                            fontSize: FontSizes
                                                                    .subHeading(
                                                                        context) -
                                                                1),
                                                      ),
                                                      const SizedBox(
                                                        height: 5,
                                                      ),
                                                      SizedBox(
                                                        height: 35,
                                                        child: TextField(
                                                          inputFormatters: [
                                                            FilteringTextInputFormatter
                                                                .deny(RegExp(
                                                                    r'.*')),
                                                          ],
                                                          controller:
                                                              _receiptController,
                                                          decoration:
                                                              InputDecoration(
                                                            hintText: 'Rec No',
                                                            hintStyle: TextStyle(
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold,
                                                                fontSize: 12,
                                                                fontStyle:
                                                                    FontStyle
                                                                        .italic,
                                                                color: Colors
                                                                    .grey
                                                                    .shade600),
                                                            border:
                                                                const OutlineInputBorder(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .zero, // Sharp corners here
                                                            ),
                                                            enabledBorder:
                                                                OutlineInputBorder(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          3), // Rounded corners
                                                              borderSide:
                                                                  const BorderSide(
                                                                      color: Colors
                                                                          .grey),
                                                            ),
                                                            focusedBorder:
                                                                OutlineInputBorder(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          3), // Rounded corners
                                                              borderSide:
                                                                  BorderSide(
                                                                color: Provider.of<
                                                                            ColorNotifier>(
                                                                        context)
                                                                    .selectedColor,
                                                              ),
                                                            ),
                                                            contentPadding:
                                                                const EdgeInsets
                                                                    .symmetric(
                                                              vertical: 0,
                                                              horizontal: 10.0,
                                                            ),
                                                            suffixIcon:
                                                                Container(
                                                              decoration:
                                                                  BoxDecoration(
                                                                color: Provider.of<
                                                                            ColorNotifier>(
                                                                        context)
                                                                    .selectedColor, // Grey background for the icon
                                                                borderRadius:
                                                                    const BorderRadius
                                                                        .only(
                                                                  topRight: Radius
                                                                      .circular(
                                                                          3),
                                                                  bottomRight: Radius
                                                                      .circular(
                                                                          3),
                                                                ),
                                                                border:
                                                                    const Border(
                                                                  top: BorderSide(
                                                                      color: Colors
                                                                          .grey,
                                                                      width:
                                                                          1), // Top border
                                                                  bottom: BorderSide(
                                                                      color: Colors
                                                                          .grey,
                                                                      width:
                                                                          1), // Bottom border
                                                                  right: BorderSide(
                                                                      color: Colors
                                                                          .grey,
                                                                      width: 1),
                                                                  // Right border
                                                                ), // Round the right corners
                                                              ),
                                                              child:
                                                                  CustomIconButton(
                                                                onTap: () {
                                                                  _showRecDialog();
                                                                },
                                                                icon: Icons
                                                                    .arrow_drop_down,
                                                                iconColor:
                                                                    Colors
                                                                        .white,
                                                                iconSize: 30,
                                                              ),
                                                            ),
                                                          ),
                                                          style:
                                                              const TextStyle(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold,
                                                                  fontSize: 14),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                              RefNumberTextField(
                                                height: 35,
                                                isEditable: false,
                                                controller:
                                                    amountController, // Pass the controller
                                                hintText: ' Amount',
                                                textStyle: const TextStyle(
                                                    fontWeight: FontWeight.bold,
                                                    color: Color.fromARGB(
                                                        255, 5, 104, 8)),
                                                labelText: 'Amount:',
                                                labelStyle: TextStyle(
                                                    fontWeight: FontWeight.bold,
                                                    color: Colors
                                                        .blueGrey.shade700,
                                                    fontSize:
                                                        FontSizes.subHeading(
                                                                context) -
                                                            1),
                                                requiredMark: false,
                                                isEmptyBorder: amountController
                                                    .text.isEmpty,
                                              ),
                                            ],
                                          ),
                                        ),
                                        const SizedBox(
                                          height: 12,
                                        ),
                                        SizedBox(
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              RefNumberTextField(
                                                height: 35,
                                                isEditable: true,
                                                onChanged: (value) {
                                                  final dueText = value;
                                                  final amountText =
                                                      amountController.text;

                                                  final due =
                                                      int.tryParse(dueText) ??
                                                          0;
                                                  final amount =
                                                      double.tryParse(
                                                                  amountText)
                                                              ?.toInt() ??
                                                          0;
                                                  if (due > amount) {
                                                    // You can either reset the value or show a warning/snackbar.
                                                    _dueController.text = amount
                                                        .toString(); // Reset to max allowed
                                                    _dueController.selection =
                                                        TextSelection
                                                            .fromPosition(
                                                      TextPosition(
                                                          offset: _dueController
                                                              .text.length),
                                                    );
                                                  }
                                                },
                                                textInputType:
                                                    TextInputType.number,
                                                inputFormatters: [
                                                  FilteringTextInputFormatter
                                                      .digitsOnly, // Allow only numbers
                                                ],
                                                controller:
                                                    _dueController, // Pass the controller
                                                hintText: ' Due',
                                                textStyle: const TextStyle(
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: 14),
                                                labelText: 'Due:',
                                                labelStyle: TextStyle(
                                                    fontWeight: FontWeight.bold,
                                                    color: Colors
                                                        .blueGrey.shade700,
                                                    fontSize:
                                                        FontSizes.subHeading(
                                                                context) -
                                                            1),
                                                requiredMark: false,
                                                isEmptyBorder:
                                                    _dueController.text.isEmpty,
                                              ),
                                              Expanded(
                                                child: Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                          left: 10),
                                                  child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Row(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .start,
                                                        children: [
                                                          Text(
                                                            'Amount(Words)', // Use the labelText passed from the parent widget
                                                            style: TextStyle(
                                                                fontSize:
                                                                    FontSizes.body(
                                                                        context),
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold,
                                                                color: Colors
                                                                    .blueGrey
                                                                    .shade700), // Use the labelStyle, or default to bold if null
                                                          ),
                                                        ],
                                                      ),
                                                      const SizedBox(
                                                        height: 5,
                                                      ),
                                                      SizedBox(
                                                        height:
                                                            35, // Increased from 35 to 50 (or whatever size you want)
                                                        child: CustomTextField(
                                                          textColor: const Color
                                                              .fromARGB(
                                                              255, 6, 87, 9),
                                                          readOnly: true,
                                                          contentpadding:
                                                              const EdgeInsets
                                                                  .symmetric(
                                                            vertical: 10,
                                                            horizontal: 10,
                                                          ),
                                                          controller:
                                                              wordsController,
                                                          label: 'amount',
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        const SizedBox(
                                          height: 18,
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.only(
                                              left: 10, bottom: 10),
                                          child: Text(
                                            'Pay By Details',
                                            style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                              fontSize:
                                                  FontSizes.heading(context),
                                              color: Colors.blueGrey,
                                            ),
                                          ),
                                        ),
                                        SizedBox(
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              RefNumberTextField(
                                                height: 35,
                                                isEditable: true,
                                                enableTap: true,
                                                inputFormatters: [
                                                  FilteringTextInputFormatter
                                                      .deny(RegExp(r'.*')),
                                                ],

                                                onTap: () async {
                                                  final input =
                                                      _dateController.text;
                                                  DateTime? selectedDate;

                                                  try {
                                                    selectedDate =
                                                        DateFormat('dd/MM/yyyy')
                                                            .parseStrict(input);
                                                  } catch (e) {
                                                    selectedDate =
                                                        null; // Or handle the error
                                                  }

                                                  final currentDate = DateTime
                                                          .tryParse(CoreConsts
                                                              .currentdate) ??
                                                      DateTime(2000);

                                                  final picked =
                                                      await CustomDatePicker
                                                          .show(
                                                    context,
                                                    initialDate: selectedDate ??
                                                        currentDate,
                                                    firstDate: DateTime(1900),
                                                    lastDate: currentDate,
                                                  );

                                                  if (picked != null) {
                                                    // Format the selected date to 'dd/MM/yyyy'
                                                    String formattedDate =
                                                        '${picked.day.toString().padLeft(2, '0')}/'
                                                        '${picked.month.toString().padLeft(2, '0')}/'
                                                        '${picked.year}';

                                                    // Set the formatted date in the controller's text
                                                    _dateController.text =
                                                        formattedDate;
                                                  }
                                                },
                                                //fielddate: true,
                                                controller:
                                                    _dateController, // Pass the controller
                                                hintText: 'Date',
                                                labelStyle: TextStyle(
                                                    fontWeight: FontWeight.bold,
                                                    color: Colors
                                                        .blueGrey.shade700,
                                                    fontSize:
                                                        FontSizes.subHeading(
                                                                context) -
                                                            1),
                                                textStyle: const TextStyle(
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: 14),
                                                labelText: 'Date:',
                                              ),
                                              _isLoadingTypes
                                                  ? const CircularProgressIndicator()
                                                  : Expanded(
                                                      child: Padding(
                                                        padding:
                                                            const EdgeInsets
                                                                .only(left: 10),
                                                        child: Column(
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: [
                                                            Row(
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .start,
                                                              children: [
                                                                Text(
                                                                  'Type:', // Use the labelText passed from the parent widget
                                                                  style: TextStyle(
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .bold,
                                                                      color: Colors
                                                                          .blueGrey
                                                                          .shade700,
                                                                      fontSize:
                                                                          FontSizes.subHeading(context) -
                                                                              1), // Use the labelStyle, or default to bold if null
                                                                ),
                                                                const Text(
                                                                  '*',
                                                                  style:
                                                                      TextStyle(
                                                                    color: Colors
                                                                        .red, // Red color for asterisk
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .bold, // Make the asterisk bold
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                            const SizedBox(
                                                              height: 3,
                                                            ),
                                                            SizedBox(
                                                              height: 35,
                                                              child:
                                                                  DropdownButtonFormField<
                                                                      Typedata>(
                                                                value:
                                                                    _selectedType,
                                                                isExpanded:
                                                                    true,
                                                                icon: const Icon(
                                                                    Icons
                                                                        .arrow_drop_down),
                                                                decoration:
                                                                    InputDecoration(
                                                                  contentPadding: const EdgeInsets
                                                                      .symmetric(
                                                                      horizontal:
                                                                          10,
                                                                      vertical:
                                                                          2),
                                                                  border:
                                                                      OutlineInputBorder(
                                                                    borderSide:
                                                                        BorderSide(
                                                                      color: Provider.of<ColorNotifier>(
                                                                              context)
                                                                          .selectedColor,
                                                                    ),
                                                                    borderRadius:
                                                                        BorderRadius
                                                                            .circular(3),
                                                                  ),
                                                                ),
                                                                style: const TextStyle(
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .bold,
                                                                    fontSize:
                                                                        13,
                                                                    color: Colors
                                                                        .black,
                                                                    overflow:
                                                                        TextOverflow
                                                                            .ellipsis),
                                                                hint: const Text(
                                                                    'Select Type'),
                                                                items: _typeList
                                                                    .map((Typedata
                                                                        type) {
                                                                  return DropdownMenuItem<
                                                                      Typedata>(
                                                                    value: type,
                                                                    child: Text(
                                                                      type.displayvalue,
                                                                      style: TextStyle(
                                                                          fontSize:
                                                                              FontSizes.body(context)),
                                                                    ),
                                                                  );
                                                                }).toList(),
                                                                onChanged:
                                                                    (Typedata?
                                                                        newValue) {
                                                                  setState(() {
                                                                    _selectedType =
                                                                        newValue;
                                                                    _typeController
                                                                            .text =
                                                                        newValue?.datavalue ??
                                                                            '';
                                                                  });
                                                                },
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                    )
                                            ],
                                          ),
                                        ),
                                        const SizedBox(
                                          height: 5,
                                        ),
                                        SizedBox(
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              RefNumberTextField(
                                                height: 35,
                                                isEditable: true,
                                                controller:
                                                    _personController, // Pass the controller
                                                hintText: 'Person',
                                                labelStyle: TextStyle(
                                                    fontWeight: FontWeight.bold,
                                                    color: Colors
                                                        .blueGrey.shade700,
                                                    fontSize:
                                                        FontSizes.subHeading(
                                                                context) -
                                                            1),
                                                textStyle: const TextStyle(
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: 13),
                                                labelText: 'Person:',
                                                inputFormatters: [
                                                  FilteringTextInputFormatter
                                                      .allow(RegExp(
                                                          r'[a-zA-Z .]')), // Allow letters, spaces, and dot
                                                  custom
                                                      .SafeUpperCaseTextFormatter(),
                                                ],
                                              ),
                                              RefNumberTextField(
                                                height: 35,
                                                isEditable: true,
                                                textInputType:
                                                    TextInputType.number,
                                                inputFormatters: [
                                                  FilteringTextInputFormatter
                                                      .digitsOnly, // Allow only digits
                                                  LengthLimitingTextInputFormatter(
                                                      10), // Limit input length to 10
                                                ],
                                                controller:
                                                    _phoneController, // Pass the controller
                                                hintText: 'Phone',
                                                labelStyle: TextStyle(
                                                    fontWeight: FontWeight.bold,
                                                    color: Colors
                                                        .blueGrey.shade700,
                                                    fontSize:
                                                        FontSizes.subHeading(
                                                                context) -
                                                            1),
                                                textStyle: const TextStyle(
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: 14),
                                                labelText: 'Phone:',
                                              ),
                                            ],
                                          ),
                                        ),
                                        const SizedBox(
                                          height: 12,
                                        ),
                                        SizedBox(
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              RefNumberTextField(
                                                //  isEditable: false,
                                                isEditable: remarksController
                                                    .text.isEmpty,
                                                controller: remarksController,
                                                hintText:
                                                    'Remarks', // Pass custom hint text
                                                labelText: 'Remarks:',
                                                labelStyle: TextStyle(
                                                  fontWeight: FontWeight
                                                      .w500, // Customize weight
                                                  fontSize: FontSizes
                                                          .subHeading(context) -
                                                      1, // Customize font size
                                                  color: Colors.blueGrey[
                                                      600], // Customize color
                                                ),
                                                textStyle: const TextStyle(
                                                  fontSize:
                                                      15, // Customize text font size inside the TextField

                                                  fontWeight: FontWeight
                                                      .bold, // Customize text weight
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        const SizedBox(
                                          height: 10,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),

                      // const SizedBox(
                      //   height: 12,
                      // ),
                      // ElevatedButton(onPressed: sendData, child: Text("Save"))
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
        bottomNavigationBar: CustomFooter(
          currentType: "${ScreenCodes.dueEntry}",
          availableRights:
              availableRights, // Pass the available rights to footer
          availableOptions: const [], // No options are passed here
          user: widget.user,
          showRights: true, // Display the available rights in footer
          onAvailableRightSelected: _handleAvailableRightAction,
        ),
        floatingActionButton: enablebedview
            ? commonFloatingActionButton(
                context: context,
                height: 43,
                width: 45,
                herotag: 'bed_view_from_dueentry',
                buttonname: 'Bed',
                topicon: Icons.hotel,
                topiconsize: 20,
                SizedBoxheight_between_topicon_and_text: 2,
                onPressed: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => BedListWidget(
                                bedDataController: BedDataController(),
                                user: widget.user,
                                message: 'Due Entry',
                                neednavigation: true,
                              )));
                },
              )
            : null);
  }

  void _handleAvailableRightAction(
      String selectedRight, String rightstype, BuildContext context) {
    // Based on the rightstype, perform actions
    switch (rightstype) {
      case "1":
        _performSaveAction(context); // Implement your SAVE action logic here
        break;
      default:
        break;
    }
  }

  void _performbackaction() {
    if (patientIdController.text.isEmpty &&
        _receiptController.text.isEmpty &&
        amountController.text.isEmpty &&
        _dueController.text.isEmpty &&
        _dateController.text.isEmpty &&
        _selectedType == null &&
        _personController.text.isEmpty &&
        _phoneController.text.isEmpty &&
        remarksController.text.isEmpty) {
      Navigator.pushReplacement(
          context,
          MaterialPageRoute(
              builder: (context) => BasePage(
                    user: widget.user,
                    section: false,
                  )));
    } else {
      showLeaveWithoutConsultingDialog.show(
        context: context,
        confirmButtonColor: Colors.white,
        headerBackgroundColor: Colors.red.shade600,
        heading: 'Leave Due Entry Screen?',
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
                  builder: (context) => BasePage(
                        user: widget.user,
                        section: false,
                      )));
        },
      );
    }
  }

  void _performSaveAction(BuildContext contex) async {
    sendData();
  }
}
