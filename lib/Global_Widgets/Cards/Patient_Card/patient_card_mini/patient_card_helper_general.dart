import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/Cards/Patient_Card/Patient_BookingCard.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/Models/Patient_Card_Model.dart';

Widget showPatientCardGeneral({
  required PatientCardModel patientData,
  required LoginModel user, // whatever user object your card needs
  required VoidCallback clearAfterBlock,
  required bool showpatientHistory,
  required bool showPatientInfo,
  bool? showBlockScreen,
  bool? showUnblockScreen,
  required String whichScreen,
  required bool showBedScreenSize,
  VoidCallback? gotoScreens,
  String? message,
  bool? navigatetoscreens
}) {
  final bool blockScreen = showBlockScreen ?? false;
  final bool unblockScreen = showUnblockScreen ?? false;
  final bool navigatetoscreen = navigatetoscreens ?? false;
  return PatientCard(
    clearDataBeforeNavigatingtoBlock: () {
      clearAfterBlock.call();
    },
    user: user,
    hopapatint: int.tryParse(patientData.hopapatientforappointmentchartOnly ?? '') ?? 0,
    showstartaction: true,
    showpatienteditdetails: false,
    forbedscreensize: showBedScreenSize,
    bookdoctorfromanotherscreen: false,
    showleftsideedgecolor: true,
    enablebookingfrombottomsheet: false,
    consultationcancellation: false,
    goToBookingNotPatientInfo: false,
    whichScreen: whichScreen,

    showCreditIndicator: showpatientHistory,
    showpatintinfo: showPatientInfo,
    showblockscreen: blockScreen,
    showunblockscreen: unblockScreen,
    showPatientBlockScreen: (blockScreen || unblockScreen),
    showedgecoloronrightside: (blockScreen || unblockScreen || navigatetoscreen),
//conect this below part with footer------------------------------------------------------
    showendactionpane: (blockScreen || unblockScreen || navigatetoscreen),
    //     showBillingIndicator: showpreviousbills,

//----------------------------------------------------------------------------------------
    name: patientData.patientName,
    admissionData: patientData.admissiondetails,
    jsonData: patientData.consultationdetails,
    bookingData: patientData.bookingdetails,
    image: patientData.imageUrl,
    showrighticon: false,
    borderColor: Colors.blueGrey.shade200,
    needelevation: 0,
    age: patientData.age,
    discardstatus: patientData.discardmessage ?? '',

    sex: patientData.gender.toLowerCase() == 'm'
        ? 'Male'
        : patientData.gender.toLowerCase() == 'f'
            ? 'Female'
            : '',

    phone: patientData.phoneNumber,
    patientId: patientData.pid.toString(),

    houseName: patientData.address ?? '',
    postoffice: patientData.postoffice ?? '',

    lastvisiteddate: patientData.lastvisiteddate,
    
    lastvisistconsultantname: patientData.lastvisistconsultantname ?? '',
    concession: patientData.concession ?? '',
    credit: patientData.credit ?? '',
    creditcolor: patientData.creditcolor ?? '',
    concessioncolor: patientData.concessioncolor ?? '',
    admittedstatus: patientData.admittedstatus ?? 0,
    admittedstatuscolor: patientData.admittedstatuscolor ?? '',
    inpatientno: patientData.inpatientno ?? 0,
    mlcstatus: patientData.mlcstatus ?? 0,
    mlcstatuscolor: patientData.mlcstatuscolor ?? '',
    bednumber: patientData.bednumber ?? '',
    wardnumber: patientData.wardnumber ?? '',
    admittedate: patientData.admittedate,
    admittedconsultant: patientData.admittedconsultant,
    hopapatientblocking: patientData.hopapatientblocking,
    patientBlockDetails: patientData.patientBlockingDetails,
    bookedby:patientData.bookedby,
    bookingremarks:patientData.bookingremarks,
    tokenNo: patientData.tokenNo,
    consultationtime: patientData.consultationTime,
    tokenColor: patientData.tokenColor,
    message:message,
    navigatetoscreens:navigatetoscreens,
    onslide1: () {
  if (gotoScreens != null) {
    gotoScreens();
  }
},
  );
}
