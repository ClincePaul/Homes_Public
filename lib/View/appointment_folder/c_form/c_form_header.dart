import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/Cards/Patient_Card/Patient_BookingCard.dart';
import 'package:homes/Models/Login_Screen_Model.dart';

class CFormHeader extends StatefulWidget {
  final LoginModel user;
  final PatientCard patientCard;

  const CFormHeader({super.key, required this.user, required this.patientCard});

  @override
  State<CFormHeader> createState() => _CFormHeaderState();
}

class _CFormHeaderState extends State<CFormHeader> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Text(
          'C-Form ',
          style: TextStyle(
              fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black87),
        ),
        Text(
          'Arrival Report of a Foreigner at the Hospital',
          style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Colors.grey.shade700),
        ),
        Padding(
            padding: const EdgeInsets.only(left: 8, right: 8, top: 12),
            child: PatientCard(
              clearDataBeforeNavigatingtoBlock: () {},
              user: widget.user,
              hopapatint: widget.patientCard.hopapatint,
              showstartaction: true,
              showpatienteditdetails: widget.patientCard.showpatienteditdetails,
              forbedscreensize: widget.patientCard.forbedscreensize,
              bookdoctorfromanotherscreen: false,
              showleftsideedgecolor: true,
              enablebookingfrombottomsheet: false,
              consultationcancellation: false,
              goToBookingNotPatientInfo: false,
              whichScreen: widget.patientCard.whichScreen,

              showCreditIndicator: widget.patientCard.showCreditIndicator,
              showpatintinfo: widget.patientCard.showpatintinfo,
              showblockscreen: false,
              showunblockscreen: false,
              showPatientBlockScreen: false,
              showedgecoloronrightside:
                  (widget.patientCard.navigatetoscreens ?? false),
              //conect this below part with footer------------------------------------------------------
              showendactionpane:
                  (widget.patientCard.navigatetoscreens ?? false),
              //----------------------------------------------------------------------------------------
              name: widget.patientCard.name,
              admissionData: widget.patientCard.admissionData,
              jsonData: widget.patientCard.jsonData,
              bookingData: widget.patientCard.bookingData,
              image: widget.patientCard.image,
              showrighticon: false,
              borderColor: Colors.blueGrey.shade200,
              needelevation: 0,
              age: widget.patientCard.age,
              discardstatus: widget.patientCard.discardstatus ?? '',
              sex: widget.patientCard.sex,
              phone: widget.patientCard.phone,
              patientId: widget.patientCard.patientId,
              houseName: widget.patientCard.houseName ?? '',
              postoffice: widget.patientCard.postoffice ?? '',
              lastvisiteddate: widget.patientCard.lastvisiteddate,
              lastvisistconsultantname:
                  widget.patientCard.lastvisistconsultantname ?? '',
              concession: widget.patientCard.concession ?? '',
              credit: widget.patientCard.credit ?? '',
              creditcolor: widget.patientCard.creditcolor ?? '',
              concessioncolor: widget.patientCard.concessioncolor ?? '',
              admittedstatus: widget.patientCard.admittedstatus ?? 0,
              admittedstatuscolor: widget.patientCard.admittedstatuscolor ?? '',
              inpatientno: widget.patientCard.inpatientno ?? 0,
              mlcstatus: widget.patientCard.mlcstatus ?? 0,
              mlcstatuscolor: widget.patientCard.mlcstatuscolor ?? '',
              bednumber: widget.patientCard.bednumber ?? '',
              wardnumber: widget.patientCard.wardnumber ?? '',
              admittedate: widget.patientCard.admittedate,
              admittedconsultant: widget.patientCard.admittedconsultant,
              hopapatientblocking: widget.patientCard.hopapatientblocking,
              patientBlockDetails: widget.patientCard.patientBlockDetails,
              bookedby: widget.patientCard.bookedby,
              bookingremarks: widget.patientCard.bookingremarks,
              tokenNo: widget.patientCard.tokenNo,
              consultationtime: widget.patientCard.consultationtime,
              tokenColor: widget.patientCard.tokenColor,
              message: widget.patientCard.message,
              navigatetoscreens: widget.patientCard.navigatetoscreens,
              showPatientLinking: false,
              showReportOption: false,
              showBillingIndicator: false,
              showBedEntryPass: false,
              goToPhoneBooking: false,
            )),
       
      ],
    );
  }
}
