import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:homes/Controllers/Booking_Screen_Controllers/Consultation_Print.dart';
import 'package:homes/Controllers/patintcard_showpatintinfo_controller.dart';
import 'package:homes/Controllers/Registration_Screen_Controllers/Edit_Patientdata_Controller.dart';
import 'package:homes/Global_Widgets/Cards/Admission_Card/admissioncard.dart';
import 'package:homes/Global_Widgets/Cards/AppointmentCard/appointmentCard.dart';
import 'package:homes/Global_Widgets/Cards/Patient_Card/patient_card_helpers/patient_card_indicators.dart';
import 'package:homes/Global_Widgets/Cards/Patient_Card/patient_card_helpers/patient_card_info_split/patient_card_image_info.dart';
import 'package:homes/Global_Widgets/Cards/Patient_Card/patient_card_helpers/patient_card_info_split/patient_card_basic_info.dart';
import 'package:homes/Global_Widgets/Cards/Patient_Card/patient_card_helpers/patient_card_info_split/patient_card_positioned_info.dart';
import 'package:homes/Global_Widgets/Cards/Patient_Card/warning/Dob_warning_dialogue.dart';
import 'package:homes/Global_Widgets/Cards/Patient_Card/patient_card_helpers/patient_card_cancel_infos/patient_card_cancel_dialogue.dart';
import 'package:homes/Global_Widgets/Cards/Patient_Card/patient_card_helpers/patient_card_cancel_infos/patient_card_cancellation_detail.dart';
import 'package:homes/Global_Widgets/Cards/Patient_Card/patient_card_helpers/patient_card_actionpanes/patient_card_endactionpane.dart';
import 'package:homes/Global_Widgets/Cards/Patient_Card/patient_card_helpers/patient_card_actionpanes/patient_card_startactionpane.dart';
import 'package:homes/Global_Widgets/Cards/Patient_Card/patient_card_helpers/patient_card_tab_bar.dart';
import 'package:homes/Global_Widgets/Common_Print/Card_Print.dart';
import 'package:homes/Global_Widgets/Common_Print/Common_Print_Screen.dart';
import 'package:homes/Global_Widgets/Common_Print/Label_Print_Function.dart';
import 'package:homes/Global_Widgets/Cards/Consultation_Card/consultationCard.dart';
import 'package:homes/Global_Widgets/CustomBottomsheet.dart';
import 'package:homes/Global_Widgets/keyboard_Listeners/escape_listener.dart';
import 'package:homes/utils/date_converters/Date_Converter.dart';
import 'package:homes/Global_Widgets/Cards/Doctor_Card/Doctortile.dart';
import 'package:homes/Global_Widgets/OPIP_Common_widgets/OPIP_Common_Footer_Indicator.dart';
import 'package:homes/Global_Widgets/OP_Billing_States/Choice_Chip_State.dart';
import 'package:homes/Global_Widgets/Cards/Patient_Card/patient_card_helpers/PatientCard_helper_methods.dart';
import 'package:homes/Models/IP_Billing_Models/IP_Patient_Card_Model.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:homes/Models/OP_BillScreen_Models/Patient_Bill_Card_Model.dart';
import 'package:homes/Models/Patient_Model.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:homes/View/appointment_folder/Booking_Screen.dart';
import 'package:homes/constants/color_consts.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/constants/assets_image_constants.dart';
import 'package:homes/theme/base/app_fontsize.dart';
import 'package:homes/Providers/Starting_Page_Provider.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:homes/Global_Widgets/Boxshadow_Container.dart';

