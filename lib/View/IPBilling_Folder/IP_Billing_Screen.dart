import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:homes/Controllers/BedScreen_Controllers/BedScreen_controller.dart';
import 'package:homes/Controllers/IP_Billing_Controllers/Bill_Save_Controller.dart';
import 'package:homes/Controllers/IP_Billing_Controllers/IP_Bill_Preview_Jasper_Controller.dart';
import 'package:homes/Controllers/IP_Billing_Controllers/Patient_Bill_Search_Controller.dart';
import 'package:homes/Controllers/OPIP_Common_Controllers/OPIP_Common_ConcessionSplit.dart';
import 'package:homes/Controllers/OPIP_Common_Controllers/OPIP_Common_DoctorList.dart';
import 'package:homes/Controllers/OPIP_Common_Controllers/opip_common_creditsplit_controller.dart';
import 'package:homes/Global_Widgets/Appbars/CommonAppbar.dart';
import 'package:homes/Global_Widgets/Buttons/Custom_Icon_Button.dart';
import 'package:homes/Global_Widgets/CircularProgressindicators/Square_Shape_Bubble.dart';
import 'package:homes/Global_Widgets/Buttons/floating_action_button/Common_Floatingactionbutton.dart';
import 'package:homes/Global_Widgets/Common_Print/Common_Print_Screen.dart';
import 'package:homes/Global_Widgets/Custom_Footers/Custom_Footer.dart';
import 'package:homes/Global_Widgets/Custom_Footers/Navigation_functions.dart';
import 'package:homes/Global_Widgets/Custom_Footers/advance_search_navigation.dart';
import 'package:homes/Global_Widgets/Custom_Footers/quick_search_navigation.dart';
import 'package:homes/Global_Widgets/Dialogue_Boxes/error_dialogue_boxes_helper_method.dart';
import 'package:homes/Global_Widgets/Emptywidget.dart';
import 'package:homes/Global_Widgets/IP_Billing_States/IP_Bill_State.dart';
import 'package:homes/Global_Widgets/OPIP_Common_widgets/OPIP_Concession_Credit_Table.dart';
import 'package:homes/Global_Widgets/Cards/Patient_Card/Patient_BookingCard.dart';
import 'package:homes/Global_Widgets/OPIP_Common_widgets/opip_consultant_selection.dart';
import 'package:homes/Global_Widgets/Qr-Code_Scanner.dart';
import 'package:homes/Global_Widgets/Search_bars/Searchbar_with_button.dart';
import 'package:homes/Models/AdvanceSearch_Models/AdvanceSearch_Model.dart';
import 'package:homes/Models/Booking_Screen_Models/Doctor_List_Model.dart';
import 'package:homes/Models/IP_Billing_Models/IP_Patient_Card_Model.dart';
import 'package:homes/Models/IP_Billing_Models/ip_maintable_model.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/View/IPBilling_Folder/baby_details_bottomsheet.dart';
import 'package:homes/View/appointment_folder/Common_methods.dart';
import 'package:homes/constants/color_consts.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/Services/http_Service.dart';
import 'package:homes/View/Base_Page.dart';
import 'package:homes/View/Bed_Folder/Bed_Screen.dart';
import 'package:homes/View/IPBilling_Folder/Bill_Print_Screen.dart';
import 'package:homes/View/IPBilling_Folder/IP_Billing_Table.dart';
import 'package:homes/Providers/Starting_Page_Provider.dart';
import 'package:homes/constants/footer_codes.dart';
import 'package:homes/utils/input_formaters/digit_only_formater.dart';
import 'package:flutter_material_design_icons/flutter_material_design_icons.dart';
import 'package:provider/provider.dart';

//var patie;
double concessionsa = 0.0;
double creditamt = 0.0;

class IpbillingScreen extends StatefulWidget {
  static const double cellWidth = 150.0;
  static const double cellHeight = 100.0;
  final LoginModel user;
  final String? searchid;
  final String? patientId;

  const IpbillingScreen(
      {super.key, required this.user, this.searchid, this.patientId});

  @override
  State<IpbillingScreen> createState() => _OPBillingScreenState();
}

