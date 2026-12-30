import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:homes/Controllers/BedScreen_Controllers/BedScreen_controller.dart';
import 'package:homes/Controllers/Due_Controllers/Due_Jasper_Controller.dart';
import 'package:homes/Global_Widgets/Appbars/CommonAppbar.dart';
import 'package:homes/Global_Widgets/Buttons/floating_action_button/Common_Floatingactionbutton.dart';
import 'package:homes/Global_Widgets/Custom_Footers/Custom_Footer.dart';
import 'package:homes/Global_Widgets/Custom_Footers/Navigation_functions.dart';
import 'package:homes/Global_Widgets/Custom_TextFields/Advance_Refund_Textfield.dart';
import 'package:homes/Global_Widgets/Custom_TextFields/Custom_Textfield.dart';
import 'package:homes/Global_Widgets/Dialogue_Boxes/error_dialogue_boxes_helper_method.dart';
import 'package:homes/Global_Widgets/No_to_WordConverter.dart';
import 'package:homes/Models/Advance_Models/Advance_Particular_Model.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/constants/footer_codes.dart';
import 'package:homes/theme/base/app_fontsize.dart';
import 'package:homes/Services/Http_Service.dart';
import 'package:homes/Global_Widgets/Common_Print/Common_Print_Screen.dart';
import 'package:homes/Controllers/printer_controllers/common_printing_function.dart';
import 'package:homes/View/Base_Page.dart';
import 'package:homes/Providers/Starting_Page_Provider.dart';
import 'package:homes/Controllers/Collection_Controllers/Collection_Save_Controller.dart';
import 'package:homes/Models/Collection_Models/Collection_Save_Model.dart';
import 'package:homes/Controllers/Collection_Controllers/Ref_No_Controller.dart';
import 'package:homes/Models/Collection_Models/Ref_No_Model.dart';
import 'package:homes/Controllers/Due_Controllers/Due_Patient_Search_Controller.dart';
import 'package:homes/Models/Due_Models/Due_Search_Model.dart';
import 'package:homes/View/Bed_Folder/Bed_Screen.dart';
import 'package:provider/provider.dart';

class Collection extends StatefulWidget {
  final LoginModel user;
  final String? patientId;
  final List<realavailableoptiondetails> availableRights;

  const Collection({
    super.key,
    required this.user,
    required this.availableRights,
    this.patientId,
  });
  @override
  State<Collection> createState() => _AdvanceScreenState();
}

class _AdvanceScreenState extends State<Collection> {
  Investigation? selectedInvestigation;
  PatientDetail? patient;
  RefnoDueModel? refnodata;

  final TextEditingController refNumberController = TextEditingController();
  final TextEditingController patientIdController = TextEditingController();
  final TextEditingController _dueController = TextEditingController();
  final TextEditingController amountController = TextEditingController();
  final TextEditingController remarksController = TextEditingController();
  final TextEditingController _dueNoController = TextEditingController();
  final TextEditingController rcptDateController = TextEditingController();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController ageController = TextEditingController();
  final TextEditingController sexController = TextEditingController();
  final TextEditingController detailsController = TextEditingController();
  final TextEditingController doctorController = TextEditingController();
  final TextEditingController clinicalunitController = TextEditingController();
  final TextEditingController wordsController = TextEditingController();
  final CollectionSaveController controller = CollectionSaveController();

  int sectiondata = 17;
  int finanacialyeardata = 17;
  String selectedOption = 'H'; // Default selected option

  double parseAmount(String amount) => double.tryParse(amount) ?? 0.0;
  List<realavailableoptiondetails> availableRights = [];

  bool isoverlayvisibl = false;
  bool isPressed = true;
  bool _hasPrinted = false;
  bool enablebedview = false;

  @override
  void initState() {
    super.initState();

    // _loadAvailableRights();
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

    // _updateAvailableRights();

    final result = updateAvailableRightsCommon(
      ScreenCodes.dueCollection,
      widget.user,
      bedscreenavailable: enablebedview,
    );

    setState(() {
      availableRights = result.availableRights;
      enablebedview = result.bedscreenavailable ?? false;
    });

    if (widget.patientId != null && widget.patientId!.isNotEmpty) {
      patientIdController.text = widget.patientId!;
      _fetchDatas(patientIdController.text);
    }
  }

