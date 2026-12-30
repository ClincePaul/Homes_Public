import 'dart:async';
import 'package:flutter/material.dart';
import 'package:homes/Controllers/BedScreen_Controllers/BedScreen_controller.dart';
import 'package:homes/Controllers/IP_Billing_Controllers/Patient_Bill_Search_Controller.dart';
import 'package:homes/Controllers/IP_Consultation/ip_consultation_save.dart';
import 'package:homes/Global_Widgets/Appbars/CommonAppbar.dart';
import 'package:homes/Global_Widgets/Buttons/Custom_Icon_Button.dart';
import 'package:homes/Global_Widgets/Custom_Footers/Custom_Footer.dart';
import 'package:homes/Global_Widgets/Custom_Footers/Navigation_functions.dart';
import 'package:homes/Global_Widgets/Custom_Footers/advance_search_navigation.dart';
import 'package:homes/Global_Widgets/Custom_Footers/quick_search_navigation.dart';
import 'package:homes/Global_Widgets/Dialogue_Boxes/error_dialogue_boxes_helper_method.dart';
import 'package:homes/Global_Widgets/OPIP_Common_widgets/OPIP_Concession_Credit_Table.dart';
import 'package:homes/Global_Widgets/Qr-Code_Scanner.dart';
import 'package:homes/Global_Widgets/Search_bars/Searchbar_with_button.dart';
import 'package:homes/Models/IP_Billing_Models/IP_Patient_Card_Model.dart';
import 'package:homes/Models/IP_Consultation/ip_consult_save_details.dart';
import 'package:homes/Models/IP_Consultation/ip_consultation_table.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/Providers/Starting_Page_Provider.dart';
import 'package:homes/constants/color_consts.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/View/Base_Page.dart';
import 'package:homes/View/Bed_Folder/Bed_Screen.dart';
import 'package:homes/View/IP-Consultation_Folder/ip_consultation_table.dart';
import 'package:homes/View/IP-Consultation_Folder/ip_patientDetails.dart';
import 'package:homes/View/IPBilling_Folder/Bill_Print_Screen.dart';
import 'package:homes/utils/input_formaters/digit_only_formater.dart';
import 'package:flutter_material_design_icons/flutter_material_design_icons.dart';
import 'package:provider/provider.dart';
import 'package:homes/constants/footer_codes.dart';

class IpConsultationScreen extends StatefulWidget {
  final LoginModel user;
  final String? patientID;
  final List<realavailableoptiondetails> availableRights;
  const IpConsultationScreen(
      {super.key,
      required this.user,
      this.patientID,
      required this.availableRights});

  @override
  State<IpConsultationScreen> createState() => _IpConsultationScreenState();
}

class _IpConsultationScreenState extends State<IpConsultationScreen> {
  final TextEditingController ippatientidcontroller = TextEditingController();
  final InPatientSearchController _patientdatafetchcontroller =
      InPatientSearchController();
  final TextEditingController consultantselectController =
      TextEditingController();
  final TextEditingController remarksController = TextEditingController();
  List<realavailableoptiondetails> availableRights = [];

  InpatientCardModel? _searchPatientData;
  IpConsultModel? _consultationData;
  final FocusNode iPConsultationfocusnode = FocusNode();

  Concession? concessionData;
  Credit? creditData;

  int? hosuconsultantcode;
  int sectiondata = 0;
  int finanacialyeardata = 0;
  bool _isLoading = false;
  bool showCreditColorBasedOnInvList = false;
  bool _guardSaveButton = false;

  bool showpatientinfo = false;
  bool showpatienthistory = false;
  bool enablebedview = false;
  bool showpreviousbill = false;
  bool showblockscreen = false;
  bool showunblockscreen = false;
  bool showEditDetails =false;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      iPConsultationfocusnode.requestFocus();
    });

    final result = updateAvailableRightsCommon(
        ScreenCodes.ipConsultation, widget.user,
        bedscreenavailable: enablebedview,
        showpreviousbilling: showpreviousbill,
        patienthistoryavailable: showpatienthistory,
        patientinfoavailable: showpatientinfo,
        showBlockScreen: showblockscreen,
        showUnBlockScreen: showunblockscreen,
        showedit_details_in_patientcard: showEditDetails,
        );
    availableRights = result.availableRights;
    enablebedview = result.bedscreenavailable ?? false;
    showpreviousbill = result.showpreviousbilling ?? false;
    showpatienthistory = result.patienthistoryavailable ?? false;
    showpatientinfo = result.patientinfoavailable ?? false;
    showblockscreen = result.showBlockScreen ?? false;
    showunblockscreen = result.showUnBlockScreen ?? false;
    showEditDetails = result.showedit_details_in_patientcard ?? false;

    if (widget.patientID != null && widget.patientID!.isNotEmpty) {
      ippatientidcontroller.text = widget.patientID!;
      _searchPatient(widget.patientID!);
    }
  }

