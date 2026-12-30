import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:homes/Controllers/Concession_Allocation/Concession_Allocation.dart';
import 'package:homes/Controllers/Concession_Allocation/Concession_Allocation_Save.dart';
import 'package:homes/Controllers/Concession_Allocation/Concession_Percentage.dart';
import 'package:homes/Controllers/Registration_Screen_Controllers/Edit_Patientdata_Controller.dart';
import 'package:homes/Global_Widgets/Appbars/CommonAppbar.dart';
import 'package:homes/Global_Widgets/Buttons/Custom_Icon_Button.dart';
import 'package:homes/Global_Widgets/Buttons/floating_action_button/Common_Floatingactionbutton.dart';
import 'package:homes/Global_Widgets/CustomBottomsheet.dart';
import 'package:homes/Global_Widgets/Custom_Footers/Navigation_functions.dart';
import 'package:homes/Global_Widgets/Custom_TextFields/Custom_Textfield.dart';
import 'package:homes/Global_Widgets/Dialogue_Boxes/error_dialogue_boxes_helper_method.dart';
import 'package:homes/Global_Widgets/Cards/Patient_Card/Patient_BookingCard.dart';
import 'package:homes/Global_Widgets/Qr-Code_Scanner.dart';
import 'package:homes/Global_Widgets/Search_bars/Filter_SearchBar.dart';
import 'package:homes/Global_Widgets/Search_bars/Searchbar_with_button.dart';
import 'package:homes/Global_Widgets/Selection_Containers_insidelist.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/Models/Patient_Card_Model.dart';
import 'package:homes/View/ConcessionAllocation_Folder/otp_dialogue.dart';
import 'package:homes/View/appointment_folder/Common_methods.dart';
import 'package:homes/constants/color_consts.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/View/Base_Page.dart';
import 'package:homes/constants/footer_codes.dart';
import 'package:homes/utils/input_formaters/digit_only_formater.dart';
import 'package:flutter_material_design_icons/flutter_material_design_icons.dart';

class ConcessionAllocation extends StatefulWidget {
  final LoginModel user;
  const ConcessionAllocation({super.key, required this.user});

  @override
  State<ConcessionAllocation> createState() => _ConcessionAllocationState();
}

class _ConcessionAllocationState extends State<ConcessionAllocation> {
  late PatientController _patientController;
  ConcessionTypeController concessionfetchcontroller =
      ConcessionTypeController();

  Concessionperecntagecontroller conceessionpercentage =
      Concessionperecntagecontroller();

  ConcessionAllocationSave concessiontypeesave = ConcessionAllocationSave();

  PatientCardModel? patientdata;
  final TextEditingController _patientsearchController =
      TextEditingController();
  final TextEditingController concessionTypecontroller =
      TextEditingController();

  // List<InpatientCardModel>? _searchIpPatientData;
  // List<PatientBillingCardModel>? _searchPatientData;

  Map<String, dynamic> concessiontypelist = {};
  Map<String, dynamic> concessionpercentage = {};

  double registrationpercentage = 0.0;
  double consultationpercntage = 0.0;

  int concessiondatavalue = 0;
  bool guardConcessionAllocation = false;
  bool showpatienthistory = false;
  bool showpatientinfo = false;
  bool showblockscreen = false;
  bool showunblockscreen = false;
  bool showpreviousbilling = false;
  bool showEditDetails = false;