  @override
  void dispose() {
    refNumberController.dispose();
    patientIdController.dispose();
    _dueController.dispose();
    amountController.dispose();
    remarksController.dispose();
    _dueNoController.dispose();
    rcptDateController.dispose();
    nameController.dispose();
    ageController.dispose();
    sexController.dispose();
    detailsController.dispose();
    doctorController.dispose();
    clinicalunitController.dispose();
    wordsController.dispose();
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
            DuePatientSearchController();

        var response =
            await advanceController.fetchDueReceipt(2, Patientid, context);
        if (response == null || response.patientDetails.isEmpty) {
          // _dueNoController.clear();
          // nameController.clear();
          // ageController.clear();
          // sexController.clear();
          // detailsController.clear();
          // doctorController.clear();
          // clinicalunitController.clear();
          clearcontrollers();

          patient = null;
          setState(() {});
          return;
        }
        var firstDue = response.patientDetails.first;
        patient = firstDue;
        nameController.text = firstDue.patientName.toString();
        ageController.text = firstDue.age.toString();
        sexController.text = firstDue.sex.toString();
        detailsController.text = firstDue.mobileNo.toString();
        doctorController.text = firstDue.consultantName.toString();
        clinicalunitController.text = firstDue.clinicalUnitName.toString();
        amountController.text = firstDue.duecollection.toString();

        // Trigger UI update
        setState(() {});
      } catch (e) {
        //
      }
    }
  }

  void _fetchRefnodata(String refno) async {
    if (refno.isNotEmpty) {
      try {
        RefNoController dueController = RefNoController();
        var response = await dueController.fetchDueData(refno, context);
        if (response == null) {
          clearcontrollers();

          patient = null;
          setState(() {});
          return;
        }
        var firstDue = response;
        nameController.text = firstDue.patientName.toString();
        ageController.text = firstDue.ageYear.toString();
        sexController.text = firstDue.sex.toString();
        detailsController.text = firstDue.mobilePhoneNo.toString();
        doctorController.text = firstDue.consultantName.toString();
        clinicalunitController.text = firstDue.clinicalUnitName.toString();
        amountController.text = firstDue.dueAmount.toString();
        _dueNoController.text = firstDue.dueNo.toString();
        patientIdController.text = firstDue.patientNo.toString();

        // Trigger UI update
        setState(() {});
      } catch (e) {
        //
      }
    }
  }

  void sendData() async {
    // Replace with your actual values or form data
    if (_dueController.text.isNotEmpty &&
        patientIdController.text.isNotEmpty &&
        amountController.text.isNotEmpty) {
      CollectionSaveModel billingInfo = CollectionSaveModel(
          code: refnodata?.code ?? 0,
          hosuHospital: sectiondata,
          hoSuFinancialYear: finanacialyeardata,
          hoPaPatient: patient?.hopapatient ?? 0,
          hoCoOutPatient: patient?.hocoOutpatient ?? 0,
          // billType: refnodata?.billType ?? 'null',
          billType: '',
          collectionNature:
              refnodata?.collectionNature ?? patient?.collectionnature ?? '',
          dueAmount: '0',
          dueCollected: _dueController.text,
          // payByDate: DateTime.now().toIso8601String().split('T')[0],
          payByDate: DateTime.tryParse(CoreConsts.currentdate)
                  ?.toIso8601String()
                  .split('T')[0] ??
              '',
          telephoneNo: patient?.mobileNo ?? '',
          dueRemarks: remarksController.text,
          entryUserId: widget.user.data?.userdata.suuser ?? 0,
          payByType: refnodata?.payByType ?? '',
          payByPerson: patient?.payByPerson ?? '',
          // posting: patient?.posting ?? "",
          posting: selectedOption);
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
                location: "Collection",
                printAutomaticallyFromInitState: true,
              ),
            ),
          );
        }
      } else {
        CoreConsts().showCustomSnackBar(
            context: context,
            message: "Failed",
            subMessage: "Failed to post data.",
            color: Colors.red);
      }
    } else {
      if (patientIdController.text.isEmpty) {
        coreconst(context, "ID Not Entered", "Please make sure to enter ID.");
      } else if (_dueController.text.isEmpty) {
        coreconst(context, 'Due Amount Not Entered',
            "Please make sure to enter Due Amount.");
      }
    }
  }

  void clearcontrollers() {
    _dueController.clear();
    amountController.clear();
    remarksController.clear();
    _dueNoController.clear();
    nameController.clear();
    ageController.clear();
    sexController.clear();
    detailsController.clear();
    doctorController.clear();
    clinicalunitController.clear();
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
                amountController.text.isEmpty) {
              // performBackAction(context, BasePage(
              //       user: widget.user,
              //       section: false,
              //     ),);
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
                heading: 'Leave Due Collection Screen?',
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
                                          'DUE COLLECTION',
                                          style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                              color: Colors.blueGrey.shade800,
                                              fontSize: FontSizes.subHeading(
                                                  context)),
                                        ),
                                        const Spacer(),
                                        Icon(
                                          Icons.payments,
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
                                                  color:
                                                      Colors.blueGrey.shade700,
                                                  fontSize:
                                                      FontSizes.subHeading(
                                                              context) -
                                                          1,
                                                ),
                                              ),
                                              const SizedBox(
                                                height: 5,
                                              ),
                                              SizedBox(
                                                height: 35,
                                                child: TextField(
                                                  controller:
                                                      refNumberController,
                                                  onSubmitted: _fetchRefnodata,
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
                                        onsubmitted: (value) {
                                          _fetchDatas(value);
                                          if (value == null || value.isEmpty) {
                                            clearcontrollers();
                                          }
                                        },
                                        onChanged: (value) {
                                          _fetchDatas(value);
                                          if (value == null || value.isEmpty) {
                                            clearcontrollers();
                                          }
                                        },
                                        height: 35,
                                        isEditable: true,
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
                                              color: Colors.blueGrey,
                                              fontSize: FontSizes.subHeading(
                                                      context) -
                                                  1,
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
                                                textStyle: TextStyle(
                                                  fontSize:
                                                      13, // Customize text font size inside the TextField
                                                  color: Colors.blueGrey[700],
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
                                                textStyle: TextStyle(
                                                  fontSize:
                                                      13, // Customize text font size inside the TextField
                                                  color: Colors.blueGrey[700],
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
                                                textStyle: TextStyle(
                                                  fontSize:
                                                      13, // Customize text font size inside the TextField
                                                  color: Colors.blueGrey[700],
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
                                                textStyle: TextStyle(
                                                  fontSize:
                                                      13, // Customize text font size inside the TextField
                                                  color: Colors.blueGrey[700],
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
                                                textStyle: TextStyle(
                                                  fontSize:
                                                      13, // Customize text font size inside the TextField
                                                  color: Colors.blueGrey[700],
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
                                                textStyle: TextStyle(
                                                  fontSize:
                                                      13, // Customize text font size inside the TextField
                                                  color: Colors.blueGrey[700],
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
                                            'Total Due and Due Collection Details',
                                            style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                color: Colors.blueGrey,
                                                fontSize: FontSizes.subHeading(
                                                        context) -
                                                    1),
                                          ),
                                        ),
                                        const SizedBox(
                                          height: 4,
                                        ),
                                        SizedBox(
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              RefNumberTextField(
                                                height: 35,
                                                isEditable: false,
                                                controller:
                                                    amountController, // Pass the controller
                                                hintText: ' Amount',
                                                textStyle: const TextStyle(
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: 14),
                                                labelText: 'Amount:',
                                                labelStyle: TextStyle(
                                                    fontWeight: FontWeight.bold,
                                                    color: Colors
                                                        .blueGrey.shade700,
                                                    fontSize: 12),
                                                requiredMark: false,
                                                isEmptyBorder: amountController
                                                    .text.isEmpty,
                                              ),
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
                                                    fontSize: 12),
                                                requiredMark: false,
                                                isEmptyBorder:
                                                    _dueController.text.isEmpty,
                                              ),
                                            ],
                                          ),
                                        ),
                                        const SizedBox(
                                          height: 7,
                                        ),
                                        Padding(
                                          padding:
                                              const EdgeInsets.only(left: 10),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    'Amount(Words)', // Use the labelText passed from the parent widget
                                                    style: TextStyle(
                                                        fontSize:
                                                            FontSizes.body(
                                                                context),
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        color: Colors.blueGrey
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
                                                  textColor:
                                                      const Color.fromARGB(
                                                          255, 6, 87, 9),
                                                  readOnly: true,
                                                  contentpadding:
                                                      const EdgeInsets
                                                          .symmetric(
                                                    vertical: 10,
                                                    horizontal: 10,
                                                  ),
                                                  controller: wordsController,
                                                  label: 'amount',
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
                                                  fontSize:
                                                      12, // Customize font size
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
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Padding(
                                        padding:
                                            const EdgeInsets.only(left: 10),
                                        child: Text(
                                          'Collection Posted To ',
                                          style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                              color: Colors.blueGrey,
                                              fontSize: FontSizes.subHeading(
                                                      context) -
                                                  1),
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.only(
                                          left: 5,
                                        ),
                                        child: Column(
                                          children: [
                                            Row(
                                              children: [
                                                Expanded(
                                                  child: RadioListTile<String>(
                                                    fillColor:
                                                        WidgetStatePropertyAll(
                                                            Colors.blueGrey
                                                                .shade700),
                                                    contentPadding:
                                                        const EdgeInsets.all(0),
                                                    title: Text(
                                                        'Hospital Collection',
                                                        style: TextStyle(
                                                            fontSize: FontSizes
                                                                    .subHeading(
                                                                        context) -
                                                                2,
                                                            color: Colors
                                                                .blueGrey
                                                                .shade700,
                                                            fontWeight:
                                                                FontWeight
                                                                    .bold)),
                                                    value: 'H',
                                                    groupValue: selectedOption,
                                                    onChanged: (value) {
                                                      setState(() {
                                                        selectedOption = value!;
                                                      });
                                                    },
                                                  ),
                                                ),
                                                Expanded(
                                                  child: RadioListTile<String>(
                                                    fillColor:
                                                        WidgetStatePropertyAll(
                                                            Colors.blueGrey
                                                                .shade700),
                                                    contentPadding:
                                                        const EdgeInsets.all(0),
                                                    title: Text(
                                                      'Pharmacy Collection',
                                                      style: TextStyle(
                                                          fontSize: FontSizes
                                                                  .subHeading(
                                                                      context) -
                                                              2,
                                                          color: Colors.blueGrey
                                                              .shade700,
                                                          fontWeight:
                                                              FontWeight.bold),
                                                    ),
                                                    value: 'P',
                                                    groupValue: selectedOption,
                                                    onChanged: (value) {
                                                      setState(() {
                                                        selectedOption = value!;
                                                      });
                                                    },
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
        bottomNavigationBar: CustomFooter(
          currentType: "${ScreenCodes.dueCollection}",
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
                herotag: 'bed_view_from_Collection',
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
                                message: 'Due Collection',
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
        _performSaveAction(context);
        break;
      default:
        break;
    }
  }

  void _performbackaction() {
    if (patientIdController.text.isEmpty &&
        amountController.text.isEmpty &&
        _dueController.text.isEmpty &&
        remarksController.text.isEmpty) {
      Navigator.pushReplacement(
          context,
          MaterialPageRoute(
              builder: (context) => BasePage(
                    user: widget.user,
                    section: false,
                  )));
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
        heading: 'Leave Due Collection Screen?',
        message:'You have unsaved data in the current screen. Do you want to Leave?',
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
