import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:homes/Controllers/Postpone/IndvidualPostpone/ind_postponetable_controller.dart';
import 'package:homes/Controllers/Postpone/IndvidualPostpone/ind_postpone_token_controller.dart';
import 'package:homes/Controllers/Postpone/postpone_save_controller.dart';
import 'package:homes/Controllers/Postpone/postpone_saved_jasprs.dart';
import 'package:homes/Controllers/sms_controller.dart';
import 'package:homes/Global_Widgets/Appbars/CommonAppbar.dart';
import 'package:homes/Global_Widgets/Cards/Patient_Card/Patient_BookingCard.dart';
import 'package:homes/Global_Widgets/Custom_Footers/Custom_Footer.dart';
import 'package:homes/Global_Widgets/Custom_Footers/Navigation_functions.dart';
import 'package:homes/Providers/Starting_Page_Provider.dart';
import 'package:homes/utils/date_converters/Date_Converter.dart';
import 'package:homes/Global_Widgets/Dialogue_Boxes/error_dialogue_boxes_helper_method.dart';
import 'package:homes/Global_Widgets/starting_letter_capitalize.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/Models/Postpone/Postpone_Table_Model.dart';
import 'package:homes/constants/color_consts.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/Services/Http_Service.dart';
import 'package:homes/View/Postpone_Folder/Appointment_Postpone/Postpone_Print_Screen.dart';
import 'package:homes/View/Postpone_Folder/Individual_Postpone/ind_postpon_table.dart';
import 'package:homes/constants/footer_codes.dart';
import 'package:flutter_material_design_icons/flutter_material_design_icons.dart';
import 'package:provider/provider.dart';

class IndvidualPostpone extends StatefulWidget {
  final LoginModel user;
  final PatientCard patient;
  final String? appointmentdate;
  final int? hosuconsultant;
  final String? bookingType;
  final String? bookingTypename;
  final String? bookingTypeColor;
  final String? consultantName;
  final String? clinicalUnit;
  final String? whichScreen;

  const IndvidualPostpone(
      {super.key,
      required this.user,
      this.appointmentdate,
      this.hosuconsultant,
      this.bookingType,
      this.bookingTypename,
      this.bookingTypeColor,
      required this.patient,
      this.consultantName,
      this.clinicalUnit,
      this.whichScreen});

  @override
  State<IndvidualPostpone> createState() => _IndvidualPostponeState();
}

class _IndvidualPostponeState extends State<IndvidualPostpone> {
  List<TokensArrayModel>? fulltokens;
  // List<PostponeTokenTableModel>? tokens;
  List<PostponeTokenTableModel>? morningTokens;
  List<PostponeTokenTableModel>? eveningTokens;

  final GlobalKey<IndPostponTableState> indtableKey = GlobalKey();
  List<realavailableoptiondetails> availableRights = [];
  String morningConsultationTypename = '';
  double morningReceiptAmount = 0.0;
  String typeMorningOREvening = '';

  String eveningConsultationTypename = '';
  double eveningReceiptAmount = 0.0;

  bool guardPostponeSaving = false;
  bool guardFetchingTokens = false; // add this at the class level

  int sectiondata = 0;
  int finanacialyeardata = 0;