  final FocusNode _oppatientsearchfocusnode = FocusNode();
  @override
  void initState() {
    super.initState();
    _patientController = PatientController(); // Initialize here

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _oppatientsearchfocusnode.requestFocus();
    });

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await _loadconcessiontypes(); // <-- Load concession types safely here
    });

    final result = updateAvailableRightsCommon(
      ScreenCodes.concessionAllocation,
      widget.user,
      patienthistoryavailable: showpatienthistory,
      patientinfoavailable: showpatientinfo,
      showBlockScreen: showblockscreen,
      showUnBlockScreen: showunblockscreen,
      showpreviousbilling: showpreviousbilling,
      showedit_details_in_patientcard: showEditDetails,
    );
    showpatienthistory = result.patienthistoryavailable ?? false;
    showpatientinfo = result.patientinfoavailable ?? false;
    showblockscreen = result.showBlockScreen ?? false;
    showunblockscreen = result.showUnBlockScreen ?? false;
    showpreviousbilling = result.showpreviousbilling ?? false;
    showEditDetails = result.showedit_details_in_patientcard ?? false;
  }

  @override
  void dispose() {
    _patientsearchController.dispose();
    concessionTypecontroller.dispose();
    super.dispose();
  }

  Future<void> _loadconcessiontypes() async {
    final result = await concessionfetchcontroller.fetchConcessionTypes();
    if (result != null) {
      setState(() {
        concessiontypelist = result;
      });
    } else {}
  }

  void customSearchButtonPressed() {
    FocusScope.of(context).unfocus(); //remove focus from textfield
    _searchPatients(_patientsearchController.text);
  }

  Future<void> _searchPatients(String patientid) async {
    try {
      final List<PatientCardModel> patientList = await _patientController
          .fetchPatients(searchValue: patientid, context: context);

      if (patientList.isNotEmpty) {
        setState(() {
          patientdata = patientList.first; // Use first match or show list
        });
      } else {
        // Optionally show a message or clear existing data
        setState(() {
          patientdata = null;
        });

        coreconst(context, 'No patient found',
            "No patient data available. Try searching with a new patient ID.");
      }
    } catch (e) {
      //
    }
  }

  void _openConcessionbottomsht() {
    TextEditingController searchController = TextEditingController();
    String searchQuery = '';
    CustomBottomSheet.show(
      backgroundColor: Colors.white,
      context: context,
      headerIcon: Icons.local_offer,
      headerText: 'Concession Type',
      builder: (BuildContext context, ScrollController scrollController) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            final String query = searchQuery.toLowerCase();

            final List<dynamic> concessionTypesList =
                concessiontypelist['data']['data'] ?? [];

            final List filteredConcessionTypes =
                concessionTypesList.where((item) {
              final displayValue =
                  (item['displayvalue'] ?? '').toString().toLowerCase();
              return displayValue.contains(query);
            }).toList();

            return Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewInsets.bottom,
                left: 6,
                right: 6,
                top: 0,
              ),
              child: Column(
                children: [
                  SearchBarWidget(
                    width: double.infinity,
                    hintText: "Search concession types...",
                    onTapOutside: (p0) => FocusScope.of(context).unfocus(),
                    popUpMenu: () => null,
                    needPopUp: false,
                    needOnChanged: true,
                    needController: false,
                    externalController: searchController,
                    onChanged: (value) {
                      setModalState(() {
                        searchQuery = value;
                      });
                    },
                  ),
                  const SizedBox(height: 8),
                  Expanded(
                    child: ListView.builder(
                      itemCount: filteredConcessionTypes.length,
                      itemBuilder: (context, index) {
                        final item = filteredConcessionTypes[index];
                        final displayValue = item['displayvalue'] ?? '';
                        final dataValue = item['datavalue'];

                        return GestureDetector(
                          onTap: () {
                            Navigator.pop(context);

                            // Set values and fetch immediately
                            setState(() {
                              concessionTypecontroller.text = displayValue;
                              concessiondatavalue = dataValue;
                            });

                            _handleConcessionSelected(
                                dataValue); // Call directly with correct value
                          },
                          child: selectioncontainer(
                              context,
                              displayValue,
                              FontAwesomeIcons.tags, // or any icon you want
                              null,
                              null,
                              null),
                        );
                      },
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Future<void> _handleConcessionSelected(int hosuconcessionvalue) async {
    final result = await conceessionpercentage
        .fetchConcessionpercentage(hosuconcessionvalue);
    if (result != null) {
      setState(() {
        concessionpercentage = result;
      });
      consultationpercntage = concessionpercentage['data']['data'][0]
          ["consultationconcessionpercentage"];
      registrationpercentage = concessionpercentage['data']['data'][0]
          ["registrationconcessionpercentage"];
    } else {}
  }

  void clearalldatas() {
    setState(() {
      patientdata = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
        appBar: CommonAppbar(
          user: widget.user,
          name: widget.user.data?.userdata.username ?? '',
          dept: widget.user.data?.userdata.department ?? '',
          showActions: true,
          showbaseButton: true,
          optionCode: ScreenCodes.concessionAllocation,
          baseFunction: () {
            _performbackaction();
          },
        ),
        body: WillPopScope(
          onWillPop: () async {
            _performbackaction();
            return false;
          },
          child: SingleChildScrollView(
            scrollDirection: Axis.vertical,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      SearchBarWithButton(
                        focusNode: _oppatientsearchfocusnode,
                        searchValue:
                            _patientsearchController, // The same controller you were using before
                        onPressed: () {
                          customSearchButtonPressed();
                        },
                        onSubmitted: (value) {
                          customSearchButtonPressed();
                        },
                        onCancelPressed: () {
                          setState(() {
                            patientdata = null;
                            concessionTypecontroller.text = '';
                            concessiondatavalue = 0;
                            registrationpercentage = 0.0;
                            consultationpercntage = 0.0;
                            concessionpercentage = {};
                          });
                        },
                        hintText:
                            'Patient ID...', // You can specify the hint text here
                        inputFormatters: [OnlyDigitsFormatter()],
                      ),
                      const Spacer(),
                      CustomIconButton(
                        onTap: () {
                          scanBarcode(context, _patientsearchController);
                        },
                        icon: Icons.qr_code_scanner,
                        iconSize: screenWidth < 600 ? 23 : 26,
                        buttonSize: screenWidth < 600 ? 23 : 32,
                      ),
                      const SizedBox(
                        width: 8,
                      ),
                      CustomIconButton(
                        onTap: () {
                          _patientsearchController.clear();
                          clearalldatas();
                          _oppatientsearchfocusnode.requestFocus();
                        },
                        icon: MdiIcons.refreshCircle,
                        iconSize: screenWidth < 600 ? 23 : 26,
                        buttonSize: screenWidth < 600 ? 23 : 32,
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 15,
                  ),
                  if (patientdata != null) ...[
                    PatientCard(
                      dobNotDefinedCloseDialogue: () {
                        clearalldatas();
                      },
                      clearDataBeforeNavigatingtoBlock: () {
                        clearalldatas();
                      },
                      showendactionpane: (showblockscreen || showunblockscreen),
                      showedgecoloronrightside:
                          (showblockscreen || showunblockscreen),

                      showPatientBlockScreen:
                          (showblockscreen || showunblockscreen),
                      showblockscreen: showblockscreen,
                      showunblockscreen: showunblockscreen,
                      whichScreen: 'Concession_Allocation',
                      goToBookingNotPatientInfo: false,
                      borderColor: Colors.grey.shade400,
                      consultationcancellation: false,
                      // consultationcolor: consultationcolor,
                      // consultationname: consultationname,
                      bookdoctorfromanotherscreen: false,
                      enablebookingfrombottomsheet: false,
                      showleftsideedgecolor: true,
                      showpatintinfo: showpatientinfo,
                      showpatienteditdetails: showEditDetails,
                      forbedscreensize: false,
                      showpatientdetails: false,
                      showCreditIndicator: showpatienthistory,

                      //availableRights: widget.availableRights,
                      //  patientbill:patientdata,
                      // ippatientbill: patientdata,
                      patienttype: patientdata?.patienttype ?? "OP",
                      showBillingIndicator: false,
                      user: widget.user,
                      name: patientdata?.patientName ?? '',
                      // index: filtersearchcontroller.text !=
                      //         doctorfrombottomsheet
                      //     ? 0
                      //     : null,
                      // doctorname: doctorname,

                      showstartaction: true,
                      lastvisiteddate: patientdata?.lastvisiteddate ?? '',
                      tokenstatus: patientdata?.tokenstatus,
                      age: patientdata?.age,
                      sex: patientdata?.gender,
                      postoffice: patientdata?.postoffice ?? '',
                      image: patientdata?.imageUrl,
                      phone: patientdata?.phoneNumber,
                      houseName: patientdata?.address,
                      hopapatint: int.parse(patientdata!.hoppid!),
                      discardstatus: patientdata?.discardmessage,
                      patientId: patientdata?.pid,
                      location: patientdata?.place,
                      dateOfAdmission: patientdata?.lastVisited,
                      // docName: _selectedPatient?.registrationDate,
                      jsonData: patientdata?.consultationdetails,
                      admissionData: patientdata?.admissiondetails,
                      bookingData: patientdata?.bookingdetails,
                      ward: patientdata?.patientType,
                      lastvisistconsultantname:
                          patientdata?.lastvisistconsultantname,
                      concession: patientdata?.concession,
                      credit: patientdata?.credit,
                      creditcolor: patientdata?.creditcolor,
                      concessioncolor: patientdata?.concessioncolor,
                      admittedstatus: patientdata?.admittedstatus,
                      admittedstatuscolor: patientdata?.admittedstatuscolor,
                      inpatientno: patientdata?.inpatientno,
                      mlcstatus: patientdata?.mlcstatus,
                      mlcstatuscolor: patientdata?.mlcstatuscolor,
                      bednumber: patientdata?.bednumber,
                      wardnumber: patientdata?.wardnumber,
                      admittedate: patientdata?.admittedate,
                      admittedconsultant: patientdata?.admittedconsultant,
                      hopapatientblocking: patientdata?.hopapatientblocking,
                      patientBlockDetails: patientdata?.patientBlockingDetails,

                      // isSlidable: true,
                    ),
                    const SizedBox(
                      height: 15,
                    ),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text('Concession Allocation',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 11,
                            color: Colors.blueGrey.shade700,
                          )),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                          border: Border.all(
                              width: 1, color: Colors.blueGrey.shade100)),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          children: [
                            const SizedBox(
                              height: 5,
                            ),
                            Align(
                              alignment: Alignment.centerLeft,
                              child: Text('Concession Type :',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 11,
                                    color: Colors.blueGrey.shade700,
                                  )),
                            ),
                            const SizedBox(
                              height: 8,
                            ),
                            CustomTextField(
                              label: 'Choose Concession Type',
                              onTap: _openConcessionbottomsht,
                              suffixIcon: const Icon(Icons.arrow_drop_down),
                              readOnly: true,
                              controller: concessionTypecontroller,
                            ),
                            const SizedBox(
                              height: 13,
                            ),

                            // spacing
                            if (concessionpercentage.isNotEmpty)
                              Row(
                                children: [
                                  /// First Column with Title + Percentage Box
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'Registration Concession :',
                                          style: TextStyle(
                                              fontSize: 11,
                                              fontWeight: FontWeight.w500,
                                              color: Colors.blueGrey.shade800),
                                        ),
                                        const SizedBox(height: 4),
                                        Container(
                                          height: 35,
                                          alignment: Alignment.center,
                                          decoration: BoxDecoration(
                                            color: registrationpercentage > 0
                                                ? const Color.fromARGB(
                                                    255, 13, 107, 21)
                                                : Colors.white,
                                            border: Border.all(
                                                width: 1,
                                                color:
                                                    Colors.blueGrey.shade200),
                                          ),
                                          child: Align(
                                            alignment: Alignment.centerRight,
                                            child: Padding(
                                              padding: const EdgeInsets.only(
                                                  right: 8),
                                              child: Text(
                                                //'${concessionpercentage['data']['data'][0]["registrationconcessionpercentage"] ?? 0}%',
                                                '${registrationpercentage.toString()}%',

                                                style: TextStyle(
                                                    color:
                                                        registrationpercentage >
                                                                0
                                                            ? Colors.white
                                                            : Colors.black,
                                                    fontSize: 13,
                                                    fontWeight:
                                                        FontWeight.bold),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),

                                  const SizedBox(width: 7),

                                  /// Second Column with Title + Percentage Box
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'Consultation Concession :',
                                          style: TextStyle(
                                              fontSize: 11,
                                              fontWeight: FontWeight.w500,
                                              color: Colors.blueGrey.shade800),
                                        ),
                                        const SizedBox(height: 4),
                                        Container(
                                          height: 35,
                                          alignment: Alignment.center,
                                          decoration: BoxDecoration(
                                            color: consultationpercntage > 0
                                                ? const Color.fromARGB(
                                                    255, 13, 107, 21)
                                                : Colors.white,
                                            border: Border.all(
                                                width: 1,
                                                color:
                                                    Colors.blueGrey.shade200),
                                          ),
                                          child: Align(
                                            alignment: Alignment.centerRight,
                                            child: Padding(
                                              padding: const EdgeInsets.only(
                                                  right: 8),
                                              child: Text(
                                                //'${concessionpercentage['data']['data'][0]["consultationconcessionpercentage"] ?? 0}%',
                                                '${consultationpercntage.toString()}%',
                                                style: TextStyle(
                                                    color:
                                                        consultationpercntage >
                                                                0
                                                            ? Colors.white
                                                            : Colors.black,
                                                    fontSize: 13,
                                                    fontWeight:
                                                        FontWeight.bold),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                          ],
                        ),
                      ),
                    )
                  ] else ...[
                    SizedBox(
                      height: MediaQuery.of(context).size.height *
                          0.6, // Adjust based on appbar and search bar height
                      child: Center(
                        child: showemptywidget(
                            'Enter Patient ID.',
                            FontAwesomeIcons.userTie,
                            'search for a patient to allocate concession.'),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
        floatingActionButton: (concessionTypecontroller.text.isNotEmpty &&
                patientdata != null)
            ? commonFloatingActionButton(
                context: context,
                height: 40,
                width: 100,
                herotag: 'Save_button',
                SizedBoxheight_between_topicon_and_text: 2,
                topicon: Icons.save,
                buttonname: 'Save',
                buttonTextFontSize: 14,
                onPressed: () async {
                  if (guardConcessionAllocation) return; // 🛡️ guard
                  guardConcessionAllocation = true; // 🔒 lock

                  try {
                    if (concessionTypecontroller.text.isNotEmpty &&
                        patientdata != null) {
                      final code =
                          await concessiontypeesave.concessionAllocationSave(
                        context: context,
                        hopapatient: patientdata!.hoppid,
                        datavalueofconcession: concessiondatavalue,
                        user: widget.user,
                      );

                      if (code != null) {
                        concessiondatavalue = 0;
                        concessionTypecontroller.text = '';
                        registrationpercentage = 0.0;
                        consultationpercntage = 0.0;
                        concessionpercentage = {};

                        if (context.mounted) {
                          CoreConsts().showCustomSnackBar(
                            leading: FontAwesomeIcons.check,
                            context: context,
                            showCloseIcon: true,
                            borderColor: ColorConstants.successColor,
                            message: "Concession Saved",
                            subMessage:
                                "The patient's concession details have been saved successfully.",
                            color: ColorConstants.successColor,
                            duration: 3,
                          );
                        }
                      }
                    }
                  } catch (e) {
                    debugLog('Error saving concession: $e');
                  } finally {
                    guardConcessionAllocation = false; // 🔓 release guard
                  }

                  //   if (patientdata?.phoneNumber?.isEmpty == true) {
                  //     if (mounted) {
                  //       CoreConsts().showCustomSnackBar(
                  //         context: context,
                  //         borderColor: ColorConstants.brightRed,
                  //         message: "Invalid Mobile Number",
                  //         subMessage:"Please enter a valid mobile number to receive an OTP.",
                  //         color: ColorConstants.brightRed,
                  //         duration: 3,
                  //       );
                  //     }
                  //   } else {
                  //     showDialog(
                  //       context: context,
                  //       barrierDismissible: false,
                  //       builder: (context) => ConcessionOtp(
                  //         mobileNo: patientdata?.phoneNumber ?? '',
                  //         onValidateComplete: () async {

                  //           if (guardConcessionAllocation) return; // 🛡️ guard
                  //           guardConcessionAllocation = true; // 🔒 lock

                  //           try {
                  //             if (concessionTypecontroller.text.isNotEmpty &&
                  //                 patientdata != null) {
                  //               final code = await concessiontypeesave
                  //                   .concessionAllocationSave(
                  //                 context: context,
                  //                 hopapatient: patientdata!.hoppid,
                  //                 datavalueofconcession: concessiondatavalue,
                  //                 user: widget.user,
                  //               );

                  //               if (code != null) {
                  //                 concessiondatavalue = 0;
                  //                 concessionTypecontroller.text = '';
                  //                 registrationpercentage = 0.0;
                  //                 consultationpercntage = 0.0;
                  //                 concessionpercentage = {};

                  //                 if (context.mounted) {
                  //                   CoreConsts().showCustomSnackBar(
                  //                     leading: FontAwesomeIcons.check,
                  //                     context: context,
                  //                     showCloseIcon: true,
                  //                     borderColor: ColorConstants.successColor,
                  //                     message: "Concession Saved",
                  //                     subMessage:"The patient's concession details have been saved successfully.",
                  //                     color: ColorConstants.successColor,
                  //                     duration: 3,
                  //                   );
                  //                 }
                  //               }
                  //             }
                  //           } catch (e) {
                  //             debugLog('Error saving concession: $e');
                  //           } finally {
                  //             guardConcessionAllocation =
                  //                 false; // 🔓 release guard
                  //           }
                  //         },
                  //       ),
                  //     );
                  //   }
                },
              )
            : null);
  }

  void _performbackaction() {
    if (_patientsearchController.text.isEmpty) {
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
        heading: 'Leave Concession Screen?',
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
}