class _OPBillingScreenState extends State<IpbillingScreen>
    with SingleTickerProviderStateMixin {
  final TextEditingController _patientIdController = TextEditingController();
  final TextEditingController consultantSelectedController =
      TextEditingController();
  final TextEditingController remarksController = TextEditingController();

  final TextEditingController babySearchCtrl = TextEditingController();
  final TextEditingController babyNameController = TextEditingController();
  final TextEditingController babySexController = TextEditingController();
  final TextEditingController babyAgeController = TextEditingController();
  final TextEditingController babyConsultantController =
      TextEditingController();

  final InPatientSearchController _patientdatafetchcontroller =
      InPatientSearchController();
  final FocusNode _focusNode = FocusNode();
  final FocusNode ippatientsearchfocusnod = FocusNode();
  late String value = '';
  late TabController _tabController;
  IpMainTableModel? ipmaintablepaymentmethod;

  Future<PatientSearchModel>? futureData;
  List<InpatientCardModel>? _searchPatientData;
  List<realavailableoptiondetails> availableRights = [];

  bool _isLoading = false;
  bool enableconcessioncolor = false;
  bool showpatientinfo = false;
  bool showpatienthistory = false;
  bool enablebooking = false;
  bool showconsultationcancellation = false;
  bool showinveestigationsearch = false;
  bool enablebedview = false;
  bool showsave = false;
  bool showpreviousbill = false;
  bool enablecreditcolor = false;
  bool guardIpSaving = false;
  bool guardIpPreview = false;
  bool showblockscreen = false;
  bool showunblockscreen = false;
  bool showReportOption = false;
  bool showEditDetails = false;

  String buttontext1 = '';
  String? _errorMessage;
  String amountorpercentagevalue = 'A'; // for showing concession percentage

  Timer? _debounce;
  int sectiondata = 0;
  int finanacialyeardata = 0;
  int consultantSelectedCode = 0;
  int babyHopapatient = 0;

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
    _tabController = TabController(length: 2, vsync: this, initialIndex: 0);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      ippatientsearchfocusnod.requestFocus();
    });

    // _updateAvailableRights();

    final result = updateAvailableRightsCommon(
      ScreenCodes.requisition,
      widget.user,
      bookingscreenavailable: enablebooking,
      bedscreenavailable: enablebedview,
      showpreviousbilling: showpreviousbill,
      patienthistoryavailable: showpatienthistory,
      showinvestigationsearch: showinveestigationsearch,
      patientinfoavailable: showpatientinfo,
      showconsultationcancellation: showconsultationcancellation,
      showBlockScreen: showblockscreen,
      showUnBlockScreen: showunblockscreen,
      showReportOption: showReportOption,
      showedit_details_in_patientcard: showEditDetails,
    );
    availableRights = result.availableRights;
    enablebooking = result.bookingscreenavailable ?? false;
    enablebedview = result.bedscreenavailable ?? false;
    showpreviousbill = result.showpreviousbilling ?? false;
    showpatienthistory = result.patienthistoryavailable ?? false;
    showinveestigationsearch = result.showinvestigationsearch ?? false;
    showpatientinfo = result.patientinfoavailable ?? false;
    showconsultationcancellation = result.showconsultationcancellation ?? false;
    showblockscreen = result.showBlockScreen ?? false;
    showunblockscreen = result.showUnBlockScreen ?? false;
    showReportOption = result.showReportOption ?? false;
    showEditDetails = result.showedit_details_in_patientcard ?? false;

    if (widget.patientId != null && widget.patientId!.isNotEmpty) {
      _patientIdController.text = widget.patientId!;
      _onSearchPatientDebounced();
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    sectiondata =
        context.watch<startingpageprovider>().selectedsection!.toInt();
    finanacialyeardata =
        context.watch<startingpageprovider>().selectedfinancialyear!.toInt();
  }

  // @override
  // void dispose() {
  //   _debounce?.cancel();
  //   _focusNode.dispose();
  //   _patientIdController.dispose();
  //   babySearchCtrl.dispose();
  //   babyNameController.dispose();
  //   babySexController.dispose();
  //   babyAgeController.dispose();
  //   babyConsultantController.dispose();
  //   super.dispose();
  // }

  @override
