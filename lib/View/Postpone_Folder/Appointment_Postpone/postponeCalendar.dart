import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/Buttons/Custom_Icon_Button.dart';
import 'package:homes/Models/Postpone/postponecalendardata.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/constants/assets_image_constants.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class CustomCalendar extends StatefulWidget {
  final void Function(DateTime selectedDay, dynamic dayData)? onDaySelected;
  final VoidCallback fetchCalendarData;
  final Postponecalendardata? calendarData;
  final void Function(int year, int month)? onMonthChanged;
  final int focusedYear;
  final int focusedMonth;

  const CustomCalendar({
    Key? key,
    this.onDaySelected,
    required this.fetchCalendarData,
    required this.calendarData,
    this.onMonthChanged,
    required this.focusedYear,
    required this.focusedMonth,
  }) : super(key: key);

  @override
  State<CustomCalendar> createState() => _CustomCalendarState();
}

class _CustomCalendarState extends State<CustomCalendar> {
  DateTime _focusedDay =
      DateTime.tryParse(CoreConsts.currentdate) ?? DateTime.now();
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
    _selectedDay = null;
    _focusedDay = DateTime(widget.focusedYear, widget.focusedMonth, 1);
  }

  @override
  Widget build(BuildContext context) {
    final today = DateTime.tryParse(CoreConsts.currentdate);
    final monthdata = widget.calendarData?.data?.monthdata ?? [];
  

    if (widget.calendarData == null || widget.calendarData!.data == null) {
      return Center(
          child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SizedBox(
            height: 50,
          ),
          Image.asset(
            CommonImages.calendererror,
            height: 100,
            width: 180,
          ),
          const Text(
            "No calendar data found",
            style: TextStyle(
                fontSize: 14, fontWeight: FontWeight.bold, color: Colors.grey),
          ),
        ],
      ));
    }

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            CustomIconButton(
              onTap: () {
                // Get current month and year
                final now = DateTime.parse(CoreConsts.currentdate);

                // Calculate new month/year
                int newMonth = widget.focusedMonth - 1;
                int newYear = widget.focusedYear;
                if (newMonth < 1) {
                  newMonth = 12;
                  newYear -= 1;
                }

                // Prevent going before current month/year
                if (newYear < now.year ||
                    (newYear == now.year && newMonth < now.month)) {
                  return; // do nothing
                }

                // Update focusedDay
                setState(() {
                  _focusedDay = DateTime(newYear, newMonth, 1);
                });

                // Trigger callback
                if (widget.onMonthChanged != null) {
                  widget.onMonthChanged!(newYear, newMonth);
                }
              },
              icon: Icons.chevron_left,
              iconColor: (_focusedDay.year == DateTime.now().year &&
                      _focusedDay.month == DateTime.now().month)
                  ? Colors.grey.shade300 // disabled color
                  : Provider.of<ColorNotifier>(context).selectedColor,
              buttonSize: 30,
            ),

            // Display current month/year based on parent-controlled values
            Text(
              DateFormat('MMMM yyyy')
                  .format(DateTime(widget.focusedYear, widget.focusedMonth)),
              style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold),
            ),

            // Right arrow
            CustomIconButton(
              onTap: () {
                // Calculate new month and year
                int newMonth = widget.focusedMonth + 1;
                int newYear = widget.focusedYear;
                if (newMonth > 12) {
                  newMonth = 1;
                  newYear += 1;
                }

                // Update focusedDay
                setState(() {
                  _focusedDay = DateTime(newYear, newMonth, 1);
                });

                // Trigger callback
                if (widget.onMonthChanged != null) {
                  widget.onMonthChanged!(newYear, newMonth);
                }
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
            const baseCellHeight = 110.0; // just for the date text

            // Split monthdata into weeks (7 days per week)
            List<List<dynamic>> weeks = [];
            for (var i = 0; i < monthdata.length; i += 7) {
              weeks.add(monthdata.sublist(
                  i, (i + 7 > monthdata.length) ? monthdata.length : i + 7));
            }

            return Column(
              children: weeks.map<Widget>((week) {
                // Find max height needed for this row
                double maxRowHeight = baseCellHeight;

                for (var item in week) {
                  if (item.data != null && item.data!.isNotEmpty) {
                    int itemsPerLine = 3;
                    double boxHeight =
                        screenWidth < 600 ? 22 : 26; // small boxes height
                    int lines = (item.data!.length / itemsPerLine).ceil();
                    double neededHeight = baseCellHeight +
                        lines * (boxHeight + 4); // +4 for spacing
                    if (neededHeight > maxRowHeight)
                      maxRowHeight = neededHeight;
                  }
                }

                return IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: week.map<Widget>((item) {
                      if (item.displaytext == 0) {
                        return SizedBox(
                            width: cellWidth); // keep placeholder width
                      }

                      final currentDate = item.date != null
                          ? DateTime.parse(item.date!)
                          : DateTime(_focusedDay.year, _focusedDay.month,
                              item.displaytext ?? 1);

                      final isPast = currentDate.isBefore(
                          DateTime(today!.year, today.month, today.day));
                      final isSunday = currentDate.weekday == DateTime.sunday;
                      final isSelected = _selectedDay != null &&
                          _selectedDay!.year == currentDate.year &&
                          _selectedDay!.month == currentDate.month &&
                          _selectedDay!.day == currentDate.day;

                      Color bgColor = const Color.fromARGB(255, 255, 241, 180);
                      if (isPast || isSunday) {
                        bgColor = Colors.grey.shade100;
                      } else if (isSelected) {
                        bgColor =
                            Provider.of<ColorNotifier>(context, listen: false)
                                .selectedColor;
                      } else if (item.data != null && item.data!.isNotEmpty) {
                        bgColor = const Color.fromARGB(255, 214, 255, 193);
                      }

                      return InkWell(
                        onTap: (isPast || isSunday)
                            ? null
                            : () {
                                setState(() {
                                  _selectedDay = currentDate;
                                });
                                if (widget.onDaySelected != null) {
                                  widget.onDaySelected!(
                                      currentDate, item); // pass full item
                                }
                              },
                        child: Container(
                          width: cellWidth, // fixed width for proper alignment
                          decoration: BoxDecoration(
                            color: bgColor,
                            border: Border.all(color: Colors.white),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 4),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                '${item.displaytext ?? ''}',
                                style: TextStyle(
                                  color: isSunday || isPast
                                      ? Colors.grey.shade500
                                      : isSelected
                                          ? Colors.white
                                          : const Color.fromARGB(255, 2, 65, 4),
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18,
                                ),
                              ),
                              if (item.data != null && item.data!.isNotEmpty)
                                Padding(
                                  padding: const EdgeInsets.only(top: 2),
                                  child: Wrap(
                                    alignment: WrapAlignment.center,
                                    spacing: screenWidth < 600 ? 3 : 3,
                                    runSpacing: screenWidth < 600 ? 3 : 3,
                                    children: item.data!.map<Widget>((d) {
                                      final color = Color(int.parse(
                                          d.color!.replaceFirst('#', '0xff')));
                                      return Container(
                                        width: screenWidth < 600 ? 18 : 22,
                                        height: screenWidth < 600 ? 16 : 18,
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          border: Border.all(
                                              color: color, width: 1),
                                          borderRadius:
                                              BorderRadius.circular(2),
                                        ),
                                        alignment: Alignment.center,
                                        child: FittedBox(
                                          fit: BoxFit.scaleDown,
                                          child: Text(
                                            '${d.value}',
                                            style: TextStyle(
                                              color: color,
                                              fontSize: 12,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                      );
                                    }).toList(),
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
        )
      ],
    );
  }
}
