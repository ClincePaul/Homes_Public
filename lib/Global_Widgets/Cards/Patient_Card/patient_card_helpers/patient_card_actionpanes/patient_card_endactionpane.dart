import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:homes/Controllers/BedScreen_Controllers/emergency_pass_controller.dart';
import 'package:homes/Controllers/Booking_Screen_Controllers/patient_linking_controllers/patient_already_linked_check_ctrl.dart';
import 'package:homes/Global_Widgets/Cards/Patient_Card/Patient_BookingCard.dart';
import 'package:homes/Global_Widgets/Cards/card_helpers/card_slide_helper.dart';
import 'package:homes/View/Bed_Folder/emergency_pass_dialoguebox.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:homes/View/IPBilling_Folder/Previous_Bill_Files/Previous_Bills_Screen.dart';
import 'package:homes/View/OP_Billing_Folder/Previousbilling_Files/Previous_Billing_Screen.dart';
import 'package:homes/View/PatientBlock_Folder/patient_block.dart';
import 'package:homes/View/Phone_Booking_folder/phone_booking_screen.dart';
import 'package:homes/View/appointment_folder/c_form/c_form.dart';
import 'package:homes/View/appointment_folder/patient_linking/already_linked_sheet.dart';
import 'package:homes/View/appointment_folder/patient_linking/patient_linking_sheet.dart';
import 'package:homes/View/Registration_Folder/registration_screen.dart';
import 'package:homes/View/op_ip_common_report_folder/opip_common_report_screen.dart';
import 'package:homes/constants/footer_codes.dart';
import 'package:flutter_material_design_icons/flutter_material_design_icons.dart';
import 'package:provider/provider.dart';

