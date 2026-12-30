import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:homes/Global_Widgets/Cards/AppointmentCard/appointmentCard.dart';
import 'package:homes/Global_Widgets/Cards/Patient_Card/patient_card_mini/patient_card_helper_general.dart';
import 'package:homes/Global_Widgets/CustomBottomsheet.dart';
import 'package:homes/Models/Booking_Screen_Models/future_booked_msg_model.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/Models/Patient_Card_Model.dart';
import 'package:homes/constants/color_consts.dart';

class BookingStatusSheet {
  static void show({
    required BuildContext context,
    required FutureBookedMsgModel model,
    required PatientCardModel? patient,
    required LoginModel user,
    required bool showPatientInfo,
  }) {
    final bookingList = model.data?.bookingdata ?? [];

    CustomBottomSheet.show(
      context: context,
      headerText: "Appointment Details",
      headerIcon: FontAwesomeIcons.userDoctor,
      builder: (context, scrollController) {
        final booking = bookingList.first;

        return SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.all(6),
                child: showPatientCardGeneral(
                  clearAfterBlock: () {},
                  patientData: patient!,
                  showBedScreenSize: false,
                  showPatientInfo: showPatientInfo,
                  showpatientHistory: false,
                  user: user,
                  navigatetoscreens: false,
                  whichScreen: '',
                ),
              ),
              Padding(
                padding:
                    const EdgeInsets.only(left: 6, top: 8, bottom: 8, right: 6),
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Colors.grey.shade50,
                        Colors.blueGrey.shade50,
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    border: Border.all(
                      width: 1.5,
                      color: Colors.blueGrey.shade200,
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // 🔔 Icon section
                        Container(
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            color: Colors.red.shade50,
                          ),
                          child: const Icon(
                            Icons.notifications_active_rounded,
                            color: ColorConstants.brightRed,
                            size: 18,
                          ),
                        ),
                        Expanded(
                          child: Text(
                            booking.bookingstatus,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 12.4,
                              fontWeight: FontWeight.bold,
                              color: ColorConstants.brightRed,
                              height: 1.7,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 6),
              ...booking.bookingdetails.map((e) {
                return Padding(
                  padding: const EdgeInsets.all(2),
                  child: Appointmentcard(
                    oncardTap: () {},
                    screenName: '',
                    postponeabilitystatus: e.postponeabilitystatus ?? 0,
                    showPostponeOption: false,
                    user: user,
                    appointmentdate: e.appointmentdate,
                    appointmentusername: e.appointmentusername,
                    bookingType: e.bookingtype,
                    bookingTypeColor: e.bookingtypecolour,
                    bookingTypename: e.bookingtypename,
                    clinicalUnit: e.clinicalunit,
                    consultant: e.doctorname,
                    doctorImageUrl: e.imageurl,
                    entryUserID: e.userId.toString(),
                    hocoRegistration: e.hocoregistration,
                    hocobooking: e.hocobooking,
                    hosuconsultant: e.hosudoctor,
                    hosuhospitalname: e.hosuhospitalname,
                    postponeduser: e.postponeuser,
                    postponereason: e.postponereason,
                    previousbookingdate: e.previousbookingdate,
                    recNo: e.receipNo.toString(),
                    receiptdate: e.receiptdate,
                    onlineCancelStatus: e.onlineCancelStatus,
                  ),
                );
              }).toList(),
            ],
          ),
        );
      },
    );
  }
}
