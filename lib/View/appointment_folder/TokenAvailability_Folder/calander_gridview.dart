import 'package:flutter/material.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:intl/intl.dart';
import 'package:homes/Models/Booking_Screen_Models/Token_History/token_history_model.dart';

class CalendarGridview extends StatefulWidget {
  final List<TokenDetails> allTokenDetails;
  final String year;
  final String monthName;
  final LoginModel user;
  final String patintId;
  final bool showPhoneTokensInsteadOfAllTokens;
  final String doctorname;
  final List<TokenTypeDetails> tokenTypesWithColors;

  const CalendarGridview({
    super.key,
    required this.allTokenDetails,
    required this.year,
    required this.monthName,
    required this.user,
    required this.patintId,
    required this.showPhoneTokensInsteadOfAllTokens,
    required this.doctorname,
    required this.tokenTypesWithColors,
  });

  @override
  State<CalendarGridview> createState() => _CalendarGridviewState();
}

class _CalendarGridviewState extends State<CalendarGridview> {
  late ScrollController headerController;
  late ScrollController bodyController;
  bool isJumping = false;
  int? dateSelected;

  @override
  void initState() {
    super.initState();
    headerController = ScrollController();
    bodyController = ScrollController();

    headerController.addListener(() {
      if (!isJumping) {
        isJumping = true;
        bodyController.jumpTo(headerController.offset);
        isJumping = false;
      }
    });

    bodyController.addListener(() {
      if (!isJumping) {
        isJumping = true;
        headerController.jumpTo(bodyController.offset);
        isJumping = false;
      }
    });
  }

