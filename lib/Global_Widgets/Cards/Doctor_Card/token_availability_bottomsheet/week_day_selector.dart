import 'package:flutter/material.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:flutter_material_design_icons/flutter_material_design_icons.dart';
import 'package:provider/provider.dart'; // Assuming you need ColorNotifier
class WeekdaySelector extends StatelessWidget {
  final String selectedOldNew;
  final String selectedWeekday;

  final Function(String) onOldNewChanged;
  final Function(String) onWeekdayChanged;

  const WeekdaySelector({
    super.key,
    required this.selectedOldNew,
    required this.selectedWeekday,
    required this.onOldNewChanged,
    required this.onWeekdayChanged,
  });

  @override
  Widget build(BuildContext context) {
    final oldNew = ['Old', 'New', 'N/A'];
    final weekdays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];

    final itemWidth = 55.0 + 6.0;
    final oldNewWidth = oldNew.length * itemWidth;
    final weekdaysWidth = weekdays.length * itemWidth;

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          /// ------------------------
          /// OLD / NEW / N/A (Original Design)
          /// ------------------------
          SizedBox(
            width: oldNewWidth,
            height: 22,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: oldNew.length,
              itemBuilder: (context, index) {
                final text = oldNew[index];
                final isSelected = selectedOldNew == text;

                final unselectedColors = [
                  Colors.blue.shade200,
                  Colors.green.shade200,
                  Colors.orange.shade100,
                ];

                final icons = [
                  MdiIcons.accountMultipleCheck,
                  MdiIcons.accountMultiplePlus,
                  MdiIcons.accountCancelOutline,
                ];

                return InkWell(
                  onTap: () {
                    onOldNewChanged(isSelected ? "" : text);
                  },
                  child: Container(
                    width: 55,
                    margin: const EdgeInsets.symmetric(horizontal: 3),
                    padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 1),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? Provider.of<ColorNotifier>(context, listen: false)
                      .selectedColor
                          : unselectedColors[index],
                      borderRadius: BorderRadius.circular(2),
                    ),
                    child: Center(
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            icons[index],
                            size: 14,
                            color: isSelected
                                ? Colors.white
                                : Colors.grey.shade600,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            text,
                            style: TextStyle(
                              color: isSelected ? Colors.white : Colors.black54,
                              fontWeight: FontWeight.bold,
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          const SizedBox(width: 8),
          Container(width: 1, height: 17, color: Colors.grey.shade300),
          const SizedBox(width: 8),

          /// ------------------------
          /// WEEKDAYS (Original Design)
          /// ------------------------
          SizedBox(
            width: weekdaysWidth,
            height: 22,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: weekdays.length,
              itemBuilder: (context, index) {
                final text = weekdays[index];
                final isSelected = selectedWeekday == text;
                final isSunday = text == "Sun";

                return InkWell(
                  onTap: () {
                    onWeekdayChanged(isSelected ? "" : text);
                  },
                  child: Container(
                    width: 50,
                    margin: const EdgeInsets.symmetric(horizontal: 3),
                    padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 1),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? Provider.of<ColorNotifier>(context, listen: false)
                      .selectedColor
                          : Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(2),
                    ),
                    child: Center(
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.calendar_today,
                            size: 12,
                            color: isSelected
                                ? Colors.white
                                : isSunday
                                    ? Colors.red.shade600
                                    : Colors.grey,
                          ),
                          const SizedBox(width: 5),
                          Text(
                            text,
                            style: TextStyle(
                              color: isSelected
                                  ? Colors.white
                                  : isSunday
                                      ? Colors.red.shade600
                                      : Colors.black54,
                              fontWeight: FontWeight.bold,
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