@override
void dispose() {
  ippatientidcontroller.dispose();
  consultantselectController.dispose();
  remarksController.dispose();
  iPConsultationfocusnode.dispose();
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

  Future<void> _searchPatient(String searchVlaue) async {
    if (searchVlaue.isEmpty) {
      setState(() {
        _searchPatientData = null; // Reset search data
      });
      return;
    }

    int patientId = int.tryParse(searchVlaue) ?? 0;
    setState(() {
      _isLoading = true;
    });

    try {
      final data = await _patientdatafetchcontroller.fetchInPatientInfo(
          patientId, context);

      if (data.isNotEmpty) {
        setState(() {
          _searchPatientData = data[0]; // first patient

          concessionData = _searchPatientData?.concession?.first;
          creditData = _searchPatientData?.credit?.first;
        });
      } else {
        setState(() {
          _searchPatientData = null;
        });
      }
    } catch (e) {
      setState(() {
        _searchPatientData = null;
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  void onIPCancelPressd() {
    setState(() {
      _searchPatientData = null;
      hosuconsultantcode = null;
      _consultationData = null;
      consultantselectController.text = '';
      remarksController.text = '';
      concessionData = null;
      creditData = null;
    });
  }

  void onRefreshPressd(){
    ippatientidcontroller.text = '';
    onIPCancelPressd();
    iPConsultationfocusnode.requestFocus();
  }

  @override
  Widget build(BuildContext context) {
    final screenwidth = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: CommonAppbar(
        user: widget.user,
        name: widget.user.data?.userdata.username ?? '',
        dept: widget.user.data?.userdata.department ?? '',
        showActions: true,
        showbaseButton: true,
        optionCode:ScreenCodes.ipConsultation,
        baseFunction: () {
          _performbackaction();
        },
      ),
      body: SafeArea(
          child: Padding(
        padding: const EdgeInsets.only(left: 6, right: 6, bottom: 10, top: 6),
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  SearchBarWithButton(
                    searchValue: ippatientidcontroller, // Pass the controller
                    hintText: "Patient ID...",
                    focusNode: iPConsultationfocusnode,
                    inputFormatters: [
                     OnlyDigitsFormatter()
                    ],
                    onPressed: () {
                      _searchPatient(ippatientidcontroller.text);
                    },

                    onSubmitted: (query) {
                      _searchPatient(ippatientidcontroller.text);
                    },
                    onCancelPressed: () {
                      onIPCancelPressd();
                    },
                  ),
                  const Spacer(),
                  SizedBox(width: screenwidth < 600 ? 7 : 10),
                  if ((_searchPatientData?.hopapatientblocking ?? 0) == 0)
                    Row(
                      children: [
                        CustomIconButton(
                          onTap: () {
                            scanBarcode(context, ippatientidcontroller);
                          },
                          icon: Icons.qr_code_scanner,
                            iconSize: screenwidth < 600 ? 23 : 26,
                            buttonSize: screenwidth < 600 ? 23 : 32,
                        ),
                         const SizedBox(width: 8),
                          CustomIconButton(
                            onTap: () {
                             onRefreshPressd();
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
                                    message: 'IpConsultation',
                                    neednavigation: true,
                                  ),
                                ),
                              );
                            },
                            icon: Icons.hotel,
                            iconColor: Colors.black87,
                              iconSize: screenwidth < 600 ? 23 : 26,
                            buttonSize: screenwidth < 600 ? 23 : 32,
                          ),
                      ],
                    ),
                ],
              ),
              const SizedBox(
                height: 10,
              ),
              buildPatientSection(
                  context: context,
                  user: widget.user,
                  isloading: _isLoading,
                  searchPatientData: _searchPatientData,
                  searchValue: ippatientidcontroller.text,
                  consultantController: consultantselectController,
                  remarksController: remarksController,
                  doctorSelected: (hosuconsultant) {
                    setState(() {
                      hosuconsultantcode = hosuconsultant;
                    });
                  },
                  patientCardsAllowance: {
                    'showpatientinfo': showpatientinfo,
                    'showpatienthistory': showpatienthistory,
                    'enablebedview': enablebedview,
                    'showpreviousbill': showpreviousbill,
                    'showblockscreen': showblockscreen,
                    'showunblockscreen': showunblockscreen,
                    'showeditdetails'   : showEditDetails,
                  },
                  blockScreenClicked: () {
                    onIPCancelPressd();
                  }),
              if (ippatientidcontroller.text.isNotEmpty &&
                  _searchPatientData != null) ...[
                const SizedBox(
                  height: 10,
                ),
                Align(
                    alignment: AlignmentGeometry.centerRight,
                    child: concessioncredittable(
                      screenwidth: screenwidth,
                      onTap: () async {},
                      context: context,
                      concessionamount: concessionData
                              ?.balanceinpatientconcessionamount
                              .round()
                              .toString() ??
                          '0',
                      amountorpercentage:
                          concessionData?.amountorpercentage ?? 'A',
                      creditamount:
                          creditData?.balancecreditamount.round().toString() ??
                              '0',
                      headingconcessioncolor: (concessionData
                                      ?.balanceinpatientconcessionamount !=
                                  null &&
                              concessionData!.balanceinpatientconcessionamount >
                                  0)
                          ? (ColorConstants()
                              .hexToColor(concessionData?.color ?? '', context))
                          : Colors.blueGrey.shade800,
                      headingcreditcolor:
                          (creditData?.balancecreditamount != null &&
                                  creditData!.balancecreditamount > 0)
                              ? (ColorConstants()
                                  .hexToColor(creditData?.color ?? '', context))
                              : Colors.blueGrey.shade800,
                      creditcontainerbgcolor:
                          (creditData?.balancecreditamount != null &&
                                  creditData!.balancecreditamount > 0)
                              ? (ColorConstants()
                                  .hexToColor(creditData?.color ?? '', context))
                              : Colors.white,
                      concessioncontainerbgcolor: (concessionData
                                      ?.balanceinpatientconcessionamount !=
                                  null &&
                              concessionData!.balanceinpatientconcessionamount >
                                  0)
                          ? (ColorConstants()
                              .hexToColor(concessionData?.color ?? '', context))
                          : Colors.white,
                      concessionbodytextcolor: (concessionData
                                      ?.balanceinpatientconcessionamount !=
                                  null &&
                              concessionData!.balanceinpatientconcessionamount >
                                  0)
                          ? Colors.white
                          : Colors.blueGrey.shade800,
                      creditbodytextcolor:
                          (creditData?.balancecreditamount != null &&
                                  creditData!.balancecreditamount > 0)
                              ? Colors.white
                              : Colors.blueGrey.shade800,
                    )),
                if (hosuconsultantcode != null)
                  Align(
                    alignment: Alignment.centerLeft,
                    child: IpConsultationTable(
                      key: ValueKey(hosuconsultantcode),
                      sectiondata: sectiondata,
                      finanacialyeardata: finanacialyeardata,
                      searchPatientData: _searchPatientData!,
                      hosuconsultant: hosuconsultantcode!,
                      onDataReady: (data, showCreditColor) {
                        _consultationData = data;
                        showCreditColorBasedOnInvList = showCreditColor;
                      },
                      screenwidth: screenwidth,
                    ),
                  )
              ]
            ],
          ),
        ),
      )),
      bottomNavigationBar: CustomFooter(
        currentType: "${ScreenCodes.ipConsultation}",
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
    );
  }

  void _handleAvailableRightAction(
      String selectedRight, String rightstype, BuildContext context) {
    // Based on the rightstype, perform actions
    switch (rightstype) {
      case "1":
        _performsaveAction(); // Implement your DELETE action logic here
        break;
      case "3":
        showpatientsearch(
            context: context,
            user: widget.user,
            neednavigation: true,
            searchfromopbillingscreen: false,
            searchfromipbillingscreeen: false,
            searchfrombookingscreen: false,
            showPhoneTokensInsteadOfAllTokens: false,
            postponeAvailable: false,
            searchFromIpConsultation: true);
        break;
      case "21":
        quickSearchNavigator(
          context: context,
          user: widget.user,
          neednavigation: true,
          searchfromopbillingscreen: false,
          searchfromipbillingscreeen: false,
          searchfrombookingscreen: false,
          phoneBookingScreen: false,
          showeditDetails: false,
          searchFromIPConsultation: true,
        );
        break;

      default:
        break;
    }
  }

  void _performsaveAction() async {
    if (_guardSaveButton) return;

    setState(() {
      _guardSaveButton = true;
    });

    if (_consultationData == null ||
        _searchPatientData == null ||
        ippatientidcontroller.text.isEmpty ||
        hosuconsultantcode == null) {
      CoreConsts().showCustomSnackBar(
        context: context,
        message: "Unable to Save",
        subMessage: "Please select a patient and consultant before saving",
        borderColor: ColorConstants.brightOrange,
        color: ColorConstants.brightOrange,
      );
      return;
    }

    if ((_consultationData?.data.receiptamount ?? 0) > 0 &&
        (_searchPatientData?.credit?.first.balancecreditamount ?? 0) > 0 &&
        (_consultationData?.data.receiptamount ?? 0) >
            (_searchPatientData?.credit?.first.balancecreditamount ?? 0)) {
      CoreConsts().showCustomSnackBar(
        context: context,
        message: "Insufficient Advance Amount",
        subMessage: "Patient does not have enough advance amount.",
        borderColor: ColorConstants.brightOrange,
        color: ColorConstants.brightOrange,
      );
      return;
    }

    final bool hasPositiveCredit =
        _searchPatientData?.credit?.any((c) => c.balancecreditamount > 0) ??
            false;

    String creditDueCash = 'C';
    if (hasPositiveCredit == true && showCreditColorBasedOnInvList) {
      creditDueCash = 'R';
    }

    final tableDetails = detailsOfSave(_consultationData, widget.user,
        _searchPatientData, remarksController.text, creditDueCash);

    final IPConsultationSaveController saveController =
        IPConsultationSaveController();

    try {
      final int? code = await saveController.subitIPConsultationSaveData(
        context: context,
        finanacialyeardata: finanacialyeardata,
        sectiondata: sectiondata,
        consultationData: _consultationData, // ✅ pass full model
        searchPatientData: _searchPatientData,
        user: widget.user,
        details: tableDetails,
        crediDueCash: creditDueCash,
        remarks: remarksController.text,
      );

      if (!mounted) return;

      if (code != null) {
        CoreConsts().showCustomSnackBar(
          context: context,
          message: "Saved successfully",
          subMessage: 'Data Saved Sucessfully',
          borderColor: ColorConstants.successColor,
          color: ColorConstants.successColor,
        );

        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => BillPrintScreenIP(
              code: code,
              user: widget.user,
              patientid: ippatientidcontroller,
              whichScreen: 'IpConsultation',
              printAutomaticallyFromInitState: false,
            ),
          ),
        );
        ippatientidcontroller.text = '';
        onIPCancelPressd();
      } else {
        CoreConsts().showCustomSnackBar(
          context: context,
          message: "Save failed",
          color: Colors.red,
        );
      }
    } catch (e) {
      if (!mounted) return;

      CoreConsts().showCustomSnackBar(
        context: context,
        message: "Something went wrong",
        color: Colors.red,
      );
    } finally {
      // 🔓 Always unlock button
      if (mounted) {
        setState(() {
          _guardSaveButton = false;
        });
      }
    }
  }

  void _performbackaction() {
    if (ippatientidcontroller.text.isNotEmpty) {
      showLeaveWithoutConsultingDialog.show(
        context: context,
        confirmButtonColor: Colors.white,
        headerBackgroundColor: Colors.red.shade600,
        heading: 'Leave IP Consultation Screen?',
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
    } else {
      Navigator.pushReplacement(
          context,
          MaterialPageRoute(
              builder: (context) =>
                  BasePage(user: widget.user, section: false)));
    }
  }
}
