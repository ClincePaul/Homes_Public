import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/Boxshadow_Container.dart';
import 'package:homes/Global_Widgets/CustomBottomsheet.dart';
import 'package:homes/Global_Widgets/Search_bars/Filter_SearchBar.dart';
import 'package:homes/Global_Widgets/keyboard_Listeners/escape_listener.dart';
import 'package:homes/Models/BedScreen_Models/BedScreen_Model.dart';
import 'package:homes/View/Bed_Folder/bed_list_view/bedstatus.dart';
import 'package:homes/View/Bed_Folder/bed_list_view/group_view/group_view.dart';
import 'package:homes/View/Bed_Folder/bed_list_view/list-view_header.dart';
import 'package:homes/View/Bed_Folder/bed_list_view/list_view_body.dart';
import 'package:homes/View/Bed_Folder/bottom_indicator.dart';

void bedListViewSheet(
  BuildContext context,
  BedData? bedData,
) {
  final TextEditingController searchBedDataController = TextEditingController();
  final FocusNode searchBedDataFocusNode = FocusNode();
  String selectedSearchOption = '';
  bool isGroupViews = false;

  final screenWidth = MediaQuery.of(context).size.width;
  final List<BedStatusButtonData> buttonData = getBedStatusButtons(bedData);

  List<Bed> filteredBeds = List<Bed>.from(bedData?.data?.data ?? []);
  String selectedStatus = 'ALL';

  final Map<String, String Function(Bed)> searchFields = {
    'Ward': (b) => b.wardname ?? '',
    'Bed No': (b) => b.bedno ?? '',
    'Patient Name': (b) => b.patientname ?? '',
    'Place': (b) => b.street ?? '',
    'Doctor Name': (b) => b.doctorname ?? '',
    'Clinical Unit': (b) => b.clinicalunit ?? '',
    'Bed Category': (b) => b.bedcategoryname ?? '',
    'Patient No': (b) => b.patientno?.toString() ?? '',
    'Father/Husband': (b) => b.fatherorhusband ?? '',
    'House Name': (b) => b.housename ?? '',
    'Admitted Date': (b) => b.admitteddate ?? '',
  };

  CustomBottomSheet.show(
    context: context,
    headerIcon: Icons.hotel,
    headerText: 'Bed Selection',
    height: MediaQuery.of(context).size.height * 0.90,
    builder: (context, scrollController) {
      return StatefulBuilder(
        builder: (BuildContext context, StateSetter setModalState) {
          void applyFilters() {
            String normalize(String? s) => s?.trim().toLowerCase() ?? '';

            final search = normalize(searchBedDataController.text);

            setModalState(() {
              final allBeds = bedData?.data?.data ?? [];

              // STEP 1: detect what type exists in dataset
              final bool hasExactMatch = search.isNotEmpty &&
                  allBeds.any((bed) {
                    final matchesStatus = selectedStatus == 'ALL' ||
                        bed.bedstatus == selectedStatus;

                    if (!matchesStatus) return false;

                    final value = normalize(
                      searchFields[selectedSearchOption]?.call(bed) ?? '',
                    );

                    return value == search;
                  });

              final bool hasStartsWith = !hasExactMatch &&
                  search.isNotEmpty &&
                  allBeds.any((bed) {
                    final matchesStatus = selectedStatus == 'ALL' ||
                        bed.bedstatus == selectedStatus;

                    if (!matchesStatus) return false;

                    final value = normalize(
                      searchFields[selectedSearchOption]?.call(bed) ?? '',
                    );

                    return value.startsWith(search);
                  });

              filteredBeds = allBeds.where((bed) {
                final matchesStatus =
                    selectedStatus == 'ALL' || bed.bedstatus == selectedStatus;

                if (!matchesStatus) return false;

                if (search.isEmpty) return true;

                final value = normalize(
                  searchFields[selectedSearchOption]?.call(bed) ?? '',
                );

                // 1️⃣ EXACT MATCH MODE
                if (hasExactMatch) {
                  return value == search;
                }

                // 2️⃣ STARTS WITH MODE
                if (hasStartsWith) {
                  return value.startsWith(search);
                }

                // 3️⃣ CONTAINS MODE (fallback)
                return value.contains(search);
              }).toList();

              // Optional: sort priority (exact first if multiple)
              filteredBeds.sort((a, b) {
                final aVal = normalize(
                    searchFields[selectedSearchOption]?.call(a) ?? '');
                final bVal = normalize(
                    searchFields[selectedSearchOption]?.call(b) ?? '');

                final aExact = aVal == search;
                final bExact = bVal == search;

                if (aExact && !bExact) return -1;
                if (!aExact && bExact) return 1;

                return aVal.compareTo(bVal);
              });
            });
          }

          void applyFilter(String status) {
            selectedStatus = status;
            applyFilters();
          }

          return EscBackHandler(
            child: Column(
              children: [
                // HEADER (search option selector)
                ListViewHeader(
                  selectedOption: (option, isGroupView) {
                    setModalState(() {
                      selectedSearchOption = option;
                      isGroupViews = isGroupView;
                    });
            
                    applyFilters();
            
                    FocusScope.of(context).requestFocus(searchBedDataFocusNode);
                  },
                ),
            
                // SEARCH + FILTER BUTTONS
                Padding(
                  padding: const EdgeInsets.only(left: 4, right: 4, bottom: 5),
                  child: screenWidth < 600
                      ? SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            children: [
                              SizedBox(
                                width: screenWidth * 0.6,
                                child: searchBarWidget(
                                  searchBedDataController:
                                      searchBedDataController,
                                  searchBedDataFocusNode: searchBedDataFocusNode,
                                  selectedSearchOption: selectedSearchOption,
                                  onCleared: () {
                                    searchBedDataController.clear();
                                    applyFilters();
                                  },
                                  onchanged: () {
                                    applyFilters();
                                  },
                                  onSubmitPressed: () {},
                                ),
                              ),
                              filterButtonsWidget(
                                buttons: buttonData,
                                selectedStatus: selectedStatus,
                                onTap: (status) {
                                  applyFilter(status);
                                  searchBedDataFocusNode.requestFocus();
                                },
                              ),
                            ],
                          ),
                        )
                      : Row(
                          children: [
                            Expanded(
                              child: searchBarWidget(
                                searchBedDataController: searchBedDataController,
                                searchBedDataFocusNode: searchBedDataFocusNode,
                                selectedSearchOption: selectedSearchOption,
                                onCleared: () {
                                  searchBedDataController.clear();
                                  applyFilters();
                                },
                                onchanged: () {
                                  applyFilters();
                                },
                                onSubmitPressed: () {},
                              ),
                            ),
                            filterButtonsWidget(
                              buttons: buttonData,
                              selectedStatus: selectedStatus,
                              onTap: (status) {
                                applyFilter(status);
                                searchBedDataFocusNode.requestFocus();
                              },
                              width: 55,
                            ),
                          ],
                        ),
                ),
            
                // BODY (filtered output)
                if (isGroupViews == true)
                  Expanded(
                    child: GroupView(
                      filteredBeds: filteredBeds,
                      onSelected: (selectedValue) {},
                      // searchQuery:searchBedDataController.text,
                      selectedSearchOption: selectedSearchOption,
                      selectedStatus: selectedStatus,
                    ),
                  )
                else
                  Expanded(
                    child: BedViewBody(
                      filteredBeds: filteredBeds,
                      searchQuery: searchBedDataController.text,
                      selectedSearchOption: selectedSearchOption,
                      onSubmitPressed: false,
                      selectedStatus: selectedStatus,
                    ),
                  ),
            
                bottomIndicator(context),
              ],
            ),
          );
        },
      );
    },
  );
}

