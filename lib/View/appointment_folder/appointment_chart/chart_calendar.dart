// import 'package:flutter/material.dart';
// import 'package:homes/Global_Widgets/Buttons/Custom_Icon_Button.dart';
// import 'package:homes/Models/Booking_Screen_Models/appointment_chart_model.dart/calendar_data_model.dart';
// import 'package:homes/Providers/Color_Changer_provider.dart';
// import 'package:homes/Global_Widgets/notifications/core_consts.dart';
// import 'package:homes/constants/assets_image_constants.dart';
// import 'package:intl/intl.dart';
// import 'package:provider/provider.dart';

// class ChartCalendar extends StatefulWidget {
//   final void Function(DateTime selectedDay)? onDaySelected;
//   final VoidCallback fetchCalendarData;
//   final ChartCalendarData? calendarData;
//   final void Function(int year, int month)? onMonthChanged;
//   final int focusedYear;
//   final int focusedMonth;

//   const ChartCalendar({
//     super.key,
//     this.onDaySelected,
//     required this.fetchCalendarData,
//     required this.calendarData,
//     this.onMonthChanged,
//     required this.focusedYear,
//     required this.focusedMonth,
//   });

//   @override
//   State<ChartCalendar> createState() => _CustomCalendarState();
// }

// class _CustomCalendarState extends State<ChartCalendar> {
//   DateTime _focusedDay =
//       DateTime.tryParse(CoreConsts.currentdate) ?? DateTime.now();
//   DateTime? _selectedDay;

//   final List<String> _weekDays = [
//     'Sun',
//     'Mon',
//     'Tue',
//     'Wed',
//     'Thu',
//     'Fri',
//     'Sat'
//   ];

//   @override
//   void initState() {
//     super.initState();
//     //_selectedDay = null;
//    _selectedDay =DateTime.tryParse(CoreConsts.currentdate) ?? DateTime.now();
//    if(_selectedDay != null){
//     WidgetsBinding.instance.addPostFrameCallback((_){
//     widget.onDaySelected?.call(_selectedDay!);
//     });

//    }
//     _focusedDay = DateTime(widget.focusedYear, widget.focusedMonth, 1);
//   }

//   @override
//   Widget build(BuildContext context) {
//     // final today = DateTime.tryParse(CoreConsts.currentdate);
//     final monthdata = widget.calendarData?.data.monthdata ?? [];

//     if (widget.calendarData == null) {
//       return Center(
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.center,
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             const SizedBox(height: 50),
//             Image.asset(
//               CommonImages.calendererror,
//               height: 100,
//               width: 180,
//             ),
//             const Text(
//               "No calendar data found",
//               style: TextStyle(
//                   fontSize: 14,
//                   fontWeight: FontWeight.bold,
//                   color: Colors.grey),
//             ),
//           ],
//         ),
//       );
//     }

//     return Column(
//       children: [
//         // Month navigation
//         Row(
//           mainAxisAlignment: MainAxisAlignment.end,
//           children: [
//             CustomIconButton(
//               onTap: () {
//                 int newMonth = widget.focusedMonth - 1;
//                 int newYear = widget.focusedYear;

//                 if (newMonth < 1) {
//                   newMonth = 12;
//                   newYear -= 1;
//                 }

//                 setState(() {
//                   _focusedDay = DateTime(newYear, newMonth, 1);
//                   _selectedDay = null;
//                 });

//                 widget.onMonthChanged?.call(newYear, newMonth);
//                 if(_selectedDay != null){
//                    widget.onDaySelected?.call(_selectedDay!);
//                 }

//               },
//               icon: Icons.chevron_left,
//               iconColor: Provider.of<ColorNotifier>(context).selectedColor,
//               buttonSize: 30,
//             ),
//             Text(
//               DateFormat('MMMM yyyy')
//                   .format(DateTime(widget.focusedYear, widget.focusedMonth)),
//               style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold),
//             ),
//             CustomIconButton(
//               onTap: () {
//                 int newMonth = widget.focusedMonth + 1;
//                 int newYear = widget.focusedYear;
//                 if (newMonth > 12) {
//                   newMonth = 1;
//                   newYear += 1;
//                 }

//                 setState(() {
//                   _focusedDay = DateTime(newYear, newMonth, 1);
//                   _selectedDay =
//                       null;
//                 });

