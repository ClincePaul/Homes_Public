import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:homes/Controllers/Booking_Screen_Controllers/Token_History/Doctors_UpcommingAvailability.dart';
import 'package:homes/Controllers/Booking_Screen_Controllers/Previous_Visits_Controller.dart';
import 'package:homes/Controllers/Booking_Screen_Controllers/Token_History/token_history_month&year.dart';
import 'package:homes/Global_Widgets/Buttons/Custom_Icon_Button.dart';
import 'package:homes/Global_Widgets/Cards/Doctor_Card/doctor_card_helpers/current_token_circle.dart';
import 'package:homes/Global_Widgets/Cards/Doctor_Card/doctor_card_helpers/booking_status_message.dart';
import 'package:homes/Global_Widgets/Cards/Doctor_Card/doctor_card_helpers/doctor_card_endactionpane.dart';
import 'package:homes/Global_Widgets/Cards/Doctor_Card/doctor_card_helpers/doctor_card_image.dart';
import 'package:homes/Global_Widgets/Cards/Doctor_Card/doctor_card_helpers/doctor_card_startactionpane.dart';
import 'package:homes/Global_Widgets/Cards/Doctor_Card/token_availability_bottomsheet/token_availability_sheet.dart';
import 'package:homes/Global_Widgets/Cards/Patient_Card/patient_card_helpers/PatientCard_Badge.dart';
import 'package:homes/Global_Widgets/CircularProgressindicators/Square_Shape_Bubble.dart';
import 'package:homes/Global_Widgets/Dialogue_Boxes/Error_DialogueBox.dart';
import 'package:homes/Global_Widgets/Cards/Patient_Card/Patient_BookingCard.dart';
import 'package:homes/Global_Widgets/Scroll_Arrows.dart';
import 'package:homes/Global_Widgets/Booking_Tokens/TOKEN_STATE.dart';
import 'package:homes/Global_Widgets/Booking_Tokens/Token_Button.dart';
import 'package:homes/Global_Widgets/Booking_Tokens/Token_Overlay_Screen.dart';
import 'package:homes/Models/Booking_Screen_Models/Doctor_Model.dart';
import 'package:homes/Models/Booking_Screen_Models/Token_Model.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/Models/Patient_Card_Model.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:homes/View/appointment_folder/appointment_chart/appointment_chart_main.dart';
import 'package:homes/constants/assets_image_constants.dart';
import 'package:homes/constants/color_consts.dart';
import 'package:homes/theme/base/app_fontsize.dart';
import 'package:homes/Providers/Starting_Page_Provider.dart';
import 'package:flutter_material_design_icons/flutter_material_design_icons.dart';
import 'package:provider/provider.dart';
import 'package:flutter/foundation.dart';

class DoctorTile extends StatefulWidget {
  final String name;
  final String clinicalUnit;
  final String? imageUrl;
  final String? rating;
  final List<String>? opDays;
  final List<String>? consultationdays;
  final String patientName;
  final Doctor? doctor;
  final int? hosuconsultant;
  final int? hopId;
  final String? date;
  final LoginModel user;
  final bool? isTapable;
  final PatientCardModel? patient;
  final String? experience;
  final int? currenttoken;
  final String? qualification;
  final String consultationremarks;
  final String displayenglish;
  final bool? formerpatient;
  final bool? booknow;
  final bool showinvestigationimage;
  final GlobalKey<PatientCardState>? class1Key;
  final bool fromadvancesearch;
  final VoidCallback? onTap;
  final String? leavemessage;
  final bool? leavestatus;
  final bool offtheswipe;
  final int? recentlyvisited;
  final bool? showPhoneTokensInsteadOfAllTokens;
  final bool needEndSliding;
  final bool ShowTokenhistory;
  final bool? autoExpandCardandShowTokens;
  final void Function(
      String selectedDatefromBottomSheet,
      int selectedDoctorNameFromBottomSheet,
      bool controllingIndexOfTababr,
      bool showexpandedCard,
      String tokenTypeCodeForFilterations)? availablDaysBottomSheetPressed;
  final String? tokenHistoryTokenTypes;
  final String? gendergroupname;
  final String? agecategory;
  final String? currenttokenStatus;
  final String? currentTokenColor;
  final String? buttonText3;
  final bool? showConfirmButton;
  final int? searchedDoctorCradForAutomaticClosing;
  final String? whichscreen;
  final bool? showAppChartInDoctorCradsStackPosition;
  final int? hospitalcentrecode;
  const DoctorTile({
    super.key,
    required this.name,
    required this.clinicalUnit,
    this.doctor,
    this.formerpatient = true,
    this.booknow = true,
    this.hosuconsultant,
    this.hopId,
    this.date,
    this.consultationdays,
    required this.patientName,
    this.opDays,
    this.imageUrl,
    this.rating,
    this.class1Key,
    required this.user,
    this.isTapable,
    this.patient,
    this.experience,
    this.currenttoken,
    this.qualification,
    required this.consultationremarks,
    required this.displayenglish,
    this.offtheswipe = true,
    required this.showinvestigationimage,
    required this.fromadvancesearch, // for writing condition if it is from advance search
    this.leavemessage,
    this.leavestatus,
    this.recentlyvisited,
    this.onTap,
    this.showPhoneTokensInsteadOfAllTokens,
    required this.needEndSliding,
    required this.ShowTokenhistory,
    this.availablDaysBottomSheetPressed,
    this.autoExpandCardandShowTokens,
    this.tokenHistoryTokenTypes,
    this.gendergroupname,
    this.agecategory,
    this.currenttokenStatus,
    this.currentTokenColor,
    this.showConfirmButton,
    this.buttonText3,
    this.searchedDoctorCradForAutomaticClosing,
    this.whichscreen,
    this.showAppChartInDoctorCradsStackPosition = false,
    this.hospitalcentrecode,
  });

