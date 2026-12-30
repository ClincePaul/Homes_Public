import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/Cards/Patient_Card/Patient_BookingCard.dart';
import 'package:homes/Models/IP_Billing_Models/IP_Patient_Card_Model.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/Models/OP_BillScreen_Models/Patient_Bill_Card_Model.dart';

Widget showPatientCardOpIp({
  InpatientCardModel? ipPatientData,
  PatientBillingCardModel? opPatientData,
  required LoginModel user, // whatever user object your card needs
  required String patientType,
  required VoidCallback clearAfterBlock,
  required bool showpatientHistory,
  required bool showPatientInfo,
  required bool showBlockScreen,
  required bool showUnblockScreen,
  required String whichScreen,
  required VoidCallback dobNotDefinedCloseDialogue,
  bool? showeditdetails,
}) {
  if (patientType == 'OP' && opPatientData != null) {
    return PatientCard(
      clearDataBeforeNavigatingtoBlock: () {
        clearAfterBlock.call();
      },
      user: user,
      hopapatint: opPatientData.hoPaPatient ?? 0,
      showstartaction: true,
      showpatienteditdetails: showeditdetails ?? false,
      forbedscreensize: false,
      bookdoctorfromanotherscreen: false,
      showleftsideedgecolor: true,
      enablebookingfrombottomsheet: false,
      consultationcancellation: false,
      goToBookingNotPatientInfo: false,
      whichScreen:whichScreen,
      showCreditIndicator: showpatientHistory,
      showpatintinfo: showPatientInfo,
      showblockscreen: showBlockScreen,
      showunblockscreen: showUnblockScreen,
      showPatientBlockScreen: (showBlockScreen || showUnblockScreen),
      showedgecoloronrightside: (showBlockScreen || showUnblockScreen),
//conect this below part with footer------------------------------------------------------
      showendactionpane: (showBlockScreen || showUnblockScreen),
      //     showBillingIndicator: showpreviousbills,

//----------------------------------------------------------------------------------------
      name: opPatientData.patientName ?? '',
      admissionData: opPatientData.admissiondetails,
      jsonData: opPatientData.consultationdetails,
      bookingData: opPatientData.bookingdetails,
      image: opPatientData.image,
      showrighticon: false,
      patientbill: opPatientData,
      age: opPatientData.fullage,
      discardstatus: opPatientData.discardmessage ?? '',

      sex: opPatientData.sex?.toLowerCase() == 'm'
          ? 'Male'
          : opPatientData.sex?.toLowerCase() == 'f'
              ? 'Female'
              : '',

      phone: opPatientData.mobileNo,
      patientId: opPatientData.patientNo.toString(),

      houseName: opPatientData.houseName ?? '',
      userId: opPatientData.patientNo ?? 0,
      postoffice: opPatientData.postoffice ?? '',

      lastvisiteddate: opPatientData.lastvisitdate,

      lastvisistconsultantname: opPatientData.lastvisistconsultantname ?? '',
      concession: opPatientData.concession ?? '',
      credit: opPatientData.credit ?? '',
      creditcolor: opPatientData.creditcolor ?? '',
      concessioncolor: opPatientData.concessioncolor ?? '',
      admittedstatus: opPatientData.admittedstatus ?? 0,
      admittedstatuscolor: opPatientData.admittedstatuscolor ?? '',
      inpatientno: opPatientData.inpatientno ?? 0,
      mlcstatus: opPatientData.mlcstatus ?? 0,
      mlcstatuscolor: opPatientData.mlcstatuscolor ?? '',
      bednumber: opPatientData.bednumber ?? '',
      wardnumber: opPatientData.wardnumber ?? '',
      admittedate: opPatientData.admittedate,
      admittedconsultant: opPatientData.admittedconsultant,
      hopapatientblocking: opPatientData.hopapatientblocking,
      patientBlockDetails: opPatientData.patientBlockingDetails,
      dobNotDefinedCloseDialogue: () {
        dobNotDefinedCloseDialogue();
      },
    );
  } else if (patientType == 'IP' && ipPatientData != null) {
    return PatientCard(
      clearDataBeforeNavigatingtoBlock: () {
        clearAfterBlock.call();
      },
      showCreditIndicator: showpatientHistory,
      showpatintinfo: showPatientInfo,
      showblockscreen: showBlockScreen,
      showunblockscreen: showUnblockScreen,
      showPatientBlockScreen: (showBlockScreen || showUnblockScreen),

//-------------conect this below part with footer------------------------------------------------
      showendactionpane: (showBlockScreen || showUnblockScreen),
      showedgecoloronrightside: (showBlockScreen || showUnblockScreen),

      //showBillingIndicator: showpreviousbill,
//-----------------------------------------------------------------------------------------------------
      whichScreen: whichScreen,
      goToBookingNotPatientInfo: false,
      consultationcancellation: false,
      enablebookingfrombottomsheet: false,
      showstartaction: true,
      showleftsideedgecolor: true,
      forbedscreensize: false,
      showpatienteditdetails: false,
      showrighticon: false,
      patienttype: 'IP',
      ippatientbill:ipPatientData,
      jsonData: ipPatientData.consultationdetails,
      admissionData: ipPatientData.admissiondetails,
      bookingData: ipPatientData.bookingdetails,
      bookdoctorfromanotherscreen: true,
      lastvisiteddate: ipPatientData.lastvisitdate,
      user: user,
      name: ipPatientData.patientname ?? '',
      postoffice: ipPatientData.postoffice,
      age: ipPatientData.age.toString(),
      discardstatus: ipPatientData.discardmessage.toString(),
      sex: ipPatientData.sex?.toLowerCase() == 'm'
          ? 'Male'
          : ipPatientData.sex?.toLowerCase() == 'f'
              ? 'Female'
              : '',
      phone: ipPatientData.mobileno ?? '',
      image: ipPatientData.image,
      hopapatint: ipPatientData.hopapatient ?? 0,
      patientId: ipPatientData.patientno.toString(),
      houseName: ipPatientData.housename ?? '',
      userId: ipPatientData.patientno ?? 0,

      lastvisistconsultantname: ipPatientData.lastvisistconsultantname ?? '',
      concession: ipPatientData.concessioncompany ?? '',
      credit: ipPatientData.creditcompany ?? '',
      creditcolor: ipPatientData.creditcolor ?? '',
      concessioncolor: ipPatientData.concessioncolor ?? '',
      admittedstatus: ipPatientData.admittedstatus ?? 0,
      admittedstatuscolor: ipPatientData.admittedstatuscolor ?? '',
      inpatientno: ipPatientData.inpatientno ?? 0,
      mlcstatus: ipPatientData.mlcstatus ?? 0,
      mlcstatuscolor: ipPatientData.mlcstatuscolor ?? '',
      bednumber: ipPatientData.bednumber ?? '',
      wardnumber: ipPatientData.wardnumber ?? '',
      admittedate: ipPatientData.admitteddate ?? '',
      admittedconsultant: ipPatientData.admittedconsultant ?? '',
      hopapatientblocking: ipPatientData.hopapatientblocking,
      patientBlockDetails: ipPatientData.patientBlockingDetails,
      dobNotDefinedCloseDialogue: () {
        dobNotDefinedCloseDialogue();
      },
    );
  } else {
    return const SizedBox(); // or EmptyWidget
  }
}