//                 widget.onMonthChanged?.call(newYear, newMonth);
//               },
//               icon: Icons.chevron_right,
//               iconColor: Provider.of<ColorNotifier>(context).selectedColor,
//               buttonSize: 30,
//             ),
//           ],
//         ),

//         // Weekdays header
//         Row(
//           children: _weekDays.map((day) {
//             return Expanded(
//               child: Container(
//                 decoration: BoxDecoration(
//                     border: Border.all(color: Colors.white),
//                     color: Colors.grey.shade200),
//                 padding: const EdgeInsets.symmetric(vertical: 3),
//                 alignment: Alignment.center,
//                 child: Text(
//                   day,
//                   style: TextStyle(
//                     fontWeight: FontWeight.w500,
//                     fontSize: 11,
//                     color: day == 'Sun' ? Colors.red : Colors.black,
//                   ),
//                 ),
//               ),
//             );
//           }).toList(),
//         ),

//         const SizedBox(height: 2),

//         LayoutBuilder(
//           builder: (context, constraints) {
//             final screenWidth = constraints.maxWidth;
//             final cellWidth = screenWidth / 7;

//             // Split monthdata into weeks
//             List<List<MonthData>> weeks = [];
//             for (var i = 0; i < monthdata.length; i += 7) {
//               weeks.add(monthdata.sublist(
//                   i, (i + 7 > monthdata.length) ? monthdata.length : i + 7));
//             }

//             return Column(
//               children: weeks.map<Widget>((week) {
//                 return IntrinsicHeight(
//                   child: Row(
//                     crossAxisAlignment: CrossAxisAlignment.stretch,
//                     children: week.map<Widget>((item) {
//                       if (item.displayvalue == 0) {
//                         return SizedBox(width: cellWidth);
//                       }

//                       final currentDate = DateTime(_focusedDay.year,
//                           _focusedDay.month, item.displayvalue);

//                       // final isPast = today != null &&
//                       //     currentDate.isBefore(
//                       //         DateTime(today.year, today.month, today.day));
//                       final isSunday = currentDate.weekday == DateTime.sunday;
//                       final isSelected = _selectedDay != null &&
//                           _selectedDay!.year == currentDate.year &&
//                           _selectedDay!.month == currentDate.month &&
//                           _selectedDay!.day == currentDate.day;
//                       final isHolyDay = item.holiday;
//                       final isConsultation = item.consultation;

//                       Color bgColor = const Color.fromARGB(255, 214, 255, 193);
//                       if (isSunday || isHolyDay || !isConsultation) {
//                         bgColor = Colors.grey.shade100;
//                       } else if (isSelected) {
//                         bgColor =
//                             Provider.of<ColorNotifier>(context, listen: false)
//                                 .selectedColor;
//                       } else if (item.bookingcount != null &&
//                           item.bookingcount! > 0) {
//                         bgColor = const Color.fromARGB(255, 214, 255, 193);
//                       }

