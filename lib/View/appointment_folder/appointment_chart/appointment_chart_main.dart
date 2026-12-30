import 'package:flutter/material.dart';
import 'package:homes/Controllers/Booking_Screen_Controllers/appointmnet_chart_controllers/calendar_data_controller.dart';
import 'package:homes/Controllers/Booking_Screen_Controllers/appointmnet_chart_controllers/chart_token_controller.dart';
import 'package:homes/Controllers/Booking_Screen_Controllers/appointmnet_chart_controllers/patient_list_controller.dart';
import 'package:homes/Global_Widgets/Appbars/CommonAppbar.dart';
import 'package:homes/Global_Widgets/Cards/Doctor_Card/Doctortile.dart';
import 'package:homes/Global_Widgets/CircularProgressindicators/Square_Shape_Bubble.dart';
import 'package:homes/Global_Widgets/Custom_Footers/Navigation_functions.dart';
import 'package:homes/utils/date_converters/Date_Converter.dart';
import 'package:homes/Models/Booking_Screen_Models/appointment_chart_model.dart/calendar_data_model.dart';
import 'package:homes/Models/Booking_Screen_Models/appointment_chart_model.dart/chart_footer_model.dart';
import 'package:homes/Models/Booking_Screen_Models/appointment_chart_model.dart/chart_token_model.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/Models/Patient_Card_Model.dart';
import 'package:homes/View/appointment_folder/appointment_chart/booked_patients_tab_bar.dart';
import 'package:homes/View/appointment_folder/appointment_chart/booked_patients_table.dart';
import 'package:homes/View/appointment_folder/appointment_chart/chart_calendar.dart';
import 'package:homes/View/appointment_folder/appointment_chart/token_data_container.dart';
import 'package:homes/constants/footer_codes.dart';

class AppointmentChartMain extends StatefulWidget {
  final LoginModel user;
  final DoctorTile doctorcard;
  final int hosuhospital;
  final int hospitalCentreCode;

  const AppointmentChartMain({
    super.key,
    required this.user,
    required this.doctorcard,
    required this.hosuhospital,
    required this.hospitalCentreCode,
  });

  @override
  State<AppointmentChartMain> createState() => _AppointmentChartMainState();
}

class _AppointmentChartMainState extends State<AppointmentChartMain> {
  int _focusedYear = DateTime.tryParse(CoreConsts.currentdate)!.year;
  int _focusedMonth = DateTime.tryParse(CoreConsts.currentdate)!.month;
  final CalendarDataController calendarController = CalendarDataController();
  final ChartTokenController chartTokenController = ChartTokenController();
  final ChartPatientListController patientListController =
      ChartPatientListController();
  final ScrollController _scrollController = ScrollController();

  ChartCalendarData? _calendarData;
  List<TokensArray>? _chartTokenData;
  List<PatientCardModel>? patientCardData;
  String selectedToken = "ALL";
  String selectedTokenColor = '';

  bool showpatientinfo = false;
  bool showpatieenthistory = false;
  bool showBlockScreen = false;
  bool showUnblockScreen = false;
  bool bookingScreenAvailable = false;

  String selectedDateForTableView = '';

