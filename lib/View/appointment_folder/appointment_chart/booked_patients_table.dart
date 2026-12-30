import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/Cards/Doctor_Card/Doctortile.dart';
import 'package:homes/Global_Widgets/Cards/Patient_Card/patient_card_mini/patient_card_helper_general.dart';
import 'package:homes/Global_Widgets/Nodata_image_showing_widget.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/Models/Booking_Screen_Models/appointment_chart_model.dart/chart_footer_model.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/Models/Patient_Card_Model.dart';
import 'package:homes/View/Phone_Booking_folder/phone_booking_screen.dart';
import 'package:homes/View/appointment_folder/Booking_Screen.dart';
import 'package:homes/constants/assets_image_constants.dart';
import 'package:homes/constants/color_consts.dart';
import 'package:flutter_material_design_icons/flutter_material_design_icons.dart';

class BookedPatientsTable extends StatelessWidget {
  final List<PatientCardModel> patientCardData;
  final LoginModel user;
  final FooterOptions footerOptions;
  final String selectedToken;
  final String selectedTokenColor;
  final String selectedDateForTableView;
  final DoctorTile doctorcard;

  const BookedPatientsTable({
    super.key,
    required this.patientCardData,
    required this.user,
    required this.footerOptions,
    required this.selectedToken,
    required this.selectedTokenColor,
    required this.selectedDateForTableView,
    required this.doctorcard,
  });