//                       return InkWell(
//                         onTap: (isSunday || isHolyDay || !isConsultation)
//                             ? null
//                             : () {
//                                 setState(() => _selectedDay = currentDate);
//                                 widget.onDaySelected?.call(currentDate);
//                               },
//                         child: Container(
//                           width: cellWidth,
//                           decoration: BoxDecoration(
//                             color: bgColor,
//                             border: Border.all(color: Colors.blueGrey.shade100),
//                           ),
//                           padding: const EdgeInsets.symmetric(vertical: 2),
//                           child: Column(
//                             mainAxisSize: MainAxisSize.min,
//                             children: [
//                               Text(
//                                 '${item.displayvalue}',
//                                 style: TextStyle(
//                                   color: isSunday ||
//                                           isHolyDay ||
//                                           !isConsultation
//                                       ? Colors.grey.shade500
//                                       : isSelected
//                                           ? Colors.white
//                                           : const Color.fromARGB(255, 2, 65, 4),
//                                   fontWeight: FontWeight.bold,
//                                   fontSize: 19,
//                                 ),
//                               ),
//                               if (item.bookingcount != null &&
//                                   item.bookingcount! > 0)
//                                 Padding(
//                                   padding: const EdgeInsets.only(top: 2),
//                                   child: Container(
//                                     padding: const EdgeInsets.symmetric(
//                                         horizontal: 4),
//                                     decoration: BoxDecoration(
//                                       color: (isSunday ||
//                                               isHolyDay ||
//                                               !isConsultation)
//                                           ? Colors.grey.shade100
//                                           : Colors.white,
//                                       border: Border.all(
//                                           color: (isSunday ||
//                                                   isHolyDay ||
//                                                   !isConsultation)
//                                               ? Colors.grey.shade500
//                                               : Colors.black87),
//                                       borderRadius: BorderRadius.circular(3),
//                                     ),
//                                     child: Text(
//                                       '${item.bookingcount}',
//                                       style: TextStyle(
//                                         fontSize: 11,
//                                         fontWeight: FontWeight.bold,
//                                         color: (isSunday ||
//                                                 isHolyDay ||
//                                                 !isConsultation)
//                                             ? Colors.grey.shade500
//                                             : Colors.black,
//                                       ),
//                                     ),
//                                   ),
//                                 ),
//                             ],
//                           ),
//                         ),
//                       );
//                     }).toList(),
//                   ),
//                 );
//               }).toList(),
//             );
//           },
//         ),
//       ],
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/Buttons/Custom_Icon_Button.dart';
import 'package:homes/Models/Booking_Screen_Models/appointment_chart_model.dart/calendar_data_model.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/constants/assets_image_constants.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class ChartCalendar extends StatefulWidget {
  final void Function(DateTime selectedDay)? onDaySelected;
  final VoidCallback fetchCalendarData;
  final ChartCalendarData? calendarData;
  final void Function(int year, int month)? onMonthChanged;
  final int focusedYear;
  final int focusedMonth;

  const ChartCalendar({
    super.key,
    this.onDaySelected,
    required this.fetchCalendarData,
    required this.calendarData,
    this.onMonthChanged,
    required this.focusedYear,
    required this.focusedMonth,
  });

  @override
  State<ChartCalendar> createState() => _CustomCalendarState();
}

class _CustomCalendarState extends State<ChartCalendar> {
  DateTime? _selectedDay;

  final List<String> _weekDays = [
    'Sun',
    'Mon',
    'Tue',
    'Wed',
    'Thu',
    'Fri',
    'Sat'
  ];

