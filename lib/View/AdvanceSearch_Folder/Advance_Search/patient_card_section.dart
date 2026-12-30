import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/Cards/Doctor_Card/Doctortile.dart';
import 'package:homes/Global_Widgets/Cards/Patient_Card/Patient_BookingCard.dart';
import 'package:homes/Global_Widgets/Cards/investigations_card/investigation_card.dart';
import 'package:homes/Global_Widgets/CircularProgressindicators/Square_Shape_Bubble.dart';
import 'package:homes/Global_Widgets/IP_Billing_States/IP_Bill_State.dart';
import 'package:homes/Global_Widgets/OP_Billing_States/Billing_States.dart';
import 'package:homes/Models/AdvanceSearch_Models/AdvanceSearch_Result_Model.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/View/IP-Consultation_Folder/ip_consultation_screen.dart';
import 'package:homes/View/IPBilling_Folder/IP_Billing_Screen.dart';
import 'package:homes/View/OP_Billing_Folder/OP_Billing_Screen.dart';
import 'package:homes/View/Phone_Booking_folder/phone_booking_screen.dart';
import 'package:homes/View/appointment_folder/Booking_Screen.dart';
import 'package:provider/provider.dart';

Widget buildPatientCard({
  required SearchCardModel item,
  required BuildContext context,
  required bool isSmallScreen,
  required double screenWidth,
  required bool slide_patient_details_in_bottomsheet,
  bool? nofunction = false,
  required LoginModel user,
  required bool enableeditdetail,
  required bool showblockscreen,
  required bool showunblockscreen,
  required bool showpatienthistory,
  required bool showpatientinfo,
  required bool neednavigate,
  required String messages,
  required String searchType,
  required bool opbill,
  required bool ipbill,
  required bool searchonbooking,
  required bool showPhoneTokensInsteadOfAllTokens,
  required bool searchFromIpConsultation,
  required VoidCallback onSlideTwo,
  required VoidCallback clearDataBeforeNavigatingtoBlock,
  required String loadingCardId,
}) {
 
  final Map<String, String?> expandedMap = {
    for (var e in item.expandedContent) e.expandLabel: e.expandData
  };
  String? doctorName = expandedMap['Consultant Name'];

  List<Map<String, dynamic>> patientBlockDetails = [];
  final int hopaPatientBlocking =
      int.tryParse(expandedMap['hopapatientblocking'] ?? '') ?? 0;

  if (hopaPatientBlocking > 0) {
    patientBlockDetails.add({
      "hopapatientblockingcode": int.tryParse(
          expandedMap['hopapatientblockingcode']?.toString() ?? ''),
      "blockingnaturename": expandedMap['blockingnaturename']?.toString(),
      "blocktype": expandedMap['blocktype']?.toString(),
      "blockreason": expandedMap['blockreason']?.toString(),
      "blockentryuseridname": expandedMap['blockentryuseridname']?.toString(),
      "blockentrydate": expandedMap['blockentrydate']?.toString(),
    });
  }

  return Stack(
    children: [
      if (searchType == 'patient search') ...[
        PatientCard(
          clearDataBeforeNavigatingtoBlock: () {
            clearDataBeforeNavigatingtoBlock();
          },
          showendactionpane: (enableeditdetail ||
              neednavigate ||
              showblockscreen ||
              showunblockscreen),
          showedgecoloronrightside: (enableeditdetail ||
              neednavigate ||
              showblockscreen ||
              showunblockscreen),
          showblockscreen: showblockscreen,
          showunblockscreen: showunblockscreen,
          showPatientBlockScreen: (showblockscreen || showunblockscreen),
          whichScreen: 'Advance_Search',
          goToBookingNotPatientInfo: false,
          consultationcancellation: false,
          enablebookingfrombottomsheet: false,
          showleftsideedgecolor: true,
          showstartaction: true,
          forbedscreensize: false,
          showCreditIndicator: (slide_patient_details_in_bottomsheet == true &&
                  showpatienthistory == true)
              ? true
              : false, // check if booking didnt work
          bookdoctorfromanotherscreen:
              slide_patient_details_in_bottomsheet, // check if booking didnt work
          showpatintinfo: showpatientinfo,
          needelevation: 0.0,
          borderColor: Colors.blueGrey.shade200,
          advancesearchslideaction:
              ((enableeditdetail == true) || neednavigate == true)
                  ? true
                  : false,
          // showpatientdetails: showeditdetails,
          navigatetoscreens:
              neednavigate, // for going back to booking or op or ip
          onslide1: () {
            String? patientNo = item.expandedContent
                .firstWhere((expanded) => expanded.expandLabel == "patientno")
                .expandData;

            // Store the patient number in the global variable

            if (opbill == false &&
                ipbill == true &&
                searchonbooking == false &&
                showPhoneTokensInsteadOfAllTokens == false) {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => ChangeNotifierProvider(
                    create: (_) => IPBillingState(),
                    child: IpbillingScreen(user: user, patientId: patientNo),
                  ),
                ),
              );
            } else if (opbill ==
                    false && //=====> on this when you wnat navigation
                ipbill == false &&
                searchonbooking == true &&
                showPhoneTokensInsteadOfAllTokens == false) {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => PatientBookingScreen(
                    user: user,
                    patientNo: patientNo,
                    doctorName: doctorName,
                    availableRights: const [],
                  ),
                ),
              );
            } else if (opbill == true &&
                ipbill == false &&
                searchonbooking == false &&
                showPhoneTokensInsteadOfAllTokens == false) {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => ChangeNotifierProvider(
                    create: (_) => BillingState(),
                    child: OPBillingScreen(user: user, patientId: patientNo),
                  ),
                ),
              );
            } else if (opbill == false &&
                ipbill == false &&
                searchonbooking == false &&
                showPhoneTokensInsteadOfAllTokens == true) {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => PhoneBookingScreen(
                    user: user,
                    patientNo: patientNo,
                    doctorName: doctorName,
                    availableRights: const [],
                  ),
                ),
              );
            } else if (opbill ==
                    false && //=====> on this when you wnat navigation
                ipbill == false &&
                searchonbooking == false &&
                showPhoneTokensInsteadOfAllTokens == false &&
                searchFromIpConsultation == true) {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => IpConsultationScreen(
                    user: user,
                    patientID: patientNo,
                    availableRights: const [],
                  ),
                ),
              );
            }
            // Navigator.pop(context,patientNo);
          },

          onslide2: () {
            if (nofunction == false) {
              onSlideTwo();
            }
          },

          showpatienteditdetails: enableeditdetail,
          message: messages,
          user: user,
          name: expandedMap['patientname'],
          patientId: expandedMap['patientno'],
          image: item.imageUrl,
          houseName: expandedMap['House Name'],
          sex: item.description == 'M' ? 'Male' : 'Female',
          postoffice: expandedMap['Postoffice'],
          age: expandedMap['age'],
          phone: expandedMap['Mobile No'],
          lastvisiteddate: expandedMap['Lastvisitdate'],
          hopapatint: int.tryParse(expandedMap['hopapatient'] ?? '0') ?? 0,
          lastvisistconsultantname: expandedMap['lastvisistconsultantname'],
          concession: expandedMap['concession'],
          credit: expandedMap['credit'],
          creditcolor: expandedMap['creditcolor'],
          concessioncolor: expandedMap['concessioncolor'],
          admittedstatus: int.tryParse(expandedMap['admittedstatus'] ?? ''),
          admittedstatuscolor: expandedMap['admittedstatuscolor'],
          inpatientno: int.tryParse(expandedMap['inpatientno'] ?? ''),
          mlcstatus: int.tryParse(expandedMap['mlcstatus'] ?? ''),
          mlcstatuscolor: expandedMap['mlcstatuscolor'],
          bednumber: expandedMap['bednumber'],
          wardnumber: expandedMap['wardnumber'],
          admittedate: expandedMap['admittedate'],
          admittedconsultant: expandedMap['admittedconsultant'],
          hopapatientblocking: hopaPatientBlocking,
          patientBlockDetails:
              patientBlockDetails.isNotEmpty ? patientBlockDetails : null,
          //discardstatus: ,
        ),
      ] else if (searchType == 'doctor search') ...[
        DoctorTile(
          ShowTokenhistory: true,
          needEndSliding: true,
          fromadvancesearch: true,
          showinvestigationimage: false,
          booknow: false,
          name: expandedMap['consultantname'].toString(),
          hosuconsultant: int.tryParse(expandedMap['hosuconsultant'] ?? ''),
          clinicalUnit: expandedMap['clinicalunitname'].toString(),
          user: user,
          imageUrl: item.imageUrl,
          formerpatient: false,
          consultationremarks: expandedMap['consultationremarks']
              .toString(), //====> for removing status
          patientName: '',
          displayenglish: expandedMap['displayenglish'].toString(),
          experience: expandedMap['experience'].toString(),
          currenttoken: int.tryParse(expandedMap['currenttoken'] ?? ''),
          qualification: expandedMap['qualification'].toString(),

          gendergroupname: expandedMap['gendergroupname'].toString(),
          agecategory: expandedMap['agecategory'].toString(),
          opDays: (expandedMap['opDays'] as String?)
              ?.split(',')
              .map((e) => e.trim())
              .toList(),
          consultationdays: (expandedMap['consultationdays'] as String?)
              ?.split(',')
              .map((e) => e.trim())
              .toList(),
        )
      ] else if (searchType == 'investigation search') ...[
        InkWell(
          onTap: () {
            final selectedhosuinvestigation =
                int.tryParse(expandedMap['housuinvestigation'] ?? '') ?? 0;

            Navigator.pop(
              context,
              selectedhosuinvestigation,
            );
          },
          child: InvestigationSearchCard(
            investigationName: expandedMap['investigationname'].toString(),
            departmentName: expandedMap['departmentname'].toString(),
            subDepartmentName: expandedMap['subdepartmentname'].toString(),
            investigationId: expandedMap['housuinvestigation'].toString(),
            amount: expandedMap['investigationcharge']?.toString() ?? '',
            imagePath: null, // optional asset path
          ),
        )
      ],
      if (loadingCardId == item.id)
        Positioned.fill(
          child: Container(
            color: Colors.grey.withOpacity(0.3),
            child: const Center(
              child: CustomProgressIndicator(), // your custom loader
            ),
          ),
        ),
    ],
  );
}
