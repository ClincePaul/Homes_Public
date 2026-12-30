import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/Cards/Doctor_Card/token_availability_bottomsheet/date_grid_tooltip.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:homes/constants/assets_image_constants.dart';
import 'package:homes/theme/base/app_fontsize.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart'; // If you use ColorNotifier

class DateGridSelector extends StatelessWidget {
  final String selectedDay;
  final List<Map<String, dynamic>> tokenDatesMap; // ✅ Flat list of dates
  final Function(String, int) onDateSelected;
  final int selectedconsultant;
  final Function setModalState;
  final String tokenTypeNameForFilteration;
  final bool tokenTypeNameSelected;
  final String selectedWeekdayFromWeekDayScreen;

  const DateGridSelector(
      {super.key,
      required this.selectedDay,
      required this.tokenDatesMap,
      required this.onDateSelected,
      required this.selectedconsultant,
      required this.setModalState,
      required this.tokenTypeNameForFilteration,
      required this.tokenTypeNameSelected,
      required this.selectedWeekdayFromWeekDayScreen});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    


    // ✅ FIXED: Direct use of flat list - no Map lookup needed
    List<Map<String, dynamic>> currentTokenDetails = tokenDatesMap;
    List<Map<String, dynamic>> displayTokenDetails = currentTokenDetails;

    if (selectedWeekdayFromWeekDayScreen.isNotEmpty) {
      displayTokenDetails = currentTokenDetails.where((tokenDetail) {
        try {
          final date = DateTime.parse(tokenDetail['tokendate']);

          final weekdayAbbr = DateFormat('EEE')
              .format(date)
              .toLowerCase(); // "mon", "tue", etc.
          return weekdayAbbr == selectedWeekdayFromWeekDayScreen.toLowerCase();
        } catch (e) {
          return false; // Skip invalid dates
        }
      }).toList();
    }

    final availableDates = displayTokenDetails
        .map<DateTime>((e) => DateTime.parse(e['tokendate']))
        .toList();
  
    if (availableDates.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 30),
              Image.asset(
                CommonImages.nomessagefound,
                height: 120,
                width: 180,
              ),
              Text(
                'No Token details available',
                style: TextStyle(
                  fontSize: FontSizes.heading(context),
                  fontWeight: FontWeight.bold,
                  color: Colors.grey,
                ),
              ),
            ],
          ),
        ),
      );
    }

    return GridView.builder(
      padding: const EdgeInsets.only(left: 4, right: 5, top: 2),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: screenWidth < 450
            ? 2
            : (screenWidth < 700 && screenWidth > 450)
                ? 3
                : 4,
        childAspectRatio: screenWidth < 500 ? 0.8 : 0.85,
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
      ),
      itemCount: availableDates.length,
      itemBuilder: (context, index) {
        final date = availableDates[index];
        final tokenDetail = displayTokenDetails[index];
        final isSelected = selectedDay == DateFormat('yyyy-MM-dd').format(date);
        final tokentypes = tokenDetail['tokentypes'] as List<dynamic>? ?? [];

        return GestureDetector(
          onTap: () {
            setModalState(() {
              onDateSelected(
                DateFormat('yyyy-MM-dd').format(date),
                tokenDetail['hosuconsultant'] ?? 0,
              );
            });
          },
          child: Container(
            decoration: BoxDecoration(
              color: isSelected
                  ? Provider.of<ColorNotifier>(context, listen: false)
                      .selectedColor
                  : const Color.fromARGB(255, 255, 248, 211),
              borderRadius: BorderRadius.zero,
              border: Border.all(color: Colors.grey.shade400, width: 1),
            ),
            child: Column(
              children: [
                // Date + Day + Month row
                Padding(
                  padding: const EdgeInsets.only(top: 1, left: 2.5, right: 2.5),
                  child: Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: Text(
                          DateFormat('d').format(date),
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: isSelected ? Colors.white : Colors.black,
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Text(
                          DateFormat('EEE').format(date),
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: isSelected ? Colors.white : Colors.black,
                          ),
                          textAlign: TextAlign.center,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Expanded(
                        flex: 1,
                        child: Text(
                          DateFormat('MMM').format(date),
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w500,
                            color: isSelected ? Colors.white : Colors.black54,
                          ),
                          textAlign: TextAlign.end,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
                // Divider
                Container(
                  height: 1,
                  width: double.infinity,
                  color: isSelected
                      ? Colors.white.withOpacity(0.3)
                      : Colors.grey.shade300,
                ),
                const SizedBox(height: 5),
                // Token Type Grid (9 slots)
                Expanded(
                  child: GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      childAspectRatio: 1.1,
                      crossAxisSpacing: 1,
                      mainAxisSpacing: 1,
                    ),
                    itemCount: 9,
                    itemBuilder: (context, gridIndex) {
                      final tokentype = gridIndex < tokentypes.length
                          ? tokentypes[gridIndex]
                          : null;

                      final tokenCount = tokentype?['tokencount'] ?? 0;
                      final totalCount = tokentype?['totalcount'] ?? 0;
                      final tokenColor = tokentype?['tokencolor'] ?? '#f0f0f0';
                  final tokenAliasName = tokentype?['tokentypealiasname'] ?? '';
                      final tokenAmount =
                          tokentype?['tokenamount'] ?? 0; //newly added amount

                      return buildTokenWidget(
                          isSelected: isSelected,
                          tokenColor: tokenColor,
                          tokenCount: tokenCount,
                          totalCount: totalCount,
                          tokenAmount: tokenAmount,
                          tokentypealiasname: tokenAliasName,
                          );
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