  @override
  void initState() {
    super.initState();
    //_selectedDay = null;
    _selectedDay = DateTime.tryParse(CoreConsts.currentdate) ?? DateTime.now();
    if (_selectedDay != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        widget.onDaySelected?.call(_selectedDay!);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // final today = DateTime.tryParse(CoreConsts.currentdate);
    final monthdata = widget.calendarData?.data.monthdata ?? [];

    if (widget.calendarData == null) {
      return Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 50),
            Image.asset(
              CommonImages.calendererror,
              height: 100,
              width: 180,
            ),
            const Text(
              "No calendar data found",
              style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey),
            ),
          ],
        ),
      );
    }

    return Column(
      children: [
        // Month navigation
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            CustomIconButton(
              onTap: () {
                int newMonth = widget.focusedMonth - 1;
                int newYear = widget.focusedYear;

                if (newMonth < 1) {
                  newMonth = 12;
                  newYear -= 1;
                }

                setState(() {
                  _selectedDay = null;
                });

                widget.onMonthChanged?.call(newYear, newMonth);
                if (_selectedDay != null) {
                  widget.onDaySelected?.call(_selectedDay!);
                }
              },
              icon: Icons.chevron_left,
              iconColor: Provider.of<ColorNotifier>(context).selectedColor,
              buttonSize: 30,
            ),
            Text(
              DateFormat('MMMM yyyy')
                  .format(DateTime(widget.focusedYear, widget.focusedMonth)),
              style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold),
            ),
            CustomIconButton(
              onTap: () {
                int newMonth = widget.focusedMonth + 1;
                int newYear = widget.focusedYear;
                if (newMonth > 12) {
                  newMonth = 1;
                  newYear += 1;
                }

                setState(() {
                  _selectedDay = null;
                });

                widget.onMonthChanged?.call(newYear, newMonth);
              },
              icon: Icons.chevron_right,
              iconColor: Provider.of<ColorNotifier>(context).selectedColor,
              buttonSize: 30,
            ),
          ],
        ),

        // Weekdays header
        Row(
          children: _weekDays.map((day) {
            return Expanded(
              child: Container(
                decoration: BoxDecoration(
                    border: Border.all(color: Colors.white),
                    color: Colors.grey.shade200),
                padding: const EdgeInsets.symmetric(vertical: 3),
                alignment: Alignment.center,
                child: Text(
                  day,
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 11,
                    color: day == 'Sun' ? Colors.red : Colors.black,
                  ),
                ),
              ),
            );
          }).toList(),
        ),

        const SizedBox(height: 2),

        LayoutBuilder(
          builder: (context, constraints) {
            final screenWidth = constraints.maxWidth;
            final cellWidth = screenWidth / 7;

            List<MonthData> paddedMonthData = [];

            if (monthdata.isNotEmpty) {
              final firstDate = DateTime.parse(monthdata.first.date);

              // Sunday = 0, Monday = 1, Tuesday = 2 ...
              final leadingEmptyCells = firstDate.weekday % 7;

              for (int i = 0; i < leadingEmptyCells; i++) {
                paddedMonthData.add(
                  MonthData(
                    displayvalue: 0,
                    date: '',
                    displaytext: '',
                    selected: false,
                    holiday: false,
                    consultation: false,
                    bookingcount: null,
                  ),
                );
              }
              paddedMonthData.addAll(monthdata);
            }

            List<List<MonthData>> weeks = [];

            for (var i = 0; i < paddedMonthData.length; i += 7) {
              weeks.add(
                paddedMonthData.sublist(
                  i,
                  (i + 7 > paddedMonthData.length)
                      ? paddedMonthData.length
                      : i + 7,
                ),
              );
            }

            return Column(
              children: weeks.map<Widget>((week) {
                return IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: week.map<Widget>((item) {
                      if (item.displayvalue == 0) {
                        return SizedBox(width: cellWidth);
                      }
                      final currentDate = item.date.isNotEmpty
                          ? DateTime.parse(item.date)
                          : DateTime.tryParse(CoreConsts.currentdate) ??
                              DateTime.now();

                      final isSunday = currentDate.weekday == DateTime.sunday;
                      final isSelected = _selectedDay != null &&
                          _selectedDay!.year == currentDate.year &&
                          _selectedDay!.month == currentDate.month &&
                          _selectedDay!.day == currentDate.day;
                      final isHolyDay = item.holiday;
                      final isConsultation = item.consultation;

                      Color bgColor = const Color.fromARGB(255, 214, 255, 193);
                      if (isSunday || isHolyDay || !isConsultation) {
                        bgColor = Colors.grey.shade100;
                      } else if (isSelected) {
                        bgColor =
                            Provider.of<ColorNotifier>(context, listen: false)
                                .selectedColor;
                      } else if (item.bookingcount != null &&
                          item.bookingcount! > 0) {
                        bgColor = const Color.fromARGB(255, 214, 255, 193);
                      }

                      return InkWell(
                        onTap: (isSunday || isHolyDay || !isConsultation)
                            ? null
                            : () {
                                setState(() => _selectedDay = currentDate);
                                widget.onDaySelected?.call(currentDate);
                              },
                        child: Container(
                          width: cellWidth,
                          decoration: BoxDecoration(
                            color: bgColor,
                            border: Border.all(color: Colors.blueGrey.shade100),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 2),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                '${item.displayvalue}',
                                style: TextStyle(
                                  color: isSunday ||
                                          isHolyDay ||
                                          !isConsultation
                                      ? Colors.grey.shade500
                                      : isSelected
                                          ? Colors.white
                                          : const Color.fromARGB(255, 2, 65, 4),
                                  fontWeight: FontWeight.bold,
                                  fontSize: 19,
                                ),
                              ),
                              if (item.bookingcount != null &&
                                  item.bookingcount! > 0)
                                Padding(
                                  padding: const EdgeInsets.only(top: 2),
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 4),
                                    decoration: BoxDecoration(
                                      color: (isSunday ||
                                              isHolyDay ||
                                              !isConsultation)
                                          ? Colors.grey.shade100
                                          : Colors.white,
                                      border: Border.all(
                                          color: (isSunday ||
                                                  isHolyDay ||
                                                  !isConsultation)
                                              ? Colors.grey.shade500
                                              : Colors.black87),
                                      borderRadius: BorderRadius.circular(3),
                                    ),
                                    child: Text(
                                      '${item.bookingcount}',
                                      style: TextStyle(
                                        fontSize: 11,
                                        fontWeight: FontWeight.bold,
                                        color: (isSunday ||
                                                isHolyDay ||
                                                !isConsultation)
                                            ? Colors.grey.shade500
                                            : Colors.black,
                                      ),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                );
              }).toList(),
            );
          },
        ),
      ],
    );
  }
}