void dispose() {
  _debounce?.cancel();
  _focusNode.dispose();
  ippatientsearchfocusnod.dispose();
  _patientIdController.dispose();
  consultantSelectedController.dispose();
  remarksController.dispose();
  babySearchCtrl.dispose();
  babyNameController.dispose();
  babySexController.dispose();
  babyAgeController.dispose();
  babyConsultantController.dispose();
  _tabController.dispose();
  super.dispose();
}

  void _onSearchPatientDebounced() {
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    _debounce = Timer(const Duration(milliseconds: 300), () {
      _searchPatient();
    });
  }

  Future<void> _searchPatient() async {
    Provider.of<IPBillingState>(context, listen: false).resetBillingState();
    consultantSelectedController.text = '';
    remarksController.text = '';
    consultantSelectedCode = 0;
    enableconcessioncolor = false;
    enablecreditcolor = false;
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
      final data = await _patientdatafetchcontroller.fetchInPatientInfo(
          patientId, context);

      if (data.isNotEmpty) {
         if(data[0].hopapatient !=null){
          loadConsultantsAndOpenSheet(hopapatient:data[0].hopapatient!);
        }
        final firstPatientData = data[0];

        final billingState =
            Provider.of<IPBillingState>(context, listen: false);

        /// === CONCESSION HANDLING ===
        final List<Concession>? concessions = firstPatientData.concession;
        double totalConcessionAmount = 0.0;
        List<int> allConcessionInvestigationIds = [];
        Set<String> amountPercentageTypeSet = {};

        if (concessions != null && concessions.isNotEmpty) {
          for (Concession concession in concessions) {
            final amount = concession.balanceinpatientconcessionamount;
            if ((concession.amountorpercentage).isNotEmpty) {
              amountPercentageTypeSet.add(concession.amountorpercentage);
            }

            if (concession.color != null &&
                concession.color!.isNotEmpty &&
                amount > 0) {
              enableconcessioncolor = true;
              concssioncolor =
                  ColorConstants().hexToColor(concession.color ?? '', context);
            }

            final investigationIds = concession.investigationlist;

            billingState.addDepartmentConcession(
              departmentCode: concession.departmentwise == 'Y'
                  ? concession.hosudepartmentcategory ?? -1
                  : -1,
              investigationList: investigationIds,
              color: concession.color,
              amount: amount,
              departmentwise: concession.departmentwise,
              amountorpercentagevalue: concession.amountorpercentage,
            );
            totalConcessionAmount += amount;
            allConcessionInvestigationIds.addAll(investigationIds);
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
          concessionsa = totalConcessionAmount;
        } else {
          billingState.setConcessionList([]);
          billingState.setTotalConcessionAmount(0.0);
          concessionsa = 0.0;
          amountorpercentagevalue = 'A'; // for showing concession percentage
        }

        /// === CREDIT HANDLING ===
        final List<Credit>? credits = firstPatientData.credit;
        double totalCreditAmount = 0.0;
        List<int> allCreditInvestigationIds = [];

        if (credits != null && credits.isNotEmpty) {
          for (Credit credit in credits) {
            final amount = credit.balancecreditamount;
            // same credit color will b eadded from backend

            if (credit.color != null &&
                credit.color!.isNotEmpty &&
                amount > 0) {
              enablecreditcolor = true;
              creditcolor =
                  ColorConstants().hexToColor(credit.color ?? '', context);
            }

            final investigationIds = credit.investigationlist;

            billingState.addDepartmentCredit(
                departmentCode: credit.departmentwise == 'Y'
                    ? credit.hosudepartment ?? -1
                    : -1,
                investigationList: investigationIds,
                amount: amount,
                departmentwise: credit.departmentwise ?? 'N',
                creditpackagedivision: credit.creditpackagedivision,
                credittype: credit.credittype,
                hopacredit: credit.hopacredit,
                departmentpackagedivision: credit.departmentpackagedivision,
                color: credit.color,
                restrictiononumber: credit.restrictiononumber,
                balancenumber: credit.balancenumber);

            totalCreditAmount += amount;
            allCreditInvestigationIds.addAll(investigationIds);
          }
          billingState.setCreditList(allCreditInvestigationIds);
          billingState.setTotalCreditAmount(totalCreditAmount);
          creditamt = totalCreditAmount;
        } else {
          billingState.setCreditList([]);
          billingState.setTotalCreditAmount(0.0);
          creditamt = 0.0;
        }

        /// === FINAL SET STATE ===
        setState(() {
          _searchPatientData = data;
        });
        // // Safely access the concession amount
        // final concessionAmount =
        //     (firstPatientData.concession?.isNotEmpty ?? false)
        //         ? firstPatientData
        //             .concession!.first.balanceinpatientconcessionamount
        //         : 0.0;
        // concessionsa = concessionAmount;

        // // Safely access the credit amount
        // final creditAmount = (firstPatientData.credit?.isNotEmpty ?? false)
        //     ? firstPatientData.credit!.first.balancecreditamount
        //     : 0.0;
        // creditamt = creditAmount;
        // setState(() {
        //   _searchPatientData = data;
        //   Provider.of<IPBillingState>(context, listen: false)
        //       .setTotalConcessionAmount(concessionAmount);
        //   Provider.of<IPBillingState>(context, listen: false)
        //       .setTotalCreditAmount(creditAmount);
        //   patie = _searchPatientData![0];
        // });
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



DoctorsList? requestedConsultantList;
Future<void> loadConsultantsAndOpenSheet({
  required int hopapatient,
}) async {
  final opipdoctorlistcontroller = OPIPDoctorListController();

  // Show loader
  // showDialog(
  //   context: context,
  //   barrierDismissible: false,
  //   builder: (context) =>
  //       const Center(child: CustomProgressIndicator()),
  // );

  try {
    final result = await opipdoctorlistcontroller.OPIPdoctorCards(
      hopapatient,
      'R',
    );

    // if (context.mounted) {
    //   Navigator.of(context, rootNavigator: true).pop();
    // }
   

    if (result != null && result.data.allDoctorList.isNotEmpty) {
       
       setState(() {
         requestedConsultantList = result;
       });
      
    
      // openConsultant(
      //   context,
      //   widget.user,
      //   result,
      //   'Requested Consultants',
      //   (Doctor selectedDoctor) {
      //     doctorselected(
      //       selectedDoctor.username,
      //       selectedDoctor.hosuconsultant.toInt(),
      //     );
      //   },
      // );
    }
  } catch (e) {
    // if (context.mounted) {
    //   Navigator.of(context, rootNavigator: true).pop();
    // }
  }
}


  void handlePaymentMethod(IpMainTableModel model) {
    ipmaintablepaymentmethod =
        model; // Set the model when payment method is created
  }

  void clearalldatas() {
    setState(() {
      _searchPatientData = null;
      babySearchCtrl.clear();
      babyNameController.clear();
      babySexController.clear();
      babyAgeController.clear();
      babyConsultantController.clear();
      babyHopapatient = 0;
      requestedConsultantList = null;
    });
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

  void _refreshPatientData() {
    setState(() {
      _patientIdController.text = '';
      Provider.of<IPBillingState>(context, listen: false).clearAllItems();
      clearalldatas();
    });
    ippatientsearchfocusnod.requestFocus();
  }

  @override
  Widget build(BuildContext context) {
    final screenwidth = MediaQuery.of(context).size.width;

    HTTPService.isLoading = false;
    return Scaffold(
      appBar: CommonAppbar(
        user: widget.user,
        name: widget.user.data?.userdata.username ?? '',
        dept: widget.user.data?.userdata.department ?? '',
        showActions: true,
        showbaseButton: true,
        optionCode:ScreenCodes.requisition,
        baseFunction: () {
          _performbackaction();
        },
      ),
      backgroundColor: Colors.red.shade50,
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
                    border: Border.all(width: 1,color: Colors.black26),
                    color: Colors.red.shade400
                  ),
                  width: double.infinity,
                  child:  Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(MdiIcons.ipNetwork,color: Colors.white,size: 20,),
                        const SizedBox(width: 4,),
                        const Text(
                          'INPATIENT BILLING',
                          style: TextStyle(fontSize: 12.5,fontWeight: FontWeight.bold ,color: Colors.white , letterSpacing: 1.0),
                        ),
                      ],
                    ),
                  ),
                ),
               
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SearchBarWithButton(
                      focusNode: ippatientsearchfocusnod,
                      searchValue:
                          _patientIdController, // The same controller you were using before
                      onPressed: () {
                        // This is the callback when the search button is pressed
                        _onSearchPatientDebounced(); // Replace with your search function
                      },
                      onSubmitted: (value) {
                        // The callback when the user presses enter
                        _onSearchPatientDebounced(); // Same as above
                      },
                      onCancelPressed: () {
                        clearalldatas();
                      },
                      hintText:
                          'InPatient ID...', // You can specify the hint text here
                      inputFormatters: [OnlyDigitsFormatter()],
                    ),
                    const Spacer(),
                    if ((_searchPatientData?.first.hopapatientblocking ?? 0) ==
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
                                      message: 'IP Billing',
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
                        ],
                      ),
                  ],
                ),
                const SizedBox(height: 6),
                if (_patientIdController.text.isEmpty)
                  SizedBox(
                    height: 520,
                    width: double.infinity,
                    child: Center(
                      child: showemptywidget(
                          'Enter InPatient ID',
                          FontAwesomeIcons.bedPulse,
                          'Search for a InPatient to start'),
                    ),
                  )
                else if (_isLoading)
                  const SizedBox(
                      height: 520,
                      child: Center(child: CustomProgressIndicator()))
                else if (_errorMessage != null)
                  Center(
                    child: Text(
                      _errorMessage!,
                      style: const TextStyle(color: Colors.red),
                    ),
                  )
                else if (_searchPatientData == null ||
                    _searchPatientData!.isEmpty)
                  SizedBox(
                    height: 520,
                    width: double.infinity,
                    child: Center(
                      child: showemptywidget(
                          'No InPatient found',
                          FontAwesomeIcons.exclamationTriangle,
                          'No InPatient record found with this ID'),
                    ),
                  )
                else
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      PatientCard(
                        showReportOption: showReportOption,
                        clearDataBeforeNavigatingtoBlock: () {
                          clearalldatas();
                        },
                        showendactionpane: (showblockscreen ||
                            showunblockscreen ||      
                            showpreviousbill),
                        showedgecoloronrightside: (showblockscreen ||
                            showunblockscreen ||
                            showpreviousbill),
                        showblockscreen: showblockscreen,
                        showunblockscreen: showunblockscreen,
                        showPatientBlockScreen:
                            (showblockscreen || showunblockscreen),
                        whichScreen: 'IpBilling',
                        goToBookingNotPatientInfo: false,
                        consultationcancellation: showconsultationcancellation,
                        enablebookingfrombottomsheet: enablebooking,
                        showstartaction: true,
                        showleftsideedgecolor: true,
                        forbedscreensize: false,
                        showpatintinfo: showpatientinfo,
                        showCreditIndicator: showpatienthistory,
                        showpatienteditdetails: showEditDetails,
                        dobNotDefinedCloseDialogue: () {
                          final currentPatientId = _patientIdController.text;
                          clearalldatas();

                          Future.delayed(Duration.zero, () {
                            _patientIdController.text = currentPatientId;

                            _patientIdController.selection =
                                TextSelection.fromPosition(
                              TextPosition(offset: currentPatientId.length),
                            );

                            ippatientsearchfocusnod.requestFocus();
                          });
                        },
                        showrighticon: false,
                        patienttype: 'IP',
                        jsonData: _searchPatientData![0].consultationdetails,
                        admissionData: _searchPatientData![0].admissiondetails,
                        bookingData: _searchPatientData![0].bookingdetails,
                        bookdoctorfromanotherscreen: true,
                        lastvisiteddate: _searchPatientData![0].lastvisitdate,
                        user: widget.user,
                        ippatientbill: _searchPatientData![0],
                        name: _searchPatientData![0].patientname ?? '',
                        postoffice: _searchPatientData![0].postoffice,
                        age: _searchPatientData![0].age.toString(),
                        discardstatus:
                            _searchPatientData![0].discardmessage.toString(),
                        sex: _searchPatientData![0].sex?.toLowerCase() == 'm'
                            ? 'Male'
                            : _searchPatientData![0].sex?.toLowerCase() == 'f'
                                ? 'Female'
                                : '',
                        phone: _searchPatientData![0].mobileno ?? '',
                        image: _searchPatientData![0].image,
                        hopapatint: _searchPatientData![0].hopapatient ?? 0,
                        patientId: _searchPatientData![0].patientno.toString(),
                        houseName: _searchPatientData![0].housename ?? '',
                        userId: _searchPatientData![0].patientno ?? 0,
                        showBillingIndicator: showpreviousbill,
                        lastvisistconsultantname:
                            _searchPatientData![0].lastvisistconsultantname ??
                                '',
                        concession:
                            _searchPatientData![0].concessioncompany ?? '',
                        credit: _searchPatientData![0].creditcompany ?? '',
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
                        admittedate: _searchPatientData![0].admitteddate ?? '',
                        admittedconsultant:
                            _searchPatientData![0].admittedconsultant ?? '',
                        hopapatientblocking:
                            _searchPatientData![0].hopapatientblocking,
                        patientBlockDetails:
                            _searchPatientData![0].patientBlockingDetails,
                      ),
                      if ((_searchPatientData?.first.hopapatientblocking ??
                              0) ==
                          0) ...[
                        const SizedBox(height: 10),

                        Container(
                          padding: const EdgeInsets.fromLTRB(2, 0, 2, 0),
                          child: Column(
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  consultantSelection(
                                    requestedConsultantList: requestedConsultantList,
                                      context: context,
                                      controller: consultantSelectedController,
                                      doctorselected: doctorselected,
                                      screenwidth: screenwidth,
                                      hopapatients:
                                          _searchPatientData![0].hopapatient ??
                                              0,
                                      user: widget.user,
                                      remarksController: remarksController,
                                      remarks: onremarksSaved),
                                  Align(
                                    alignment: Alignment.centerRight,
                                    child: Consumer<IPBillingState>(
                                      builder: (context, state, child) {
                                        return concessioncredittable(
                                          screenwidth: screenwidth,
                                          onTap: () async {
                                            // Show loading dialog
                                            showDialog(
                                              context: context,
                                              barrierDismissible: false,
                                              builder: (BuildContext context) {
                                                return const Center(
                                                  child:
                                                      CustomProgressIndicator(),
                                                );
                                              },
                                            );

                                            try {
                                              // Fetch Credit
                                              final creditData =
                                                  await PatientCreditSplitsController()
                                                      .fetchPatientCreditSplits(
                                                          _searchPatientData![0]
                                                              .hopacredit!,
                                                          context,
                                                          'Ip');

                                              // Fetch Concession
                                              final concessionData =
                                                  await PatientConcessionSplitController()
                                                      .fetchPatientConcessionSplits(
                                                          _searchPatientData![0]
                                                              .hopaconcession!,
                                                          context,
                                                          'Ip');

                                              // Hide the loading dialog
                                              if (context.mounted)
                                                Navigator.pop(context);

                                              // Handle empty or failed fetch
                                              if ((creditData == null ||
                                                      creditData.isEmpty) &&
                                                  (concessionData == null ||
                                                      concessionData.isEmpty)) {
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
                                                        "Failed to fetch Credit/Concession details",
                                                    subMessage:
                                                        "Credit/Concession details could not be fetched",
                                                    color: Colors
                                                        .orangeAccent.shade700,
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
                                              // Hide loading dialog in case of error
                                              if (context.mounted)
                                                Navigator.pop(context);

                                              // Show error snackbar
                                              if (context.mounted) {
                                                CoreConsts().showCustomSnackBar(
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
                                              amountorpercentagevalue, // for showing concession percentage
                                          creditamount: state.creditAmount
                                              .round()
                                              .toString(),
                                          headingconcessioncolor:
                                              enableconcessioncolor
                                                  ? concssioncolor
                                                  : Colors.blueGrey.shade800,
                                          headingcreditcolor: enablecreditcolor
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
                                          creditbodytextcolor: enablecreditcolor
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
                            ],
                          ),
                        ),

                        // BillTable Container
                        SizedBox(
                          height: 385,
                          child: BillTable(
                            patient: _searchPatientData![0],
                            user: widget.user,
                            ipScreenModel: handlePaymentMethod,
                            doctorselected: doctorselected,
                            showinveestigationsearch: showinveestigationsearch,
                          ), // Assuming this is your table widget
                        ),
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
                    ],
                  ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: CustomFooter(
        currentType: "${ScreenCodes.requisition}",
        availableRights: availableRights, // Pass the available rights to footer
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
      // spacing between buttons
      floatingActionButton: (
              _searchPatientData?[0].sex?.toLowerCase() == 'f')
          ? commonFloatingActionButton(
            context: context,
            height: 40,
            width: 40,
            herotag: 'baby_details',
            buttonname: 'Baby',
            topicon: MdiIcons.humanFemaleBoy,
            topiconsize: 20,
            buttonTextFontSize: 11,
            SizedBoxheight_between_topicon_and_text: 1,
            onPressed: () {
              babyDetails(
                  context: context,
                  screenWidth: screenwidth,
                  babySearchCtrl: babySearchCtrl,
                  babyAgeController: babyAgeController,
                  babyConsultantController: babyConsultantController,
                  babyNameController: babyNameController,
                  babySexController: babySexController,
                  onSaved: (value) {
                    setState(() {
                      babyHopapatient = value;
                    });
                  },
                  onClose: () {
                    babySearchCtrl.clear();
                    babyNameController.clear();
                    babySexController.clear();
                    babyAgeController.clear();
                    babyConsultantController.clear();
                    babyHopapatient = 0;
                  });
            },
          )
          : null,
      floatingActionButtonLocation: FloatingActionButtonLocation.startFloat,
    );
  }

  void _handleAvailableRightAction(
      String selectedRight, String rightstype, BuildContext context) {
    // Based on the rightstype, perform actions
    switch (rightstype) {
      case "1":
        _performsaveAction(context); // Implement your DELETE action logic here
        break;
      case "3":
        showpatientsearch(
            context: context,
            user: widget.user,
            neednavigation: true,
            searchfromopbillingscreen: false,
            searchfromipbillingscreeen: true,
            searchfrombookingscreen: false,
            showPhoneTokensInsteadOfAllTokens: false,
            postponeAvailable: false,
            searchFromIpConsultation: false);
        break;
      case "9":
        _performviewAction(context);
        break;

      case "21":
        quickSearchNavigator(
          context: context,
          user: widget.user,
          neednavigation: true,
          searchfromopbillingscreen: false,
          searchfromipbillingscreeen: true,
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
    if (guardIpPreview) return;
    guardIpPreview = true;
    final billingState = Provider.of<IPBillingState>(context, listen: false);
    final selectedItems = billingState.selectedItems;
    bool hasInvalidInvestigation = selectedItems.isEmpty ||
        selectedItems.any((item) => item.noOfInvestigation <= 0);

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
      guardIpPreview = false;
      return;
    }

    bool neithercreditorconcession =
        (ipmaintablepaymentmethod!.iptotalCredit > 0 &&
            ipmaintablepaymentmethod!.ipreceiptamount > 0);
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
      guardIpPreview = false;
      return;
    }

    
    if (ipmaintablepaymentmethod!.isAnyEditableRateRowIsEmpty) {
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
      guardIpPreview = false;
      return;
    }


    bool doctorsNotSelected = (consultantSelectedController.text.isEmpty ||
        ipmaintablepaymentmethod!.isAllPerformingDoctorValid == false);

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
      guardIpPreview = false;
      return;
    }

    String creditduecash = 'C'; // default
    if (ipmaintablepaymentmethod!.iptotalCredit > 0 &&
        ipmaintablepaymentmethod!.ipreceiptamount == 0) {
      creditduecash = 'R';
    }

    try {
      final billviewcontroller = IPBillPreviewjasperController();
      final pdfData = await billviewcontroller.submitpreviewIPBillData(
        context,
        ipmaintablepaymentmethod!,
        concessionsa,
        _searchPatientData![0],
        widget.user,
        finanacialyeardata,
        sectiondata,
        Provider.of<IPBillingState>(context, listen: false).selectedItems,
        creditduecash,
        consultantSelectedCode,
        remarksController.text,
        babyHopapatient,
      );

      if (pdfData != null && context.mounted) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => InpatientAdvanceReceiptPrintScreen(
              pdfData: pdfData,
              user: widget.user,
              location: 'Ipbillpreview',
              printAutomaticallyFromInitState: false,
            ),
          ),
        );
      } else {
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
      guardIpPreview = false;
    }
  }

  void _performsaveAction(BuildContext context) async {
    if (guardIpSaving) return;
    guardIpSaving = true;

    final billingState = Provider.of<IPBillingState>(context, listen: false);
    final selectedItems = billingState.selectedItems;

    bool hasInvalidInvestigation = selectedItems.isEmpty ||
        selectedItems.any((item) => item.noOfInvestigation <= 0);

    if (hasInvalidInvestigation) {
      if (context.mounted) {
        CoreConsts().showCustomSnackBar(
          leading: Icons.folder_open_sharp,
          context: context,
          showCloseIcon: true,
          borderColor: ColorConstants.brightOrange2,
          message: "Save Error ",
          subMessage: "Select an investigation to save.",
          color: Colors.deepOrange,
          duration: 3,
        );
      }
      guardIpSaving = false;
      return; // Stop execution
    }

    bool neithercreditorconcession =
        (ipmaintablepaymentmethod!.iptotalCredit > 0 &&
            ipmaintablepaymentmethod!.ipreceiptamount > 0);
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
          duration: 3,
        );
      }
      guardIpSaving = false;
      return;
    }

      if (ipmaintablepaymentmethod!.isAnyEditableRateRowIsEmpty) {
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
      guardIpSaving = false;
      return;
    }

    bool doctorsNotSelected = (consultantSelectedController.text.isEmpty ||
        ipmaintablepaymentmethod!.isAllPerformingDoctorValid == false);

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
      guardIpSaving = false;
      return;
    }

    String creditduecash = 'C'; // default

    if (ipmaintablepaymentmethod!.iptotalCredit > 0 &&
        ipmaintablepaymentmethod!.ipreceiptamount == 0) {
      creditduecash = 'R';
    }

    final patientBillingSaveController = PatientBillingSaveController();
    try {
      final code = await patientBillingSaveController.submitBillData(
        context,
        ipmaintablepaymentmethod!,
        concessionsa,
        _searchPatientData![0],
        widget.user, // Assuming you pass the user properly here
        finanacialyeardata,
        sectiondata,
        Provider.of<IPBillingState>(context, listen: false).selectedItems,
        creditduecash,
        consultantSelectedCode,
        remarksController.text,
        babyHopapatient,
      );

      if (code != null) {
        Provider.of<IPBillingState>(context, listen: false).clearAllItems();
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => BillPrintScreenIP(
              code: code,
              user: widget.user,
              patientid: _patientIdController,
              printAutomaticallyFromInitState: false,
            ),
          ),
        );
      } else {
        if (context.mounted) {
          CoreConsts().showCustomSnackBar(
            context: context,
            showCloseIcon: true,
            borderColor: ColorConstants.brightRed,
            message: "Save Error ",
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
            message: "Network Error ",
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
            message: " Save Failed ",
            subMessage:
                'An issue occurred while saving the bill.Please try again',
            color: Colors.deepOrange,
            duration: 3,
          );
        }
      }
    } finally {
      guardIpSaving = false;
    }
  }

  void _performbackaction() {
    if (_patientIdController.text.isNotEmpty) {
      showLeaveWithoutConsultingDialog.show(
        context: context,
        confirmButtonColor: Colors.white,
        headerBackgroundColor: Colors.red.shade600,
        heading: 'Leave Requisition Screen?',
        message:
            'You have unsaved data in the current screen. Do you want to Leave?',
        cancelButtonText: 'No',
        confirmButtonText: 'Yes',
        headingTextColor: Colors.white,
        cancelbuttoncolor: Colors.red.shade600,
        confirmbuttontextcolor: Colors.grey.shade700,
        cancelButtonTextcolor: Colors.white,
        onConfirm: () {
          Provider.of<IPBillingState>(context, listen: false)
              .resetBillingState();
          Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                  builder: (context) =>
                      BasePage(user: widget.user, section: false)));
        },
      );
    } else {
      Provider.of<IPBillingState>(context, listen: false).resetBillingState();
      Navigator.pushReplacement(
          context,
          MaterialPageRoute(
              builder: (context) =>
                  BasePage(user: widget.user, section: false)));
    }
  }
}