ActionPane? buildPatientEndActionPane({
  required BuildContext context,
  required bool fromDialog,
  required bool showBlockAction,
  required bool showUnblockAction,
  required PatientCard widget,
  required double screenWidth,
  required int sectiondata,
  required int finanacialyeardata,
}) {
  final pageContext = context;
  if ((!fromDialog && widget.showendactionpane) ||
      (showBlockAction || showUnblockAction)) {
    return ActionPane(
      extentRatio: screenWidth > 600 ? 0.6 : 0.96,
      motion: const ScrollMotion(),
      children: [
        if (showBlockAction && !fromDialog) ...[
          CustomSlidableAction(
            autoClose: true,
            backgroundColor: Provider.of<ColorNotifier>(context, listen: false)
                .selectedColor,
            foregroundColor: Colors.white,
            onPressed: (BuildContext context) {
              if (widget.clearDataBeforeNavigatingtoBlock != null) {
                widget.clearDataBeforeNavigatingtoBlock!();
              }

              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => PatientBlockScreen(
                    user: widget.user,
                    patient: widget,
                    showblockscreen: true,
                    showunblockscreen: false,
                    // pass required arguments here if needed
                  ),
                ),
              );
            },
            child: buildSlidableChild(
                Icons.no_accounts, 'Block \n Patient', context),
          ),
        ] else if (showUnblockAction && !fromDialog) ...[
          CustomSlidableAction(
              autoClose: true,
              backgroundColor:
                  Provider.of<ColorNotifier>(context, listen: false)
                      .selectedColor,
              foregroundColor: Colors.white,
              onPressed: (BuildContext context) {
                if (widget.clearDataBeforeNavigatingtoBlock != null) {
                  widget.clearDataBeforeNavigatingtoBlock!();
                }
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => PatientBlockScreen(
                      user: widget.user,
                      patient: widget,
                      showblockscreen: false,
                      showunblockscreen: true,
                      // pass required arguments here if needed
                    ),
                  ),
                );
              },
              child: buildSlidableChild(
                  Icons.person_add, 'UnBlock \n Patient', context)),
        ],

        if (widget.showBillingIndicator == true &&
            !fromDialog &&
            (widget.hopapatientblocking ?? 0) == 0)
          CustomSlidableAction(
            autoClose: true,
            backgroundColor: Provider.of<ColorNotifier>(context, listen: false)
                .selectedColor,
            foregroundColor: Colors.white,
            onPressed: (BuildContext context) {
              if (!fromDialog &&
                  widget.patienttype == "OP" &&
                  widget.patientbill != null) {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => PreviousBillingPage(
                      whichScreen: widget.whichScreen,
                      patient: widget.patientbill!,
                      availableRights: widget.availableRights,
                      user: widget.user,
                      initialTabName: widget.whichScreen == 'OP_Billing'
                          ? 'Outpatient'
                          : '',
                    ),
                  ),
                );
              }

              if (!fromDialog &&
                  widget.patienttype == "IP" &&
                  widget.ippatientbill != null) {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => IPPreviousBillingPage(
                      whichscreen: widget.whichScreen,
                      patient: widget.ippatientbill!,
                      availableRights: widget.availableRights,
                      user: widget.user,
                      footerPassingCode: widget.whichScreen == 'IpConsultation'
                          ? ScreenCodes.ipConsultation
                          : ScreenCodes.requisition,
                      initialTabName: widget.whichScreen == 'IpBilling'
                          ? 'Requisition'
                          : widget.whichScreen == 'IpConsultation'
                              ? 'IP Consultation'
                              : '',
                    ),
                  ),
                );
              }
            },
            child:
                buildSlidableChild(Icons.receipt, 'Previous \n Bills', context),
          ),

        if (widget.navigatetoscreens == true &&
            !fromDialog &&
            (widget.hopapatientblocking ?? 0) == 0)
          CustomSlidableAction(
              autoClose: true,
              backgroundColor:
                  Provider.of<ColorNotifier>(context, listen: false)
                      .selectedColor,
              foregroundColor: Colors.white,
              onPressed: (BuildContext context) {
                if (widget.onslide1 != null) {
                  widget.onslide1!();
                }

                // here shows where to navigate
              },
              child: buildSlidableChild(
                  FontAwesomeIcons.reply, widget.message ?? 'Search', context)),
        //showpatintdetails only comes in registrations
        if (widget.showpatientdetails == true &&
            (widget.hopapatientblocking ?? 0) == 0)
          CustomSlidableAction(
            autoClose: true,
            backgroundColor: Provider.of<ColorNotifier>(context, listen: false)
                .selectedColor,
            foregroundColor: Colors.white,
            onPressed: (BuildContext context) {
              if (widget.onslide2 != null) {
                widget.onslide2!();
              }
            },
            child: buildSlidableChild(
                FontAwesomeIcons.hospitalUser, 'Patient \n History', context),
          ),

        if (widget.showpatienteditdetails == true &&
            !fromDialog &&
            (widget.hopapatientblocking ?? 0) == 0)
          CustomSlidableAction(
            autoClose: true,
            backgroundColor: Provider.of<ColorNotifier>(context, listen: false)
                .selectedColor,
            foregroundColor: Colors.white,
            onPressed: (BuildContext context) {
              Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                      builder: (context) => PatientRegistrationPage(
                            user: widget.user,
                            availableRights: const [],
                            phonenumberfromadv: widget.phone,
                            hopapatient: widget.hopapatint,
                            comeBackForRebooking: {
                              "ScreenName": widget.whichScreen,
                              "patientId": widget.patientId,
                              "ShowButton": true
                            },
                          )));
            },
            child: buildSlidableChild(
                Icons.edit_square, 'Edit \n Details', context),
          ),

        if (widget.goToPhoneBooking == true &&
            !fromDialog &&
            (widget.hopapatientblocking ?? 0) == 0)
          CustomSlidableAction(
            autoClose: true,
            backgroundColor: Provider.of<ColorNotifier>(context, listen: false)
                .selectedColor,
            foregroundColor: Colors.white,
            onPressed: (BuildContext context) {
              Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                      builder: (context) => PhoneBookingScreen(
                            user: widget.user,
                            availableRights: const [],
                            patientNo: widget.patientId,
                          )));
            },
            child: buildSlidableChild(
                Icons.phone, 'Phone \n Appointment', context),
          ),

        if (widget.showBedEntryPass == true &&
            !fromDialog &&
            (widget.hopapatientblocking ?? 0) == 0)
          CustomSlidableAction(
              autoClose: true,
              backgroundColor:
                  Provider.of<ColorNotifier>(context, listen: false)
                      .selectedColor,
              foregroundColor: Colors.white,
              onPressed: (_) async {
                final entryPassController = EntryPassController();

                final fetchedPassData =
                    await entryPassController.fetchPassData(context);

                //if (!mounted) return;

                if (fetchedPassData == null) return;

                final List<Map<String, dynamic>> passingData =
                    (fetchedPassData['data']?['data'] as List<dynamic>?)
                            ?.cast<Map<String, dynamic>>() ??
                        [];

                openEntryPassDialogue(
                    context: context,
                    screenWidth: screenWidth,
                    fetchedDataList: passingData,
                    patient: widget,
                    user: widget.user,
                    sectiondata: sectiondata,
                    finanacialyeardata: finanacialyeardata);
              },
              child: buildSlidableChild(
                  FontAwesomeIcons.personBooth, 'Emergency \n Pass', context)),

        if (widget.showpatientdetails == true &&
            (widget.hopapatientblocking ?? 0) == 0 &&
            (widget.whichScreen == 'OP_Billing' ||
                widget.whichScreen == 'IpBilling'))
          CustomSlidableAction(
            autoClose: true,
            backgroundColor: Provider.of<ColorNotifier>(context, listen: false)
                .selectedColor,
            foregroundColor: Colors.white,
            onPressed: (BuildContext context) {
              if (widget.onslide2 != null) {
                widget.onslide2!();
              }
            },
            child: buildSlidableChild(
                FontAwesomeIcons.hospitalUser, 'Patient \n History', context),
          ),

        if (widget.showReportOption == true &&
            (widget.hopapatientblocking ?? 0) == 0 &&
            (widget.whichScreen == 'OP_Billing' ||
                widget.whichScreen == 'IpBilling'))
          CustomSlidableAction(
            autoClose: true,
            backgroundColor: Provider.of<ColorNotifier>(context, listen: false)
                .selectedColor,
            foregroundColor: Colors.white,
            onPressed: (BuildContext context) {
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => OpipCommonReportScreen(
                          user: widget.user,
                          patient: widget,
                        )),
              );
            },
            child: buildSlidableChild(MdiIcons.fileChart, 'Report', context),
          ),

        if (widget.showPatientLinking == true &&
            !fromDialog &&
            widget.whichScreen == 'Booking_Screen' &&
            (widget.hopapatientblocking ?? 0) == 0)
          CustomSlidableAction(
            autoClose: true,
            backgroundColor:
                Provider.of<ColorNotifier>(pageContext, listen: false)
                    .selectedColor,
            foregroundColor: Colors.white,
            onPressed: (_) async {
              final patientID = int.tryParse(widget.patientId ?? '');

              final linkedPatients =
                  await PatientAlreadyLinkedCheckCtrl().fetchLinkedDetails(
                pageContext,
                patientID ?? 0,
                sectiondata,
              );
              if (linkedPatients == null) {
                return;
              }
              if (!pageContext.mounted) return;
              if (linkedPatients.isNotEmpty) {
                openAlreadyLinkingBottomsheet(
                  context: pageContext,
                  showBlockScreen: widget.showblockscreen,
                  showPatientInfo: widget.showpatintinfo,
                  showUnblockScreen: widget.showunblockscreen,
                  showpatientHistory: widget.showpatientdetails ?? false,
                  user: widget.user,
                  patientData: linkedPatients.first,
                );
                return;
              }
              // API success but no linked patient found
              openLinkingBottomsheet(
                  context: pageContext,
                  showBlockScreen: widget.showblockscreen,
                  showPatientInfo: widget.showpatintinfo,
                  showUnblockScreen: widget.showunblockscreen,
                  showpatientHistory: widget.showpatientdetails ?? false,
                  user: widget.user,
                  hosuHospital: sectiondata,
                  patientID: widget.patientId,
                  widget: widget);
              return;
            },
            child: buildSlidableChild(
                Icons.add_link_outlined, 'Patient Linking', context),
          ),

        if (!fromDialog && widget.showCFrom == true &&
            widget.whichScreen == 'Booking_Screen' &&
            (widget.hopapatientblocking ?? 0) == 0)
          CustomSlidableAction(
            autoClose: true,
            backgroundColor:
                Provider.of<ColorNotifier>(pageContext, listen: false)
                    .selectedColor,
            foregroundColor: Colors.white,
            onPressed: (_) async {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => Cform(
                            user: widget.user,
                            patientCard: widget,
                          )));
            },
            child: buildSlidableChild(Icons.receipt, 'C-Form', context),
          ),
      ],
    );
  }
  return null;
}
