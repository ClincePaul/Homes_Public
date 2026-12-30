import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:homes/Controllers/BedScreen_Controllers/BedScreen_controller.dart';
import 'package:homes/Controllers/OPIP_Common_Controllers/OPIP_Common_ConcessionSplit.dart';
import 'package:homes/Controllers/OPIP_Common_Controllers/OPIP_Common_DoctorList.dart';
import 'package:homes/Controllers/OPIP_Common_Controllers/opip_common_creditsplit_controller.dart'
    show PatientCreditSplitsController;
import 'package:homes/Controllers/OP_Billing_Controllers/Bill_Save_Controller.dart';
import 'package:homes/Controllers/OP_Billing_Controllers/Concession_Controller.dart';
import 'package:homes/Controllers/OP_Billing_Controllers/Credit_Controller.dart';
import 'package:homes/Controllers/OP_Billing_Controllers/OP_Bill_Preview-Jasper_Controller.dart';
import 'package:homes/Controllers/OP_Billing_Controllers/PatientBill_Search_Controller.dart';
import 'package:homes/Global_Widgets/Appbars/CommonAppbar.dart';
import 'package:homes/Global_Widgets/Buttons/Custom_Icon_Button.dart';
import 'package:homes/Global_Widgets/CircularProgressindicators/Square_Shape_Bubble.dart';
import 'package:homes/Global_Widgets/Common_Print/Common_Print_Screen.dart';
import 'package:homes/Global_Widgets/Custom_Footers/Custom_Footer.dart';
import 'package:homes/Global_Widgets/Custom_Footers/Navigation_functions.dart';
import 'package:homes/Global_Widgets/Custom_Footers/advance_search_navigation.dart';
import 'package:homes/Global_Widgets/Custom_Footers/quick_search_navigation.dart';
import 'package:homes/Global_Widgets/Dialogue_Boxes/error_dialogue_boxes_helper_method.dart';
import 'package:homes/Global_Widgets/Emptywidget.dart';
import 'package:homes/Global_Widgets/OPIP_Common_widgets/OPIP_Concession_Credit_Table.dart';
import 'package:homes/Global_Widgets/OPIP_Common_widgets/OPIP_DoctorList.dart';
import 'package:homes/Global_Widgets/OPIP_Common_widgets/opip_consultant_selection.dart';
import 'package:homes/Global_Widgets/OP_Billing_States/Billing_States.dart';
import 'package:homes/Global_Widgets/Cards/Patient_Card/Patient_BookingCard.dart';
import 'package:homes/Global_Widgets/PaymentMethodTable/paymentmethodTableStore.dart';
import 'package:homes/Global_Widgets/Qr-Code_Scanner.dart';
import 'package:homes/Global_Widgets/Search_bars/Searchbar_with_button.dart';
import 'package:homes/Global_Widgets/blink_any_widgets/blink_widget.dart';
import 'package:homes/Global_Widgets/keyboard_listeners/escape_listener.dart';
import 'package:homes/Models/AdvanceSearch_Models/AdvanceSearch_Model.dart';
import 'package:homes/Models/Booking_Screen_Models/Doctor_List_Model.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/Models/OP_BillScreen_Models/Concession_Model.dart';
import 'package:homes/Models/OP_BillScreen_Models/Credit_Model.dart';
import 'package:homes/Models/OP_BillScreen_Models/Main_Table_Model.dart';
import 'package:homes/Models/OP_BillScreen_Models/Patient_Bill_Card_Model.dart';
import 'package:homes/Models/OP_BillScreen_Models/Selected_Item_Model.dart';
import 'package:homes/constants/color_consts.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/theme/base/app_fontsize.dart';
import 'package:homes/View/Base_Page.dart';
import 'package:homes/View/Bed_Folder/Bed_Screen.dart';
import 'package:homes/View/OP_Billing_Folder/Bill_Print_Screen.dart';
import 'package:homes/View/OP_Billing_Folder/OP_Billing_Tables.dart';
import 'package:homes/Providers/Starting_Page_Provider.dart';
import 'package:homes/utils/input_formaters/digit_only_formater.dart';
import 'package:flutter_material_design_icons/flutter_material_design_icons.dart';
import 'package:provider/provider.dart';
import '../../constants/footer_codes.dart';

double concessionamount = 0.0;
double creditamount = 0.0;

class OPBillingScreen extends StatefulWidget {
  static const double cellWidth = 150.0;
  static const double cellHeight = 100.0;
  final LoginModel user;
  final String? patientNoforopBill;
  final String? patientId;

  const OPBillingScreen(
      {super.key, required this.user, this.patientNoforopBill, this.patientId});

  @override
  State<OPBillingScreen> createState() => _OPBillingScreenState();
}

