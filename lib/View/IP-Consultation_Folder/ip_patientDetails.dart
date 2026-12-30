import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:homes/Controllers/Booking_Screen_Controllers/Doctor_List_Controllers.dart';
import 'package:homes/Global_Widgets/Cards/Patient_Card/Patient_BookingCard.dart';
import 'package:homes/Global_Widgets/CircularProgressindicators/Square_Shape_Bubble.dart';
import 'package:homes/Global_Widgets/Custom_TextFields/Custom_Textfield.dart';
import 'package:homes/Global_Widgets/Emptywidget.dart';
import 'package:homes/Models/IP_Billing_Models/IP_Patient_Card_Model.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/View/appointment_folder/Common_methods.dart';
import 'package:homes/constants/color_consts.dart';
import 'package:homes/View/AdvanceSearch_Folder/Quick_Search/doctors_bottom_sheet.dart';

Widget buildPatientSection({
  required BuildContext context,
  required InpatientCardModel? searchPatientData,
  required String searchValue,
  required bool isloading,
  required LoginModel user,
  required Function(int hosuconsultant) doctorSelected,
  required TextEditingController consultantController,
  required TextEditingController remarksController,
  required Map<String, dynamic> patientCardsAllowance,
  required VoidCallback blockScreenClicked,
}) {
  const TextStyle labelStyle = TextStyle(
      fontSize: 11, color: Color(0xFF455A64), fontWeight: FontWeight.bold);

  final data = searchPatientData;

  final doctorlistcontroller = DoctorListController();

  void callDoctorsList(bool showConsultants) async {
    final result = await doctorlistcontroller.doctorCards();

    if (result != null &&
        result.data.allDoctorList.isNotEmpty &&
        showConsultants) {
      openDoctorsBottomSheet(
        context: context,
        doctors: result.data.allDoctorList,
        user: user,
        showConsultants: true,
        onSelected: (doctorName, hosuDoctor) {
          consultantController.text = doctorName;
          doctorSelected(hosuDoctor);
        },
      );
    }
  }

  if (searchValue.isEmpty) {
    return SizedBox(
      height: 520,
      width: double.infinity,
      child: Center(
        child: showemptywidget(
          'Enter InPatient ID',
          FontAwesomeIcons.bedPulse,
          'Search for a InPatient to start',
        ),
      ),
    );
  }

  if (isloading) {
    return const SizedBox(
      height: 520,
      child: Center(child: CustomProgressIndicator()),
    );
  }

  if (data == null) {
    return SizedBox(
      height: 520,
      width: double.infinity,
      child: Center(
        child: showemptywidget(
          'No InPatient found',
          FontAwesomeIcons.exclamationTriangle,
          'No InPatient record found with this ID',
        ),
      ),
    );
  }

  // Helper to get gender string
  String gender = '';
  if (data.sex?.toLowerCase() == 'm') {
    gender = 'Male';
  } else if (data.sex?.toLowerCase() == 'f') {
    gender = 'Female';
  }

  // Main patient card + block indicator
  return Column(
    children: [
      PatientCard(
        dobNotDefinedCloseDialogue: () {
          blockScreenClicked();
        },
        clearDataBeforeNavigatingtoBlock: () {
          blockScreenClicked();
        },
        showendactionpane: (patientCardsAllowance['showblockscreen'] ||
            patientCardsAllowance['showunblockscreen'] ||
            patientCardsAllowance['showpreviousbill']),
        showedgecoloronrightside: (patientCardsAllowance['showblockscreen'] ||
            patientCardsAllowance['showunblockscreen'] ||
            patientCardsAllowance['showpreviousbill']),
        showblockscreen: patientCardsAllowance['showblockscreen'],
        showunblockscreen: patientCardsAllowance['showunblockscreen'],
        showPatientBlockScreen: (patientCardsAllowance['showblockscreen'] ||
            patientCardsAllowance['showunblockscreen']),
        consultationcancellation: false,
        enablebookingfrombottomsheet: false,
        showpatintinfo: patientCardsAllowance['showpatientinfo'],
        showCreditIndicator: patientCardsAllowance['showpatienthistory'],
        showBillingIndicator: patientCardsAllowance['showpreviousbill'],
        whichScreen: 'IpConsultation',
        goToBookingNotPatientInfo: false,
        showstartaction: true,
        showleftsideedgecolor: true,
        forbedscreensize: false,
        showpatienteditdetails: patientCardsAllowance['showeditdetails'],
        showrighticon: false,
        patienttype: 'IP',
        jsonData: data.consultationdetails,
        admissionData: data.admissiondetails,
        bookingData: data.bookingdetails,
        bookdoctorfromanotherscreen: true,
        lastvisiteddate: data.lastvisitdate,
        user: user,
        ippatientbill: data,
        name: data.patientname ?? '',
        postoffice: data.postoffice,
        age: data.age.toString(),
        discardstatus: data.discardmessage.toString(),
        sex: gender,
        phone: data.mobileno ?? '',
        image: data.image,
        hopapatint: data.hopapatient ?? 0,
        patientId: data.patientno.toString(),
        houseName: data.housename ?? '',
        userId: data.patientno ?? 0,
        lastvisistconsultantname: data.lastvisistconsultantname ?? '',
        concession: data.concessioncompany ?? '',
        credit: data.creditcompany ?? '',
        creditcolor: data.creditcolor ?? '',
        concessioncolor: data.concessioncolor ?? '',
        admittedstatus: data.admittedstatus ?? 0,
        admittedstatuscolor: data.admittedstatuscolor ?? '',
        inpatientno: data.inpatientno ?? 0,
        mlcstatus: data.mlcstatus ?? 0,
        mlcstatuscolor: data.mlcstatuscolor ?? '',
        bednumber: data.bednumber ?? '',
        wardnumber: data.wardnumber ?? '',
        admittedate: data.admitteddate ?? '',
        admittedconsultant: data.admittedconsultant ?? '',
        hopapatientblocking: data.hopapatientblocking,
        patientBlockDetails: data.patientBlockingDetails,
        billCategory: data.billCategory,
        bedCategory: data.bedCategory,
      ),

      // Blocked / Unblocked indicator
      if ((data.hopapatientblocking ?? 0) == 0) ...[
        // Column(
        //   mainAxisAlignment: MainAxisAlignment.start,
        //   crossAxisAlignment: CrossAxisAlignment.start,
        //   children: [
        //     const SizedBox(
        //       height: 12,
        //     ),
        //     RichText(
        //       text: const TextSpan(
        //         text: 'Consultant ',
        //         style: labelStyle,
        //         children: [
        //           TextSpan(
        //             text: '*',
        //             style: TextStyle(
        //               color: Colors.red,
        //               fontWeight: FontWeight.bold,
        //             ),
        //           ),
        //         ],
        //       ),
        //     ),
        //     const SizedBox(
        //       height: 5,
        //     ),
        //     CustomTextField(
        //       isRequired: true,
        //       label: 'Consultant ',
        //       controller: consultantController,
        //       prefixIcon: FontAwesomeIcons.userDoctor,
        //       prefixiconcolor: ColorConstants.brightRed,
        //       suffixIcon: const Icon(
        //         Icons.arrow_drop_down,
        //         size: 24,
        //       ),
        //       readOnly: true,
        //       onTap: () {
        //         callDoctorsList(true);
        //       },
        //     ),
        //   ],
        // )
        const SizedBox(
          height: 15,
        ),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  RichText(
                    text: const TextSpan(
                      text: 'Consultant ',
                      style: labelStyle,
                      children: [
                        TextSpan(
                          text: '*',
                          style: TextStyle(
                            color: Colors.red,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 5),
                  CustomTextField(
                    height: 37,
                    isRequired: true,
                    label: 'Consultant ',
                    controller: consultantController,
                    prefixIcon: FontAwesomeIcons.userDoctor,
                    prefixiconcolor: ColorConstants.brightRed,
                    suffixIcon: const Icon(
                      Icons.arrow_drop_down,
                      size: 24,
                    ),
                    readOnly: true,
                    onTap: () {
                      callDoctorsList(true);
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Remarks',
                    style: labelStyle,
                  ),
                  const SizedBox(height: 5),
                  // Remarks TextField
                  CustomTextField(
                    height: 37,
                    label: 'Remarks',
                    controller: remarksController,
                    prefixIcon: Icons.message,
                    readOnly: false,
                  ),
                ],
              ),
            ),
          ],
        )
      ] else ...[
        const SizedBox(
          height: 50,
        ),
        const SizedBox(
          height: 150,
          child: EmptyWidget(
            message:
                ' This patient is currently blocked. \n Please unblock to continue',
            messageTextColor: Color.fromARGB(255, 250, 120, 120),
            color: Color(0xFFE57373),
            main: 'Blocked patient',
            mainTextColor: Color(0xFFD32F2F),
            icon: Icons.no_accounts,
            iconsize: 48,
          ),
        ),
      ]
    ],
  );
}
