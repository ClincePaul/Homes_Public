

import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/CustomBottomsheet.dart';
import 'package:homes/Global_Widgets/Custom_TextFields/Custom_Textfield.dart';
import 'package:homes/Global_Widgets/Selection_Containers_insidelist.dart';

void payByDetailsTypeSheet({
  required BuildContext context,
  required List<Map<String, dynamic>> list,
  required Function(
    dynamic dataValue,
    String displayValue,
    BuildContext sheetContext,
  ) onSelected,
  required String headingTest,
  required IconData headerIcon,
  required double height,
  required bool showSearchBar,
}) {
  CustomBottomSheet.show(
    height: height,
    context: context,
    headerText: headingTest,
    headerIcon: headerIcon,
    isDismissible: true,
    enableDrag: true,
    child: StatefulBuilder(
      builder: (sheetContext, outerSetState) {
        final TextEditingController searchController =
            TextEditingController();

        List<Map<String, dynamic>> filteredList = List.from(list);

        return StatefulBuilder(
          builder: (context, setState) {
            void filter(String query) {
              setState(() {
                if (query.trim().isEmpty) {
                  filteredList = List.from(list);
                } else {
                  filteredList = list.where((item) {
                    final displayValue =
                        item['displayvalue']
                                ?.toString()
                                .toLowerCase() ??
                            '';

                    return displayValue.contains(
                      query.toLowerCase(),
                    );
                  }).toList();
                }
              });
            }

            return SafeArea(
              child: Column(
                children: [
                  if (showSearchBar)
                    Padding(
                      padding: const EdgeInsets.only(
                        left: 8,
                        right: 8,
                        bottom: 8,
                      ),
                      child: CustomTextField(
                        label: 'Search...',
                        prefixIcon: Icons.search,
                        controller: searchController,
                        onChanged: filter,
                        labelFontWeight: FontWeight.normal,
                      ),
                    ),

                  Expanded(
                    child: filteredList.isEmpty
                        ? const Center(
                            child: Text(
                              'No Data Available',
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.grey,
                              ),
                            ),
                          )
                        : ListView.builder(
                            itemCount: filteredList.length,
                            itemBuilder: (context, index) {
                              final item = filteredList[index];

                              final displayValue =
                                  item['displayvalue']
                                          ?.toString() ??
                                      '';

                              final dataValue =
                                  item['datavalue'];

                              return InkWell(
                                onTap: () {
                                  Navigator.pop(sheetContext);

                                  onSelected(
                                    dataValue,
                                    displayValue,
                                    sheetContext,
                                  );
                                },
                                child: Padding(
                                  padding:
                                      const EdgeInsets.only(
                                    top: 5,
                                  ),
                                  child: selectioncontainer(
                                    context,
                                    displayValue,
                                    headerIcon,
                                    Icons.arrow_outward,
                                    null,
                                    Colors.black87,
                                  ),
                                ),
                              );
                            },
                          ),
                  ),
                ],
              ),
            );
          },
        );
      },
    ),
  );
}