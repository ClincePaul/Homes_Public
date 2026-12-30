//use this for rgistration sceen-----------------------------------------------------------//


import 'package:flutter/material.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/utils/input_formaters/digit_only_formater.dart';
import 'package:provider/provider.dart';
import '../../utils/date_formaters/general_date_formater.dart';


class CustomDatePicker extends StatefulWidget {
  final DateTime initialDate;
  final DateTime firstDate;
  final DateTime lastDate;

  const CustomDatePicker({
    super.key,
    required this.initialDate,
    required this.firstDate,
    required this.lastDate,
  });

  @override
  _CustomDatePickerState createState() => _CustomDatePickerState();

  static Future<DateTime?> show(
    BuildContext context, {
    required DateTime initialDate,
    required DateTime firstDate,
    required DateTime lastDate,
  }) {
    return showDialog<DateTime>(
      context: context,
      barrierDismissible: false,
      builder: (context) => Dialog(
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
        backgroundColor: Colors.white,
        child: CustomDatePicker(
          initialDate: initialDate,
          firstDate: firstDate,
          lastDate: lastDate,
        ),
      ),
    );
  }
}

class _CustomDatePickerState extends State<CustomDatePicker> {
  late int selectedDay;
  late int selectedMonth;
  late int selectedYear;

  late List<int> years;

  late TextEditingController _textController;

  late FixedExtentScrollController dayController;
  late FixedExtentScrollController monthController;
  late FixedExtentScrollController yearController;
  final FocusNode _datetextfocusnode = FocusNode();

  bool _isTextUpdating = false;


  final DateTime _today = CoreConsts.currentdate.isNotEmpty
    ? DateTime(
        DateTime.parse(CoreConsts.currentdate).year,
        DateTime.parse(CoreConsts.currentdate).month,
        DateTime.parse(CoreConsts.currentdate).day,
      )
    : DateTime(1900, 01, 01); // fallback if currentdate is null/invalid


  @override
  void initState() {
    super.initState();

    // Initialize with either widget.initialDate or today if initialDate is in the future
    DateTime init =
        widget.initialDate.isAfter(_today) ? _today : widget.initialDate;

    selectedDay = init.day;
    selectedMonth = init.month;
    selectedYear = init.year;
    years = [
      for (int y = widget.firstDate.year; y <= widget.lastDate.year; y++) y
    ];
    _textController = TextEditingController(
        text: _formatDate(selectedDay, selectedMonth, selectedYear));
    _textController.addListener(_onTextChanged);

    dayController = FixedExtentScrollController(initialItem: selectedDay - 1);
    monthController =
        FixedExtentScrollController(initialItem: selectedMonth - 1);
    yearController =
        FixedExtentScrollController(initialItem: years.indexOf(selectedYear));

     WidgetsBinding.instance.addPostFrameCallback((_) {
      _datetextfocusnode.requestFocus();
    });
  }

  @override
  void dispose() {
    _textController.dispose();
    dayController.dispose();
    monthController.dispose();
    yearController.dispose();
    _datetextfocusnode.dispose();
    super.dispose();
  }

  String _formatDate(int day, int month, int year) {
    return '${day.toString().padLeft(2, '0')}/'
        '${month.toString().padLeft(2, '0')}/'
        '$year';
  }

  int get maxDaysInMonth {
    int max = DateTime(selectedYear, selectedMonth + 1, 0).day;
    if (selectedYear == _today.year && selectedMonth == _today.month) {
      return (_today.day < max ? _today.day : max);
    }
    return max;
  }

  void _onTextChanged() {
    if (_isTextUpdating) return;

    String text = _textController.text;
    if (text.length == 10 && RegExp(r'^\d{2}/\d{2}/\d{4}$').hasMatch(text)) {
      try {
        final parts = text.split('/');
        final day = int.parse(parts[0]);
        final month = int.parse(parts[1]);
        final year = int.parse(parts[2]);

        DateTime newDate = DateTime(year, month, day);
        if (newDate.isAfter(_today)) {
          return; // do not accept future date
        }

        if (year >= widget.firstDate.year &&
            year <= widget.lastDate.year &&
            month >= 1 &&
            month <= 12) {
          final maxDay = DateTime(year, month + 1, 0).day;
          if (day >= 1 && day <= maxDay) {
            setState(() {
              selectedYear = year;
              selectedMonth = month;
              selectedDay = day;

              dayController.jumpToItem(selectedDay - 1);
              monthController.jumpToItem(selectedMonth - 1);
              yearController.jumpToItem(years.indexOf(selectedYear));
            });
          }
        }
      } catch (_) {
        // ignore parse errors
      }
    }
  }

  void _updateTextController() {
    _isTextUpdating = true;
    _textController.text =
        _formatDate(selectedDay, selectedMonth, selectedYear);
    _textController.selection =
        TextSelection.collapsed(offset: _textController.text.length);
    _isTextUpdating = false;
  }