class PatientCard extends StatefulWidget {
  final LoginModel user;
  final int? userId;
  final int hopapatint;
  final String? name;
  final String? age;
  final String? sex;
  final String? phone;
  final String? image;
  final String? patientId;
  final String? location;
  final String? houseName;
  final String? dateOfAdmission;
  final String? ward;
  final String? postoffice;
  final String patienttype;
  final bool showrighticon;
  final int? index;
  final Function(String)? doctorname;
  final double? tileHeight;
  final bool? showCreditIndicator;
  final bool? showBillingIndicator;
  final bool? tokenstatus;
  final String? message;
  final bool? navigatetoscreens;
  final bool? showpatientdetails;
  final bool? advancesearchslideaction;
  final VoidCallback? onslide1;
  final VoidCallback? onslide2;
  final VoidCallback? onslide3;
  final String? lastvisiteddate;
  final List<Map<String, dynamic>>? jsonData;
  final List<Map<String, dynamic>>? admissionData;
  final List<Map<String, dynamic>>? bookingData;
  final List<Map<String, dynamic>>? patientBlockDetails;
  final PatientBillingCardModel? patientbill;
  final InpatientCardModel? ippatientbill;
  final List<realavailableoptiondetails>? availableRights;
  final bool? showedgecoloronrightside;
  final bool? advancesearchpatientdetails;
  final double? needelevation;
  final Color? borderColor;
  final bool forbedscreensize;
  final bool showpatienteditdetails;
  final String? hosuconsultant;
  final double? messagefontsize;
  final bool showpatintinfo;
  final bool
      bookdoctorfromanotherscreen; // for booking a patient from the patient history
  final Widget? ScreenName;
  final bool showleftsideedgecolor;
  final bool showstartaction;
  final bool enablebookingfrombottomsheet;
  final bool consultationcancellation;
  final String? lastvisistconsultantname;
  final String? concession;
  final String? credit;
  final String? creditcolor;
  final String? concessioncolor;
  final int? admittedstatus;
  final String? admittedstatuscolor;
  final int? inpatientno;
  final int? mlcstatus;
  final String? mlcstatuscolor;
  final String? wardnumber;
  final String? bednumber;
  final String? admittedate;
  final String? admittedconsultant;
  final String? consultationcolor;
  final String? consultationname;
  final String? discardstatus;
  final bool goToBookingNotPatientInfo;
  final VoidCallback? goToBookingFunction;
  final String whichScreen;
  final bool showPatientBlockScreen;
  final bool showblockscreen;
  final bool showunblockscreen;
  final int? hopapatientblocking;
  final bool showendactionpane;
  final VoidCallback? clearDataBeforeNavigatingtoBlock;
  final bool? showPostponeOptionInAppointmentCard;
  final bool? goToPhoneBooking;
  final String? bedCategory;
  final String? billCategory;
  final bool? showBedEntryPass;
  final String? bookedby;
  final String? bookingremarks;
  final bool? showReportOption;
  final VoidCallback? dobNotDefinedCloseDialogue;
  final int? tokenNo; //--------------------------------this is for appointment chart screen circle token time show
  final String? consultationtime; //----------------------------------------------- ,, -------------------
  final String? tokenColor; //----------------------------------------------------- ,, ---------------------
  final bool? showPatientLinking;
  final bool? showCFrom;
  const PatientCard({
    super.key,
    required this.user,
    this.onslide1,
    this.borderColor,
    this.onslide3,
    this.needelevation,
    this.advancesearchpatientdetails,
    this.advancesearchslideaction = false,
    this.showedgecoloronrightside,
    this.showpatientdetails,
    this.navigatetoscreens,
    this.availableRights,
    this.doctorname,
    this.index,
    this.userId,
    this.image,
    this.name,
    this.age,
    this.sex,
    this.message,
    this.phone,
    this.patientId,
    this.location,
    this.showrighticon = false,
    this.houseName,
    this.dateOfAdmission = '',
    this.patienttype = "OP",
    this.ward,
    this.postoffice,
    this.tileHeight,
    this.showCreditIndicator,
    this.showBillingIndicator,
    this.jsonData,
    this.patientbill,
    this.ippatientbill,
    this.lastvisiteddate,
    this.tokenstatus,
    this.admissionData,
    this.bookingData,
    this.hosuconsultant,
    this.messagefontsize,
    this.onslide2,
    required this.hopapatint,
    required this.showstartaction,
    required this.showpatienteditdetails,
    required this.forbedscreensize,
    required this.showpatintinfo,
    required this.bookdoctorfromanotherscreen,
    this.ScreenName,
    required this.showleftsideedgecolor,
    required this.enablebookingfrombottomsheet,
    required this.consultationcancellation,
    this.lastvisistconsultantname,
    this.concession,
    this.credit,
    this.creditcolor,
    this.concessioncolor,
    this.admittedstatus,
    this.admittedstatuscolor,
    this.inpatientno,
    this.mlcstatus,
    this.mlcstatuscolor,
    this.wardnumber,
    this.bednumber,
    this.admittedate,
    this.admittedconsultant,
    this.consultationcolor,
    this.consultationname,
    required this.goToBookingNotPatientInfo,
    this.goToBookingFunction,
    this.discardstatus,
    required this.whichScreen,
    required this.showPatientBlockScreen,     
    required this.showblockscreen,
    required this.showunblockscreen,
    this.hopapatientblocking,
    this.patientBlockDetails,
    required this.showendactionpane,
    this.clearDataBeforeNavigatingtoBlock,
    this.showPostponeOptionInAppointmentCard,
    this.goToPhoneBooking,
    this.bedCategory,
    this.billCategory,
    this.showBedEntryPass,
    this.bookedby,
    this.bookingremarks,
    this.showReportOption,
    this.dobNotDefinedCloseDialogue,
    this.tokenNo,
    this.consultationtime,
    this.tokenColor,
    this.showPatientLinking,
    this.showCFrom,
  });

  @override
  State<PatientCard> createState() => PatientCardState();
}

