import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:homes/Global_Widgets/OPIP_Common_widgets/OPIP_Common_Footer_Indicator.dart';
import 'package:homes/Global_Widgets/OP_Billing_States/Choice_Chip_State.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/Models/AdvanceSearch_Models/AdvanceSearch_Model.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:homes/theme/base/app_fontsize.dart';
import 'package:flutter_material_design_icons/flutter_material_design_icons.dart';
import 'package:homes/utils/icon_helper/mdi_lookup.dart';
import 'package:provider/provider.dart';

class DateInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    // Allow backspace to delete characters
    if (newValue.text.isEmpty) {
      return newValue;
    }

    String formattedText =
        newValue.text.replaceAll(RegExp(r'[^0-9]'), ''); // Allow only digits

    // Limit the length of the input text to 8 digits (DDMMYYYY)
    if (formattedText.length > 8) {
      formattedText = formattedText.substring(0, 8); // Limit to 8 digits
    }

    // Format the day part (first 2 digits)
    if (formattedText.length >= 1) {
      formattedText = formattedText.substring(0, formattedText.length);
    }

    // Add slash after day part (DD/)
    if (formattedText.length >= 2) {
      formattedText =
          '${formattedText.substring(0, 2)}/${formattedText.substring(2)}';
    }

    // Format the month part (next 2 digits after slash) (MM/)
    if (formattedText.length >= 5) {
      String month = formattedText.substring(3, 5);

      // Ensure month is <= 12
      if (int.tryParse(month) != null && int.parse(month) > 12) {
        month = '12'; // Set to 12 if the value exceeds 12
      }

      formattedText =
          formattedText.substring(0, 3) + month + formattedText.substring(5);
    }

    // Add slash after month part (DD/MM/)
    if (formattedText.length >= 5) {
      formattedText =
          '${formattedText.substring(0, 5)}/${formattedText.substring(5)}';
    }

    // Format the year part (YYYY)
    if (formattedText.length >= 8) {
      String year = formattedText.substring(6, formattedText.length);
     int currentYear = DateTime.tryParse(CoreConsts.currentdate)?.year ?? 2000;

      // Ensure the year does not exceed the current year
      if (year.length > 4) {
        year = year.substring(0, 4); // Limit to 4 digits
      }
      if (int.tryParse(year) != null && int.parse(year) > currentYear) {
        year = currentYear
            .toString(); // Set year to the current year if it's greater
      }

      formattedText = formattedText.substring(0, 6) + year;
    }

    // Limit the length to 10 (DD/MM/YYYY)
    if (formattedText.length > 10) {
      formattedText =
          formattedText.substring(0, 10); // Ensure it's exactly 10 characters
    }

    return TextEditingValue(
      text: formattedText,
      selection: TextSelection.collapsed(offset: formattedText.length),
    );
  }
}

//When you try to insert a few characters in the middle of an existing word (like turning "dummyname" into "dummyhbchdbchbdcnamee"),
//it lets you type only one letter, and then the cursor jumps or overwrites. That’s unexpected behavior. below class solved this problem

class SafeUpperCaseTextFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    final upper = newValue.text.toUpperCase();
    return TextEditingValue(
      text: upper,
      selection: newValue.selection,
    );
  }
}

// for showing the icons in the heading containers----------------------------------------------------------
  Widget getFontAwesomeIcon(String iconName, BuildContext context) {
  return Icon(
    mdiFromString(iconName),
    size: 22,
    color: Provider.of<ColorNotifier>(context).selectedColor,
  );
}

//table header and body used insid the view of adv search 
class TableHeader extends StatelessWidget {
  final String text;
  final TextAlign align;
  final Color? textColor;

  const TableHeader(this.text, this.align, this.textColor, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: Text(
        text,
        style: TextStyle(
          fontWeight: FontWeight.w500,
          fontSize: 12,
          color: textColor ?? Colors.blueGrey.shade800,
        ),
        textAlign: align,
      ),
    );
  }
}

// ignore: unused_element
class TableCell extends StatelessWidget {
  final dynamic text;
  final TextAlign align;

  const TableCell(this.text, this.align, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 12, left: 6, right: 6, bottom: 6),
      child: Text(
        text?.toString() ?? '',
        style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 14,
            color: Colors.blueGrey.shade900),
        textAlign: align,
      ),
    );
  }
}