  @override
  Widget build(BuildContext context) {
    final   today = DateTime.parse(user.data?.userdata.currentdate ?? '');

    final selected = DateTime.parse(selectedDateForTableView);

    final currentDate = DateTime(
  today.year,
  today.month,
  today.day,
);

final selectedDate = DateTime(
  selected.year,
  selected.month,
 selected.day,
);

  
    final showSingleView = DateTime.tryParse(selectedDateForTableView)?.isAfter(
          DateTime.tryParse(CoreConsts.currentdate) ?? DateTime.now(),
        ) ??
        false;

    const borderSide = BorderSide(color: Colors.black26, width: 1);

    // Filter patient data by token safely
    List<PatientCardModel> filteredData(
        List<PatientCardModel> data, String token) {
      if (token == "ALL") return data;
      return data
          .where((p) => (p.bookingtypename ?? "").trim() == token.trim())
          .toList();
    }

// Split into arrived/not arrived
    final filtered = filteredData(patientCardData, selectedToken);
    final arrivedPatients =
        filtered.where((p) => (p.registrationstatus ?? 0) > 0).toList();
    final notArrivedPatients =
        filtered.where((p) => (p.registrationstatus ?? 0) == 0).toList();

    return Padding(
      padding: const EdgeInsets.all(8),
      child: SizedBox(
        child: Center(
          child: Container(
            width: double.infinity,
            decoration: BoxDecoration(
                border: Border.all(
              color: Colors.black54,
            )),
            child: Column(
              children: [
                /// Table header
                Table(
                  border: const TableBorder(
                    horizontalInside: borderSide,
                    verticalInside: borderSide,
                  ),
                  columnWidths: const {
                    0: FlexColumnWidth(1),
                    1: FlexColumnWidth(1),
                  },
                  children: [
                    TableRow(
                      decoration: BoxDecoration(color: Colors.grey.shade100),
                      children: [
                        if (!showSingleView)
                          Padding(
                            padding: const EdgeInsets.all(6),
                            child: Row(
                              children: [
                                Icon(MdiIcons.accountCheck, size: 24),
                                const SizedBox(
                                  width: 4,
                                ),
                                const Text(
                                  'Arrived',
                                  style: TextStyle(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 12),
                                  textAlign: TextAlign.left,
                                ),
                                const SizedBox(
                                  width: 3,
                                ),
                                Text(
                                  '[$selectedToken ${arrivedPatients.length}]',
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 11,
                                      color: ColorConstants().hexToColor(
                                          selectedTokenColor, context)),
                                  textAlign: TextAlign.left,
                                ),
                              ],
                            ),
                          ),
                        Padding(
                          padding: const EdgeInsets.all(6),
                          child: Row(
                            children: [
                              Icon(MdiIcons.accountClock, size: 24),
                              const SizedBox(
                                width: 6,
                              ),
                              Text(
                                showSingleView
                                    ? 'Booked Patients'
                                    : 'Not Arrived ',
                                style: const TextStyle(
                                    fontWeight: FontWeight.w600, fontSize: 12),
                                textAlign: TextAlign.left,
                              ),
                              const SizedBox(
                                width: 3,
                              ),
                              Text(
                                '[$selectedToken ${notArrivedPatients.length}]',
                                style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 11,
                                    color: ColorConstants().hexToColor(
                                        selectedTokenColor, context)),
                                textAlign: TextAlign.left,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),

                /// Scrollable body
                SizedBox(
                  height: 300,
                  child: Row(
                    children: [
                      /// Arrived Patients
                      if (!showSingleView)
                        Expanded(
                          child: Container(
                            decoration: const BoxDecoration(
                              border: Border(
                                right: BorderSide(
                                    color: Color(0xFFB0BEC5), width: 1),
                              ),
                            ),
                            child: arrivedPatients.isEmpty
                                ? Center(
                                    child: shownodataimageandmessage(
                                      context,
                                      CommonImages.nomessagefound,
                                      110,
                                      160,
                                      'No arrived patients found',
                                      false,
                                      '',
                                      Colors.grey,
                                    ),
                                  )
                                : ListView.builder(
                                    itemCount: arrivedPatients.length,
                                    itemBuilder: (context, index) {
                                      final arrivedpatient =
                                          arrivedPatients[index];
                                      return Padding(
                                        padding: const EdgeInsets.all(6),
                                        child: showPatientCardGeneral(
                                          patientData: arrivedpatient,
                                          clearAfterBlock: () {
                                            //clearAfterBlock.call();
                                          },
                                          showPatientInfo:
                                              footerOptions.showPatientInfo,
                                          showpatientHistory:
                                              footerOptions.showPatientHistory,
                                          user: user,
                                          showBedScreenSize: true,
                                          whichScreen: 'Appointment_Chart',
                                          message: "Consultation",
                                          navigatetoscreens: footerOptions
                                              .bookingScreenAvailable,
                                          gotoScreens: () {
                                            if (doctorcard.whichscreen ==
                                                'Phone_Booking') {
                                              Navigator.pushReplacement(
                                                context,
                                                MaterialPageRoute(
                                                  builder: (_) =>
                                                      PhoneBookingScreen(
                                                    user: user,
                                                    availableRights: const [],
                                                    patientNo:
                                                        arrivedpatient.pid,
                                                    bookingDateFromDoctorsAvailability:
                                                        selectedDateForTableView
                                                                    .isEmpty ||
                                                                selectedDate
                                                                    .isBefore(
                                                                        currentDate)
                                                            ? doctorcard.date
                                                            : selectedDateForTableView,
                                                    doctorName: doctorcard.name,
                                                  ),
                                                ),
                                              );
                                            } else {
                                              Navigator.pushReplacement(
                                                context,
                                                MaterialPageRoute(
                                                  builder: (_) =>
                                                      PatientBookingScreen(
                                                    user: user,
                                                    availableRights: const [],
                                                    patientNo:
                                                        arrivedpatient.pid,
                                                    bookingDateFromDoctorsAvailability:
                                                        selectedDateForTableView
                                                                    .isEmpty ||
                                                                selectedDate
                                                                    .isBefore(
                                                                        currentDate)
                                                            ? doctorcard.date
                                                            : selectedDateForTableView,
                                                    doctorName: doctorcard.name,
                                                  ),
                                                ),
                                              );
                                            }
                                          },
                                        ),
                                      );
                                    },
                                  ),
                          ),
                        ),

                      /// Not Arrived Patients
                      Expanded(
                        child: notArrivedPatients.isEmpty
                            ? Center(
                                child: shownodataimageandmessage(
                                  context,
                                  CommonImages.nomessagefound,
                                  110,
                                  160,
                                  'No not arrived patients found',
                                  false,
                                  '',
                                  Colors.grey,
                                ),
                              )
                            : ListView.builder(
                                itemCount: notArrivedPatients.length,
                                itemBuilder: (context, index) {
                                  final notarrivedpatient =
                                      notArrivedPatients[index];
                                  return Padding(
                                    padding: const EdgeInsets.all(6),
                                    child: showPatientCardGeneral(
                                        patientData: notarrivedpatient,
                                        clearAfterBlock: () {},
                                        showPatientInfo:
                                            footerOptions.showPatientInfo,
                                        showpatientHistory:
                                            footerOptions.showPatientHistory,
                                        user: user,
                                        showBedScreenSize: true,
                                        whichScreen: 'Appointment_Chart',
                                        message: "Consultation",
                                        navigatetoscreens: footerOptions
                                            .bookingScreenAvailable,
                                        gotoScreens: () {
                                          if (doctorcard.whichscreen ==
                                              'Phone_Booking') {
                                            Navigator.pushReplacement(
                                              context,
                                              MaterialPageRoute(
                                                builder: (_) =>
                                                    PhoneBookingScreen(
                                                  user: user,
                                                  availableRights: const [],
                                                  patientNo:
                                                      notarrivedpatient.pid,
                                                  bookingDateFromDoctorsAvailability:
                                                      selectedDateForTableView
                                                                  .isEmpty ||
                                                              selectedDate
                                                                  .isBefore(
                                                                      currentDate)
                                                          ? doctorcard.date
                                                          : selectedDateForTableView,
                                                  doctorName: doctorcard.name,
                                                ),
                                              ),
                                            );
                                          } else {
                                            Navigator.pushReplacement(
                                              context,
                                              MaterialPageRoute(
                                                builder: (_) =>
                                                    PatientBookingScreen(
                                                  user: user,
                                                  availableRights: const [],
                                                  patientNo:
                                                      notarrivedpatient.pid,
                                                  bookingDateFromDoctorsAvailability:
                                                      selectedDateForTableView
                                                                  .isEmpty ||
                                                              selectedDate
                                                                  .isBefore(
                                                                      currentDate)
                                                          ? doctorcard.date
                                                          : selectedDateForTableView,
                                                  doctorName: doctorcard.name,
                                                ),
                                              ),
                                            );
                                          }
                                        }),
                                  );
                                },
                              ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