  @override
  State<DoctorTile> createState() => DoctorTileState();
}

class DoctorTileState extends State<DoctorTile> {
  bool isDesktopPlatform() {
    return defaultTargetPlatform == TargetPlatform.windows ||
        defaultTargetPlatform == TargetPlatform.linux ||
        defaultTargetPlatform == TargetPlatform.macOS;
  }

  ScrollController startingpointscrolling = ScrollController();
  ScrollController endingpointscrolling = ScrollController();

  List<Map<String, dynamic>> _tokenDatesMap = [];
  List<Map<String, dynamic>> _patients = [];
  List<Map<String, dynamic>> _monthsList = [];

  int sectiondata = 0;
  int finanacialyeardata = 0;

  bool isDisabled = false;
  bool expandCardFromTokenAvailability = false;
  bool guardTokenConfirmation = false;
  bool guardTokenHistory = false;
  bool _shouldAutoRefresh = false;
  bool _hasTriggeredAutoRefresh = false;
  bool _isRefreshing = false;
  bool _isExpandedforDialogueOpens = false;
  bool _bookingmornDialogueOpens = false;
  bool _bookingevenDialogueOpens = false;

  String bookingEvenStatusMessage = '';
  String bookingMornStatusMessage = '';

  Color primaryColor = const Color.fromARGB(255, 211, 223, 243);
  Color disabledColor = Colors.grey.shade500;

  late final GlobalKey expansionKey;

  @override
  void initState() {
    super.initState();
    expansionKey = GlobalKey(); // Generic GlobalKey works
    expandCardFromTokenAvailability =
        widget.autoExpandCardandShowTokens ?? false; // Your condition
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    sectiondata =
        context.watch<startingpageprovider>().selectedsection!.toInt();
    finanacialyeardata =
        context.watch<startingpageprovider>().selectedfinancialyear!.toInt();
  }

  Future<void> _fetchPreviousVisits() async {
    PreviousvisitsController _controller = PreviousvisitsController();

    try {
      final result = await _controller.previousVisitsofpatient(
        hoPaPatient: widget.hopId?.toInt() ?? 0,
        hoSuConsultant: widget.hosuconsultant?.toInt() ?? 0,
        context: context,
      );

      setState(() {
        _patients = result;
      });

      Map<String, dynamic> doctorcardvalues = {
        'DoctorName': widget.name,
        'PatientName': widget.patientName,
        'DoctorClinicalunit': widget.clinicalUnit,
        'Users': widget.user,
        'DoctorConsultationremarks': widget.consultationremarks,
        'DoctorDisplayEnglish': widget.displayenglish,
        'DoctorConsultationDays': widget.consultationdays,
        'DoctorCurrentTokenNo': widget.currenttoken?.toInt() ?? 0,
        'DoctorOpDays': widget.opDays,
        'DoctorHosuconsultant': widget.hosuconsultant?.toInt() ?? 0,
        'DoctorQualification': widget.qualification?.toString() ?? '',
        'DoctorExperience': widget.experience?.toString() ?? '',
        'DoctorImage': widget.imageUrl?.toString() ?? '',
        'patientid': widget.hopId?.toInt() ?? 0,
        'patientprevisits': _patients,
        'recentlyvisited': widget.recentlyvisited?.toInt() ?? 0,
        'currentTokenColor': widget.currentTokenColor?.toString() ?? '',
        'currenttokenStatus': widget.currenttokenStatus?.toString() ?? '',
        'CurrentToken': widget.currenttoken?.toInt() ?? 0
      };

      widget.class1Key?.currentState
          ?.showExpandedInfo('Doctorinfo', doctorcardvalues);
    } catch (e) {
      // Error already handled inside the controller
      setState(() {
        _patients = [];
      });
    }
  }

  Future<List<Map<String, dynamic>>> fetchingdoctorsavailabilityFunction({
    required BuildContext context,
    required bool showCircularProgressIndicator,
    required int hoSuConsultant,
    required String startDate,
    required String endDate,
    required String tokenTypeName,
    required String oldOrNew,
  }) async {
    Doctorupcommingavailability availableDatesController =
        Doctorupcommingavailability();
    final availability =
        await availableDatesController.fetchingdoctorsavailability(
            context: context,
            showCircularProgressIndicator: showCircularProgressIndicator,
            hoSuConsultant: hoSuConsultant,
            startDate: startDate,
            endDate: endDate,
            tokenTypeName: tokenTypeName,
            oldOrNew: oldOrNew,
            hosuHospital: sectiondata,
            hospitalCentreCode: widget.hospitalcentrecode ?? 0,
            );

    return List<Map<String, dynamic>>.from(availability);
  }