class _OPBillingScreenState extends State<OPBillingScreen>
    with SingleTickerProviderStateMixin {
  final TextEditingController _patientIdController = TextEditingController();
  final PatientInfoBillingController _patientdatafetchcontroller =
      PatientInfoBillingController();
  final PatientConcessionController _concessionController =
      PatientConcessionController();
  final PatientCreditController _creditController = PatientCreditController();
  final FocusNode _focusNode = FocusNode();
  final FocusNode _oppatientsearchfocusnode = FocusNode();
  TextEditingController searchValue = TextEditingController();
  final TextEditingController consultantSelectedController =
      TextEditingController();
  final TextEditingController remarksController = TextEditingController();

  late TabController _tabController;
  late String value = '';
  String saveicon = '';
  String buttontext1 = '';
  String buttontext2 = '';

  List<PatientBillingCardModel>? _searchPatientData;
  List<double> concessionAmounts = [];
  List<realavailableoptiondetails> availableRights = [];

  String? _errorMessage;
  String statusofconcession = '';
  String amountorpercentagevalue = 'A';

  Timer? _debounce;
  MainTableModel? opipmaintablepaymentmethod;

  Future<PatientSearchModel>? futureData;

  bool showpatienthistory = false;
  bool showpatientdetails = false;
  bool enablebooking = false;
  bool showconsultationcancellation = false;
  bool showinveestigationsearch = false;
  bool enablebedview = false;
  bool showsave = false;
  bool showpreviousbills = false;
  bool enablecreditcolor = false;
  bool enableconcessioncolor = false;
  bool _isLoading = false;
  bool isPressed = true;
  bool guardOpSaving = false;
  bool guardOpPreview = false;
  bool showblockscreen = false;
  bool showunblockscreen = false;
  bool showReportOption = false;
  bool showEditDetails = false;

  int sectiondata = 0;
  int finanacialyeardata = 0;
  int consultantSelectedCode = 0;

  Color concssioncolor = Colors.blueGrey.shade200;
  Color creditcolor = Colors.blueGrey.shade200;

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(() {
      if (!_focusNode.hasFocus) {
        _onSearchPatientDebounced();
      }
    });

    //_updateAvailableRights();
    _tabController = TabController(length: 2, vsync: this, initialIndex: 0);

    final result = updateAvailableRightsCommon(
      ScreenCodes.opBilling,
      widget.user,
      bookingscreenavailable: enablebooking,
      bedscreenavailable: enablebedview,
      showpreviousbilling: showpreviousbills,
      patienthistoryavailable: showpatienthistory,
      showinvestigationsearch: showinveestigationsearch,
      patientinfoavailable: showpatientdetails,
      showconsultationcancellation: showconsultationcancellation,
      showBlockScreen: showblockscreen,
      showUnBlockScreen: showunblockscreen,
      showReportOption: showReportOption,
      showedit_details_in_patientcard: showEditDetails,
    );

    availableRights = result.availableRights;
    enablebooking = result.bookingscreenavailable ?? false;
    enablebedview = result.bedscreenavailable ?? false;
    showpreviousbills = result.showpreviousbilling ?? false;
    showpatienthistory = result.patienthistoryavailable ?? false;
    showinveestigationsearch = result.showinvestigationsearch ?? false;
    showpatientdetails = result.patientinfoavailable ?? false;
    showconsultationcancellation = result.showconsultationcancellation ?? false;
    showblockscreen = result.showBlockScreen ?? false;
    showunblockscreen = result.showUnBlockScreen ?? false;
    showReportOption = result.showReportOption ?? false;
    showEditDetails = result.showedit_details_in_patientcard ?? false;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _oppatientsearchfocusnode.requestFocus();
    });

    // taking the patient id from bedview and search automatically-----------------
    if (widget.patientId != null && widget.patientId!.isNotEmpty) {
      _patientIdController.text = widget.patientId!;
      _onSearchPatientDebounced();
    }
    //------------------------------------------------------------------------------------
  }

  DoctorsList? requestedConsultantList;
  // Future<void> loadConsultantsAndOpenSheet({
  //   required PatientBillingCardModel patientData,
  // }) async {
  //   final opipdoctorlistcontroller = OPIPDoctorListController();

  //   try {
  //     final result = await opipdoctorlistcontroller.OPIPdoctorCards(
  //       patientData.hoPaPatient ?? 0,
  //       'R',
  //     );

  //     if (result != null &&
  //         result.data.allDoctorList.isNotEmpty &&
  //         ((_searchPatientData?.first.hopapatientblocking ?? 0) == 0)) {
  //       setState(() {
  //         requestedConsultantList = result;
  //       });
  //       openConsultant(
  //         context,
  //         widget.user,
  //         result,
  //         'Requested Consultants',
  //         (Doctor selectedDoctor) {
  //           doctorselected(
  //             selectedDoctor.username,
  //             selectedDoctor.hosuconsultant.toInt(),
  //           );
  //         },
  //       );

  //       if (patientData.admittedstatus == 1) {
  //         showLeaveWithoutConsultingDialog.show(
  //           context: context,
  //           confirmButtonColor: Colors.white,
  //           headerBackgroundColor: ColorConstants.brightOrange2,
  //           heading: 'Inpatient Detected',
  //           message:
  //               'This patient is currently admitted. Do you want to continue with billing?',
  //           cancelButtonText: 'Continue',
  //           confirmButtonText: 'No',
  //           headingTextColor: Colors.white,
  //           cancelbuttoncolor: ColorConstants.brightOrange2,
  //           confirmbuttontextcolor: Colors.grey.shade700,
  //           cancelButtonTextcolor: Colors.white,
  //           onConfirm: () {
  //             Navigator.pop(context);
  //             clearalldatas();
  //           },
  //         );
  //       }
  //     }
  //   } catch (e) {
  //     //
  //   }
  // }

  Future<void> loadConsultantsAndOpenSheet({
    required PatientBillingCardModel patientData,
  }) async {
    final opipdoctorlistcontroller = OPIPDoctorListController();

    try {
      final result = await opipdoctorlistcontroller.OPIPdoctorCards(
        patientData.hoPaPatient ?? 0,
        'R',
      );

      // Store consultant result if available
      if (result != null &&
          result.data.allDoctorList.isNotEmpty &&
          ((_searchPatientData?.first.hopapatientblocking ?? 0) == 0)) {
        setState(() {
          requestedConsultantList = result;
        });
      }

      // Check IP patient independently of consultant API result
      if (patientData.admittedstatus == 1) {
        showLeaveWithoutConsultingDialog.show(
          context: context,
          confirmButtonColor: Colors.white,
          headerBackgroundColor: ColorConstants.brightOrange2,
          heading: 'PATIENT IS ADMITTED',
          message:
              'This patient is currently admitted. Do you want to continue with billing?',
          cancelButtonText: 'Continue',
          confirmButtonText: 'No',
          headingTextColor: Colors.white,
          cancelbuttoncolor: ColorConstants.brightOrange2,
          confirmbuttontextcolor: Colors.grey.shade700,
          cancelButtonTextcolor: Colors.white,
          onConfirm: () {
            clearalldatas();
          },

          // Continue
          onCancel: () {
            if (result != null &&
                result.data.allDoctorList.isNotEmpty &&
                ((_searchPatientData?.first.hopapatientblocking ?? 0) == 0)) {
              _openConsultantSheet(result);
            }
          },
        );

        return;
      }

      // OP patient
      if (result != null &&
          result.data.allDoctorList.isNotEmpty &&
          ((_searchPatientData?.first.hopapatientblocking ?? 0) == 0)) {
        _openConsultantSheet(result);
      }
    } catch (e) {
      //
    }
  }

  void _openConsultantSheet(dynamic result) {
    openConsultant(
      context,
      widget.user,
      result,
      'Requested Consultants',
      (Doctor selectedDoctor) {
        doctorselected(
          selectedDoctor.username,
          selectedDoctor.hosuconsultant.toInt(),
        );
      },
    );
  }

  void handlePaymentMethod(MainTableModel model) {
    opipmaintablepaymentmethod =
        model; // Set the model when payment method is created
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    sectiondata =
        context.watch<startingpageprovider>().selectedsection!.toInt();
    finanacialyeardata =
        context.watch<startingpageprovider>().selectedfinancialyear!.toInt();
  }

  @override
  void dispose() {
    _debounce?.cancel(); // Cancel timer
    _focusNode.dispose(); // FocusNode
    _oppatientsearchfocusnode.dispose(); // FocusNode
    _patientIdController.dispose(); // TextEditingController
    searchValue.dispose(); // TextEditingController
    _tabController.dispose(); // TabController
    consultantSelectedController.dispose();
    remarksController.dispose();
    super.dispose();
  }

  void _onSearchPatientDebounced() {
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    _debounce = Timer(const Duration(milliseconds: 300), () {
      _searchPatient();
    });
  }

  Future<void> _searchPatient() async {
    Provider.of<BillingState>(context, listen: false).clearAllItems();
    Provider.of<BillingState>(context, listen: false).resetBillingState();
    PaymentMethodStore().clear();
    consultantSelectedController.text = '';
    remarksController.text = '';
    consultantSelectedCode = 0;

    enableconcessioncolor = false;
    enablecreditcolor = false;
    //  totah = 0.0;
    String patientIdStr = _patientIdController.text.trim();
    if (patientIdStr.isEmpty) {
      setState(() {
        _searchPatientData = null; // Reset search data
        _errorMessage = null;
      });
      return;
    }

    int patientId = int.tryParse(patientIdStr) ?? 0;
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final data = await _patientdatafetchcontroller.fetchPatientInfo(
          patientId, context);
      if (data.isNotEmpty) {
        if (data[0].hopaConcession != 0) {
          await _concessiondatatfetch(data[0].hopaConcession ?? 0);
          // await _creditdatatfetch(data[0].hopaCredit ?? 0);
        }
        if (data[0].hopaCredit != 0) {
          await _creditdatatfetch(data[0].hopaCredit ?? 0);
        }
        if (data[0].hoPaPatient != null) {
          loadConsultantsAndOpenSheet(patientData: data[0]);
        }

        setState(() {
          statusofconcession = data[0].concessionDepartmentWise.toString();
          _searchPatientData = data;
        });
      } else {
        setState(() {
          _searchPatientData = null;
        });
      }
    } catch (e) {
      setState(() {
        _errorMessage = '$e';
        _searchPatientData = null;
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  Future<void> _concessiondatatfetch(int pid) async {
    List<Concession>? concessions =
        await _concessionController.fetchconcession(pid, context);

    if (concessions != null && concessions.isNotEmpty) {
      double totalConcessionAmount = 0.0;
      List<int> allConcessionInvestigationIds = [];
      final billingState = Provider.of<BillingState>(context, listen: false);
      Set<String> amountPercentageTypeSet = {};

      for (Concession concession in concessions) {
        final amount = concession.balanceoutpatientconcessionamount;

        final investigationIds = concession.investigationlist;

        if (concession.amountorpercentage.isNotEmpty) {
          amountPercentageTypeSet.add(concession.amountorpercentage);
        }

        if (concession.color != null &&
            concession.color!.isNotEmpty &&
            amount > 0) {
          enableconcessioncolor = true;
          concssioncolor =
              ColorConstants().hexToColor(concession.color ?? '', context);
        }

        billingState.addDepartmentConcession(
            departmentCode: concession.departmentwise == 'Y'
                ? concession.hosudepartmentcategory!
                : -1,
            investigationList: concession.investigationlist ?? [],
            amount: concession.balanceoutpatientconcessionamount,
            departmentwise: concession.departmentwise ?? "N",
            amountorpercentagevalue: concession.amountorpercentage,
            color: concession.color);

        totalConcessionAmount += amount;
        allConcessionInvestigationIds.addAll(investigationIds ?? []);
        amountorpercentagevalue = concession.amountorpercentage;
      }

      if (amountPercentageTypeSet.length == 1) {
        amountorpercentagevalue = amountPercentageTypeSet.first;
      } else if (amountPercentageTypeSet.contains('A') &&
          amountPercentageTypeSet.contains('P')) {
        amountorpercentagevalue = 'A/P';
      }

      billingState.setConcessionList(allConcessionInvestigationIds);
      billingState.setTotalConcessionAmount(totalConcessionAmount);
      concessionamount = totalConcessionAmount;
    } else {
      final billingState = Provider.of<BillingState>(context, listen: false);
      billingState.setConcessionList([]);
      billingState.setTotalConcessionAmount(0.0);
      concessionamount = 0.0;
      amountorpercentagevalue = 'A';
    }
  }

  List<Widget> concessionwidget() {
    List<Widget> concessionamountssections = [];
    for (var departmentconcession in concessionAmounts) {
      concessionamountssections.add(Container(
        decoration: BoxDecoration(
            color: Colors.amber.shade50,
            border: Border.all(color: Colors.blueGrey.shade200),
            borderRadius: BorderRadius.circular(0)),
        child: Padding(
          padding: const EdgeInsets.only(top: 3, bottom: 3, left: 4, right: 4),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(
                statusofconcession == 'Y' ? 'Dep Cons. : ' : 'Concession : ',
                style: TextStyle(
                  fontSize: FontSizes.body(context),
                  fontWeight: FontWeight.w500,
                  color: Colors.blueGrey.shade800,
                ),
              ),
              Text(
                departmentconcession.toStringAsFixed(2),
                style: TextStyle(
                  fontSize: FontSizes.subHeading(context),
                  color: const Color.fromARGB(255, 13, 107, 21),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ));
    }
    return concessionamountssections;
  }

  Future<void> _creditdatatfetch(int pid) async {
    List<Credit>? credits = await _creditController.fetchconcession(pid);

    final billingState = Provider.of<BillingState>(context, listen: false);

    if (credits != null && credits.isNotEmpty) {
      double totalCreditAmount = 0.0;
      List<int> allCreditInvestigationIds = [];

      for (Credit credit in credits) {
        final amount = credit.balancecreditamount;
        final investigationIds = credit.investigationlist;

        if (credit.color != null && credit.color!.isNotEmpty && amount > 0) {
          creditcolor =
              ColorConstants().hexToColor(credit.color ?? '', context);
          enablecreditcolor = true;
        }

        billingState.addDepartmentCredit(
          departmentCode:
              credit.departmentwise == 'Y' ? credit.hosudepartment : -1,
          investigationList: credit.investigationlist ?? [],
          amount: amount,
          departmentwise: credit.departmentwise,
          color: credit.color,
          departmentpackagedivision: credit.departmentpackagedivision,
          restrictiononumber: credit.restrictiononumber,
          balancenumber: credit.balancenumber,
        );

        totalCreditAmount += amount;
        allCreditInvestigationIds.addAll(investigationIds ?? []);
      }
      billingState.setCreditList(allCreditInvestigationIds);
      billingState.setTotalCreditAmount(totalCreditAmount);
      creditamount = totalCreditAmount;
    } else {
      billingState.setCreditList([]);
      billingState.setTotalCreditAmount(0.0);
      creditamount = 0.0;
    }
  }

  void doctorselected(String doctorname, int hosuconsultant) {
    setState(() {
      consultantSelectedController.text = doctorname;
      consultantSelectedCode = hosuconsultant;
    });
  }

  void onremarksSaved(String remarks) {
    setState(() {
      remarksController.text = remarks;
    });
  }

  void clearalldatas() {
    final currentPatientId = _patientIdController.text;

    setState(() {
      _searchPatientData = null;
      requestedConsultantList = null;
    });

    Future.delayed(Duration.zero, () {
      _patientIdController.text = currentPatientId;

      _patientIdController.selection = TextSelection.fromPosition(
        TextPosition(offset: currentPatientId.length),
      );

      _oppatientsearchfocusnode.requestFocus();
    });
  }

  void _refreshPatientData() {
    setState(() {
      _patientIdController.text = '';
      _searchPatientData = null;
      requestedConsultantList = null;
      Provider.of<BillingState>(context, listen: false).clearAllItems();
    });
    _oppatientsearchfocusnode.requestFocus();
  }

  @override
  Widget build(BuildContext context) {
    final screenwidth = MediaQuery.of(context).size.width;
    return EscBackHandler(
      child: Scaffold(
        appBar: CommonAppbar(
          user: widget.user,
          name: widget.user.data?.userdata.username ?? '',
          dept: widget.user.data?.userdata.department ?? '',
          showActions: true,
          showbaseButton: true,
          optionCode: ScreenCodes.opBilling,
          baseFunction: () {
            _performbackaction();
          },
        ),
        backgroundColor: const Color.fromARGB(255, 231, 240, 247),
        body: WillPopScope(
          onWillPop: () async {
            _performbackaction();
            return false;
          },
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.only(left: 6, right: 6, top: 3),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    height: 30,
                    decoration: BoxDecoration(
                        border: Border.all(width: 1, color: Colors.black26),
                        color: Colors.blue.shade600),
                    width: double.infinity,
                    child: Center(
                      child: Row(
                        mainAxisAlignment:
                            _searchPatientData?[0].admittedstatus == 1
                                ? MainAxisAlignment.start
                                : MainAxisAlignment.center,
                        children: [
                          if (_searchPatientData?[0].admittedstatus == 1) ...[
                            const SizedBox(),
                            const Spacer(),
                          ],
                          Icon(
                            MdiIcons.receiptTextEdit,
                            color: Colors.white,
                            size: 20,
                          ),
                          const SizedBox(
                            width: 4,
                          ),
                          const Text(
                            'OUTPATIENT BILLING',
                            style: TextStyle(
                                fontSize: 12.5,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                letterSpacing: 1.0),
                          ),
                          if (_searchPatientData?[0].admittedstatus == 1) ...[
                            const Spacer(),
                            BlinkingWidget(
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: ColorConstants.brightRed,
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: const Text(
                                  'INPATIENT',
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                    letterSpacing: 1.4,
                                  ),
                                ),
                              ),
                            ),
                          ]
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(
                    height: 3,
                  ),

                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SearchBarWithButton(
                        focusNode: _oppatientsearchfocusnode,
                        searchValue:
                            _patientIdController, // The same controller you were using before
                        onPressed: () {
                          // This is the callback when the search button is pressed
                          _onSearchPatientDebounced(); // Replace with your search function
                        },
                        onSubmitted: (value) {
                          _onSearchPatientDebounced(); // Same as above
                        },
                        onCancelPressed: () {
                          // Handle cancel button if required (optional)
                          setState(() {
                            // Optional: Clear the input text field
                            _searchPatientData = null;
                            Provider.of<BillingState>(context, listen: false)
                                .clearAllItems();
                          });
                        },
                        hintText:
                            'OutPatient ID...', // You can specify the hint text here
                        inputFormatters: [OnlyDigitsFormatter()],
                      ),
                      const Spacer(),
                      if ((_searchPatientData?.first.hopapatientblocking ??
                              0) ==
                          0)
                        Row(
                          children: [
                            CustomIconButton(
                              onTap: () {
                                scanBarcode(context, _patientIdController);
                              },
                              icon: Icons.qr_code_scanner,
                              iconSize: screenwidth < 600 ? 23 : 26,
                              buttonSize: screenwidth < 600 ? 23 : 32,
                            ),
                            const SizedBox(width: 8),
                            CustomIconButton(
                              onTap: () {
                                _refreshPatientData();
                              },
                              icon: MdiIcons.refreshCircle,
                              iconSize: screenwidth < 600 ? 23 : 26,
                              buttonSize: screenwidth < 600 ? 23 : 32,
                            ),
                            const SizedBox(width: 8),
                            if (enablebedview)
                              CustomIconButton(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => BedListWidget(
                                        bedDataController: BedDataController(),
                                        user: widget.user,
                                        message: 'OP Billing',
                                        neednavigation: true,
                                      ),
                                    ),
                                  );
                                },
                                icon: Icons.hotel,
                                iconColor: Colors.black87,
                                iconSize: screenwidth < 600 ? 25 : 26,
                                buttonSize: screenwidth < 600 ? 23 : 32,
                              ),
                            const SizedBox(width: 3),
                            // if (showPatientSearch)
                            //   CustomIconButton(
                            //     onTap: () {
                            //       showpatientsearch(
                            //           context: context,
                            //           user: widget.user,
                            //           neednavigation: true,
                            //           searchfromopbillingscreen: true,
                            //           searchfromipbillingscreeen: false,
                            //           searchfrombookingscreen: false,
                            //           showPhoneTokensInsteadOfAllTokens: false,
                            //           postponeAvailable: false,
                            //           searchFromIpConsultation: false);
                            //     },
                            //     icon: Icons.person_search,
                            //     iconColor: Colors.black87,
                            //     iconSize: 27,
                            //     buttonSize: 28,
                            //   ),
                          ],
                        ),
                    ],
                  ),

                  const SizedBox(height: 8.0),

                  // Show search ID widget when the search bar is empty
                  if (_patientIdController.text.isEmpty)
                    const SizedBox(
                      height: 525,
                      width: double.infinity,
                      child: Center(
                        child: EmptyWidget(
                          message: 'Search for a OutPatient to start',
                          messageTextColor: Colors.grey,
                          color: Color.fromARGB(255, 82, 94, 119),
                          main: "Enter OutPatient ID",
                          mainTextColor: Color.fromARGB(255, 82, 94, 119),
                          icon: FontAwesomeIcons.userTie,
                        ),
                      ),
                    )

                  // Show loading widget when loading data
                  else if (_isLoading)
                    const SizedBox(
                        height: 525,
                        child: Center(child: CustomProgressIndicator()))
                  // Show error message if an error exists
                  else if (_errorMessage != null)
                    Center(
                      child: Text(
                        _errorMessage!,
                        style: const TextStyle(color: Colors.red),
                      ),
                    )
                  // Show EmptyWidget when no patient data is found
                  else if (_searchPatientData == null ||
                      _searchPatientData!.isEmpty)
                    const SizedBox(
                      height: 520,
                      width: double.infinity,
                      child: Center(
                        child: EmptyWidget(
                          message: 'No OutPatient record found with this ID',
                          messageTextColor: Colors.grey,
                          color: Color.fromARGB(255, 82, 94, 119),
                          main: "No OutPatient found.",
                          mainTextColor: Color.fromARGB(255, 82, 94, 119),
                          // ignore: deprecated_member_use
                          icon: FontAwesomeIcons.exclamationTriangle,
                        ),
                      ),
                    )

                  // Show patient details when data exists

                  else
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        PatientCard(
                          clearDataBeforeNavigatingtoBlock: () {
                            clearalldatas();
                          },
                          showendactionpane: (showblockscreen ||
                              showunblockscreen ||
                              showpreviousbills),
                          showedgecoloronrightside: (showblockscreen ||
                              showunblockscreen ||
                              showpreviousbills),
                          showblockscreen: showblockscreen,
                          showunblockscreen: showunblockscreen,
                          showPatientBlockScreen:
                              (showblockscreen || showunblockscreen),
                          showReportOption: showReportOption,
                          whichScreen: 'OP_Billing',
                          goToBookingNotPatientInfo: false,
                          consultationcancellation:
                              showconsultationcancellation,
                          bookdoctorfromanotherscreen: true,
                          showleftsideedgecolor: true,
                          forbedscreensize: false,
                          showCreditIndicator: showpatienthistory,
                          showstartaction: true,
                          admissionData:
                              _searchPatientData![0].admissiondetails,
                          jsonData: _searchPatientData![0].consultationdetails,
                          bookingData: _searchPatientData![0].bookingdetails,
                          showpatintinfo: showpatientdetails,
                          showpatienteditdetails: showEditDetails,
                          dobNotDefinedCloseDialogue: () {
                            // _patientIdController.text = widget.patientId ?? '';
                            clearalldatas();
                          },
                          image: _searchPatientData![0].image,
                          user: widget.user,
                          showrighticon: false,
                          patientbill: _searchPatientData![0],
                          name: _searchPatientData![0].patientName ?? '',
                          enablebookingfrombottomsheet: enablebooking,
                          age: _searchPatientData![0].fullage,
                          discardstatus:
                              _searchPatientData![0].discardmessage ?? '',
                          // sex: _searchPatientData![0].sex ?? 'Not Provided',
                          sex: _searchPatientData![0].sex?.toLowerCase() == 'm'
                              ? 'Male'
                              : _searchPatientData![0].sex?.toLowerCase() == 'f'
                                  ? 'Female'
                                  : '',

                          phone: _searchPatientData![0].mobileNo,
                          patientId:
                              _searchPatientData![0].patientNo.toString(),
                          hopapatint: _searchPatientData![0].hoPaPatient ?? 0,
                          houseName: _searchPatientData![0].houseName ?? '',
                          userId: _searchPatientData![0].patientNo ?? 0,
                          postoffice: _searchPatientData![0].postoffice ?? '',
                          showBillingIndicator: showpreviousbills,
                          lastvisiteddate: _searchPatientData![0].lastvisitdate,
                          lastvisistconsultantname:
                              _searchPatientData![0].lastvisistconsultantname ??
                                  '',
                          concession: _searchPatientData![0].concession ?? '',
                          credit: _searchPatientData![0].credit ?? '',
                          creditcolor: _searchPatientData![0].creditcolor ?? '',
                          concessioncolor:
                              _searchPatientData![0].concessioncolor ?? '',
                          admittedstatus:
                              _searchPatientData![0].admittedstatus ?? 0,
                          admittedstatuscolor:
                              _searchPatientData![0].admittedstatuscolor ?? '',
                          inpatientno: _searchPatientData![0].inpatientno ?? 0,
                          mlcstatus: _searchPatientData![0].mlcstatus ?? 0,
                          mlcstatuscolor:
                              _searchPatientData![0].mlcstatuscolor ?? '',
                          bednumber: _searchPatientData![0].bednumber ?? '',
                          wardnumber: _searchPatientData![0].wardnumber ?? '',
                          admittedate: _searchPatientData![0].admittedate,
                          admittedconsultant:
                              _searchPatientData![0].admittedconsultant,
                          hopapatientblocking:
                              _searchPatientData![0].hopapatientblocking,
                          patientBlockDetails:
                              _searchPatientData![0].patientBlockingDetails,
                        ),
                        if ((_searchPatientData?.first.hopapatientblocking ??
                                0) ==
                            0) ...[
                          const SizedBox(height: 10),

                          // Billing Section (already present in your code)
                          SizedBox(
                            height: 780,
                            child: Column(
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    consultantSelection(
                                      requestedConsultantList:
                                          requestedConsultantList,
                                      context: context,
                                      controller: consultantSelectedController,
                                      doctorselected: doctorselected,
                                      screenwidth: screenwidth,
                                      hopapatients:
                                          _searchPatientData![0].hoPaPatient ??
                                              0,
                                      user: widget.user,
                                      remarksController: remarksController,
                                      remarks: onremarksSaved,
                                    ),
                                    Align(
                                      alignment: Alignment.centerRight,
                                      child: Consumer<BillingState>(
                                        builder: (context, state, child) {
                                          return concessioncredittable(
                                            screenwidth: screenwidth,
                                            onTap: () async {
                                              // Show loading dialog
                                              showDialog(
                                                context: context,
                                                barrierDismissible: false,
                                                builder:
                                                    (BuildContext context) {
                                                  return const Center(
                                                    child:
                                                        CustomProgressIndicator(),
                                                  );
                                                },
                                              );

                                              try {
                                                // Fetch Credit and Concession
                                                final creditFuture =
                                                    PatientCreditSplitsController()
                                                        .fetchPatientCreditSplits(
                                                            _searchPatientData![
                                                                    0]
                                                                .hopaCredit!,
                                                            context,
                                                            'Op');

                                                final concessionFuture =
                                                    PatientConcessionSplitController()
                                                        .fetchPatientConcessionSplits(
                                                            _searchPatientData![
                                                                    0]
                                                                .hopaConcession!,
                                                            context,
                                                            'Op');

                                                final creditData =
                                                    await creditFuture;
                                                final concessionData =
                                                    await concessionFuture;

                                                // Close loader safely
                                                if (context.mounted &&
                                                    Navigator.canPop(context)) {
                                                  Navigator.pop(context);
                                                }

                                                final hasCredit =
                                                    creditData != null &&
                                                        creditData.isNotEmpty;
                                                final hasConcession =
                                                    concessionData != null &&
                                                        concessionData
                                                            .isNotEmpty;

                                                if (!hasCredit &&
                                                    !hasConcession) {
                                                  if (context.mounted) {
                                                    CoreConsts()
                                                        .showCustomSnackBar(
                                                      leading: FontAwesomeIcons
                                                          .exclamation,
                                                      context: context,
                                                      showCloseIcon: true,
                                                      borderColor:
                                                          ColorConstants
                                                              .brightOrange2,
                                                      message:
                                                          "Failed to fetch Credit/Concession details",
                                                      subMessage:
                                                          "Credit/Concession details could not be fetched",
                                                      color: Colors.orangeAccent
                                                          .shade700,
                                                      duration: 3,
                                                    );
                                                  }
                                                } else {
                                                  // Show bottom sheet with data
                                                  showOPIPcreditOrConcessionBottomSheet(
                                                    context,
                                                    concessionData ?? [],
                                                    creditData ?? [],
                                                    _tabController,
                                                    MdiIcons.fileEye,
                                                    'Concession / Credit',
                                                  );
                                                }
                                              } catch (e) {
                                                // Close loader safely
                                                if (context.mounted &&
                                                    Navigator.canPop(context)) {
                                                  Navigator.pop(context);
                                                }

                                                if (context.mounted) {
                                                  CoreConsts()
                                                      .showCustomSnackBar(
                                                    leading: FontAwesomeIcons
                                                        .exclamation,
                                                    context: context,
                                                    showCloseIcon: true,
                                                    borderColor: ColorConstants
                                                        .brightOrange2,
                                                    message:
                                                        "Something went wrong",
                                                    subMessage: e.toString(),
                                                    color: Colors.redAccent,
                                                    duration: 3,
                                                  );
                                                }
                                              }
                                            },
                                            context: context,
                                            concessionamount: state
                                                .concessionAmount
                                                .round()
                                                .toString(),
                                            amountorpercentage:
                                                amountorpercentagevalue,
                                            creditamount: state.creditAmount
                                                .round()
                                                .toString(),
                                            headingconcessioncolor:
                                                enableconcessioncolor
                                                    ? concssioncolor
                                                    : Colors.blueGrey.shade800,
                                            headingcreditcolor:
                                                enablecreditcolor
                                                    ? creditcolor
                                                    : Colors.blueGrey.shade800,
                                            creditcontainerbgcolor:
                                                enablecreditcolor
                                                    ? creditcolor
                                                    : Colors.white,
                                            concessioncontainerbgcolor:
                                                enableconcessioncolor
                                                    ? concssioncolor
                                                    : Colors.white,
                                            concessionbodytextcolor:
                                                enableconcessioncolor
                                                    ? Colors.white
                                                    : Colors.blueGrey.shade800,
                                            creditbodytextcolor:
                                                enablecreditcolor
                                                    ? Colors.white
                                                    : Colors.blueGrey.shade800,
                                          );
                                        },
                                      ),
                                    ),
                                  ],
                                ),

                                const SizedBox(
                                  height: 5,
                                ),
                                // Bill Table
                                SizedBox(
                                  height: 720.0,
                                  width: double.infinity,
                                  child: BillTable(
                                    patient: _searchPatientData![0],
                                    user: widget.user,
                                    opipModel: handlePaymentMethod,
                                    doctorselected: doctorselected,
                                    showinveestigationsearch:
                                        showinveestigationsearch,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ] else ...[
                          const SizedBox(
                            height: 70,
                          ),
                          const EmptyWidget(
                            message:
                                ' This patient is currently blocked. \n Please unblock to continue',
                            messageTextColor:
                                Color.fromARGB(255, 250, 120, 120),
                            color: Color(0xFFE57373),
                            main: 'Blocked patient',
                            mainTextColor: Color(0xFFD32F2F),
                            icon: Icons.no_accounts,
                            iconsize: 48,
                          )
                        ]
                      ],
                    ),
                ],
              ),
            ),
          ),
        ),
        bottomNavigationBar: CustomFooter(
          currentType: "${ScreenCodes.opBilling}",
          availableRights:
              availableRights, // Pass the available rights to footer
          availableOptions: const [], // No options are passed here
          user: widget.user,
          // currentindex: _currentIndex,
          showRights: true, // Display the available rights in footer
          // selectType: "E",
          onOptionSelected: (index) {
            //_onOptionSelected(index);  // Update current index when option is selected
          },

          onAvailableRightSelected: _handleAvailableRightAction,
        ),
      ),
    );
  }

  void _handleAvailableRightAction(
      String selectedRight, String rightstype, BuildContext context) {
    // Based on the rightstype, perform actions
    switch (rightstype) {
      case "1":
        performSaveAction(context,
            Provider.of<BillingState>(context, listen: false).selectedItems);
        break;
      case "9":
        _performviewAction(context);
        break;
      case "3":
        showpatientsearch(
            context: context,
            user: widget.user,
            neednavigation: true,
            searchfromopbillingscreen: true,
            searchfromipbillingscreeen: false,
            searchfrombookingscreen: false,
            showPhoneTokensInsteadOfAllTokens: false,
            postponeAvailable: false,
            searchFromIpConsultation: false);
        break;

      case "21":
        quickSearchNavigator(
          context: context,
          user: widget.user,
          neednavigation: true,
          searchfromopbillingscreen: true,
          searchfromipbillingscreeen: false,
          searchfrombookingscreen: false,
          phoneBookingScreen: false,
          showeditDetails: false,
          searchFromIPConsultation: false,
        );
        break;

      default:
        break;
    }
  }

  void _performviewAction(BuildContext context) async {
    if (guardOpPreview) return;
    guardOpPreview = true;

    final paymentData = PaymentMethodStore().data;
    final billingState = Provider.of<BillingState>(context, listen: false);

    final selectedItems = billingState.selectedItems;

    bool hasInvalidInvestigation = selectedItems.isEmpty ||
        selectedItems.any((item) => item.noofinvestigation <= 0);

    if (hasInvalidInvestigation) {
      if (context.mounted) {
        CoreConsts().showCustomSnackBar(
          leading: Icons.remove_red_eye,
          context: context,
          showCloseIcon: true,
          borderColor: ColorConstants.brightOrange2,
          message: 'View Error',
          subMessage: "Select an investigation to view.",
          color: Colors.deepOrange,
          duration: 3,
        );
      }
      guardOpPreview = false;
      return; // 🔁 Stop the function here
    }

    bool neithercreditorconcession =
        (opipmaintablepaymentmethod!.totalCredit > 0 &&
            opipmaintablepaymentmethod!.opipreceiptamount > 0);
    if (neithercreditorconcession) {
      if (context.mounted) {
        CoreConsts().showCustomSnackBar(
          context: context,
          showCloseIcon: true,
          borderColor: ColorConstants.brightOrange2,
          message: "Patient is a credit patient.",
          subMessage:
              "Only one bill type can be viewed at a time — either CRDIT or CASH.",
          color: Colors.deepOrange,
          duration: 4,
        );
      }
      guardOpPreview = false;
      return;
    }

    if (opipmaintablepaymentmethod!.isAnyEditableRateRowIsEmpty) {
      if (context.mounted) {
        CoreConsts().showCustomSnackBar(
          context: context,
          showCloseIcon: true,
          borderColor: ColorConstants.brightOrange2,
          message: "Rate is empty.",
          subMessage: "Please enter a valid rate to proceed.",
          color: Colors.deepOrange,
          duration: 4,
        );
      }
      guardOpPreview = false;
      return;
    }

    bool doctorsNotSelected = (consultantSelectedController.text.isEmpty ||
        opipmaintablepaymentmethod!.isAllPerformingDoctorValid == false);
    if (doctorsNotSelected) {
      if (context.mounted) {
        CoreConsts().showCustomSnackBar(
          context: context,
          borderColor: ColorConstants.brightOrange2,
          message: "Consultant not selected",
          subMessage: "consultant is mandatory. Kindly select one to continue.",
          color: Colors.deepOrange,
          duration: 4,
        );
      }
      guardOpPreview = false;
      return;
    }

    String creditduecash = 'C'; // default

    if (opipmaintablepaymentmethod!.totalCredit > 0 &&
        opipmaintablepaymentmethod!.opipreceiptamount == 0) {
      creditduecash = 'R';
    }

    try {
      final billviewcontroller = OpBillPreviewjasperController();
      final pdfData = await billviewcontroller.submitpreviewBillData(
          context,
          opipmaintablepaymentmethod!,
          concessionamount,
          _searchPatientData![0],
          finanacialyeardata,
          sectiondata,
          selectedItems,
          widget.user,
          paymentData,
          creditduecash,
          consultantSelectedCode,
          remarksController.text);

      // 🧾 If PDF is returned successfully
      if (pdfData != null && context.mounted) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => InpatientAdvanceReceiptPrintScreen(
              pdfData: pdfData,
              user: widget.user,
              location: 'opbillpreview',
              printAutomaticallyFromInitState: false,
              selectedItems: Provider.of<BillingState>(context, listen: false)
                  .selectedItems,
            ),
          ),
        );
      } else {
        // ❌ Show error if pdfData is null
        if (context.mounted) {
          CoreConsts().showCustomSnackBar(
            context: context,
            leading: Icons.picture_as_pdf_outlined,
            message: "Failed to load PDF preview",
            subMessage: "Please try again.",
            color: Colors.orange.shade700,
            borderColor: Colors.orange.shade700,
            duration: 3,
          );
        }
      }
    } catch (e) {
      if (context.mounted) {
        CoreConsts().showCustomSnackBar(
          context: context,
          leading: Icons.error_outline,
          message: "Unexpected Error",
          subMessage: "Failed to load PDF preview",
          color: Colors.orange.shade700,
          borderColor: Colors.orange.shade700,
          duration: 3,
        );
      }
    } finally {
      guardOpPreview = false;
    }
  }

  void performSaveAction(
      BuildContext context, List<SelectedItem> selecteditems) async {
    final paymentData = PaymentMethodStore().data;
    //code for investigation count grater than 0 --------------------------------------------------------
    if (guardOpSaving) return;
    guardOpSaving = true;

    bool hasInvalidInvestigation = selecteditems.isEmpty ||
        selecteditems.any((item) => item.noofinvestigation <= 0);
    if (hasInvalidInvestigation) {
      if (context.mounted) {
        CoreConsts().showCustomSnackBar(
          leading: Icons.folder_open_sharp,
          context: context,
          showCloseIcon: true,
          borderColor: ColorConstants.brightOrange2,
          message: "Save Error",
          subMessage: "Select an investigation to save.",
          color: Colors.deepOrange,
          duration: 3,
        );
      }
      guardOpSaving = false;
      return; // Stop execution
    }

    bool neithercreditorconcession =
        (opipmaintablepaymentmethod!.totalCredit > 0 &&
            opipmaintablepaymentmethod!.opipreceiptamount > 0);
    if (neithercreditorconcession) {
      if (context.mounted) {
        CoreConsts().showCustomSnackBar(
          context: context,
          showCloseIcon: true,
          borderColor: ColorConstants.brightOrange2,
          message: "Patient is a credit patient.",
          subMessage:
              "Only one bill type can be saved at a time — either CRDIT or CASH.",
          color: Colors.deepOrange,
          duration: 4,
        );
      }
      guardOpSaving = false;
      return;
    }

    if (opipmaintablepaymentmethod!.isAnyEditableRateRowIsEmpty) {
      if (context.mounted) {
        CoreConsts().showCustomSnackBar(
          context: context,
          showCloseIcon: true,
          borderColor: ColorConstants.brightOrange2,
          message: "Rate is empty.",
          subMessage: "Please enter a valid rate to proceed.",
          color: Colors.deepOrange,
          duration: 4,
        );
      }
      guardOpSaving = false;
      return;
    }

    bool doctorsNotSelected = (consultantSelectedController.text.isEmpty ||
        opipmaintablepaymentmethod!.isAllPerformingDoctorValid == false);
    if (doctorsNotSelected) {
      if (context.mounted) {
        CoreConsts().showCustomSnackBar(
          context: context,
          borderColor: ColorConstants.brightOrange2,
          message: "Consultant not selected",
          subMessage: "consultant is mandatory. Kindly select one to continue.",
          color: Colors.deepOrange,
          duration: 4,
        );
      }
      guardOpSaving = false;
      return;
    }

    String creditduecash = 'C'; // default
    if (opipmaintablepaymentmethod!.totalCredit > 0 && //o
        opipmaintablepaymentmethod!.opipreceiptamount == 0) {
      creditduecash = 'R';
    }

    final patientBillingSaveController = PatientBillingSaveController();

    try {
      final code = await patientBillingSaveController.submitBillData(
          context,
          opipmaintablepaymentmethod!,
          _searchPatientData![0],
          finanacialyeardata,
          sectiondata,
          selecteditems,
          widget.user,
          paymentData,
          creditduecash,
          consultantSelectedCode,
          remarksController.text);

      if (code != null) {
        Provider.of<BillingState>(context, listen: false).clearAllItems();
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => BillPrintScreen(
              user: widget.user,
              code: code,
              patientid: _patientIdController,
            ),
          ),
        );
      } else {
        if (context.mounted) {
          CoreConsts().showCustomSnackBar(
            context: context,
            showCloseIcon: true,
            borderColor: ColorConstants.brightRed,
            message: "Save Error",
            subMessage: "Unable to save the bill, please try again.",
            color: Colors.red,
            duration: 3,
          );
        }
      }
    } catch (e) {
      if (e is SocketException) {
        if (context.mounted) {
          CoreConsts().showCustomSnackBar(
            leading: Icons.wifi_off,
            context: context,
            showCloseIcon: true,
            borderColor: ColorConstants.brightRed,
            message: "Network Error",
            subMessage:
                "No internet connection was found. Check your connection or try again",
            color: Colors.red,
            duration: 3,
          );
        }
      } else {
        if (context.mounted) {
          CoreConsts().showCustomSnackBar(
            leading: Icons.receipt_long,
            context: context,
            showCloseIcon: true,
            borderColor: ColorConstants.brightOrange2,
            message: " Save Failed",
            subMessage:
                'An issue occurred while saving the bill.Please try again',
            color: Colors.deepOrange,
            duration: 3,
          );
        }
      }
    } finally {
      guardOpSaving = false;
    }
  }

  void _performbackaction() {
    if (_patientIdController.text.isNotEmpty) {
      showLeaveWithoutConsultingDialog.show(
        context: context,
        confirmButtonColor: Colors.white,
        headerBackgroundColor: Colors.red.shade600,
        heading: 'Leave OP Billing Screen?',
        message:
            'You have unsaved data in the current screen. Do you want to Leave?',
        cancelButtonText: 'No',
        confirmButtonText: 'Yes',
        headingTextColor: Colors.white,
        cancelbuttoncolor: Colors.red.shade600,
        confirmbuttontextcolor: Colors.grey.shade700,
        cancelButtonTextcolor: Colors.white,
        onConfirm: () {
          Provider.of<BillingState>(context, listen: false).clearAllItems();
          Provider.of<BillingState>(context, listen: false).resetBillingState();

          Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                  builder: (context) =>
                      BasePage(user: widget.user, section: false)));
        },
      );
    } else {
      Provider.of<BillingState>(context, listen: false).clearAllItems();
      Provider.of<BillingState>(context, listen: false).resetBillingState();

      Navigator.pushReplacement(
          context,
          MaterialPageRoute(
              builder: (context) =>
                  BasePage(user: widget.user, section: false)));
    }
  }
}
