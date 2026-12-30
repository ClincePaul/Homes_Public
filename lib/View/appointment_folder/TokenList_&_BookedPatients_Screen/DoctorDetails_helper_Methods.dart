
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/CircularProgressindicators/Square_Shape_Bubble.dart';
import 'package:homes/Global_Widgets/CustomBottomsheet.dart';
import 'package:homes/Global_Widgets/Search_bars/Filter_SearchBar.dart';
import 'package:homes/Global_Widgets/Selection_Containers_insidelist.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:provider/provider.dart';


// below is the year picker used inside the tab 2 of doctor details screen (BOOKD PATIENTS)
Future<int?> showYearPickerCustomSheet(
      BuildContext context, int initialYear) async {
    int selectedYear = initialYear;
    TextEditingController searchController = TextEditingController();

    // Use a Completer to return the selected year asynchronously
    final completer = Completer<int?>();

    final width = MediaQuery.of(context).size.width;

    int crossAxisCount;
    if (width < 600) {
      crossAxisCount = 4; // Phone
    } else if (width < 900) {
      crossAxisCount = 5; // Tablet
    } else {
      crossAxisCount = 6; // Large screen
    }

    CustomBottomSheet.show(
      context: context,
      headerText: 'Select Year',
      headerIcon: Icons.calendar_month,
      builder: (context, scrollController) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
            left: 8,
            right: 8,
            top: 1,
          ),
          child: StatefulBuilder(
            builder: (context, setModalState) {
              return Column(
                children: [
                  Divider(
                    thickness: 1,
                    color: Colors.blueGrey.shade200,
                  ),
                  SearchBarWidget(
                    needPopUp: false,
                    hintText: 'Search Year...',
                    externalController: searchController,
                    popUpMenu: () async => null,
                    onChanged: (value) {
                      setModalState(() {
                        selectedYear = int.tryParse(value) ?? initialYear;
                      });
                    },
                  ),
                  const SizedBox(height: 8),
                  Expanded(
                    child: GridView.builder(
                      padding: EdgeInsets.zero,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: crossAxisCount,
                        mainAxisSpacing: 8,
                        crossAxisSpacing: 8,
                        childAspectRatio: 1.6,
                      ),
                      itemCount: ((DateTime.tryParse(CoreConsts.currentdate)?.year ?? 2025) + 5) - 1990 + 1,
                      itemBuilder: (context, index) {
                        final year = 1990 + index;
                        final isSelected = year == selectedYear;

                        return GestureDetector(
                          onTap: () {
                            Navigator.of(context).pop(); // Close bottom sheet
                            completer.complete(year); // Return picked year
                          },
                          child: Container(
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? Provider.of<ColorNotifier>(context)
                                      .selectedColor
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(3),
                              border: Border.all(
                                color: isSelected
                                    ? Provider.of<ColorNotifier>(context)
                                        .selectedColor
                                    : Colors.grey.shade300,
                                width: 1,
                              ),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(2),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Icon(Icons.calendar_month,
                                      size: 16,
                                      color: isSelected
                                          ? Colors.white
                                          : Colors.blueGrey.shade300),
                                  const SizedBox(
                                    height: 3,
                                  ),
                                  Text(
                                    year.toString(),
                                    style: TextStyle(
                                      color: isSelected
                                          ? Colors.white
                                          : Colors.blueGrey.shade800,
                                      fontWeight: FontWeight.w600,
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
              );
            },
          ),
        );
      },
      onClose: () {
        if (!completer.isCompleted) {
          completer.complete(null); // Return null if user dismisses sheet
        }
        Navigator.of(context).pop();
      },
    );

    // Return the selected year or null if dismissed
    return completer.future.whenComplete(() {
      searchController.dispose();
    });
  }



  void Openbottomsheet<T>({
    required BuildContext context,
    required String title,
    required Object icon,
    required Future<T> future,
    required List<dynamic> Function(T) getItems,
    required String Function(dynamic item) getDisplayValue,
    required String Function(dynamic item) getDatavalue,
    required void Function(dynamic selectedItem)? onItemTap,
  }) {

    final List<dynamic> _allItems = [];
    final filteredItemsNotifier = ValueNotifier<List<dynamic>>([]);

    // ✅ Filtering logic (no reference to snapshot)
    void _filterItems(String searchText) {
      final normalizedSearchText = searchText.toLowerCase();

      if (searchText.isEmpty) {
        filteredItemsNotifier.value = List.from(_allItems);
      } else {
        filteredItemsNotifier.value = _allItems.where((item) {
          String displayValue = getDisplayValue(item).toLowerCase();
          String dataValue = getDatavalue(item).toLowerCase();

          bool isDisplayPartialMatch =
              displayValue.contains(normalizedSearchText);
          bool isDataExactMatch = dataValue == normalizedSearchText;

          return isDisplayPartialMatch || isDataExactMatch;
        }).toList();
      }
    }

    CustomBottomSheet.show(
      context: context,
      headerIcon: icon,
      headerText: title,
      backgroundColor: Colors.white,
      builder: (BuildContext context, ScrollController) {
        return Container(
          padding: EdgeInsets.only(
            left: 8,
            right: 8,
            bottom: MediaQuery.of(context).viewInsets.bottom + 20,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Divider(thickness: 1, color: Colors.grey.shade500),

              // 🔍 Search
              SearchBarWidget(
                hintText: "Search $title",
                onTapOutside: (p0) => FocusScope.of(context).unfocus(),
                popUpMenu: () => null,
                needPopUp: false,
                needOnChanged: true,
                needController: false,
                onChanged: _filterItems,
              ),

              const SizedBox(height: 7),

              // 📦 List content
              Expanded(
                child: FutureBuilder<T>(
                  future: future,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(child: CustomProgressIndicator());
                    } else if (snapshot.hasError) {
                      return Center(child: Text('Error: ${snapshot.error}'));
                    } else if (!snapshot.hasData) {
                      return const Center(child: Text('No data available'));
                    }

                    // 🟡 Only run once
                    if (_allItems.isEmpty) {
                      final items = getItems(snapshot.data as T);
                      _allItems.addAll(items);
                      filteredItemsNotifier.value = List.from(_allItems);
                    }

                    return ValueListenableBuilder<List<dynamic>>(
                      valueListenable: filteredItemsNotifier,
                      builder: (context, filteredItems, _) {
                        return ListView.builder(
                          itemCount: filteredItems.length,
                          itemBuilder: (context, index) {
                            final item = filteredItems[index];
                            return Padding(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 3),
                                child: GestureDetector(
                                  onTap: () {
                                    Navigator.pop(context);
                                    if (onItemTap != null) onItemTap(item);
                                  },
                                  child: selectioncontainer(
                                      context, getDisplayValue(item), icon , null,  null ,  null),
                                )
                                );
                          },
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