class PatientCardState extends State<PatientCard>
    with TickerProviderStateMixin {
  TextEditingController reasoncontroller = TextEditingController();
  late TabController _tabController;

  String? fromDateStr;
  String? toDateStr;
  String selectedDateFilter = 'All Time';

  int sectiondata = 0;
  int finanacialyeardata = 0;
  int? expandedIndex;
  int? selectedRowIndex;

  late double screenWidth;

  bool _isPressed = false;
  bool dateshow = false;
  bool showcustom = false;
  bool openprevisit = false;
  bool _isHandlingCardTap = false;
  bool showPatientBlockScreen = false;
  bool _guarddobWarningShown = false;

  List<Map<String, dynamic>> filteredconsultedDetails = [];
  List<Map<String, dynamic>> filteredadmittedDetails = [];
  List<Map<String, dynamic>> filteredbookingDetails = [];

  var consultationDetails;
  var admissiondetails;
  var bookingdetails;

@override
void initState() {
    _tabController = TabController(length: 3, vsync: this);
    super.initState();

    _applyPredefinedFilter("All Time", '', '', '', openprevisit);
  }

@override
void dispose() {
  reasoncontroller.dispose();
  super.dispose();
}

  @override
void didChangeDependencies() {
    super.didChangeDependencies();

    sectiondata =
        context.watch<startingpageprovider>().selectedsection!.toInt();
    finanacialyeardata =
        context.watch<startingpageprovider>().selectedfinancialyear!.toInt();
    screenWidth = MediaQuery.of(context).size.width;
  }

  @override
  Widget build(BuildContext context) {
    if (widget.index != null) {
      selectedRowIndex = null;
    }
    return _buildListTile();
  }

  Widget _buildListTile({
    bool fromDialog = false,
  }) {
    if (!_guarddobWarningShown &&
        widget.age == 'Date of birth not defined' &&
        !fromDialog && (widget.whichScreen != 'Quick_Search') &&
        (widget.hopapatientblocking ?? 0) == 0) {
      _guarddobWarningShown = true; // mark as shown
      WidgetsBinding.instance.addPostFrameCallback((_) {
        showDobWarningMessage(
          context: context,
          user: widget.user,
          mobileNo: widget.phone,
          hopapatient: widget.hopapatint,
          whichScreen: widget.whichScreen,
          patientId: widget.patientId ?? '',
          showpatientdetails: widget.showpatienteditdetails,
          onClosePressed: () {
            if (widget.dobNotDefinedCloseDialogue != null) {
              widget.dobNotDefinedCloseDialogue!.call();
            }
          },
        );
      });
    }

    final bool showBlockAction = widget.showPatientBlockScreen == true &&
        widget.showblockscreen == true &&
        widget.hopapatientblocking != null &&
        widget.hopapatientblocking! == 0;

    final bool showUnblockAction = widget.showPatientBlockScreen == true &&
        widget.showunblockscreen == true &&
        widget.hopapatientblocking != null &&
        widget.hopapatientblocking! > 0;

    final blockCount = widget.hopapatientblocking ?? 0;
    final blockDetails = widget.patientBlockDetails;

    return Stack(
      clipBehavior: Clip.none,
      children: [
        InkWell(
          onTap: () async {
            if (_isHandlingCardTap) return; // 🔥 Prevent double taps

            _isHandlingCardTap = true;

            try {
              if (widget.goToBookingNotPatientInfo == true &&
                  (widget.hopapatientblocking ?? 0) == 0) {
                widget.goToBookingFunction!();
                return;
              }

              if (widget.showpatintinfo == true &&
                  widget.goToBookingNotPatientInfo == false &&
                  (widget.hopapatientblocking ?? 0) == 0) {
                String mobilenumbr = widget.phone.toString();

                await opnpatientinfojasper(
                  mobilenumbr,
                  context,
                  widget.hopapatint,
                );
                return;
              }

              if (context.mounted) {
                CoreConsts().showCustomSnackBar(
                  context: context,
                  showCloseIcon: true,
                  borderColor: ColorConstants.brightRed,
                  message: 'Patient data cannot be displayed',
                  subMessage: "You don’t have access to this patient’s info.",
                  color: Colors.red,
                  duration: 3,
                );
              }
            } finally {
              // 🔥 Always free the lock after function completes
              Future.delayed(const Duration(milliseconds: 200), () {
                _isHandlingCardTap = false;
              });
            }
          },
          child: SizedBox(
              height: widget.tileHeight,
              child: customContainerWithNeumorphism(
                color: widget.discardstatus?.trim().isNotEmpty ?? false
                    ? Colors.grey.shade400
                    : blockCount > 0
                        ? const Color(0xFFFFE0B2)
                        : Colors.white,
                // borderColor:
                //     widget.borderColor ?? Colors.grey.shade300, // Border color
                border: (widget.mlcstatus ?? 0) != 0 &&
                        (widget.mlcstatuscolor?.isNotEmpty ?? false)
                    ? Border(
                        top: BorderSide(
                          color: ColorConstants()
                              .hexToColor(widget.mlcstatuscolor!, context),
                          width: 1,
                        ),
                        bottom: BorderSide(
                          color: ColorConstants()
                              .hexToColor(widget.mlcstatuscolor!, context),
                          width: 1,
                        ),
                      )
                    : Border.all(
                        color: widget.borderColor ?? Colors.grey.shade200,
                        width: 1,
                      ),
                borderRadius: 0,
                lightShadowColor:
                    Colors.black.withOpacity(widget.needelevation ?? 0.2),
                darkShadowColor:
                    Colors.white.withOpacity(widget.needelevation ?? 0.7),
                blurRadius: 10,
                offsetX: 5,
                offsetY: 5,
                child: ClipRect(
                  child: Slidable(
                    startActionPane: buildPatientStartActionPane(
                        context: context,
                        fromDialog: fromDialog,
                        screenWidth: screenWidth,
                        widget: widget),
                    endActionPane: buildPatientEndActionPane(
                      fromDialog: fromDialog,
                      showBlockAction: showBlockAction,
                      showUnblockAction: showUnblockAction,
                      widget: widget,
                      screenWidth: screenWidth,
                      sectiondata: sectiondata,
                      finanacialyeardata: finanacialyeardata,
                      context: context,
                    ),
                    child: SizedBox(
                      child: Row(
                        children: [
                          if (widget.showleftsideedgecolor == true &&
                              !fromDialog) ...[
                            (((widget.consultationname?.isNotEmpty ??
                                        true &&
                                            widget.consultationname != null) ||
                                    (widget.consultationcolor?.isNotEmpty ??
                                        true &&
                                            widget.consultationcolor != null)))
                                ? buildleftIndicator(
                                    // Provider.of<ColorNotifier>(context).selectedColor,
                                    ColorConstants().hexToColor(
                                        widget.consultationcolor.toString(),
                                        context),
                                    widget.consultationname.toString(),
                                    8)
                                : buildIndicator(
                                    Provider.of<ColorNotifier>(context)
                                        .selectedColor,
                                  )
                          ] else if (widget.showleftsideedgecolor == true &&
                              fromDialog) ...[
                            (((widget.consultationname?.isEmpty ??
                                        true &&
                                            widget.consultationname == null) ||
                                    (widget.consultationcolor?.isEmpty ??
                                        true &&
                                            widget.consultationcolor == null)))
                                ? const SizedBox.shrink()
                                : buildleftIndicator(
                                    // Provider.of<ColorNotifier>(context).selectedColor,
                                    ColorConstants().hexToColor(
                                        widget.consultationcolor.toString(),
                                        context),
                                    widget.consultationname.toString(),
                                    8),
                          ],
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                (!widget.forbedscreensize &&
                                            (((widget.mlcstatus ?? 0) != 0)) ||
                                        (widget.credit?.isNotEmpty ?? false) ||
                                        ((widget.discardstatus
                                                ?.trim()
                                                .isNotEmpty ??
                                            false)) ||
                                        (widget.concession?.isNotEmpty ??
                                            false))
                                    ? patientCardIndicators(widget: widget)
                                    : const SizedBox.shrink(),
                                Padding(
                                  padding:
                                      const EdgeInsets.only(left: 5, top: 1),
                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      patientCardImage(
                                        context: context,
                                        isPressed: _isPressed,
                                        copyPatientID: () {
                                          if (widget.patientId != null &&
                                              widget.patientId!.isNotEmpty) {
                                            Clipboard.setData(ClipboardData(
                                                text: widget.patientId ?? ''));

                                            setState(() => _isPressed =
                                                true); // ✅ change background on press

                                            // Reset after 1 second
                                            Future.delayed(
                                                const Duration(seconds: 1), () {
                                              if (mounted) {
                                                setState(
                                                    () => _isPressed = false);
                                              }
                                            });
                                          }
                                        },
                                        onImageTap: () {
                                          if (widget.onslide2 != null) {
                                            widget.onslide2!();
                                          }
                                          if (!fromDialog &&
                                              !widget.showrighticon) {
                                            Map<String, dynamic>
                                                patientdetails = {};

                                            showExpandedInfo('Patient Details',
                                                patientdetails);
                                          }
                                        },
                                        screenWidth: screenWidth,
                                        widget: widget,
                                      ),
                                      SizedBox(
                                        height:
                                            !widget.forbedscreensize ? 80 : 70,
                                        child: const VerticalDivider(
                                          color: Color(0xffb0bec5),
                                          thickness: 1,
                                        ),
                                      ),
                                      patientCardBasicInfo(
                                        blockCount: blockCount,
                                        blockDetails: blockDetails,
                                        context: context,
                                        widget: widget,
                                      )
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          if ((!fromDialog && widget.showendactionpane) ||
                              (showBlockAction || showUnblockAction))
                            buildIndicator(
                              Provider.of<ColorNotifier>(
                                      context) //=========. used in advance search patient card
                                  .selectedColor,
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
              )),
        ),
        ...buildPatientCardPositionedInfo(
            blockCount: blockCount,
            cardPrintFunction: () async {
              final navigatorContext =
                  Navigator.of(context, rootNavigator: true).context;

              await printRegistrationCard(
                  context: navigatorContext, hopapatient: widget.hopapatint);
            },
            context: context,
            labelPrintFunction: () async {
              final navigatorContext1 =
                  Navigator.of(context, rootNavigator: true).context;

              await printRegistrationLabelszpl(
                context: navigatorContext1,
                hopapatient: widget.hopapatint,
              );
            },
            screenWidth: screenWidth,
            widget: widget)
      ],
    );
  }

  Future<void> opnpatientinfojasper(
    String mobileno,
    BuildContext context,
    int hopapatient,
  ) async {
    final controller = PatientController();

    Patient patient =
        await controller.fetchEditpatientData(hopapatient, mobileno, context);

    if (patient != null) {
      navigatetojasperscreen(patient, hopapatient);
    }
  }

  void navigatetojasperscreen(Patient patient, int hopapatient) {
    sendPatientToJasper(
            patient: patient,
            context: context,
            user: widget.user,
            circularprogressindicator: true)
        .then((pdfData) {
      if (pdfData != null && context.mounted) {
        Navigator.of(context, rootNavigator: true).push(
          MaterialPageRoute(
            builder: (_) => InpatientAdvanceReceiptPrintScreen(
              pdfData: pdfData,
              user: widget.user,
              location: 'patientinfo',
              hopapatient: hopapatient,
              printAutomaticallyFromInitState: false,
            ),
          ),
        );
      }
    });
  }

  void handleCardTapping(Map<String, dynamic> detail) {
    final doctorName = detail['doctorname']?.toString() ?? '';

    // Callback if provided
    if (widget.doctorname != null) {
      widget.doctorname!(doctorName);
    }

    if (!widget.bookdoctorfromanotherscreen) {
      Navigator.pop(context, doctorName);
    } else if (widget.enablebookingfrombottomsheet == true) {
      // Booking from bottom sheet
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => PatientBookingScreen(
            user: widget.user,
            availableRights: const [],
            doctorName: doctorName,
            patientNo: widget.patientId,
          ),
        ),
      );
    }
  }

  void _applyPredefinedFilter(String choice, var consultationDetails1,
      var admissiondetails1, var bookingdetails1, openprevisit) {
    DateTime now = DateTime.parse(CoreConsts.currentdate);
    DateTime from;
    DateTime to = now;

    if (openprevisit == true) {
      consultationDetails = consultationDetails1 ?? [];
      admissiondetails = admissiondetails1 ?? [];
      bookingdetails = bookingdetails1 ?? [];
    } else {
      consultationDetails = widget.jsonData ?? [];
      admissiondetails = widget.admissionData ?? [];
      bookingdetails = widget.bookingData ?? [];
    }

    switch (choice) {
      case 'Today':
        from = now;
        break;
      case 'Yesterday':
        from = now.subtract(const Duration(days: 1));
        to = from;
        break;
      case 'Last Week':
        from = now.subtract(const Duration(days: 7));
        break;
      case 'Last Month':
        from = DateTime(now.year, now.month - 1, now.day);
        break;
      default:
        filteredconsultedDetails =
            List<Map<String, dynamic>>.from(consultationDetails ?? []);
        filteredadmittedDetails =
            List<Map<String, dynamic>>.from(admissiondetails ?? []);
        filteredbookingDetails =
            List<Map<String, dynamic>>.from(bookingdetails ?? []);
        return;
    }

    fromDateStr = DateFormat('yyyy-MM-dd').format(from);
    toDateStr = DateFormat('yyyy-MM-dd').format(to);
    _filterDetailsByDate(showcustom = false);
  }

  void _filterDetailsByDate(bool showcustom) {
    if (fromDateStr?.isEmpty ?? true) {
      return;
    }

    DateTime from;
    DateTime to;

    try {
      if (showcustom) {
        final DateFormat inputFormat = DateFormat('dd/MM/yyyy');
        from = inputFormat.parse(fromDateStr!);
        to = inputFormat.parse(toDateStr!);
      } else {
        from = DateTime.parse(fromDateStr!);
        to = DateTime.parse(toDateStr!);
      }
    } catch (e) {
      return;
    }

    final consultationDetailsSafe = widget.jsonData ?? [];
    final admissiondetailsSafe = widget.admissionData ?? [];
    final bookingdetailsSafe = widget.bookingData ?? [];

    filteredconsultedDetails = consultationDetailsSafe.where((item) {
      String? dateStr = item['consultationdate']?.toString();
      if (dateStr == null || dateStr.isEmpty) return false;

      DateTime itemDate = DateTime.tryParse(dateStr) ?? DateTime(2000);
      return itemDate.isAfter(from.subtract(const Duration(days: 1))) &&
          itemDate.isBefore(to.add(const Duration(days: 1)));
    }).toList();

    filteredadmittedDetails = admissiondetailsSafe.where((item) {
      String? dateStr = item['admitteddate']?.toString();
      if (dateStr == null || dateStr.isEmpty) return false;

      DateTime itemDate = DateTime.tryParse(dateStr) ?? DateTime(2000);
      return itemDate.isAfter(from.subtract(const Duration(days: 1))) &&
          itemDate.isBefore(to.add(const Duration(days: 1)));
    }).toList();

    filteredbookingDetails = bookingdetailsSafe.where((item) {
      String? dateStr = item['appointmentdate']?.toString();
      if (dateStr == null || dateStr.isEmpty) return false;

      DateTime itemDate = DateTime.tryParse(dateStr) ?? DateTime(2000);
      return itemDate.isAfter(from.subtract(const Duration(days: 1))) &&
          itemDate.isBefore(to.add(const Duration(days: 1)));
    }).toList();
  }

  void showExpandedInfo(
      String title, Map<String, dynamic> doctorcardvalues) async {
    if (title == 'Patient Details' || title == 'Doctorinfo') {
      if (title == 'Patient Details') {
        var consultationDetails = widget.jsonData;
        var admissiondetails = widget.admissionData;
        var bookingdetails = widget.bookingData;

        if ((consultationDetails != null && consultationDetails.isNotEmpty ||
                admissiondetails != null && admissiondetails.isNotEmpty ||
                bookingdetails != null && bookingdetails.isNotEmpty) &&
            title != 'Doctorinfo') {
          _tabController = TabController(length: 3, vsync: this);
          _applyPredefinedFilter("All Time", '', '', '', false);
          callbottomsheet(consultationDetails, admissiondetails, bookingdetails,
              doctorcardvalues);
        } else {
           if(widget.whichScreen == 'Advance_Search'){

           }else{
             coreconst(context, 'No records found',
              "This patient has no medical records available.");
           }
        }
      } else if (title == 'Doctorinfo') {
        var consultationDetails1 =
            doctorcardvalues['patientprevisits'][0]['consult'];
        var admissiondetails1 =
            doctorcardvalues['patientprevisits'][1]['admit'];
        var bookingdetails1 = doctorcardvalues['patientprevisits'][2]['book'];

        // write the logic for doctor information---------------------
        if (consultationDetails1 != null && consultationDetails1.isNotEmpty ||
            admissiondetails1 != null && admissiondetails1.isNotEmpty ||
            bookingdetails1 != null && bookingdetails1.isNotEmpty) {
          _tabController = TabController(length: 3, vsync: this);

          filteredconsultedDetails =
              List<Map<String, dynamic>>.from(consultationDetails1 ?? []);
          filteredadmittedDetails =
              List<Map<String, dynamic>>.from(admissiondetails1 ?? []);
          filteredbookingDetails =
              List<Map<String, dynamic>>.from(bookingdetails1 ?? []);

          callbottomsheet(consultationDetails1, admissiondetails1,
              bookingdetails1, doctorcardvalues);

          openprevisit = true;

          //  _applyPredefinedFilter('All Time', consultationDetails1 ,admissiondetails1 ,bookingdetails1 , openprevisit);
        } else {
          coreconst(context, 'No records found',
              "Patient hasn't consulted this doctor before.");
        }
      }
    }
  }

  void onBackPressed(){
     fromDateStr == null;
        toDateStr == null;
        final choicechipProvider =
            Provider.of<ChoiceChipProvider>(context, listen: false);
        choicechipProvider.selectIndex(4);
        _applyPredefinedFilter("All Time", consultationDetails,
            admissiondetails, bookingdetails, openprevisit);
        Navigator.pop(context);
  }

//------------------------commonly calling the methode---------------------------------------------
  void callbottomsheet(var consultationDetails, var admissiondetails,
      var bookingdetails, Map<String, dynamic> doctorcardvaluess) {
    bool showdoctorcard = false;
    if (doctorcardvaluess.entries.isNotEmpty) {
      showdoctorcard = true;
    } else {
      showdoctorcard = false;
    }

    CustomBottomSheet.show(
      context: context,
      headerIcon: Icons.bar_chart,
      headerText: "Patient History",
      backgroundColor: Colors.white, // Optional
      onClose: () {
      onBackPressed();
      },

      builder: (context, scrollController) {
        return EscBackHandler(
          onBackPressed: (){
             onBackPressed();
          },
          child: Column(
            children: [
              showdoctorcard
                  ? DoctorTile(
                      ShowTokenhistory: false,
                      needEndSliding: false,
                      fromadvancesearch: false,
                      showinvestigationimage: false,
                      name: doctorcardvaluess['DoctorName'],
                      clinicalUnit: doctorcardvaluess['DoctorClinicalunit'],
                      patientName: doctorcardvaluess['PatientName'],
                      hosuconsultant: doctorcardvaluess['DoctorHosuconsultant'],
                      user: doctorcardvaluess['Users'],
                      consultationremarks:
                          doctorcardvaluess['DoctorConsultationremarks'],
                      displayenglish: doctorcardvaluess['DoctorDisplayEnglish'],
                      currenttoken: doctorcardvaluess['DoctorCurrentTokenNo'],
                      consultationdays:
                          doctorcardvaluess['DoctorConsultationDays'],
                      opDays: doctorcardvaluess['DoctorOpDays'],
                      qualification: doctorcardvaluess['DoctorQualification'],
                      experience: doctorcardvaluess['DoctorExperience'],
                      imageUrl: doctorcardvaluess['DoctorImage'],
                      recentlyvisited: doctorcardvaluess['recentlyvisited'],
                      offtheswipe: false,
                      gendergroupname: doctorcardvaluess['gendergroupname'],
                      agecategory: doctorcardvaluess['agecategory'],
                      currentTokenColor: doctorcardvaluess['currentTokenColor'],
                      currenttokenStatus: doctorcardvaluess['currenttokenStatus'],
                    )
                  : Padding(
                      padding: const EdgeInsets.only(left: 10, right: 10),
                      child: _buildListTile(fromDialog: true),
                    ),
              const SizedBox(
                height: 6,
              ),
              tabbarWidget(tabController: _tabController),
              Expanded(
                  child: TabBarView(
                controller: _tabController,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 2, bottom: 2),
                    child: Padding(
                      padding: const EdgeInsets.only(top: 4, bottom: 4),
                      child: StatefulBuilder(
                        builder: (context, setModalState) {
                          // CLEAN CONSULTATION LIST
                          final List<Map<String, dynamic>>
                              displayConsultationList = filteredconsultedDetails;
          
                          return customContainerWithNeumorphism(
                            width: MediaQuery.sizeOf(context).width * 0.95,
                            padding:
                                const EdgeInsets.only(left: 3, right: 3, top: 2),
                            borderRadius: 0,
                            border: Border.all(
                              color: Colors.blueGrey.shade200,
                              width: 1,
                            ),
                            color: Colors.white,
                            lightShadowColor: Colors.black.withOpacity(0),
                            darkShadowColor: Colors.white.withOpacity(0),
                            blurRadius: 15,
                            spreadRadius: 2,
                            offsetX: 0,
                            offsetY: 0,
                            child: Column(
                              children: [
                                // ------------------- CHOICE CHIPS -------------------
          
                                Consumer<ChoiceChipProvider>(
                                  builder: (context, provider, child) {
                                    return SizedBox(
                                      height: 40.0,
                                      child: ListView.builder(
                                        scrollDirection: Axis.horizontal,
                                        itemCount: provider.choices.length,
                                        itemBuilder: (context, index) {
                                          return Padding(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 4.0),
                                            child: ChoiceChip(
                                              avatar: Icon(
                                                Icons.calendar_month,
                                                size: 18,
                                                color: Provider.of<ColorNotifier>(
                                                        context)
                                                    .selectedColor,
                                              ),
                                              showCheckmark: false,
                                              label: Text(
                                                provider.choices[index],
                                                style: TextStyle(
                                                  fontSize:
                                                      FontSizes.body(context) - 1,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                              selected:
                                                  provider.selectedIndex == index,
                                              onSelected: (selected) {
                                                provider.selectIndex(selected
                                                    ? index
                                                    : provider.selectedIndex);
          
                                                if (provider.choices[index] ==
                                                    'Date') {
                                                  setModalState(
                                                      () => dateshow = true);
          
                                                  showDialog(
                                                    context: context,
                                                    builder: (context) =>
                                                        buildDateRangePopup(
                                                      onCancel: (hide) {
                                                        dateshow = hide;
                                                        fromDateStr = null;
                                                        toDateStr = null;
                                                        setModalState(() {
                                                          _filterDetailsByDate(
                                                              showcustom = true);
                                                        });
                                                      },
                                                      context: context,
                                                      onApply: (from, to) {
                                                        setModalState(() {
                                                          fromDateStr = from;
                                                          toDateStr = to;
                                                          _filterDetailsByDate(
                                                              showcustom = true);
                                                        });
                                                      },
                                                    ),
                                                  );
                                                } else {
                                                  dateshow = false;
                                                  fromDateStr = null;
                                                  toDateStr = null;
          
                                                  setModalState(() {
                                                    _applyPredefinedFilter(
                                                      provider.choices[index],
                                                      consultationDetails,
                                                      admissiondetails,
                                                      bookingdetails,
                                                      openprevisit,
                                                    );
                                                  });
                                                }
                                              },
                                              shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(0),
                                              ),
                                              backgroundColor:
                                                  provider.selectedIndex == index
                                                      ? Colors.grey.shade50
                                                      : Colors.white,
                                            ),
                                          );
                                        },
                                      ),
                                    );
                                  },
                                ),
          
                                // ------------------- CONSULTATION DETAILS LIST -------------------
                                Expanded(
                                  child: displayConsultationList.isEmpty
                                      ? Center(
                                          child: Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              const SizedBox(height: 30),
                                              Image.asset(
                                                CommonImages.nomessagefound,
                                                height: 120,
                                                width: 180,
                                              ),
                                              const Text(
                                                'No consultation details available',
                                                style: TextStyle(
                                                  fontSize: 13,
                                                  fontWeight: FontWeight.bold,
                                                  color: Colors.grey,
                                                ),
                                              ),
                                            ],
                                          ),
                                        )
                                      : ListView.builder(
                                          padding: EdgeInsets.zero,
                                          itemCount:
                                              displayConsultationList.length,
                                          itemBuilder: (context, index) {
                                            final detail =
                                                displayConsultationList[index];
          
                                            DateTime? parsedConsultationDate =
                                                DateTime.tryParse(
                                                    detail['consultationdate'] ??
                                                        '');
          
                                            DateTime? parsedRenewalDate =
                                                DateTime.tryParse(
                                                    detail['renewaldate'] ?? '');
          
                                            return ConsultationCard(
                                              recNo: detail['Rec#No'].toString(),
                                              refNo: detail['Ref# No'].toString(),
                                              consultant: detail['doctorname'],
                                              clinicalUnit: detail['clinicalunit'],
                                              consultationDate:
                                                  parsedConsultationDate != null
                                                      ? formatDateToDDMMYYYY(
                                                          parsedConsultationDate)
                                                      : '',
                                              renewalDate:
                                                  parsedRenewalDate != null
                                                      ? formatDateToDDMMYYYY(
                                                          parsedRenewalDate)
                                                      : '',
                                              nature: detail['nature'],
                                              cancelStatus:
                                                  detail['cancelstatus'],
                                              onPrintpressd: () {
                                                int hosuregistrationnumber =
                                                    detail['hocoregistration'];
                                                _loadAndOpenPdf(
                                                    hosuregistrationnumber);
                                              },
                                              renewalDays: detail['renewaldays'],
                                              showCancelButton:
                                                  widget.consultationcancellation,
                                              hosuhospitalname:
                                                  detail['hosuhospitalname']
                                                          ?.toString() ??
                                                      '',
                                              onCancelPressd:
                                                  detail['cancelstatus'] == 'Y'
                                                      ? () {
                                                          showCancellationDialog(
                                                            context: context,
                                                            detail: detail,
                                                          );
                                                        }
                                                      : () {
                                                          showConsultationCancelDialog(
                                                            context: context,
                                                            reasonController:
                                                                reasoncontroller,
                                                            detail:
                                                                consultationDetails![
                                                                    index],
                                                            finanacialYear:
                                                                finanacialyeardata,
                                                            sectiondata:
                                                                sectiondata,
                                                            user: widget.user,
                                                            onCancelled:
                                                                (cancelledDetail) {
                                                              // Update your list or UI after cancellation
                                                              setModalState(() {
                                                                filteredconsultedDetails[
                                                                            index]
                                                                        [
                                                                        'cancelstatus'] =
                                                                    'Y';
                                                              });
                                                            },
                                                          );
                                                        },
                                              oncardTap: () {
                                                handleCardTapping(detail);
                                              },
                                              doctorImageUrl: detail['imageurl'],
                                            );
                                          },
                                        ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(
                        top: 2, bottom: 2, left: 2), // full fixed padding
                    child: StatefulBuilder(
                      builder: (context, setModalState) {
                        // Use filteredadmittedDetails directly
                        final List<Map<String, dynamic>> displayAdmissionList =
                            filteredadmittedDetails;
                        return customContainerWithNeumorphism(
                          width: MediaQuery.sizeOf(context).width * 0.95,
                          padding:
                              const EdgeInsets.only(left: 3, right: 3, top: 2),
                          borderRadius: 0,
                          border: Border.all(
                            color: Colors.blueGrey.shade200,
                            width: 1,
                          ),
                          color: Colors.white,
                          lightShadowColor: Colors.black.withOpacity(0),
                          darkShadowColor: Colors.white.withOpacity(0),
                          blurRadius: 15,
                          spreadRadius: 2,
                          offsetX: 0,
                          offsetY: 0,
                          child: Column(
                            children: [
                              // ------------------ CHOICE CHIPS ------------------
          
                              Consumer<ChoiceChipProvider>(
                                builder: (context, provider, child) {
                                  return SizedBox(
                                    height: 40.0,
                                    child: ListView.builder(
                                      scrollDirection: Axis.horizontal,
                                      itemCount: provider.choices.length,
                                      itemBuilder: (context, index) {
                                        return Padding(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 4.0),
                                          child: ChoiceChip(
                                            avatar: Icon(
                                              Icons.calendar_month,
                                              size: 18,
                                              color: Provider.of<ColorNotifier>(
                                                      context)
                                                  .selectedColor,
                                            ),
                                            showCheckmark: false,
                                            label: Text(
                                              provider.choices[index],
                                              style: TextStyle(
                                                fontSize:
                                                    FontSizes.body(context) - 1,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                            selected:
                                                provider.selectedIndex == index,
                                            onSelected: (selected) {
                                              provider.selectIndex(
                                                selected
                                                    ? index
                                                    : provider.selectedIndex,
                                              );
          
                                              if (provider.choices[index] ==
                                                  'Date') {
                                                setModalState(
                                                    () => dateshow = true);
          
                                                showDialog(
                                                  context: context,
                                                  builder: (context) =>
                                                      buildDateRangePopup(
                                                    onCancel: (hide) {
                                                      dateshow = hide;
                                                      fromDateStr = null;
                                                      toDateStr = null;
          
                                                      setModalState(() {
                                                        _filterDetailsByDate(
                                                            showcustom = true);
                                                      });
                                                    },
                                                    context: context,
                                                    onApply: (from, to) {
                                                      setModalState(() {
                                                        fromDateStr = from;
                                                        toDateStr = to;
                                                        _filterDetailsByDate(
                                                            showcustom = true);
                                                      });
                                                    },
                                                  ),
                                                );
                                              } else {
                                                dateshow = false;
                                                fromDateStr = null;
                                                toDateStr = null;
          
                                                setModalState(() {
                                                  _applyPredefinedFilter(
                                                    provider.choices[index],
                                                    consultationDetails,
                                                    admissiondetails,
                                                    bookingdetails,
                                                    openprevisit,
                                                  );
                                                });
                                              }
                                            },
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(0),
                                            ),
                                            backgroundColor:
                                                provider.selectedIndex == index
                                                    ? Colors.grey.shade50
                                                    : Colors.white,
                                          ),
                                        );
                                      },
                                    ),
                                  );
                                },
                              ),
          
                              const SizedBox(height: 8),
          
                              // ------------------ ADMISSION DETAILS LIST ------------------
                              Expanded(
                                child: displayAdmissionList.isEmpty
                                    ? Center(
                                        child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            const SizedBox(height: 30),
                                            Image.asset(
                                              CommonImages.nomessagefound,
                                              height: 120,
                                              width: 180,
                                            ),
                                            const Text(
                                              'No Admission details available',
                                              style: TextStyle(
                                                fontSize: 13,
                                                fontWeight: FontWeight.bold,
                                                color: Colors.grey,
                                              ),
                                            ),
                                          ],
                                        ),
                                      )
                                    : ListView.builder(
                                        padding: EdgeInsets.zero,
                                        itemCount: displayAdmissionList.length,
                                        itemBuilder: (context, index) {
                                          final detail =
                                              displayAdmissionList[index];
                                          final admittedDate = DateTime.tryParse(
                                              detail['admitteddate'] ?? '');
                                          final dischargedDate =
                                              DateTime.tryParse(
                                                  detail['dischargedate'] ?? '');
                                          return AdmissionCard(
                                            refNo:
                                                detail['Ref# No']?.toString() ??
                                                    '',
                                            ipNumber: detail['inpatientno']
                                                    ?.toString() ??
                                                '',
                                            admittedate: admittedDate != null
                                                ? formatDateTimeToDDMMYYYYHHMM12(
                                                    admittedDate)
                                                : '',
                                            consultant: detail['doctorname']
                                                    ?.toString() ??
                                                '',
                                            bednumber:
                                                detail['bedno']?.toString() ?? '',
                                            ward:
                                                detail['wardname']?.toString() ??
                                                    '',
                                            clinicalUnit: detail['clinicalunit']
                                                    ?.toString() ??
                                                '',
                                            entryUserID:
                                                detail['userid']?.toString() ??
                                                    '',
                                            dischargeDate: dischargedDate != null
                                                ? formatDateTimeToDDMMYYYYHHMM12(
                                                    dischargedDate)
                                                : '',
                                            admitteddays: detail['admitteddays'],
                                            doctorImageUrl:
                                                detail['imageurl']?.toString() ??
                                                    '',
                                            hosuhospitalname:
                                                detail['hosuhospitalname']
                                                        ?.toString() ??
                                                    '',
                                            oncardTap: () =>
                                                handleCardTapping(detail),
                                          );
                                        },
                                      ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                 
                  Padding(
                    padding: const EdgeInsets.only(top: 2, bottom: 2, left: 2),
                    child: Padding(
                      padding: const EdgeInsets.only(top: 4, bottom: 4),
                      child: StatefulBuilder(
                        builder: (context, setModalState) {
                          final List<Map<String, dynamic>> displayBookingList =
                              filteredbookingDetails;
          
                          return customContainerWithNeumorphism(
                            width: MediaQuery.sizeOf(context).width * 0.95,
                            padding:
                                const EdgeInsets.only(left: 3, right: 3, top: 2),
                            borderRadius: 0,
                            border: Border.all(
                              color: Colors.blueGrey.shade200,
                              width: 1,
                            ),
                            color: Colors.white,
                            lightShadowColor: Colors.black.withOpacity(0),
                            darkShadowColor: Colors.white.withOpacity(0),
                            blurRadius: 15,
                            spreadRadius: 2,
                            offsetX: 0,
                            offsetY: 0,
                            child: Column(
                              children: [
                                // ------------------ CHOICE CHIPS ------------------
                                Consumer<ChoiceChipProvider>(
                                  builder: (context, provider, child) {
                                    return SizedBox(
                                      height: 40.0,
                                      child: ListView.builder(
                                        scrollDirection: Axis.horizontal,
                                        itemCount: provider.choices.length,
                                        itemBuilder: (context, index) {
                                          return Padding(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 4.0),
                                            child: ChoiceChip(
                                              avatar: Icon(
                                                Icons.calendar_month,
                                                size: 18,
                                                color: Provider.of<ColorNotifier>(
                                                        context)
                                                    .selectedColor,
                                              ),
                                              showCheckmark: false,
                                              checkmarkColor: Colors.green,
                                              label: Text(
                                                provider.choices[index],
                                                style: TextStyle(
                                                  fontSize:
                                                      FontSizes.body(context) - 1,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                              selected:
                                                  provider.selectedIndex == index,
                                              onSelected: (selected) {
                                                provider.selectIndex(selected
                                                    ? index
                                                    : provider.selectedIndex);
          
                                                if (provider.choices[index] ==
                                                    'Date') {
                                                  setModalState(
                                                      () => dateshow = true);
          
                                                  showDialog(
                                                    context: context,
                                                    builder: (context) =>
                                                        buildDateRangePopup(
                                                      onCancel: (hide) {
                                                        dateshow = hide;
                                                        fromDateStr = null;
                                                        toDateStr = null;
                                                        setModalState(() {
                                                          _filterDetailsByDate(
                                                              showcustom = true);
                                                        });
                                                      },
                                                      context: context,
                                                      onApply: (from, to) {
                                                        setModalState(() {
                                                          fromDateStr = from;
                                                          toDateStr = to;
                                                          _filterDetailsByDate(
                                                              showcustom = true);
                                                        });
                                                      },
                                                    ),
                                                  );
                                                } else {
                                                  dateshow = false;
                                                  fromDateStr = null;
                                                  toDateStr = null;
          
                                                  setModalState(() {
                                                    _applyPredefinedFilter(
                                                      provider.choices[index],
                                                      consultationDetails,
                                                      admissiondetails,
                                                      bookingdetails,
                                                      openprevisit,
                                                    );
                                                  });
                                                }
                                              },
                                              shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(0),
                                              ),
                                              backgroundColor:
                                                  provider.selectedIndex == index
                                                      ? Colors.grey.shade50
                                                      : Colors.white,
                                            ),
                                          );
                                        },
                                      ),
                                    );
                                  },
                                ),
          
                                const SizedBox(height: 8),
          
                                // ------------------ BOOKING DETAILS LIST ------------------
                                Expanded(
                                  child: displayBookingList.isEmpty
                                      ? Center(
                                          child: Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            children: [
                                              const SizedBox(height: 30),
                                              Image.asset(
                                                CommonImages.nomessagefound,
                                                height: 120,
                                                width: 180,
                                              ),
                                              const Text(
                                                'No Appointment details available',
                                                style: TextStyle(
                                                  fontSize: 13,
                                                  fontWeight: FontWeight.bold,
                                                  color: Colors.grey,
                                                ),
                                              ),
                                            ],
                                          ),
                                        )
                                      : ListView.builder(
                                          padding: EdgeInsets.zero,
                                          itemCount: displayBookingList.length,
                                          itemBuilder: (context, index) {
                                            final detail =
                                                displayBookingList[index];
          
                                            DateTime? parsedDate =
                                                DateTime.tryParse(
                                                    detail['appointmentdate'] ??
                                                        '');
                                            final receiptDate = DateTime.tryParse(
                                                detail['receiptdate'] ?? '');
          
                                            return Appointmentcard(
                                              onlineCancelStatus:detail['onlinecancelstatus'],
                                              showPostponeOption: widget
                                                      .showPostponeOptionInAppointmentCard ??
                                                  false,
                                              postponeabilitystatus: detail[
                                                      'postponeabilitystatus'] ??
                                                  0,
                                              postponeduser:
                                                  detail['postponeuser'],
                                              postponereason:
                                                  detail['postponereason'],
                                              previousbookingdate:
                                                  detail['previousbookingdate'],
                                              hocoRegistration:
                                                  detail['hocoregistration'],
                                              hocobooking: detail['hocobooking'],
                                              screenName: widget.whichScreen,
                                              bookingType: detail['bookingtype'],
                                              bookingTypeColor:
                                                  detail['bookingtypecolour'],
                                              bookingTypename:
                                                  detail['bookingtypename'],
                                              patient: widget,
                                              user: widget.user,
                                              appointmentdate: parsedDate != null
                                                  ? formatDateToDDMMYYYY(
                                                      parsedDate)
                                                  : '',
                                              appointmentusername:
                                                  detail['appointmentusername']
                                                      .toString(),
                                              clinicalUnit: detail['clinicalunit']
                                                  .toString(),
                                              consultant:
                                                  detail['doctorname'].toString(),
                                              doctorImageUrl:
                                                  detail['imageurl'].toString(),
                                              entryUserID:
                                                  detail['UserID'].toString(),
                                              recNo:
                                                  detail['ReceipNo'].toString(),
                                              receiptdate: receiptDate != null
                                                  ? formatDateTimeToDDMMYYYYHHMM12(
                                                      receiptDate)
                                                  : '',
                                              hosuhospitalname:
                                                  detail['hosuhospitalname']
                                                          ?.toString() ??
                                                      '',
                                              hosuconsultant:
                                                  detail['hosudoctor'],
                                              oncardTap: () {
                                                handleCardTapping(detail);
                                              },
                                            );
                                          },
                                        ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ],
              ))
            ],
          ),
        );
      },
    );
  }

  void _loadAndOpenPdf(int hosuregistrationnumber) async {
    try {
      Uint8List pdfData = await fetchconsultationbillPdf(
        hosuregistrationnumber, // Your hocoregistartion ID
        context,
      );

      if (context.mounted) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => InpatientAdvanceReceiptPrintScreen(
              pdfData: pdfData,
              user: widget.user,
              location: 'consultation', // or 'Advance', 'Refund', etc.
              printAutomaticallyFromInitState: false,
            ),
          ),
        );
      }
    } catch (e) {
      //
    }
  }
}