Widget searchBarWidget({
  required TextEditingController searchBedDataController,
  required FocusNode searchBedDataFocusNode,
  required String selectedSearchOption,
  required VoidCallback onchanged,
  required VoidCallback onCleared,
  required VoidCallback onSubmitPressed,
}) {
  return SizedBox(
    height: 50,
    child: SearchBarWidget(
      verticalPadding: 4,
      horizontalPadding: 0,
      contentPadding: const EdgeInsets.symmetric(
        vertical: 17,
        horizontal: 0,
      ),
      hintText: 'Search $selectedSearchOption...',
      hintStyle: const TextStyle(
          fontSize: 13, color: Colors.black54, fontWeight: FontWeight.w500),
      needPopUp: false,
      onTapOutside: (_) => searchBedDataFocusNode.unfocus(),
      needController: false,
      onCleared: () {
        onCleared();
      },
      externalfocusnode: searchBedDataFocusNode,
      externalController: searchBedDataController,
      onSubmitted: (query) async {
        onSubmitPressed();
      },
      onChanged: (query) async {
        onchanged();
      },
      popUpMenu: () async {
        return null;
      },
    ),
  );
}

Widget filterButtonsWidget({
  required List<BedStatusButtonData> buttons,
  required String selectedStatus,
  Function(String)? onTap,
  double width = 55,
  double height = 38.5,
  double spacing = 8,
}) {
  return Row(
    mainAxisSize: MainAxisSize.min,
    children: buttons.map((button) {
      final bool isSelected = button.status == selectedStatus;

      return AnimatedScale(
        duration: const Duration(milliseconds: 120),
        scale: isSelected ? 0.90 : 1.0,
        child: Padding(
          padding: EdgeInsets.only(left: spacing, top: 3),
          child: InkWell(
            borderRadius: BorderRadius.circular(2),
            onTap: () => onTap?.call(button.status),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 150),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(2),
              ),
              child: Tooltip(
                message: button.label,
                child: customContainerWithNeumorphism(
                  width: width,
                  height: height,
                  color: isSelected
                      ? Colors.white
                      : button.color, // ✅ DO NOT CHANGE COLOR
                  borderRadius: 2,
                  border: isSelected
                      ? Border.all(width: 0.2, color: button.color)
                      : null,
                  blurRadius: 0,
                  offsetX: 0,
                  offsetY: 0,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        button.icon,
                        color: isSelected ? button.color : Colors.white,
                        size: 19,
                      ),
                      Text(
                        button.count.toString(),
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                          color: isSelected ? button.color : Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      );
    }).toList(),
  );
}