  Future<void> doctorsavailability() async {
    if (guardTokenHistory) return;
    guardTokenHistory = true;

    try {
      if (!mounted) return;
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (_) => const Center(child: CustomProgressIndicator()),
      );

      final api = TokenHistoryMonthAndYearController();
      final List<Map<String, dynamic>> monthsData =
          await api.fetchTokenHistory(context: context , hosuconsultant: widget.hosuconsultant ?? 0 , hosuHospital: sectiondata , hospitalCentreCode: widget.hospitalcentrecode ?? 0 );

      if (!mounted) return;

      List<Map<String, dynamic>> monthsList = List.from(monthsData);
      List<Map<String, dynamic>> tokenDatesMaps = [];

      if (monthsList.isNotEmpty) {
        final firstMonth = monthsList[0];
        final String? startingDateRaw = firstMonth['startdate'];
        final String? endingDateRaw = firstMonth['enddate'];

        if (startingDateRaw != null && endingDateRaw != null) {
          tokenDatesMaps = await fetchingdoctorsavailabilityFunction(
            context: context,
            showCircularProgressIndicator: false,
            hoSuConsultant: widget.hosuconsultant ?? 0,
            startDate: startingDateRaw,
            endDate: endingDateRaw,
            tokenTypeName: '',
            oldOrNew: '',
          );
        }
      }

      if (!mounted) return;

      setState(() {
        _monthsList = monthsList;
        _tokenDatesMap = tokenDatesMaps;
      });

      // CLOSE LOADING INDICATOR
      if (Navigator.canPop(context)) Navigator.pop(context);

      // SHOW BOTTOM SHEET
      showDoctorBottomSheet(
        context: context,
        passedStartDate: monthsList[0]['startdate'],
        passedendDate: monthsList[0]['enddate'],
        monthsList: _monthsList,
        tokenDatesMap: _tokenDatesMap,
        doctorCard: widget,
        fetchingdoctorsavailabilityFunction: (
            {required context,
            required endDate,
            required hoSuConsultant,
            required oldOrNew,
            required showCircularProgressIndicator,
            required startDate,
            required tokenTypeName}) {
          return fetchingdoctorsavailabilityFunction(
              context: context,
              endDate: endDate,
              hoSuConsultant: hoSuConsultant,
              oldOrNew: oldOrNew,
              showCircularProgressIndicator: showCircularProgressIndicator,
              startDate: startDate,
              tokenTypeName: tokenTypeName);
        },
      );
    } catch (e, st) {
      debugPrintStack(stackTrace: st);

      if (Navigator.canPop(context)) {
        Navigator.pop(context);
      }
    } finally {
      // ✅ ALWAYS unlock
      guardTokenHistory = false;
    }
  }

  void onrefreshindicatorpressed(TokenProvider tokenProvider) {
    if (isDisabled) return;
    if (tokenProvider.isDisposed) return;
    tokenProvider.fetchTokens(
      widget.doctor?.hosuconsultant ?? 0,
      widget.hopId ?? 0,
      widget.date ?? '',
      0,
      widget.showPhoneTokensInsteadOfAllTokens ?? false,
      widget.tokenHistoryTokenTypes ?? '',
      sectiondata,
      widget.hospitalcentrecode ?? 0,
    );
  }

  @override
  Widget build(BuildContext context) {
    isDisabled = widget.doctor?.disabled ?? false;
    //Color primaryColor = ColorConstants.appBarColor;
    double screenWidth = MediaQuery.of(context).size.width;
    double subtitleFontSize = screenWidth < 600 ? 11 : 12;

    return ChangeNotifierProvider(
      create: (_) => TokenProvider(),
      child: Consumer<TokenProvider>(
        builder: (context, tokenProvider, child) {
          if (expandCardFromTokenAvailability &&
              tokenProvider.futureTokens == null) {
            _shouldAutoRefresh = true;
          }

          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (_shouldAutoRefresh &&
                !_hasTriggeredAutoRefresh &&
                !_isRefreshing &&
                tokenProvider.futureTokens == null &&
                mounted) {
              _isRefreshing = true;
              _hasTriggeredAutoRefresh = true;

              onrefreshindicatorpressed(tokenProvider);

              Future.delayed(const Duration(milliseconds: 100), () {
                if (mounted) {
                  setState(() {
                    _shouldAutoRefresh = false;
                    _isRefreshing = false;
                  });
                }
              });
            }
          });

          return Padding(
            padding: const EdgeInsets.only(left: 1, right: 1, bottom: 1),
            child: ClipRect(
              child: Stack(
                children: [
                  Slidable(
                    key: ValueKey(widget.doctor?.hosuconsultant ??
                        UniqueKey()), // Ensure unique key
                    startActionPane: (widget.offtheswipe == true)
                        ? buildDoctorStartActionPane(
                            context: context,
                            callPreviousVisits: () {
                              _fetchPreviousVisits();
                            },
                            widget: widget)
                        : null,

                    endActionPane: (widget.needEndSliding == true)
                        ? buildDoctorEndActionPane(
                            context: context,
                            sectiondata: sectiondata,
                            widget: widget,
                            hospitalCentreCode: widget.hospitalcentrecode ?? 0
                          )
                        : null,

                    child: Card(
                        // color: ColorConstants.backgroundColor,
                        color: isDisabled
                            ? const Color.fromARGB(255, 233, 233, 233)
                            : const Color.fromARGB(255, 249, 252, 255),
                        elevation: isDisabled ? 0 : 2,
                        // margin: const EdgeInsets.symmetric(vertical: 12, horizontal: 6),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(0),
                          side: BorderSide(
                            color: isDisabled
                                ? Colors.grey.shade400
                                : Colors.blueGrey, // Border color
                            width: 1, // Border width
                          ),
                        ),
                        child: Theme(
                            data: Theme.of(context).copyWith(
                              dividerColor: Colors.transparent,
                              unselectedWidgetColor: Colors.grey,
                              colorScheme: const ColorScheme.light(
                                  primary: Color.fromARGB(255, 0, 33, 117)),
                            ),
                            child: IgnorePointer(
                              ignoring:
                                  isDisabled == true, //------avoid expansion
                              child: Container(
                                decoration: BoxDecoration(
                                  border: Border(
                                    left: (widget.offtheswipe == true)
                                        ? BorderSide(
                                            color: Provider.of<ColorNotifier>(
                                                    context)
                                                .selectedColor, // Left border color
                                            width: 3, // Left border width
                                          )
                                        : BorderSide.none,
                                    right: widget.needEndSliding
                                        ? BorderSide(
                                            color: Provider.of<ColorNotifier>(
                                                    context)
                                                .selectedColor, // Left border color
                                            width: 3, // Left border width
                                          )
                                        : BorderSide.none,
                                  ),
                                ),
                                child: ExpansionTile(
                                  //  key: expansionKey,
                                  key: ValueKey(
                                      'doctor_${widget.hosuconsultant}_${widget.searchedDoctorCradForAutomaticClosing}_${widget.autoExpandCardandShowTokens ?? false}'),

                                  maintainState: false,

                                  initiallyExpanded:
                                      widget.autoExpandCardandShowTokens ??
                                          false,
                                  trailing: isDisabled
                                      ? const SizedBox.shrink()
                                      : null,
                                  tilePadding:
                                      const EdgeInsets.only(left: 8, right: 7),
                                  iconColor: Provider.of<ColorNotifier>(context)
                                      .selectedColor,
                                  collapsedIconColor:
                                      Provider.of<ColorNotifier>(context)
                                          .selectedColor,
                                  title: Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Column(
                                        children: [
                                          buildAvatar(
                                              isDisabled: isDisabled,
                                              primaryColor: primaryColor,
                                              disabledColor: disabledColor,
                                              showinvestigationimage:
                                                  widget.showinvestigationimage,
                                              imageUrl: widget.imageUrl),
                                          if (widget.qualification != null) ...[
                                            const SizedBox(
                                              height: 3,
                                            ),
                                            SizedBox(
                                              width: 60,
                                              child: Row(
                                                children: [
                                                  Expanded(
                                                    child: Text(
                                                      widget.qualification ??
                                                          '',
                                                      style: TextStyle(
                                                          fontWeight:
                                                              FontWeight.bold,
                                                          overflow: TextOverflow
                                                              .ellipsis,
                                                          color: isDisabled
                                                              ? disabledColor
                                                              : Colors.black87,
                                                          fontSize:
                                                              subtitleFontSize -
                                                                  3),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            )
                                          ] else
                                            const SizedBox.shrink(),
                                          const SizedBox(
                                            height: 2,
                                          ),
                                          if (widget.experience == null ||
                                              (widget.experience is String &&
                                                  widget.experience!.isEmpty))
                                            // If experience is null or an empty string, do not show anything
                                            Container()
                                          else
                                            // Otherwise, show the SizedBox
                                            SizedBox(
                                              width: 60,
                                              child: Row(
                                                children: [
                                                  Expanded(
                                                    child: Text(
                                                      '${widget.experience}',
                                                      style: TextStyle(
                                                        fontSize:
                                                            subtitleFontSize -
                                                                3,
                                                        fontWeight:
                                                            FontWeight.w600,
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                        color: isDisabled
                                                            ? disabledColor
                                                            : Colors.black,
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            )
                                        ],
                                      ),
                                      SizedBox(
                                        height: (widget.experience == null &&
                                                widget.qualification == null)
                                            ? 65
                                            : 75, // Specify the height of the container
                                        child: VerticalDivider(
                                          color: isDisabled
                                              ? Colors.grey
                                              : Provider.of<ColorNotifier>(
                                                      context)
                                                  .selectedColor,
                                          thickness: 1,
                                        ),
                                      ),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          children: [
                                            SizedBox(
                                              width: 400,
                                              child: SingleChildScrollView(
                                                scrollDirection:
                                                    Axis.horizontal,
                                                child: Row(
                                                  children: [
                                                    Text(
                                                      widget.name,
                                                      style: TextStyle(
                                                        fontSize: FontSizes
                                                                .subHeading(
                                                                    context) -
                                                            3,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        color: isDisabled
                                                            ? disabledColor
                                                            : Colors.black87,
                                                      ),
                                                    ),
                                                    const SizedBox(width: 1),
                                                    Text(
                                                      ' , ${widget.hosuconsultant} '
                                                          .toString(),
                                                      style: TextStyle(
                                                        fontSize: FontSizes
                                                                .subHeading(
                                                                    context) -
                                                            2,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        color: isDisabled
                                                            ? disabledColor
                                                            : Colors.black87,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),

                                            Text(
                                              widget.clinicalUnit,
                                              style: TextStyle(
                                                  //fontSize: statusFontSize,
                                                  fontSize:
                                                      FontSizes.body(context) -
                                                          2,
                                                  color: isDisabled
                                                      ? disabledColor
                                                      : Colors
                                                          .blueGrey.shade700,
                                                  fontWeight: FontWeight.w500),
                                            ),
                                            const SizedBox(height: 2),

                                            // const SizedBox(height: 4),
                                            if (widget.opDays != null &&
                                                widget.opDays!.isNotEmpty) ...[
                                              const SizedBox(
                                                height: 2,
                                              ),
                                              SizedBox(
                                                width: 300,
                                                child: SingleChildScrollView(
                                                  scrollDirection:
                                                      Axis.horizontal,
                                                  child: Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .center,
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .center,
                                                    children: [
                                                      Icon(
                                                        Icons.calendar_month,
                                                        size: 13,
                                                        color: isDisabled
                                                            ? disabledColor
                                                            : Colors.green,
                                                      ),
                                                      const SizedBox(width: 6),
                                                      // Map each OP day into a styled container
                                                      ...widget.opDays!
                                                          .map((day) {
                                                        return Container(
                                                          margin:
                                                              const EdgeInsets
                                                                  .only(
                                                                  right: 4),
                                                          padding:
                                                              const EdgeInsets
                                                                  .symmetric(
                                                                  horizontal:
                                                                      3),
                                                          decoration:
                                                              BoxDecoration(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        2),
                                                            border: Border.all(
                                                              color: isDisabled
                                                                  ? disabledColor
                                                                  : Colors
                                                                      .green,
                                                              width: 1,
                                                            ),
                                                          ),
                                                          child: Text(
                                                            day.toString(),
                                                            style: TextStyle(
                                                              fontSize:
                                                                  FontSizes.body(
                                                                          context) -
                                                                      3,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w500,
                                                              color: isDisabled
                                                                  ? disabledColor
                                                                  : Colors
                                                                      .blueGrey
                                                                      .shade800,
                                                            ),
                                                          ),
                                                        );
                                                      }),

                                                      const SizedBox(
                                                        width: 4,
                                                      ),
                                                      if ((widget.agecategory
                                                                  ?.isNotEmpty ??
                                                              false) ||
                                                          (widget.gendergroupname
                                                                  ?.isNotEmpty ??
                                                              false))
                                                        Container(
                                                          height: 20,
                                                          padding:
                                                              const EdgeInsets
                                                                  .symmetric(
                                                                  horizontal:
                                                                      2),
                                                          decoration:
                                                              BoxDecoration(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        2),
                                                            color: isDisabled
                                                                ? Colors.grey
                                                                    .shade300
                                                                : const Color(
                                                                    0xFFFF9A8D), // ← your original color unchanged
                                                          ),
                                                          child: Row(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .min,
                                                            children: [
                                                              // 👉 Only the image is made bigger (18 → 22)
                                                              if (widget
                                                                      .gendergroupname
                                                                      ?.isNotEmpty ??
                                                                  false) ...[
                                                                if (widget
                                                                        .gendergroupname ==
                                                                    'M')
                                                                  Image.asset(
                                                                    CommonImages
                                                                        .boyimage,
                                                                    height: 27,
                                                                    width: 20,
                                                                  )
                                                                else if (widget
                                                                        .gendergroupname ==
                                                                    'F')
                                                                  Image.asset(
                                                                    CommonImages
                                                                        .girlimage,
                                                                    height: 27,
                                                                    width: 20,
                                                                  ),
                                                              ],

                                                              if (widget
                                                                      .agecategory
                                                                      ?.isNotEmpty ??
                                                                  false) ...[
                                                                Text(
                                                                  widget
                                                                      .agecategory!,
                                                                  style:
                                                                      TextStyle(
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .bold,
                                                                    color: isDisabled
                                                                        ? Colors
                                                                            .grey
                                                                            .shade500
                                                                        : const Color
                                                                            .fromARGB(
                                                                            255,
                                                                            12,
                                                                            12,
                                                                            12),
                                                                    fontSize:
                                                                        10,
                                                                  ),
                                                                ),
                                                              ],
                                                            ],
                                                          ),
                                                        ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ],

                                            const SizedBox(height: 5),

                                            // const SizedBox(height: 4),
                                            if (widget.consultationdays !=
                                                    null &&
                                                widget.consultationdays!
                                                    .isNotEmpty)
                                              SizedBox(
                                                width: 300,
                                                child: SingleChildScrollView(
                                                  scrollDirection:
                                                      Axis.horizontal,
                                                  child: Row(
                                                    children: [
                                                      FaIcon(
                                                        FontAwesomeIcons
                                                            .userDoctor,
                                                        size: 13,
                                                        color: isDisabled
                                                            ? disabledColor
                                                            : Provider.of<
                                                                        ColorNotifier>(
                                                                    context)
                                                                .selectedColor,
                                                      ),
                                                      const SizedBox(width: 6),

                                                      // Map each day into a styled container
                                                      ...widget
                                                          .consultationdays!
                                                          .map((day) {
                                                        return Container(
                                                          margin:
                                                              const EdgeInsets
                                                                  .only(
                                                                  right: 3),
                                                          padding:
                                                              const EdgeInsets
                                                                  .symmetric(
                                                            horizontal: 3,
                                                          ),
                                                          decoration:
                                                              BoxDecoration(
                                                            // use a soft background
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        2),
                                                            border: Border.all(
                                                              color: isDisabled
                                                                  ? disabledColor
                                                                  : Provider.of<
                                                                              ColorNotifier>(
                                                                          context)
                                                                      .selectedColor,
                                                              width: 1,
                                                            ),
                                                          ),
                                                          child: Text(
                                                            day.toString(),
                                                            style: TextStyle(
                                                              fontSize:
                                                                  FontSizes.body(
                                                                          context) -
                                                                      3,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w500,
                                                              color: isDisabled
                                                                  ? disabledColor
                                                                  : Colors
                                                                      .blueGrey
                                                                      .shade800,
                                                            ),
                                                          ),
                                                        );
                                                      }).toList(),
                                                    ],
                                                  ),
                                                ),
                                              ),

                                            if (isDisabled == true &&
                                                widget.leavestatus == true) ...[
                                              Text(
                                                widget.leavemessage.toString(),
                                                style: TextStyle(
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: FontSizes.body(
                                                            context) -
                                                        1,
                                                    color: Colors.red),
                                              )
                                            ] else ...[
                                              Column(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.start,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  if (widget.consultationremarks
                                                      .isEmpty) // Check if consultationremarks is empty
                                                    const SizedBox.shrink()
                                                  else ...[
                                                    const SizedBox(
                                                      height: 2,
                                                    ),
                                                    RichText(
                                                      text: TextSpan(
                                                        children: [
                                                          const WidgetSpan(
                                                              child: Icon(
                                                            Icons.message,
                                                            size: 12,
                                                          )),
                                                          const WidgetSpan(
                                                            child: SizedBox(
                                                              width: 7,
                                                            ),
                                                          ),
                                                          TextSpan(
                                                            text: widget
                                                                .consultationremarks, // Use an empty string if null
                                                            style: TextStyle(
                                                              fontSize: 11,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold,
                                                              color: isDisabled
                                                                  ? disabledColor
                                                                  : Colors
                                                                      .black,
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ],
                                                ],
                                              )
                                            ]
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),

                                  onExpansionChanged: (bool expanded) {
                                    _isExpandedforDialogueOpens = expanded;
                                    if (!expanded) {
                                      _bookingevenDialogueOpens =
                                          false; // 👈 reset when collapsed
                                      _bookingmornDialogueOpens = false;
                                      return;
                                    }
                                    widget.onTap?.call();
                                    if (isDisabled) return;

                                    onrefreshindicatorpressed(tokenProvider);
                                    if (expanded) {
                                      if (tokenProvider.futureTokens == null) {
                                        tokenProvider.fetchTokens(
                                            widget.doctor?.hosuconsultant ?? 0,
                                            widget.hopId ?? 0,
                                            widget.date ?? '',
                                            0,
                                            widget.showPhoneTokensInsteadOfAllTokens ??
                                                false,
                                            widget.tokenHistoryTokenTypes ?? '',
                                            sectiondata,
                                            widget.hospitalcentrecode ?? 0,
                                            );
                                      }
                                    }
                                  },

                                  children: [
                                    FutureBuilder<TokenModel?>(
                                      future: tokenProvider.futureTokens,
                                      builder: (context, snapshot) {
                                        if (snapshot.connectionState ==
                                            ConnectionState.waiting) {
                                          return const Padding(
                                            padding: EdgeInsets.all(12.0),
                                            child: SizedBox(
                                              width: 30.0,
                                              height: 30.0,
                                              child: CustomProgressIndicator(),
                                            ),
                                          );
                                        } else if (snapshot.hasError) {
                                          return Padding(
                                            padding: const EdgeInsets.all(12.0),
                                            child: Text(
                                                'Error: ${snapshot.error}'),
                                          );
                                        } else if (!snapshot.hasData ||
                                            snapshot.data == null) {
                                          return const Padding(
                                            padding: EdgeInsets.all(12.0),
                                            child: Text(
                                              'No morning tokens available',
                                              style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                color: Colors.grey,
                                                // fontStyle: FontStyle.italic
                                              ),
                                            ),
                                          );
                                        } else if (snapshot.data != null &&
                                            snapshot.data!.bookingdata !=
                                                null) {
                                          final message = snapshot
                                                  .data
                                                  ?.bookingdata
                                                  ?.first
                                                  .message ??
                                              '';
                                          return Padding(
                                            padding: const EdgeInsets.all(12.0),
                                            child: Text(
                                              message,
                                              style: TextStyle(
                                                  fontWeight: FontWeight.bold,
                                                  color: Colors.grey,
                                                  fontSize:
                                                      FontSizes.body(context)
                                                  // fontStyle: FontStyle.italic
                                                  ),
                                            ),
                                          );
                                        } else {
                                          final morningOrEveningToken = snapshot
                                              .data?.data?[0].bookingname;

                                          // final bookingMornStatusMessage = snapshot
                                          //     .data?.data?[0].bookingstatus;

                                          bookingMornStatusMessage = snapshot
                                                  .data
                                                  ?.data?[0]
                                                  .bookingstatus ??
                                              '';

                                          if (_isExpandedforDialogueOpens &&
                                              bookingMornStatusMessage
                                                  .isNotEmpty &&
                                              !_bookingmornDialogueOpens) {
                                            _bookingmornDialogueOpens = true;

                                            WidgetsBinding.instance
                                                .addPostFrameCallback((_) {
                                              if (!mounted) return;
                                              showBookingStatusMessage(
                                                context,
                                                bookingMornStatusMessage,
                                              );
                                            });
                                          }

                                          return _buildTokenChipList(
                                            context,
                                            snapshot.data?.data?[0]
                                                    .tokenarray ??
                                                [],
                                            tokenProvider,
                                            morningOrEveningToken ?? '',
                                          );
                                        }
                                      },
                                    ),
                                    FutureBuilder<TokenModel?>(
                                      future: tokenProvider.futureTokens,
                                      builder: (context, snapshot) {
                                        Widget content;
                                        if (snapshot.connectionState ==
                                            ConnectionState.waiting) {
                                          return const Padding(
                                            padding: EdgeInsets.all(12.0),
                                            child: SizedBox(
                                              width: 30.0,
                                              height: 30.0,
                                              child: CustomProgressIndicator(),
                                            ),
                                          );
                                        } else if (snapshot.hasError) {
                                          return Padding(
                                            padding: const EdgeInsets.all(12.0),
                                            child: Text(
                                                'Error: ${snapshot.error}'),
                                          );
                                        } else if (!snapshot.hasData ||
                                            snapshot.data == null) {
                                          return const Padding(
                                            padding: EdgeInsets.all(12.0),
                                            child: Text(
                                              'No Evening tokens available',
                                              style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                color: Colors.grey,
                                                // fontStyle: FontStyle.italic
                                              ),
                                            ),
                                          );
                                        } else if (snapshot.data != null &&
                                            snapshot.data!.bookingdata !=
                                                null) {
                                          String message = snapshot
                                                  .data
                                                  ?.bookingdata
                                                  ?.first
                                                  .message ??
                                              '';
                                          return Padding(
                                            padding: const EdgeInsets.all(8),
                                            child: Text(
                                              message,
                                              style: TextStyle(
                                                  fontWeight: FontWeight.bold,
                                                  color: Colors.grey,
                                                  fontSize:
                                                      FontSizes.body(context)
                                                  // fontStyle: FontStyle.italic
                                                  ),
                                            ),
                                          );
                                        } else {
                                          final items = snapshot.data?.data;

                                          if (items != null &&
                                              items.length > 1 &&
                                              items[1] != null) {
                                            final morningtokenoreveningtoken =
                                                items[1].bookingname;

                                            //final bookingEvenStatusMessage = items[1].bookingstatus;

                                            bookingEvenStatusMessage =
                                                items[1].bookingstatus;

                                            if (_isExpandedforDialogueOpens &&
                                                bookingEvenStatusMessage
                                                    .isNotEmpty &&
                                                bookingMornStatusMessage
                                                    .isEmpty &&
                                                !_bookingevenDialogueOpens) {
                                              _bookingevenDialogueOpens = true;
                                              WidgetsBinding.instance
                                                  .addPostFrameCallback((_) {
                                                showBookingStatusMessage(
                                                  context,
                                                  bookingEvenStatusMessage,
                                                );
                                              });
                                            }

                                            content = _buildTokenChipList(
                                                context,
                                                items[1].tokenarray,
                                                tokenProvider,
                                                morningtokenoreveningtoken);
                                          } else {
                                            content = const SizedBox.shrink();
                                          }
                                        }
                                        return content;
                                      },
                                    ),
                                  ],
                                ),
                              ),
                            ))),
                  ),
                  if (widget.recentlyvisited != null &&
                      widget.recentlyvisited != 0)
                    Positioned(
                      top: 6,
                      right: 6,
                      width: 90,
                      child: InwardNotchContainer(
                        text: 'Recently Visited',
                        textfontSize: 9,
                        textcolor: isDisabled ? disabledColor : Colors.white,
                        colorHex: isDisabled
                            ? '#${disabledColor.value.toRadixString(16).substring(2)}'
                            : '#${Provider.of<ColorNotifier>(context).selectedColor.value.toRadixString(16).substring(2)}',
                      ),
                    ),
                  if (widget.ShowTokenhistory == true)
                    Positioned(
                      bottom: 6,
                      right: 10,
                      width: 30,
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(3),
                          color:
                              Provider.of<ColorNotifier>(context).selectedColor,
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(1),
                          child: CustomIconButton(
                            onTap: () {
                              doctorsavailability();
                            },
                            icon: FontAwesomeIcons.database,
                            iconSize: 14,
                            buttonSize: 20,
                            iconColor: Colors.white,
                            text: 'Token',
                            textColor: Colors.white,
                            textFontsize: 8,
                            textfontweight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  if ((widget.currentTokenColor?.isNotEmpty ?? false) &&
                      ((widget.currenttoken ?? 0) != 0) &&
                      (widget.currenttokenStatus?.isNotEmpty ?? false))
                    Positioned(
                        top: 18,
                        left: 20,
                        child: CurrentTokenCircle(
                          isOpenToWork: true,
                          currentTokenColor: widget.currentTokenColor!,
                          currentTokenStatus: widget.currenttokenStatus!,
                          currentToknNo: widget.currenttoken!,
                        )),
                  if (widget.showAppChartInDoctorCradsStackPosition == true)
                    Positioned(
                      bottom: 6,
                      right: 45,
                      width: 30,
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(3),
                          color:
                              Provider.of<ColorNotifier>(context).selectedColor,
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(1),
                          child: CustomIconButton(
                            onTap: () {
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) =>
                                          AppointmentChartMain(
                                            doctorcard: widget,
                                            user: widget.user,
                                            hosuhospital: sectiondata,
                                            hospitalCentreCode: widget.hospitalcentrecode ?? 0
                                          )));
                            },
                            icon: MdiIcons.chartBox,
                            iconSize: 16,
                            buttonSize: 20,
                            iconColor: Colors.white,
                            text: 'Chart',
                            textColor: Colors.white,
                            textFontsize: 8,
                            textfontweight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildTokenChipList(
    BuildContext context,
    List<Token> tokens,
    TokenProvider tokenProvider,
    String morning_or_evening,
  ) {
    final ScrollController _scrollController = ScrollController();

    return IntrinsicHeight(
      // ✅ Auto-sizes to TokenButton height
      child: Stack(
        children: [
          // ✅ Horizontal scroll with lazy-ish loading
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            controller: _scrollController,
            padding: const EdgeInsets.all(6),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: List.generate(tokens.length, (index) {
                final token = tokens[index];
                return Padding(
                  padding: const EdgeInsets.only(right: 10),
                  child: TokenButton(
                    changeAmountForPatientCardToken: false,
                    token: token,
                    selectedToken: tokenProvider.selectedToken,
                    tokenColor: ColorConstants()
                        .hexToColor(token.tokenColor ?? "#000000", context),
                    onConfirm: (token) async {
                      if (guardTokenConfirmation) return;
                      guardTokenConfirmation = true;
                      try {
                        await tokenProvider.confirmAppointment(
                          user: widget.user,
                          token: token,
                          patientId: widget.hopId ?? 0,
                          hosufinancialyear: finanacialyeardata,
                          sucompany: sectiondata,
                          context: context,
                          hospitalcentreCode: widget.hospitalcentrecode ?? 0
                        );

                        if (!context.mounted) return;
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => TokenOverlayScreen(
                              changeAmountForPatientCardToken: false,
                              buttonText3: widget.buttonText3,
                              showConfirmButton: widget.showConfirmButton,
                              showPhoneTokensInsteadOfAllTokens:
                                  widget.showPhoneTokensInsteadOfAllTokens ??
                                      false,
                              hospitalcentreCode: widget.hospitalcentrecode ?? 0,
                              onRefresh: () {
                                tokenProvider.fetchTokens(
                                    widget.doctor?.hosuconsultant ?? 0,
                                    widget.hopId ?? 0,
                                    widget.date ?? '',
                                    0,
                                    widget.showPhoneTokensInsteadOfAllTokens ??
                                        false,
                                    widget.tokenHistoryTokenTypes ?? '',
                                    sectiondata,
                                     widget.hospitalcentrecode ?? 0,);
                              },
                              user: widget.user,
                              doctor: widget.doctor!,
                              patientId: widget.hopId ?? 0,
                              date: widget.date ?? '',
                              patient: widget.patient,
                              selectedToken: tokenProvider.selectedToken!,
                            ),
                          ),
                        );
                      } catch (error) {
                        if (!context.mounted) return;
                        showDialog(
                          context: context,
                          barrierDismissible: false,
                          builder: (context) => ErrorDialogWidget(
                            logoutdesign: false,
                            title: 'Confirmation error',
                            message:
                                'The token is already on hold. Choose another one',
                            imagePath: CommonImages.confirmationerror,
                            buttonText: 'Retry',
                            onfirstbuttonpressed: () {
                              Navigator.of(context).pop();
                              onrefreshindicatorpressed(tokenProvider);
                            },
                            showSecondButton: false,
                            buttonTexttwo: 'Yes',
                          ),
                        );
                      } finally {
                        // 🔓 Always release the guard
                        guardTokenConfirmation = false;
                      }
                    },
                    bookingTypes: '${token.bookingTypes}',
                    consultationTime: '${token.consultationTime}',
                    morning_or_eveningtoken: morning_or_evening,
                  ),
                );
              }),
            ),
          ),

          // ✅ Scroll arrows (desktop only)
          if (isDesktopPlatform())
            Positioned(
              left: 0,
              top: 40,
              child: ScrollArrow(
                backgroundColor:
                    Provider.of<ColorNotifier>(context).selectedColor,
                size: 27,
                scrollController: _scrollController,
                isLeft: true,
              ),
            ),
          if (isDesktopPlatform())
            Positioned(
              right: 0,
              top: 40,
              child: ScrollArrow(
                backgroundColor:
                    Provider.of<ColorNotifier>(context).selectedColor,
                size: 27,
                scrollController: _scrollController,
                isLeft: false,
              ),
            ),
        ],
      ),
    );
  }
}