  @override
  void initState() {
    super.initState(); // always call this first
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _fetchCalendarData(
        _focusedYear,
        _focusedMonth,
      );
    });

    final result = updateAvailableRightsCommon(
      widget.doctorcard.whichscreen == 'Phone_Booking'
          ? ScreenCodes.phoneAppointment
          : ScreenCodes.consultation,
      widget.user,
      patientinfoavailable: showpatientinfo,
      patienthistoryavailable: showpatieenthistory,
      showBlockScreen: showBlockScreen,
      showUnBlockScreen: showUnblockScreen,
      bookingscreenavailable: bookingScreenAvailable,
    );

    // Assign directly (faster than setState)
    availableRights = result.availableRights;

    showpatientinfo = result.patientinfoavailable ?? false;
    showpatieenthistory = result.patienthistoryavailable ?? false;
    showBlockScreen = result.showBlockScreen ?? false;
    showUnblockScreen = result.showUnBlockScreen ?? false;
    bookingScreenAvailable = result.bookingscreenavailable ?? false;
  }

  Future<void> _fetchCalendarData(int year, int month) async {
    try {
      final data = await calendarController.fetchChartCalendarData(
          context,
          widget.doctorcard.hosuconsultant ?? 0,
          year,
          month,
          widget.hosuhospital,
          widget.hospitalCentreCode
          );
      setState(() {
        _calendarData = data;
      });
    } catch (e) {
      //
    }
  }

  void scrollToBottom({Duration duration = const Duration(milliseconds: 400)}) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: duration,
          curve: Curves.easeOut,
        );
      }
    });
  }

  void removePreviousDatas() {
    _calendarData = null;
    _chartTokenData = null;
    selectedToken = 'ALL';
    selectedTokenColor = '';
    patientCardData = null;
  }

  /// Fetch tokens and patient list for a given date
  Future<void> _loadTokensAndPatients(String dateOnly) async {
    // Reset the data first
    setState(() {
      selectedToken = 'ALL';
      selectedTokenColor = '';
      _chartTokenData = null;
      patientCardData = null;
    });

    // Show a single loading dialog
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const Center(child: CustomProgressIndicator()),
    );

    try {
      // Fetch tokens first
      final tokens = await chartTokenController.fetchCharttokenData(
        context,
        widget.doctorcard.hosuconsultant ?? 0,
        dateOnly,
        widget.hosuhospital,
        widget.hospitalCentreCode
      );

      // Fetch patients next
      final patients = await patientListController.fetchChartpatientslist(
        context,
        widget.doctorcard.hosuconsultant ?? 0,
        dateOnly,
        widget.hosuhospital,
        widget.hospitalCentreCode
      );

      // Update state once
      setState(() {
        _chartTokenData = tokens?.data.tokensArray;
        patientCardData = patients?.data;
      });

      // Scroll to bottom after rebuild
      scrollToBottom();
    } catch (e) {
      // Handle error, maybe show a SnackBar
    } finally {
      // Close the loading dialog if still open
      if (Navigator.canPop(context)) {
        Navigator.pop(context);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isDesktop = screenWidth > 800;

    final calendarWidget = ChartCalendar(
      calendarData: _calendarData,
      fetchCalendarData: () {
        _fetchCalendarData(_focusedYear, _focusedMonth);
      },
      focusedMonth: _focusedMonth,
      focusedYear: _focusedYear,
      onDaySelected: (selectedDay) async {
        final dateOnly = extractDateOnly(selectedDay.toString());
        setState(() {
          selectedDateForTableView = dateOnly;
        });
        _loadTokensAndPatients(dateOnly);
      },
      onMonthChanged: (year, month) {
        setState(() {
          _focusedYear = year;
          _focusedMonth = month;
          removePreviousDatas();
        });
        _fetchCalendarData(
          year,
          month,
        );
      },
    );

    return Scaffold(
      appBar: CommonAppbar(
        user: widget.user,
        name: widget.user.data?.userdata.username ?? '',
        dept: widget.user.data?.userdata.department ?? '',
        showActions: true,
        showbaseButton: true,
        baseFunction: () {
          _performbackaction();
        },
      ),
      body: SafeArea(
          child: SingleChildScrollView(
        controller: _scrollController,
        child: Column(
          children: [
            const SizedBox(
              height: 5,
            ),
            AbsorbPointer(
              child: DoctorTile(
                name: widget.doctorcard.name,
                clinicalUnit: widget.doctorcard.clinicalUnit,
                patientName: widget.doctorcard.patientName,
                user: widget.user,
                consultationremarks: widget.doctorcard.consultationremarks,
                displayenglish: widget.doctorcard.displayenglish,
                showinvestigationimage: false,
                fromadvancesearch: false,
                needEndSliding: true,
                ShowTokenhistory: false,
                consultationdays: widget.doctorcard.consultationdays,
                currenttoken: widget.doctorcard.currenttoken,
                experience: widget.doctorcard.experience,
                formerpatient: widget.doctorcard.formerpatient,
                hopId: widget.doctorcard.hopId,
                hosuconsultant: widget.doctorcard.hosuconsultant,
                imageUrl: widget.doctorcard.imageUrl,
                leavemessage: widget.doctorcard.leavemessage,
                leavestatus: widget.doctorcard.leavestatus,
                opDays: widget.doctorcard.opDays,
                qualification: widget.doctorcard.qualification,
                recentlyvisited: widget.doctorcard.recentlyvisited,
                patient: widget.doctorcard.patient,
                rating: widget.doctorcard.rating,
                showPhoneTokensInsteadOfAllTokens: false,
                date: widget.doctorcard.date,
                offtheswipe: widget.doctorcard.offtheswipe,
                class1Key: widget.doctorcard.class1Key,
                booknow: false,
                isTapable: false,
                gendergroupname: widget.doctorcard.gendergroupname,
                agecategory: widget.doctorcard.agecategory,
                currentTokenColor: widget.doctorcard.currentTokenColor,
                currenttokenStatus: widget.doctorcard.currenttokenStatus,
              ),
            ),
            if (!isDesktop)
              Padding(
                padding: const EdgeInsets.only(right: 8, left: 8),
                child: Column(
                  children: [
                    calendarWidget,
                    const SizedBox(height: 12),
                    if (_chartTokenData != null && _chartTokenData!.isNotEmpty)
                      TokenDataContainer(
                        chartTokenData: _chartTokenData,
                        showGridWise: false,
                        screenContext: context,
                        onTokenSelected: (tokenName, tokencolor) {
                          setState(() {
                            selectedToken = tokenName ?? '';
                            selectedTokenColor = tokencolor ?? '';
                            scrollToBottom();
                          });
                        },
                        selectedToken: selectedToken,
                      ),
                  ],
                ),
              )
            else
              Padding(
                padding: const EdgeInsets.only(right: 8, left: 8),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(flex: 2, child: calendarWidget),
                    const SizedBox(width: 8),
                    Expanded(
                        flex: 2,
                        child: Padding(
                          padding: const EdgeInsets.only(top: 10),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              const Text(
                                'Token View',
                                style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black87,
                                    fontSize: 11.5),
                              ),
                              const SizedBox(
                                height: 3,
                              ),
                              TokenDataContainer(
                                height: 200,
                                chartTokenData: _chartTokenData,
                                showGridWise: true,
                                screenContext: context,
                                selectedToken: selectedToken,
                                onTokenSelected: (tokenName, tokencolor) {
                                  setState(() {
                                    selectedToken = tokenName ?? '';
                                    selectedTokenColor = tokencolor ?? '';
                                    scrollToBottom();
                                  });
                                },
                              ),
                            ],
                          ),
                        )),
                  ],
                ),
              ),
            const SizedBox(
              height: 5,
            ),
            if (isDesktop) ...[
              if ((_chartTokenData != null && _chartTokenData!.isNotEmpty) &&
                  _calendarData != null &&
                  (patientCardData != null && patientCardData!.isNotEmpty))
                BookedPatientsTable(
                  selectedDateForTableView: selectedDateForTableView,
                  patientCardData: patientCardData ?? [],
                  user: widget.user,
                  footerOptions: FooterOptions(
                      showPatientInfo: showpatientinfo,
                      showPatientHistory: showpatieenthistory,
                      showBlockScreen: showBlockScreen,
                      showUnblockScreen: showUnblockScreen,
                      bookingScreenAvailable: bookingScreenAvailable),
                  selectedToken: selectedToken,
                  selectedTokenColor: selectedTokenColor,
                 doctorcard: widget.doctorcard,
                ),
            ] else ...[
              const SizedBox(
                height: 4,
              ),
              if ((_chartTokenData != null && _chartTokenData!.isNotEmpty) &&
                  _calendarData != null &&
                  (patientCardData != null && patientCardData!.isNotEmpty))
                TabbedPatientsView(
                  selectedDateForTableView: selectedDateForTableView,
                  patientCardData: patientCardData ?? [],
                  user: widget.user,
                  footerOptions: FooterOptions(
                      showPatientInfo: showpatientinfo,
                      showPatientHistory: showpatieenthistory,
                      showBlockScreen: showBlockScreen,
                      showUnblockScreen: showUnblockScreen,
                      bookingScreenAvailable: bookingScreenAvailable),
                  selectedToken: selectedToken,
                  selectedTokenColor: selectedTokenColor,
                   doctorcard: widget.doctorcard,
                )
            ],
            const SizedBox(
              height: 15,
            )
          ],
        ),
      )),
    );
  }

  void _performbackaction() {
    Navigator.pop(context);
  }
}
