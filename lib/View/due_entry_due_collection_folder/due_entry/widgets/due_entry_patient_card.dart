import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/Cards/Patient_Card/Patient_BookingCard.dart';
import 'package:homes/Models/Due_Models/Due_Search_Model.dart';
import 'package:homes/Models/Login_Screen_Model.dart';

class DueEntryPatientCard extends StatelessWidget {
  final LoginModel user;
  final PatientDetail? patientSearchedDetails;
  final VoidCallback clearDatas;
  final bool showBlockScreen;
  final bool showUnBlockScreen;
  final bool showPatientInfo;
  const DueEntryPatientCard({
    super.key,
    required this.user,
    required this.patientSearchedDetails,
    required this.clearDatas,
    required this.showBlockScreen,
    required this.showUnBlockScreen,
    required this.showPatientInfo,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 6,right: 6,bottom: 8),
      child: PatientCard(
        showReportOption: false,
        showCreditIndicator: false,
        showBillingIndicator: false,
        clearDataBeforeNavigatingtoBlock: () {
          clearDatas();
        },
        showendactionpane: (showBlockScreen || showUnBlockScreen
            // || showpreviousbill
            ),
        showedgecoloronrightside: (showBlockScreen || showUnBlockScreen
            // || showpreviousbill
            ),
        showblockscreen: showBlockScreen,
        showunblockscreen: showUnBlockScreen,
        showPatientBlockScreen: (showBlockScreen || showUnBlockScreen),
        whichScreen: 'DueEntry',
        goToBookingNotPatientInfo: false,
        consultationcancellation: false,
        enablebookingfrombottomsheet: false,
        showstartaction: true,
        showleftsideedgecolor: true,
        forbedscreensize: false,
        showpatintinfo: showPatientInfo,
      
        showpatienteditdetails: false,
        dobNotDefinedCloseDialogue: () {
          clearDatas();
        },
        showrighticon: false,
        patienttype: 'IP',
        // jsonData: _searchPatientData![0].consultationdetails,
        // admissionData: _searchPatientData![0].admissiondetails,
        // bookingData: _searchPatientData![0].bookingdetails,
        bookdoctorfromanotherscreen: false,
       // lastvisiteddate: patientSearchedDetails.last,
        user: user,
        //ippatientbill: _searchPatientData![0],
        name: patientSearchedDetails?.patientName ?? '',
        postoffice: patientSearchedDetails?.postOffice ?? '',
        age: patientSearchedDetails?.age.toString(),
       // discardstatus: patientSearchedDetails.discardmessage.toString(),
        sex: patientSearchedDetails?.sex?.toLowerCase() == 'm'
            ? 'Male'
            : patientSearchedDetails?.sex?.toLowerCase() == 'f'
                ? 'Female'
                : '',
        phone: patientSearchedDetails?.mobileNo ?? '',
        //image: patientSearchedDetails?.image ?? '',
        hopapatint: patientSearchedDetails?.hopapatient ?? 0,
        patientId: patientSearchedDetails?.patientNo.toString(),
        houseName: patientSearchedDetails?.houseName ?? '',
        userId: patientSearchedDetails?.patientNo ?? 0, //check later
        admittedconsultant: patientSearchedDetails?.admittedConsultantName ?? '',
        hopapatientblocking: patientSearchedDetails?.hopapatientBlocking,
        inpatientno: patientSearchedDetails?.inpatient ?? 0,
        bednumber: patientSearchedDetails?.bedNumber ?? '',
        admittedate: patientSearchedDetails?.admittedDate ?? '',

        // lastvisistconsultantname: patientSearchedDetails?.lastvisistconsultantname ?? '',
        // concession: patientSearchedDetails?.concessioncompany ?? '',
        // credit: patientSearchedDetails?.creditcompany ?? '',
        // creditcolor: patientSearchedDetails?.creditcolor ?? '',
        // concessioncolor: patientSearchedDetails?.concessioncolor ?? '',
        // admittedstatus: patientSearchedDetails?.admittedStatus ?? 0,
        // admittedstatuscolor: patientSearchedDetails?.admittedstatuscolor ?? '',
        // mlcstatus: patientSearchedDetails?.mlcstatus ?? 0,
        // mlcstatuscolor: patientSearchedDetails?.mlcstatuscolor ?? '',
        // wardnumber: patientSearchedDetails?.wardnumber ?? '',
        // patientBlockDetails: patientSearchedDetails?.patientBlockingDetails,
      ),
    );
  }
}
