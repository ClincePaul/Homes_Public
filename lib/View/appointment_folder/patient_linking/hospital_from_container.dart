import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/Cards/Patient_Card/Patient_BookingCard.dart';

class HospitalFromContainer extends StatelessWidget {
  final PatientCard widget;
  final Map<String, dynamic> hospitalConfig;

  const HospitalFromContainer(
      {super.key, required this.widget, required this.hospitalConfig});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(3),
      child: Container(
        padding: const EdgeInsets.all(5),
        decoration: BoxDecoration(
          border: Border.all(
            width: 2,
            color: hospitalConfig["Linked_From_border_Color"],
          ),
          color: hospitalConfig["Linked_From_bg_Color"],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(
                  Icons.person,
                  size: 18,
                ),
                const SizedBox(
                  width: 5,
                ),
                Text(
                  hospitalConfig["Linked_From_Headline_Text"] ??
                      "Patient Profile",
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 13),
            PatientCard(
              clearDataBeforeNavigatingtoBlock: () {},
              user: widget.user,
              hopapatint: widget.hopapatint,
              showstartaction: true,
              showpatienteditdetails: widget.showpatienteditdetails,
              forbedscreensize: widget.forbedscreensize,
              bookdoctorfromanotherscreen: false,
              showleftsideedgecolor: true,
              enablebookingfrombottomsheet: false,
              consultationcancellation: false,
              goToBookingNotPatientInfo: false,
              whichScreen: widget.whichScreen,

              showCreditIndicator: widget.showCreditIndicator,
              showpatintinfo: widget.showpatintinfo,
              showblockscreen: false,
              showunblockscreen: false,
              showPatientBlockScreen: false,
              showedgecoloronrightside: (widget.navigatetoscreens ?? false),
//conect this below part with footer------------------------------------------------------
              showendactionpane: (widget.navigatetoscreens ?? false),
//----------------------------------------------------------------------------------------
              name: widget.name,
              admissionData: widget.admissionData,
              jsonData: widget.jsonData,
              bookingData: widget.bookingData,
              image: widget.image,
              showrighticon: false,
              borderColor: Colors.blueGrey.shade200,
              needelevation: 0,
              age: widget.age,
              discardstatus: widget.discardstatus ?? '',
              sex: widget.sex,
              phone: widget.phone,
              patientId: widget.patientId,
              houseName: widget.houseName ?? '',
              postoffice: widget.postoffice ?? '',
              lastvisiteddate: widget.lastvisiteddate,
              lastvisistconsultantname: widget.lastvisistconsultantname ?? '',
              concession: widget.concession ?? '',
              credit: widget.credit ?? '',
              creditcolor: widget.creditcolor ?? '',
              concessioncolor: widget.concessioncolor ?? '',
              admittedstatus: widget.admittedstatus ?? 0,
              admittedstatuscolor: widget.admittedstatuscolor ?? '',
              inpatientno: widget.inpatientno ?? 0,
              mlcstatus: widget.mlcstatus ?? 0,
              mlcstatuscolor: widget.mlcstatuscolor ?? '',
              bednumber: widget.bednumber ?? '',
              wardnumber: widget.wardnumber ?? '',
              admittedate: widget.admittedate,
              admittedconsultant: widget.admittedconsultant,
              hopapatientblocking: widget.hopapatientblocking,
              patientBlockDetails: widget.patientBlockDetails,
              bookedby: widget.bookedby,
              bookingremarks: widget.bookingremarks,
              tokenNo: widget.tokenNo,
              consultationtime: widget.consultationtime,
              tokenColor: widget.tokenColor,
              message: widget.message,
              navigatetoscreens: widget.navigatetoscreens,
              showPatientLinking: false,
              showReportOption: false,
              showBillingIndicator: false,
              showBedEntryPass: false,
              goToPhoneBooking: false,
            )
          ],
        ),
      ),
    );
  }
}