  @override
  Widget build(BuildContext context) {
    final days = List.generate(maxDaysInMonth, (index) => index + 1);
    final months = (selectedYear == _today.year)
        ? List.generate(_today.month, (i) => i + 1)
        : List.generate(12, (i) => i + 1);
    final filteredYears =
        years.where((y) => y < _today.year || y == _today.year).toList();

    return SizedBox(
      width: 400,
      height: 370,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            color: Provider.of<ColorNotifier>(context, listen: false).selectedColor,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(null),
                  child: const Text('Close',
                      style: TextStyle(color: Colors.white)),
                ),
                const Text(
                  'Select Date',
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.bold),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pop(
                        DateTime(selectedYear, selectedMonth, selectedDay));
                  },
                  child: const Text('Select',
                      style: TextStyle(color: Colors.white)),
                ),
              ],
            ),
          ),
          const SizedBox(height: 15),
          SizedBox(
            height: 160,
            child: Row(
              children: [
                Expanded(
                  child: _buildPicker(
                    items: days,
                    selectedItem: selectedDay,
                    onSelectedItemChanged: (val) {
                      setState(() {
                        selectedDay = val;
                        _updateTextController();
                      });
                    },
                    label: 'Day',
                    controller: dayController,
                  ),
                ),
                Expanded(
                  child: _buildPicker(
                    items: months,
                    selectedItem: selectedMonth,
                    onSelectedItemChanged: (val) {
                      setState(() {
                        selectedMonth = val;
                        if (selectedDay > maxDaysInMonth) {
                          selectedDay = maxDaysInMonth;
                        }
                        _updateTextController();
                      });
                    },
                    label: 'Month',
                    controller: monthController,
                  ),
                ),
                Expanded(
                  child: _buildPicker(
                    items: filteredYears,
                    selectedItem: selectedYear,
                    onSelectedItemChanged: (val) {
                      setState(() {
                        selectedYear = val;
                        if (selectedDay > maxDaysInMonth) {
                          selectedDay = maxDaysInMonth;
                        }
                        _updateTextController();
                      });
                    },
                    label: 'Year',
                    controller: yearController,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          const Divider(height: 1),
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: TextField(
              controller: _textController,
              focusNode: _datetextfocusnode,
              onSubmitted: (_){
                Navigator.of(context).pop(
                        DateTime(selectedYear, selectedMonth, selectedDay));
              },
              keyboardType: TextInputType.number,
              maxLength: 10,
              inputFormatters: [
                OnlyDigitsFormatter(),
                DateInputFormatter(),
              ],
              decoration: const InputDecoration(
                labelText: 'Enter date (dd/mm/yyyy)',
                hintText: 'dd/mm/yyyy',
                border: OutlineInputBorder(),
              ),
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 15,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPicker({
    required List<int> items,
    required int selectedItem,
    required Function(int) onSelectedItemChanged,
    required String label,
    required FixedExtentScrollController controller,
  }) {
    return Column(
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
        Expanded(
          child: ListWheelScrollView.useDelegate(
            controller: controller,
            physics: const FixedExtentScrollPhysics(),
            itemExtent: 40,
            onSelectedItemChanged: (index) {
              onSelectedItemChanged(items[index]);
            },
            childDelegate: ListWheelChildBuilderDelegate(
              builder: (context, index) {
                if (index < 0 || index >= items.length) return null;
                final isSelected = items[index] == selectedItem;
                return Center(
                  child: Text(
                    items[index].toString().padLeft(2, '0'),
                    style: TextStyle(
                      fontSize: isSelected ? 22 : 14,
                      fontWeight:
                          isSelected ? FontWeight.bold : FontWeight.normal,
                      color: isSelected ? Provider.of<ColorNotifier>(context , listen: false).selectedColor : Colors.black54,
                    ),
                  ),
                );
              },
              childCount: items.length,
            ),
          ),
        ),
      ],
    );
  }
}


// class DateInputFormatter extends TextInputFormatter {
//  final DateTime today = DateTime.tryParse(CoreConsts.currentdate) ?? DateTime(2000, 1, 1);

//   @override
//   TextEditingValue formatEditUpdate(
//       TextEditingValue oldValue, TextEditingValue newValue) {
//     String digits = newValue.text.replaceAll(RegExp(r'\D'), '');

//     if (digits.length > 8) {
//       digits = digits.substring(0, 8);
//     }

//     StringBuffer buffer = StringBuffer();
//     int selectionOffset = newValue.selection.baseOffset;

//     int used = 0;
//     for (int i = 0; i < digits.length; i++) {
//       buffer.write(digits[i]);
//       used++;
//       if ((used == 2 || used == 4) && used != digits.length) {
//         buffer.write('/');
//         if (i < selectionOffset) selectionOffset++;
//       }
//     }

//     String formatted = buffer.toString();

//     // Partial validation
//     try {
//       final parts = formatted.split('/');

//       // Day check (1-31)
//       if (parts.length >= 1 && parts[0].length == 2) {
//         final day = int.parse(parts[0]);
//         if (day < 1 || day > 31) return oldValue;
//       }

//       // Month check (1-12)
//       if (parts.length >= 2 && parts[1].length == 2) {
//         final month = int.parse(parts[1]);
//         if (month < 1 || month > 12) return oldValue;
//       }

//       // Full date check (not in future)
//       if (parts.length == 3 &&
//           parts[0].length == 2 &&
//           parts[1].length == 2 &&
//           parts[2].length == 4) {
//         final day = int.parse(parts[0]);
//         final month = int.parse(parts[1]);
//         final year = int.parse(parts[2]);

//         final inputDate = DateTime(year, month, day);
//         final todayDate = DateTime(today.year, today.month, today.day);

//         if (inputDate.isAfter(todayDate)) return oldValue;
//       }
//     } catch (_) {
//       return oldValue;
//     }

//     return TextEditingValue(
//       text: formatted,
//       selection: TextSelection.collapsed(
//         offset: selectionOffset.clamp(0, formatted.length),
//       ),
//     );
//   }
// }
