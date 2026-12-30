import 'dart:io';
import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/Cards/Doctor_Card/Doctortile.dart';
import 'package:homes/Global_Widgets/Cards/Doctor_Card/token_availability_bottomsheet/date_grid_view.dart';
import 'package:homes/Global_Widgets/Cards/Doctor_Card/token_availability_bottomsheet/token_filteration.dart';
import 'package:homes/Global_Widgets/Cards/Doctor_Card/token_availability_bottomsheet/week_day_selector.dart';
import 'package:homes/Global_Widgets/CustomBottomsheet.dart';
import 'package:homes/Global_Widgets/Scroll_Arrows.dart';
import 'package:homes/Global_Widgets/keyboard_Listeners/escape_listener.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:provider/provider.dart';

void showDoctorBottomSheet({
  required BuildContext context,
  required String passedStartDate,
  required String passedendDate,
  required List<Map<String, dynamic>> monthsList,
  required List<Map<String, dynamic>> tokenDatesMap,
  required DoctorTile doctorCard,
  required Function({
    required BuildContext context,
    required bool showCircularProgressIndicator,
    required int hoSuConsultant,
    required String startDate,
    required String endDate,
    required String tokenTypeName,
    required String oldOrNew,
  }) fetchingdoctorsavailabilityFunction,
}) {
  // ✅ STATE OUTSIDE - Can be updated by API calls
  String selectedMonth =
      monthsList.isNotEmpty ? monthsList[0]['monthname'] : '';

  String startingDate = passedStartDate;
  String endDate = passedendDate;
  String selectedWeekday = '';
  String selectedOldNewText = "";
  String selectedOldNewCode = "";
  String selectedDay = '';
  String tokenTypeNameForFilterations = '';
  String tokenTypeCodeForFilterations = '';
  bool tokenTypeNameSelecteds = false;
  int selectedconsultant = 0;
  List<Map<String, dynamic>> currentTokenDetails =
      tokenDatesMap; // ✅ Dynamic data

  CustomBottomSheet.show(
    context: context,
    headerIcon: Icons.calendar_month,
    headerText: 'Token History',
    backgroundColor: Colors.white,
    builder: (context, scrollController) {
      final ScrollController monthScrollController = ScrollController();
      final ScrollController tokenTypeScrollController = ScrollController();

      // ✅ REFRESH FUNCTION - Call API on month/token change
      Future<void> refreshTokenDates() async {
        if (startingDate.isNotEmpty && endDate.isNotEmpty) {
          currentTokenDetails = await fetchingdoctorsavailabilityFunction(
                context: context,
                showCircularProgressIndicator: true,
                hoSuConsultant: doctorCard.hosuconsultant?.toInt() ?? 0,
                startDate: startingDate,
                endDate: endDate,
                // tokenTypeName: tokenTypeCodeForFilterations.isNotEmpty
                //     ? tokenTypeCodeForFilterations
                //     : '',
                tokenTypeName: tokenTypeNameForFilterations.isNotEmpty ? tokenTypeNameForFilterations : '',
                oldOrNew: selectedOldNewCode,
              ) ??
              [];
        }
      }

      return StatefulBuilder(
        builder: (BuildContext context, StateSetter setModalState) {
          return EscBackHandler(
            child: Container(
              padding: const EdgeInsets.only(left: 8, right: 8, bottom: 2),
              height: MediaQuery.of(context).size.height * 0.8,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  DoctorTile(
                    ShowTokenhistory: false,
                    needEndSliding: false,
                    fromadvancesearch: false,
                    showinvestigationimage: false,
                    name: doctorCard.name,
                    clinicalUnit: doctorCard.clinicalUnit,
                    patientName: doctorCard.patientName,
                    hosuconsultant: doctorCard.hosuconsultant?.toInt() ?? 0,
                    user: doctorCard.user,
                    consultationremarks: doctorCard.consultationremarks,
                    displayenglish: doctorCard.displayenglish,
                    currenttoken: doctorCard.currenttoken?.toInt() ?? 0,
                    consultationdays: doctorCard.consultationdays,
                    opDays: doctorCard.opDays,
                    qualification: doctorCard.qualification?.toString() ?? '',
                    experience: doctorCard.experience?.toString() ?? '',
                    imageUrl: doctorCard.imageUrl?.toString() ?? '',
                    offtheswipe: false,
                    recentlyvisited: doctorCard.recentlyvisited?.toInt() ?? 0,
                    agecategory: doctorCard.agecategory?.toString() ?? '',
                    gendergroupname: doctorCard.gendergroupname?.toString() ?? '',
                    currentTokenColor:
                        doctorCard.currentTokenColor?.toString() ?? '',
                    currenttokenStatus:
                        doctorCard.currenttokenStatus?.toString() ?? '',
                  ),
            
                  const SizedBox(height: 2),
            
                  // ✅ MONTH SELECTOR - Calls API on change
                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      SizedBox(
                        height: 27,
                        child: ListView.builder(
                          controller: monthScrollController,
                          scrollDirection: Axis.horizontal,
                          itemCount: monthsList.length,
                          itemBuilder: (context, index) {
                            final month = monthsList[index]['monthname'];
            
                            final String selectedStartingDate =
                                monthsList[index]['startdate'];
                            final String selectedendDate =
                                monthsList[index]['enddate'];
            
                            final year = monthsList[index]['yearname'];
                            final isSelected = selectedMonth == month;
            
                            return InkWell(
                              onTap: () async {
                                // 1. IMMEDIATE UI update (sync)
                                setModalState(() {
                                  selectedMonth = month;
                                  startingDate = selectedStartingDate;
                                  endDate = selectedendDate;
                                });
            
                                // 2. API + FINAL rebuild (microtask = FASTEST possible)
                                Future.microtask(() async {
                                  await refreshTokenDates();
                                  setModalState(() {}); // ONE FINAL rebuild
                                });
                              },
                              child: Container(
                                width: 100,
                                margin: const EdgeInsets.symmetric(horizontal: 3),
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 4, vertical: 0),
                                decoration: BoxDecoration(
                                  color: isSelected
                                      ? Provider.of<ColorNotifier>(context,
                                              listen: false)
                                          .selectedColor
                                      : Colors.grey.shade200,
                                  borderRadius: BorderRadius.circular(0),
                                ),
                                child: Center(
                                  child: Column(
                                    children: [
                                      Text(month,
                                          style: TextStyle(
                                              color: isSelected
                                                  ? Colors.white
                                                  : Colors.black,
                                              fontWeight: FontWeight.bold,
                                              fontSize: 10)),
                                      Text(year,
                                          style: TextStyle(
                                              color: isSelected
                                                  ? Colors.white
                                                  : Colors.black,
                                              fontWeight: FontWeight.bold,
                                              fontSize: 8.5)),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                      if (!Platform.isAndroid) ...[
                        Positioned(
                          left: 0,
                          bottom: 2, // ✅ Fixed: bottom aligned
                          top: 0, // ✅ Fixed: top:5 (within 27px container)
                          child: SizedBox(
                            width: 25,
                            height: 25,
                            child: Container(
                              decoration: BoxDecoration(
                                color: Provider.of<ColorNotifier>(context,
                                        listen: false)
                                    .selectedColor,
                                shape: BoxShape.circle,
                              ),
                              child: Center(
                                child: ScrollArrow(
                                  arrowColor: Colors.white,
                                  backgroundColor: Provider.of<ColorNotifier>(
                                          context,
                                          listen: false)
                                      .selectedColor,
                                  scrollController: monthScrollController,
                                  isLeft: true,
                                ),
                              ),
                            ),
                          ),
                        ),
                        Positioned(
                          right: 0,
                          bottom: 2, // ✅ Fixed: bottom aligned
                          top: 0, // ✅ Fixed: top:5 (within 27px container)
                          child: SizedBox(
                            width: 25,
                            height: 25,
                            child: Container(
                              decoration: BoxDecoration(
                                color: Provider.of<ColorNotifier>(context,
                                        listen: false)
                                    .selectedColor,
                                shape: BoxShape.circle,
                              ),
                              child: Center(
                                child: ScrollArrow(
                                  arrowColor: Colors.white,
                                  backgroundColor: Provider.of<ColorNotifier>(
                                          context,
                                          listen: false)
                                      .selectedColor,
                                  scrollController: monthScrollController,
                                  isLeft: false,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 8),
            
                  WeekdaySelector(
                    selectedOldNew: selectedOldNewText,
                    selectedWeekday: selectedWeekday,
                    onOldNewChanged: (value) {
                      setModalState(() {
                        // UI selection (Old/New/N/A)
                        selectedOldNewText = value;
            
                        // Backend code (O/N/A)
                        const codeMap = {
                          "Old": "O",
                          "New": "N",
                          "N/A": "A",
                        };
            
                        selectedOldNewCode =
                            value.isEmpty ? "" : (codeMap[value] ?? "");
                      });
            
                      Future.microtask(() async {
                        await refreshTokenDates();
                        setModalState(() {});
                      });
                    },
                    onWeekdayChanged: (value) {
                      setModalState(() {
                        selectedWeekday = value;
                      });
                    },
                  ),
            
                  // const SizedBox(height: 5),
            
                  // // ✅ TOKEN TYPE SELECTOR - Calls API on change
                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      TokenTypeSelector(
                        tokenTypeScrollController: tokenTypeScrollController,
                        tokenTypeDetails: monthsList.isNotEmpty
                            ? monthsList[0]['tokentypedetails']
                            : [],
                        onSelectionChanged:
                            (tokenTypeNameCode, tokentypname, selected) {
                          setModalState(() {
                            tokenTypeCodeForFilterations = tokenTypeNameCode;
                            tokenTypeNameForFilterations = tokentypname;
                            tokenTypeNameSelecteds = selected;
                          });
            
                          // Non-blocking API refresh
                          Future.microtask(() async {
                            await refreshTokenDates();
                            setModalState(() {}); // Single FINAL rebuild
                          });
                        },
                      ),
                      if (!Platform.isAndroid) ...[
                        Positioned(
                          left: 0,
                          // ✅ Fixed: bottom aligned
                          bottom: 2,
                          top: 0, // ✅ Fixed: top:5 (within 27px container)
                          child: SizedBox(
                            width: 20,
                            height: 15,
                            child: Container(
                              decoration: BoxDecoration(
                                color: Provider.of<ColorNotifier>(context,
                                        listen: false)
                                    .selectedColor,
                                shape: BoxShape.circle,
                              ),
                              child: Center(
                                child: ScrollArrow(
                                  arrowColor: Colors.white,
                                  backgroundColor: Provider.of<ColorNotifier>(
                                          context,
                                          listen: false)
                                      .selectedColor,
                                  scrollController: tokenTypeScrollController,
                                  isLeft: true,
                                ),
                              ),
                            ),
                          ),
                        ),
                        Positioned(
                          right: 0,
                          bottom: 2, // ✅ Fixed: bottom aligned
                          top: 0, // ✅ Fixed: top:5 (within 27px container)
                          child: SizedBox(
                            width: 20,
                            height: 15,
                            child: Container(
                              decoration: BoxDecoration(
                                color: Provider.of<ColorNotifier>(context,
                                        listen: false)
                                    .selectedColor,
                                shape: BoxShape.circle,
                              ),
                              child: Center(
                                child: ScrollArrow(
                                  arrowColor: Colors.white,
                                  backgroundColor: Provider.of<ColorNotifier>(
                                          context,
                                          listen: false)
                                      .selectedColor,
                                  scrollController: tokenTypeScrollController,
                                  isLeft: false,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
            
                  Divider(thickness: 1, color: Colors.blueGrey.shade200),
            
                  Expanded(
                    child: DateGridSelector(
                      selectedDay: selectedDay,
                      tokenDatesMap: currentTokenDetails,
                      selectedconsultant: selectedconsultant,
                      setModalState: setModalState,
                      onDateSelected: (day, consultant) {
                        setModalState(() {
                          selectedDay = day;
                          selectedconsultant = consultant;
                          doctorCard.availablDaysBottomSheetPressed?.call(
                              selectedDay,
                              selectedconsultant,
                              true,
                              true,
                              tokenTypeCodeForFilterations);
                              Navigator.pop(context);
                        });
                      },
                      tokenTypeNameForFilteration: tokenTypeNameForFilterations,
                      tokenTypeNameSelected: tokenTypeNameSelecteds,
                      selectedWeekdayFromWeekDayScreen: selectedWeekday,
                    ),
                  )
                ],
              ),
            ),
          );
        },
      );
    },
  );
}
