import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:homes/Controllers/Booking_Screen_Controllers/doctor_full_list_controller.dart';
import 'package:homes/Controllers/Booking_Screen_Controllers/Token_History/tokenHistory_Controller.dart';
import 'package:homes/Global_Widgets/Appbars/CommonAppbar.dart';
import 'package:homes/Global_Widgets/Buttons/Custom_Icon_Button.dart';
import 'package:homes/Global_Widgets/Cards/Doctor_Card/Doctortile.dart';
import 'package:homes/Global_Widgets/Buttons/floating_action_button/Common_Floatingactionbutton.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Models/Booking_Screen_Models/Token_History/token_history_model.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:homes/View/appointment_folder/TokenAvailability_Folder/calander_gridview.dart';
import 'package:homes/constants/color_consts.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/Services/Http_Service.dart' show HTTPService;
import 'package:homes/Controllers/printer_controllers/common_printing_function.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class TokenHistoryScreen extends StatefulWidget {
  final LoginModel user;
  final DoctorTile doctorcard;
  const TokenHistoryScreen({
    super.key,
    required this.user,
    required this.doctorcard,
  });

  @override
  State<TokenHistoryScreen> createState() => _TokenHistoryScreenState();
}


class _TokenHistoryScreenState extends State<TokenHistoryScreen> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final now = DateTime.parse(CoreConsts.currentdate);
      startDate = now;
      endDate = DateTime(now.year, now.month + 1, 0);

      FetchTokenHistory(
        widget.doctorcard.hosuconsultant ?? 0,
        DateFormat('yyyy-MM-dd').format(startDate!),
        DateFormat('yyyy-MM-dd').format(endDate!),
      );
      setState(() {
        _selectedMonthIndex = now.month;
      });
    });
  }

  int _CurrentYear = DateTime.parse(CoreConsts.currentdate).year;
  DateTime? startDate;
  DateTime? endDate;
  int? _selectedMonthIndex;
  final TokenhistoryController tokensController = TokenhistoryController();
  String yearAfterDataFetching = '';
  String monthAfterDataFetching = '';
  bool isPrintReportClicked = false;
  Uint8List? pdfdata;
  final doctorfulllistcontroller = DoctorFullListController();
  //TokenDetails? TokenHisModel;

  List<TokenDetails> allTokenDetails = [];
  List<TokenTypeDetails> allTokenTypeDetails = [];

  void FetchTokenHistory(
      int hosuconsultant, String startDate, String endDate) async {
    TokenHistoryModel? result = await tokensController.fetchHistoryTokens(
        context, hosuconsultant, startDate, endDate);
    if (result != null) {
      setState(() {
        allTokenDetails = result.data?.dates
                ?.expand<TokenDetails>((d) => d.tokendetails ?? [])
                .toList() ??
            [];


          allTokenTypeDetails = result.data?.dates
                ?.expand<TokenTypeDetails>((d) => d.tokentypedetails ?? [])
                .toList() ??
            [];
         
        yearAfterDataFetching = result.data?.dates?[0].monthname ?? '';
        monthAfterDataFetching = result.data?.dates?[0].yearname ?? '';
      });
    }
  }

  void clearDetails() {
    allTokenDetails = [];
    _selectedMonthIndex = null;
    startDate = null;
    endDate = null;
  }

  @override
  Widget build(BuildContext context) {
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
            child: Padding(
          padding: const EdgeInsets.only(left: 5, right: 5, bottom: 2, top: 2),
          child: Column(
            children: [
             
              DoctorTile(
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

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // LEFT ARROW (decrease year)
                  CustomIconButton(
                    onTap: () {
                      // Only allow decreasing if > current year
                      final Year = DateTime.parse(CoreConsts.currentdate).year;

                      if (_CurrentYear > Year) {
                        setState(() {
                          clearDetails();
                          _CurrentYear -= 1;
                        });
                      }
                    },
                    icon: Icons.chevron_left,
                    iconColor: (_CurrentYear ==
                            DateTime.parse(CoreConsts.currentdate).year)
                        ? Colors.grey.shade300 // disable color
                        : Provider.of<ColorNotifier>(context).selectedColor,
                    buttonSize: 25,
                  ),

                  const SizedBox(width: 3),

                  // SHOW ONLY YEAR
                  Text(
                    _CurrentYear.toString(),
                    style: const TextStyle(
                        fontSize: 11, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(width: 3),

                  // RIGHT ARROW (increase year)
                  CustomIconButton(
                    onTap: () {
                      final currentYear =
                          DateTime.parse(CoreConsts.currentdate).year;
                      if (_CurrentYear < currentYear + 1) {
                        setState(() {
                          clearDetails();
                          _CurrentYear += 1; // allow infinite future years
                        });
                      }
                    },
                    icon: Icons.chevron_right,
                    iconColor: _CurrentYear <
                            DateTime.parse(CoreConsts.currentdate).year + 1
                        ? Provider.of<ColorNotifier>(context).selectedColor
                        : Colors.grey.shade300,
                    buttonSize: 25,
                  ),
                ],
              ),

              // HORIZONTAL MONTH PICKER - CENTERED -------------------------------------------------------------//
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(12, (index) {
                    final monthIndex = index + 1; // 1 = Jan, 12 = Dec
                    final monthName = DateFormat('MMMM').format(
                      DateTime(_CurrentYear, monthIndex),
                    );

                    final currentDate = DateTime.parse(CoreConsts.currentdate);
                    final currentMonth = currentDate.month;
                    final currentYear = currentDate.year;

                    // Determine if the month is selectable
                    final isPastMonth = (_CurrentYear == currentYear &&
                        monthIndex < currentMonth);

                    return InkWell(
                      onTap: isPastMonth
                          ? null
                          : () {
                              final now =
                                  DateTime.parse(CoreConsts.currentdate);
                              final selectedYear = _CurrentYear;
                              final selectedMonth = monthIndex;

                              setState(() {
                                _selectedMonthIndex = monthIndex; // <-- NEW
                              });

                              if (selectedYear == now.year &&
                                  selectedMonth == now.month) {
                                // Current month
                                startDate = now;
                                endDate = DateTime(
                                    selectedYear,
                                    selectedMonth + 1,
                                    0); // last day of current month
                              } else {
                                // Future month
                                startDate = DateTime(selectedYear,
                                    selectedMonth, 1); // first day
                                endDate = DateTime(selectedYear,
                                    selectedMonth + 1, 0); // last day
                              }
                              FetchTokenHistory(
                                  widget.doctorcard.hosuconsultant ?? 0,
                                  DateFormat('yyyy-MM-dd').format(startDate!),
                                  DateFormat('yyyy-MM-dd').format(endDate!));
                               debugLog('Selected Date Range: ${DateFormat('yyyy-MM-dd').format(startDate!)} to ${DateFormat('yyyy-MM-dd').format(endDate!)}');
                            },
                      mouseCursor: isPastMonth
                          ? SystemMouseCursors.basic
                          : SystemMouseCursors.click,
                      splashColor: isPastMonth ? Colors.transparent : null,
                      highlightColor: isPastMonth ? Colors.transparent : null,
                      child: Container(
                        width: 95,
                        margin: const EdgeInsets.symmetric(horizontal: 5),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 5, vertical: 1.5),
                        decoration: BoxDecoration(
                          color: isPastMonth
                              ? Colors.grey.shade300 // Past months (disabled)
                              : (_selectedMonthIndex == monthIndex
                                  ? Provider.of<ColorNotifier>(context)
                                      .selectedColor // Selected month
                                  : Colors.blue.shade50), // Other future months
                          borderRadius: BorderRadius.circular(0),
                          border: Border.all(
                            color: isPastMonth
                                ? Colors.grey.shade300 // Past months (disabled)
                                : (_selectedMonthIndex == monthIndex
                                    ? Provider.of<ColorNotifier>(context)
                                        .selectedColor // Selected month
                                    : Colors.blue.shade100),
                          ),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.calendar_month,
                              size: 13,
                              // color:
                              //     isPastMonth ? Colors.black38 : Colors.white,
                              color: isPastMonth
                                  ? Colors
                                      .grey.shade500 // Past months (disabled)
                                  : (_selectedMonthIndex == monthIndex
                                      ? Colors.white // Selected month
                                      : Colors.black54),
                            ),
                           
                            Text(
                              monthName,
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 10,
                                // color:
                                //     isPastMonth ? Colors.black38 : Colors.white,
                                color: isPastMonth
                                    ? Colors
                                        .grey.shade500 // Past months (disabled)
                                    : (_selectedMonthIndex == monthIndex
                                        ? Colors.white // Selected month
                                        : Colors.black54),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }),
                ),
              ),

              if (allTokenDetails.isNotEmpty) ...[
                const SizedBox(
                  height: 8,
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(left: 3, right: 3),
                    child: CalendarGridview(
                      allTokenDetails: allTokenDetails,
                      year: yearAfterDataFetching,
                      monthName: monthAfterDataFetching,
                      user: widget.user,
                      patintId:widget.doctorcard.patient?.pid ?? '' ,
                      showPhoneTokensInsteadOfAllTokens: widget.doctorcard.showPhoneTokensInsteadOfAllTokens ?? false,
                      doctorname: widget.doctorcard.name,
                      tokenTypesWithColors: allTokenTypeDetails,
                    ),
                  ),
                )
              ]
            ],
          ),
        )),
        floatingActionButton: (widget.doctorcard.hosuconsultant != null &&
                startDate != null &&
                endDate != null)
            ? commonFloatingActionButton(
                context: context,
                height: 38,
                width: 42,
                herotag: 'Report-button',
                topicon: Icons.print,
                buttonname: isPrintReportClicked ? 'Wait...' : 'Report',
                topiconsize: 22,
                SizedBoxheight_between_topicon_and_text: 1,
                buttoncolor: isPrintReportClicked
                    ? Colors.green
                    : Provider.of<ColorNotifier>(context).selectedColor,
                onPressed: isPrintReportClicked
                    ? () {} // prevent double-tap
                    : () async {
                        setState(() => isPrintReportClicked = true);

                        try {
                          final datas = await doctorfulllistcontroller
                              .fetchDoctorFullListPdf(
                            context,
                            widget.doctorcard.hosuconsultant ?? 0,
                            0,
                            DateFormat('yyyy-MM-dd').format(startDate!),
                            DateFormat('yyyy-MM-dd').format(endDate!),
                          );

                          pdfdata = datas; // assign outside setState

                          // Print PDF
                          await printallPdf(
                            pdfData:pdfdata!,
                            context:  context,
                            targetPrinterName: HTTPService.defaultprinter ,
                            mobilePrinter: HTTPService.mobilePrinter);
                        } catch (e) {
                         
                          if (mounted) {
                            CoreConsts().showCustomSnackBar(
                              leading: FontAwesomeIcons.exclamation,
                              context: context,
                              showCloseIcon: true,
                              borderColor: ColorConstants.brightRed,
                              message: 'Failed!',
                              subMessage:
                                  'Unable to fetch PDF. Please try again.',
                              color: Colors.red.shade700,
                              duration: 3,
                            );
                          }
                        }

                        // Always re-enable button
                        if (mounted)
                          setState(() => isPrintReportClicked = false);
                      },
              )
            : const SizedBox.shrink());
  }

  void _performbackaction() {
    _CurrentYear = DateTime.parse(CoreConsts.currentdate).year;
    Navigator.pop(context);
  }
}