  @override
  void dispose() {
    headerController.dispose();
    bodyController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final monthIndex = DateFormat('MMMM').parse(widget.monthName).month;
    final yearInt = int.tryParse(widget.year) ??
        DateTime.parse(CoreConsts.currentdate).year;
    final daysInMonth = DateTime(yearInt, monthIndex + 1, 0).day;

    final List<Map<String, dynamic>> dayData = [];
    for (int day = 1; day <= daysInMonth; day++) {
      final date = DateTime(yearInt, monthIndex, day);
      final weekday = DateFormat('EEE').format(date);
      final isSunday = date.weekday == DateTime.sunday;

      final dayTokens = widget.allTokenDetails
          .where((t) => t.tokendate == DateFormat('yyyy-MM-dd').format(date))
          .toList();

      final Map<String, int> tokenCounts = {};
      final Map<String, int> totalTokenCounts = {};

      for (var t in dayTokens) {
        if (t.tokentypes != null) {
          for (var tok in t.tokentypes!) {
            final typeName = tok.tokentype ?? '';
            tokenCounts[typeName] =
                (tokenCounts[typeName] ?? 0) + (tok.tokencount ?? 0);

            totalTokenCounts[typeName] =
                (totalTokenCounts[typeName] ?? 0) + (tok.totalcount ?? 0);
          }
        }
      }

      dayData.add({
        'day': day,
        'weekday': weekday,
        'isSunday': isSunday,
        'tokenCounts': tokenCounts,
        'totalCount': totalTokenCounts,
      });
    }

    // Fixed header for dates column
    final fixedHeaderDates = Container(
      width: screenWidth < 600 ? 47 : 60,
      height: 30,
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        border: Border.all(color: Colors.grey.shade400, width: 1),
      ),
      child: const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.date_range, size: 12),
            Text(
              'Dates',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 9),
            ),
          ],
        ),
      ),
    );

    // Scrollable header for token types
    final scrollableHeaderTokens = SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      controller: headerController,
      child: Row(
        children: widget.tokenTypesWithColors.map((token) {
          final colorHex = token.bookingtypecolor;
          final tokenTypeAmount = token.bookingamount;
          return Container(
            width: 105,
            height: 30,
            decoration: BoxDecoration(
              color: Color(int.parse('0xff${colorHex?.substring(1)}')),
              border: Border.all(color: Colors.grey.shade400, width: 1),
            ),
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.local_offer,
                    size: 11,
                    color: Colors.white,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        token.tokentypename ?? '',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          fontSize: 8.5,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(
                        width: 6,
                      ),
                      if (tokenTypeAmount != null)
                        Text(
                        '₹${tokenTypeAmount.toStringAsFixed(0)} ', // shows as integer
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            fontSize: 11,
                          ),
                          textAlign: TextAlign.end,
                        )
                    ],
                  ),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );

    final fixedBodyDates = Column(
      children: dayData.map((data) {
        final isSunday = data['isSunday'] as bool;

        return InkWell(
          onTap: () {
            setState(() {
              if (dateSelected == data['day']) {
                dateSelected = null;
              } else {
                dateSelected = data['day'];
              }
            });
          },
          child: Container(
            width: screenWidth < 600 ? 47 : 60,
            height: 29,
            decoration: BoxDecoration(
              color: dateSelected == data['day']
                  ? Colors.blue.shade200.withOpacity(0.3)
                  : isSunday
                      ? Colors.red.shade100
                      : Colors.white,
              border: Border.all(color: Colors.grey.shade400, width: 1),
            ),
            child: Padding(
              padding: const EdgeInsets.only(left: 1, top: 2, bottom: 2),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Vertical weekday label
                  RotatedBox(
                    quarterTurns: 3, // makes text vertical (bottom→top)
                    child: Text(
                      data['weekday'],
                      style: TextStyle(
                        color: isSunday ? Colors.red : Colors.black,
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),

                  const SizedBox(width: 6),

                  // Day number
                  Text(
                    '${data['day']}',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: isSunday ? Colors.red : Colors.black,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      }).toList(),
    );

    final scrollableBodyTokens = SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      controller: bodyController,
      child: Column(
        children: dayData.map((data) {
          final tokenCounts = data['tokenCounts'] as Map<String, int>;
          final isSunday = data['isSunday'] as bool;
          final totalCountOfTokens = data['totalCount'] as Map<String, int>;

          return Row(
            children: widget.tokenTypesWithColors.map((token) {
              final typeName = token.tokentypename ?? '';
              final colorHex = token.bookingtypecolor ?? '#FFFFFF';

              final count = tokenCounts[typeName] ?? 0;
              final totalCount = totalCountOfTokens[typeName] ?? 0;

// for navigating to booking scrn ok-------------------------------------------------------------
              final day = data['day'] as int;
              final monthIndex =
                  DateFormat('MMMM').parse(widget.monthName).month;
              final yearInt = int.tryParse(widget.year) ?? DateTime.now().year;

              final fullDate = DateTime(yearInt, monthIndex, day);
              final formattedDate =
                  "${fullDate.year.toString().padLeft(4, '0')}-${fullDate.month.toString().padLeft(2, '0')}-${fullDate.day.toString().padLeft(2, '0')}";

              return Stack(
                children: [
                  InkWell(
                    onTap: (formattedDate.isEmpty &&
                            widget.patintId.isEmpty &&
                            widget.doctorname.isEmpty)
                        ? () {
                            // if (context.mounted) {
                            //   CoreConsts().showCustomSnackBar(
                            //     context: context,
                            //     showCloseIcon: true,
                            //     borderColor: ColorConstants.brightOrange2,
                            //     message: "Insufficient information",
                            //     subMessage:
                            //         'Patient ID , Doctor and Date are required to proceed to the appointment screen.',
                            //     color: Colors.deepOrange,
                            //     duration: 3,
                            //   );
                            // }
                          }
                        : () {
                            // Navigator.push(
                            //   context,
                            //   MaterialPageRoute(
                            //     builder: (context) => PatientBookingScreen(
                            //       user: widget.user,
                            //       availableRights: [],
                            //       showPhoneTokensInsteadOfAllTokens1:
                            //           widget.showPhoneTokensInsteadOfAllTokens,
                            //       patientNo: widget.patintId,
                            //       doctorName: widget.doctorname,
                            //       bookingDateFromDoctorsAvailability:
                            //           formattedDate,
                            //     ),
                            //   ),
                            // );
                          },
                    child: Container(
                      width: 105,
                      height: 29,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border:
                            Border.all(color: Colors.grey.shade200, width: 1),
                      ),
                      child: Center(
                        child: count > 0
                            ? Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Text(
                                    '$count',
                                    style: TextStyle(
                                      fontSize: screenWidth < 600 ? 16 : 18,
                                      fontWeight: FontWeight.bold,
                                      color: Color(int.parse(
                                          '0xff${colorHex.substring(1)}')),
                                    ),
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    '[$totalCount]',
                                    style: TextStyle(
                                      fontSize: screenWidth < 600 ? 12 : 13,
                                      fontWeight: FontWeight.w500,
                                      color: Color(int.parse(
                                          '0xff${colorHex.substring(1)}')),
                                    ),
                                  ),
                                ],
                              )
                            : const SizedBox.shrink(),
                      ),
                    ),
                  ),
                  if (dateSelected == data['day'])
                    Container(
                      width: 105,
                      height: 29,
                      color: isSunday
                          ? Colors.red.shade100
                          : Colors.blue.shade200.withOpacity(0.3), // overlay
                    ),
                ],
              );
            }).toList(),
          );
        }).toList(),
      ),
    );

    return SizedBox(
      width: 1250,
      child: Column(
        children: [
          // Fixed header row
          Row(
            children: [
              fixedHeaderDates,
              Expanded(child: scrollableHeaderTokens),
            ],
          ),
          // Scrollable body
          Expanded(
            child: SingleChildScrollView(
              scrollDirection: Axis.vertical,
              child: Row(
                children: [
                  // Fixed dates column
                  fixedBodyDates,
                  // Scrollable tokens columns
                  Expanded(child: scrollableBodyTokens),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