// 📁 lib/utils/display_row_util.dart
List<Widget> generateSearchSummary({
  required List<SearchItem> searchItems,
  required List<TextEditingController> firstDataController,
  required List<TextEditingController> lastDataController,
  required List<TextEditingController> betweenDateController,
  required List<TextEditingController> dateController,
  required List<String> selectedOperators,
}) {
  List<Widget> containers = [];

 

  for (int index = 0; index < searchItems.length; index++) {
    if (firstDataController[index].text.isNotEmpty ||
        lastDataController[index].text.isNotEmpty ||
        betweenDateController[index].text.isNotEmpty ||
        dateController[index].text.isNotEmpty) {
      
    
    final String currentSearchType = searchItems[index].searchtype;
    
      // 1️⃣ Determine First Data
      String firstData = firstDataController[index].text.isNotEmpty
          ? firstDataController[index].text
          : dateController[index].text.isNotEmpty
              ? dateController[index].text
              : 'First Data';

      // 2️⃣ Determine Operator
      String operator = selectedOperators.length > index &&
              selectedOperators[index].isNotEmpty
          ? selectedOperators[index]
          : 'Exact';

      // 3️⃣ Determine Last Data
      String lastData = lastDataController[index].text.isNotEmpty
          ? lastDataController[index].text
          : betweenDateController[index].text.isNotEmpty
              ? betweenDateController[index].text
              : 'Last Data';

      // 4️⃣ Add to widget list
      containers.add(
        Container(
          margin: const EdgeInsets.only(right: 6),
          padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 3),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: Colors.blueGrey.shade200),
            borderRadius: BorderRadius.circular(2),
          ),
          child: RichText(
            text: TextSpan(
              style: const TextStyle(fontSize: 11, color: Colors.black87),
              children: [
                TextSpan(
                  text: '${searchItems[index].searchlabel} - ',
                  style: const TextStyle(fontWeight: FontWeight.normal),
                ),
                TextSpan(
                  text: firstData,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: firstData == 'First Data' ? Colors.red : Colors.black87 
                    ),
                ),
                const TextSpan(text: ' - '),
                TextSpan(
                  text: operator,
                  style: const TextStyle(fontWeight: FontWeight.w500),
                ),
               
                if(currentSearchType != 'text' && currentSearchType != 'mobile' && currentSearchType != 'select')...[
                 const TextSpan(text: ' - '),
                TextSpan(
                  text: lastData,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: lastData == 'Last Data' ? Colors.red : Colors.black87 
                    ),
                ),
                ]
              ],
            ),
          ),
        ),
      );
    }
  }

  return containers;
}

//---------------------------------------------------------------------------------------------

  //for checking the platforms------------------------------------------------------------------------------------

  bool isDesktopPlatform() {
    return defaultTargetPlatform == TargetPlatform.windows ||
        defaultTargetPlatform == TargetPlatform.linux ||
        defaultTargetPlatform == TargetPlatform.macOS;
  }

//---------------------------------------------------------------------------------------------------------------


// choice_chip_filter_widget.dart


Widget buildChoiceChipFilter({
  required BuildContext context,
  required void Function(bool) setDateShow,
  required void Function(String? from, String? to) setDateRange,
  required Function(void Function()) setModalState,
  required Function(List, List, List, bool) filterDetailsByDate,
  required Function(String, List, List, List) applyPredefinedFilter,
  required List consultationDetails,
  required List admissiondetails,
  required List bookingdetails,
}) {
  return Consumer<ChoiceChipProvider>(
    builder: (context, provider, child) {
      return SizedBox(
        height: 40.0,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: provider.choices.length,
          itemBuilder: (context, index) {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4.0),
              child: ChoiceChip(
                avatar: Icon(
                  Icons.calendar_month,
                  size: 18,
                  color: Provider.of<ColorNotifier>(context).selectedColor,
                ),
                showCheckmark: false,
                checkmarkColor: Colors.green,
                label: Text(
                  provider.choices[index],
                  style: TextStyle(
                    fontSize: FontSizes.body(context) - 1,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                selected: provider.selectedIndex == index,
                onSelected: (selected) {
                  provider.selectIndex(
                    selected ? index : provider.selectedIndex,
                  );

                  if (provider.choices[index] == 'Date') {
                    setDateShow(true);

                    showDialog(
                      context: context,
                      builder: (context) => buildDateRangePopup(
                        onCancel: (hide) {
                          setDateShow(hide);
                          setDateRange(null, null);
                          setModalState(() {
                            filterDetailsByDate(
                              consultationDetails,
                              admissiondetails,
                              bookingdetails,
                              true,
                            );
                          });
                        },
                        context: context,
                        onApply: (from, to) {
                          setDateRange(from, to);
                          setModalState(() {
                            filterDetailsByDate(
                              consultationDetails,
                              admissiondetails,
                              bookingdetails,
                              true,
                            );
                          });
                        },
                      ),
                    );
                  } else {
                    setDateShow(false);
                    setDateRange(null, null);
                    setModalState(() {
                      applyPredefinedFilter(
                        provider.choices[index],
                        consultationDetails,
                        admissiondetails,
                        bookingdetails,
                      );
                    });
                  }
                },
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(0),
                ),
                backgroundColor: provider.selectedIndex == index
                    ? Colors.grey.shade50
                    : Colors.white,
              ),
            );
          },
        ),
      );
    },
  );
}
