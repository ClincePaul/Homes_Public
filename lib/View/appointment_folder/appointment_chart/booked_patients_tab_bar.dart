import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/Cards/Doctor_Card/Doctortile.dart';
import 'package:homes/Global_Widgets/Cards/Patient_Card/patient_card_mini/patient_card_helper_general.dart';
import 'package:homes/Global_Widgets/Nodata_image_showing_widget.dart';
import 'package:homes/Global_Widgets/Tab_bar_widget.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/Models/Booking_Screen_Models/appointment_chart_model.dart/chart_footer_model.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/Models/Patient_Card_Model.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:homes/View/Phone_Booking_folder/phone_booking_screen.dart';
import 'package:homes/View/appointment_folder/Booking_Screen.dart';
import 'package:homes/constants/assets_image_constants.dart';
import 'package:flutter_material_design_icons/flutter_material_design_icons.dart';
import 'package:provider/provider.dart';

class TabbedPatientsView extends StatelessWidget {
  final List<PatientCardModel> patientCardData;
  final LoginModel user;
  final FooterOptions footerOptions;
  final String selectedToken;
  final String selectedTokenColor;
  final String selectedDateForTableView;
  final DoctorTile doctorcard;

  const TabbedPatientsView({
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
    // final currentDate = DateTime.parse(user.data?.userdata.currentdate ?? '');

    // final selectedDate = DateTime.parse(selectedDateForTableView);

    final today = DateTime.parse(user.data?.userdata.currentdate ?? '');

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

    List<PatientCardModel> filteredData;
    if (selectedToken == "ALL") {
      filteredData = patientCardData;
    } else {
      filteredData = patientCardData
          .where((p) => (p.bookingtypename ?? "") == selectedToken)
          .toList();
    }

    final arrivedPatients = filteredData
        .where((data) => (data.registrationstatus ?? 0) > 0)
        .toList();

    final notArrivedPatients = filteredData
        .where((data) => (data.registrationstatus ?? 0) == 0)
        .toList();

    return DefaultTabController(
      length: showSingleView ? 1 : 2,
      child: Column(
        children: [
          /// ✅ FIX: Use Builder to get correct context
          Builder(
            builder: (context) {
              return TabBarWidget(
                tabController: DefaultTabController.of(context),
                tabHeight: 35,
                tabs: [
                  if (!showSingleView)
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(MdiIcons.accountCheck, size: 18),
                        SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            children: [
                              const Text(
                                "Arrived",
                                style: TextStyle(fontSize: 12),
                              ),
                              const SizedBox(
                                width: 4,
                              ),
                              Text(
                                "[$selectedToken ${arrivedPatients.length}]",
                                style: const TextStyle(fontSize: 10.5),
                              ),
                            ],
                          ),
                        )
                      ],
                    ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(MdiIcons.accountClock, size: 18), // or Icons.cancel

                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            Text(
                              showSingleView
                                  ? 'Booked Patients'
                                  : 'Not Arrived ',
                              style: const TextStyle(fontSize: 11),
                            ),
                            const SizedBox(
                              width: 4,
                            ),
                            Text(
                              "[$selectedToken ${notArrivedPatients.length}]",
                              style: const TextStyle(fontSize: 10.5),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                ],
                tabColors: [
                  Provider.of<ColorNotifier>(context).selectedColor,
                  Provider.of<ColorNotifier>(context).selectedColor,
                ],
                tabTextIconColors: const [
                  Colors.white,
                  Colors.white,
                ],
              );
            },
          ),

          /// Tab Views
          SizedBox(
            height: MediaQuery.of(context).size.height * 0.7,
            child: TabBarView(
              children: [
                /// ✅ Arrived Patients
                if (!showSingleView) ...[
                  arrivedPatients.isEmpty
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
                            final arrivedpatient = arrivedPatients[index];
                            return Padding(
                              padding: const EdgeInsets.all(6),
                              child: showPatientCardGeneral(
                                  patientData: arrivedpatient,
                                  clearAfterBlock: () {},
                                  showPatientInfo:
                                      footerOptions.showPatientInfo,
                                  showpatientHistory:
                                      footerOptions.showPatientHistory,
                                  user: user,
                                  showBedScreenSize: true,
                                  whichScreen: 'Appointment_Chart',
                                  message: "Consultation",
                                  navigatetoscreens:
                                      footerOptions.bookingScreenAvailable,
                                  gotoScreens: () {
                                    if (doctorcard.whichscreen ==
                                        'Phone_Booking') {
                                      Navigator.pushReplacement(
                                        context,
                                        MaterialPageRoute(
                                          builder: (_) => PhoneBookingScreen(
                                            user: user,
                                            availableRights: const [],
                                            patientNo: arrivedpatient.pid,
                                            bookingDateFromDoctorsAvailability:
                                                selectedDateForTableView
                                                            .isEmpty ||
                                                        selectedDate.isBefore(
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
                                          builder: (_) => PatientBookingScreen(
                                            user: user,
                                            availableRights: const [],
                                            patientNo: arrivedpatient.pid,
                                            bookingDateFromDoctorsAvailability:
                                                selectedDateForTableView
                                                            .isEmpty ||
                                                        selectedDate.isBefore(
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
                ],

                /// ✅ Not Arrived Patients
                notArrivedPatients.isEmpty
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
                          final notArrivedpatient = notArrivedPatients[index];
                          return Padding(
                            padding: const EdgeInsets.all(6),
                            child: showPatientCardGeneral(
                                patientData: notArrivedpatient,
                                clearAfterBlock: () {},
                                showPatientInfo: footerOptions.showPatientInfo,
                                showpatientHistory:
                                    footerOptions.showPatientHistory,
                                user: user,
                                showBedScreenSize: true,
                                whichScreen: 'Appointment_Chart',
                                message: "Consultation",
                                navigatetoscreens:
                                    footerOptions.bookingScreenAvailable,
                                gotoScreens: () {
                                  if (doctorcard.whichscreen ==
                                      'Phone_Booking') {
                                    Navigator.pushReplacement(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) => PhoneBookingScreen(
                                          user: user,
                                          availableRights: const [],
                                          patientNo: notArrivedpatient.pid,
                                          bookingDateFromDoctorsAvailability:
                                              selectedDateForTableView
                                                          .isEmpty ||
                                                      DateTime.parse(
                                                              selectedDateForTableView)
                                                          .isBefore(currentDate)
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
                                        builder: (_) => PatientBookingScreen(
                                          user: user,
                                          availableRights: const [],
                                          patientNo: notArrivedpatient.pid,
                                          bookingDateFromDoctorsAvailability:
                                              selectedDateForTableView
                                                          .isEmpty ||
                                                      selectedDate
                                                          .isBefore(currentDate)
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
              ],
            ),
          ),
        ],
      ),
    );
  }
}