  @override
  void initState() {
    super.initState();
    // Schedule the fetch to run after the first frame
    WidgetsBinding.instance.addPostFrameCallback((_) {
      fetchAndPrintPostponeTokens(
          widget.hosuconsultant ?? 0,
          widget.appointmentdate ?? '',
          widget.bookingType ?? '',
          '',
          widget.patient.hopapatint);
    });

    if (widget.whichScreen == 'Phone_Booking') {
      _initializePhoneBookingData();
    } else {
      _initializeBookingData();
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

  Future<void> _initializePhoneBookingData() async {
    final result = updateAvailableRightsCommon(
      ScreenCodes.phonePostpone,
      widget.user,
    );
    availableRights = result.availableRights;
  }

  Future<void> _initializeBookingData() async {
    final result = updateAvailableRightsCommon(
      ScreenCodes.patientPostpone,
      widget.user,
    );
    availableRights = result.availableRights;
  }

  Future<void> fetchPostponeTokens(
      int hosuconsultant,
      String selectedDate,
      String selectedDateForFetchingTokens,
      String tokenType,
      String tokencolor,
      int index,
      bool showdialogue,
      int endCode,
      int hopaPatient) async {
    if (guardFetchingTokens) return; // 🛡️ guard
    guardFetchingTokens = true; // lock

    try {
      final fetchedTokens =
          await IndPostpondingTokensController.fetchIndPostpondingTokens(
              context,
              hosuconsultant,
              selectedDate,
              selectedDateForFetchingTokens,
              tokenType,
              endCode,
              hopaPatient,
              sectiondata);

      if (!mounted) return;
      if (fetchedTokens.isNotEmpty) {
        //-------------------------------------------------------------------------------------------------
        final firstToken = fetchedTokens.first;

        if (firstToken.consultationTypeName != null &&
            firstToken.receiptAmount != null) {
          setState(() {
            if (morningTokens?.isNotEmpty ?? false) {
              morningConsultationTypename = firstToken.consultationTypeName!;
              morningReceiptAmount = firstToken.receiptAmount!;
            }

            if (eveningTokens?.isNotEmpty ?? false) {
              eveningConsultationTypename = firstToken.consultationTypeName!;
              eveningReceiptAmount = firstToken.receiptAmount!;
            }
          });
        }

        //-------------------------------------------------------------------------------------------------

        indtableKey.currentState?.updateFetchedTokens(
            fetchedTokens, tokencolor, index, showdialogue);
      } else {
        indtableKey.currentState
            ?.updateFetchedTokens([], tokencolor, index, showdialogue);
        if (context.mounted) {
          CoreConsts().showCustomSnackBar(
            leading: MdiIcons.cardMultiple,
            context: context,
            showCloseIcon: true,
            borderColor: ColorConstants.brightRed,
            message: 'No Tokens',
            subMessage: "No tokens found for the selected date.",
            color: Colors.red,
            duration: 3,
          );
        }
      }
    } catch (e) {
      //
    } finally {
      guardFetchingTokens = false; // 🔓 release guard
    }
  }

  Future<void> fetchAndPrintPostponeTokens(
    int hosuconsultant,
    String selecteDdate,
    String tokenType,
    String selectedDateForFetchingTokens,
    int hopapatient,
  ) async {
    String convertedSelectedDate = convertDDMMYYYYToISO(selecteDdate);
    try {
      fulltokens = await IndPostponeTableController.fetchIndPostponeTable(
          context,
          hosuconsultant,
          convertedSelectedDate,
          tokenType,
          selectedDateForFetchingTokens,
          hopapatient,
          sectiondata);

      if (fulltokens == null || fulltokens!.isEmpty) {
        return;
      }

      // Clear previous data
      morningTokens = null;
      eveningTokens = null;

      for (var group in fulltokens!) {
        final type = group.tokenType.toLowerCase();
        typeMorningOREvening = type;

        if (type == "morning") {
          if (group.tokenArr != null && group.tokenArr!.isNotEmpty) {
            morningTokens = group.tokenArr!;
            morningConsultationTypename = group.consultationtypename ?? '';
            morningReceiptAmount = group.receiptAmount ?? 0.0;
          }
        }

        if (type == "evening") {
          if (group.tokenArr != null && group.tokenArr!.isNotEmpty) {
            eveningTokens = group.tokenArr!;
            eveningConsultationTypename = group.consultationtypename ?? '';
            eveningReceiptAmount = group.receiptAmount ?? 0.0;
          }
        }
      }
     
     
      setState(() {});
    
    
    } catch (e) {
      //
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenwidth = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: widget.whichScreen == 'Phone_Booking'
          ? const Color.fromARGB(255, 200, 250, 204)
          : Colors.white,
      appBar: CommonAppbar(
        user: widget.user,
        name: widget.user.data?.userdata.username ?? '',
        dept: widget.user.data?.userdata.department ?? '',
        showActions: true,
        showbaseButton: true,
        baseFunction: () => _performbackaction(),
        optionCode: widget.whichScreen == 'Phone_Booking'
            ? ScreenCodes.phonePostpone
            : ScreenCodes.patientPostpone,
      ),
      body: SafeArea(
          child: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Column(
            children: [
              PatientCard(
                showendactionpane: false,
                showblockscreen: false,
                showunblockscreen: false,
                user: widget.user,
                hopapatint: widget.patient.hopapatint,
                showstartaction: widget.patient.showstartaction,
                showpatienteditdetails: false,
                forbedscreensize: false,
                showpatintinfo: widget.patient.showpatintinfo,
                bookdoctorfromanotherscreen: false,
                showPatientBlockScreen: false,
                showleftsideedgecolor: widget.patient.showleftsideedgecolor,
                enablebookingfrombottomsheet:
                    widget.patient.enablebookingfrombottomsheet,
                consultationcancellation: false,
                goToBookingNotPatientInfo: false,
                whichScreen: '',
                name: widget.patient.name,
                age: widget.patient.age,
                sex: widget.patient.sex,
                admissionData: widget.patient.admissionData,
                admittedate: widget.patient.admittedate,
                admittedconsultant: widget.patient.admittedconsultant,
                admittedstatus: widget.patient.admittedstatus,
                admittedstatuscolor: widget.patient.admittedstatuscolor,
                bednumber: widget.patient.bednumber,
                ward: widget.patient.ward,
                wardnumber: widget.patient.wardnumber,
                bookingData: widget.patient.bookingData,
                concession: widget.patient.concession,
                concessioncolor: widget.patient.concessioncolor,
                credit: widget.patient.credit,
                discardstatus: widget.patient.discardstatus,
                creditcolor: widget.patient.creditcolor,
                hosuconsultant: widget.patient.hosuconsultant,
                doctorname: widget.patient.doctorname,
                dateOfAdmission: widget.patient.dateOfAdmission,
                houseName: widget.patient.houseName,
                image: widget.patient.image,
                inpatientno: widget.patient.inpatientno,
                jsonData: widget.patient.jsonData,
                ippatientbill: widget.patient.ippatientbill,
                lastvisistconsultantname:
                    widget.patient.lastvisistconsultantname,
                lastvisiteddate: widget.patient.lastvisiteddate,
                mlcstatus: widget.patient.mlcstatus,
                patienttype: widget.patient.patienttype,
                phone: widget.patient.phone,
                mlcstatuscolor: widget.patient.mlcstatuscolor,
                postoffice: widget.patient.postoffice,
                showedgecoloronrightside:
                    widget.patient.showedgecoloronrightside,
                location: widget.patient.location,
                tokenstatus: widget.patient.tokenstatus,
                showBillingIndicator: true,
                showCreditIndicator: true,
                showpatientdetails: false,
                patientId: widget.patient.patientId,
                consultationname: widget.patient.consultationname,
                consultationcolor: widget.patient.consultationname,
                userId: widget.patient.userId,
                patientbill: widget.patient.patientbill,
                hopapatientblocking: widget.patient.hopapatientblocking,
                patientBlockDetails: widget.patient.patientBlockDetails,
              ),
              const SizedBox(
                height: 15,
              ),
              if (morningTokens != null && morningTokens!.isNotEmpty) ...[
                const SizedBox(
                  height: 10,
                ),
                const Padding(
                  padding: EdgeInsets.only(left: 6, top: 2, bottom: 6),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Morning Token',
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                  ),
                ),
                IndPostponeTable(
                  key: indtableKey,
                  tokens: morningTokens!,
                  appointmentDate: widget.appointmentdate!,
                  hosuconsultant: widget.hosuconsultant ?? 0,
                  consultant: widget.consultantName ?? '',
                  clinicalUnit: widget.clinicalUnit ?? '',
                  onDateSelected: (selectedDate, index, tokentype, tokencolor,
                      showdialogue, appointmntdate) async {
                    await fetchPostponeTokens(
                        widget.hosuconsultant!,
                        selectedDate.toString(),
                        appointmntdate,
                        tokentype,
                        tokencolor,
                        index,
                        showdialogue,
                        1,
                        widget.patient.hopapatint);
                  },
                ),
                const SizedBox(height: 5),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Consultation Type
                        Text(
                          morningConsultationTypename,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                            fontSize: 12,
                          ),
                        ),

                        const SizedBox(
                          height: 20,
                          child: VerticalDivider(
                            thickness: 1,
                            color: Colors.black45,
                          ),
                        ),

                        // Receipt Amount (Rounded + ₹ symbol + Green Color)
                        Text(
                          "₹ ${morningReceiptAmount.toStringAsFixed(0)}",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: const Color.fromARGB(
                                255, 4, 83, 6), // Dark green
                            fontSize: screenwidth < 600 ? 16 : 22,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ] else
                const SizedBox.shrink(),
              //for evening token section
              if (eveningTokens != null && eveningTokens!.isNotEmpty) ...[
                const SizedBox(
                  height: 10,
                ),
                const Padding(
                  padding: EdgeInsets.only(left: 6, top: 2, bottom: 6),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Evening Token',
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                  ),
                ),
                IndPostponeTable(
                  key: indtableKey,
                  tokens: eveningTokens!,
                  appointmentDate: widget.appointmentdate!,
                  hosuconsultant: widget.hosuconsultant ?? 0,
                  consultant: widget.consultantName ?? '',
                  clinicalUnit: widget.clinicalUnit ?? '',
                  onDateSelected: (selectedDate, index, tokentype, tokencolor,
                      showdialogue, appointmntdate) async {
                    await fetchPostponeTokens(
                        widget.hosuconsultant!,
                        selectedDate.toString(),
                        appointmntdate,
                        tokentype,
                        tokencolor,
                        index,
                        showdialogue,
                        1,
                        widget.patient.hopapatint);
                  },
                ),
                const SizedBox(height: 5),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Consultation Type
                        Text(
                          eveningConsultationTypename,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                            fontSize: 13,
                          ),
                        ),

                        const SizedBox(
                          height: 20,
                          child: VerticalDivider(
                            thickness: 1,
                            color: Colors.black45,
                          ),
                        ),

                        // Receipt Amount (Rounded + ₹ symbol + Green Color)
                        Text(
                          "₹ ${eveningReceiptAmount.toStringAsFixed(0)}",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: const Color.fromARGB(
                                255, 4, 83, 6), // Dark green
                            fontSize: screenwidth < 600 ? 16 : 22,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ] else
                const SizedBox.shrink()
            ],
          ),
        ),
      )),
      bottomNavigationBar: CustomFooter(
        currentType: widget.whichScreen == 'Phone_Booking'
            ? "${ScreenCodes.phonePostpone}"
            : "${ScreenCodes.patientPostpone}",
        availableRights: availableRights,
        availableOptions: const [],
        user: widget.user,
        showRights: true,
        onAvailableRightSelected: _handleAvailableRightAction,
      ),
    );
  }

  void _handleAvailableRightAction(
      String selectedRight, String rightstype, BuildContext context) {
    if (guardPostponeSaving) return;
    if (rightstype == "1") {
      //savePostponeData();
      showSavePostponeDialogue(context);
    }
  }

  void showSavePostponeDialogue(BuildContext context) {
    // Only open dialog if at least one amount > 0
    if (morningReceiptAmount != 0 || eveningReceiptAmount != 0) {
      final morningName = capitalize(morningConsultationTypename);
      final eveningName = capitalize(eveningConsultationTypename);
      final morningreceiptAmount = morningReceiptAmount.round();
      final eveningreceiptAmount = eveningReceiptAmount.round();
      // Build heading text
      String headingText = '';
      if (morningReceiptAmount != 0 && eveningReceiptAmount != 0) {
        headingText =
            'Renewal Amounts: $morningreceiptAmount /  $eveningreceiptAmount';
      } else if (morningReceiptAmount != 0) {
        headingText = '$morningName Amount: ₹$morningreceiptAmount';
      } else {
        headingText = '$eveningName Amount: ₹$eveningreceiptAmount';
      }

      // Build submessage text in your preferred style
      String subMessage = '';
      if (morningReceiptAmount != 0 && eveningReceiptAmount != 0) {
        subMessage =
            'Payable amounts are $morningreceiptAmount / $eveningreceiptAmount. Do you want to continue saving?';
      } else if (morningReceiptAmount != 0) {
        subMessage =
            '$morningName amount is ₹$morningreceiptAmount. Do you want to continue saving?';
      } else {
        subMessage =
            '$eveningName amount is ₹$eveningreceiptAmount. Do you want to continue saving?';
      }

      // Show dialog
      showLeaveWithoutConsultingDialog.show(
          context: context,
          confirmButtonColor: Colors.white,
          headerBackgroundColor: Colors.grey.shade200,
          heading: headingText,
          message: subMessage,
          cancelButtonText: 'Confirm',
          confirmButtonText: 'Close',
          headingTextColor: Colors.green,
          cancelbuttoncolor: Colors.green,
          confirmbuttontextcolor: Colors.grey.shade700,
          cancelButtonTextcolor: Colors.white,
          onCancel: () {
            savePostponeData();
          });
    } else {
      savePostponeData();
    }
  }

  void savePostponeData() async {
    if (guardPostponeSaving) return; // 🛡️ guard
    guardPostponeSaving = true; // lock
    final postponeData = indtableKey.currentState!.getPostponeData();

    if (postponeData.isEmpty) {
      if (context.mounted) {
        CoreConsts().showCustomSnackBar(
          context: context,
          showCloseIcon: true,
          borderColor: ColorConstants.brightOrange2,
          message: "No Rows Enabled",
          subMessage:
              "Please enable at least one postponed token row before saving.",
          color: Colors.orange.shade600,
          duration: 3,
        );
      }
      guardPostponeSaving = false; // release
      return;
    }

    try {
      final controller = PostponeSaveController();

      final response = await controller.postponeSaving(
          context: context,
          hosuconsultant: widget.hosuconsultant ?? 0,
          suuser: widget.user.data?.userdata.suuser ?? 0,
          postponeData: postponeData);

      if (response != null) {
        if (HTTPService.enableSMS && widget.patient.phone != null) {
          for (var token in postponeData) {
            String postponeFromDate = convertDateToDateTime(
                token['bookingdate']); //date is not commig from backend
            String postponeToDate =
                convertDateToDateTime(token['postponedate']);

            SMSController.sendBookingSMS(
                isBookingSms: false,
                smstype: "POSTPONE",
                organization: HTTPService.otp_organization_name,
                mobileno: widget.patient.phone.toString(),
                tokenNo: token['postponetoken'].toString(),
                doctorName: widget.consultantName ?? '',
                bookingDate: postponeToDate,
                consultationTime: token['postponeconsultationtime'],
                bookingFromDate: postponeFromDate,
                patientID: widget.patient.patientId.toString(),
                patientName: widget.patient.name.toString());
          }
        }

        //--------------------------------------------------------

        final String? jasperLink1 =
            response["response"]?["receipt1"]?[0]?["filelink"];
        final String? jasperLink2 =
            response["response"]?["receipt2"]?[0]?["filelink2"];

        Uint8List? pdfData1;
        Uint8List? pdfData2;

        if (jasperLink1 != null && jasperLink1.isNotEmpty) {
          pdfData1 = await fetchPostponeReceipts(context, jasperLink1);
        }

        if (jasperLink2 != null && jasperLink2.isNotEmpty) {
          pdfData2 = await fetchPostponeReceipts(context, jasperLink2);
        }

        if ((pdfData1 != null && pdfData1.isNotEmpty) ||
            (pdfData2 != null && pdfData2.isNotEmpty)) {
          if (context.mounted) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) => PostponePrintScreen(
                  user: widget.user,
                  jasper1: pdfData1,
                  jasper2: pdfData2,
                  iamFromIndPostponeScreen: true,
                  patientid: widget.patient.patientId ?? '',
                  whichScreen: widget.whichScreen,
                ),
              ),
            );
          }
        }

        if (context.mounted) {
          CoreConsts().showCustomSnackBar(
            context: context,
            showCloseIcon: true,
            borderColor: Colors.green,
            message: "Successfully Saved",
            subMessage: "Postponed tokens saved successfully.",
            color: Colors.green.shade600,
            duration: 3,
          );
        }
      }
    } catch (error) {
      if (mounted) {
        CoreConsts().showCustomSnackBar(
          context: context,
          showCloseIcon: true,
          borderColor: Colors.red,
          message: "Error",
          subMessage: "Failed to save postponed tokens. Try again.",
          color: Colors.red.shade600,
          duration: 3,
        );
      }
    } finally {
      guardPostponeSaving = false; // 🔓 release guard
    }
  }

  void _performbackaction() {
    showLeaveWithoutConsultingDialog.show(
      context: context,
      confirmButtonColor: Colors.white,
      headerBackgroundColor: Colors.red.shade600,
      heading: 'Leave Phone Postpone Screen?',
      message:
          'You have unsaved data in the current screen. Do you want to Leave?',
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
  }
}
