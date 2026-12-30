import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/CustomBottomsheet.dart';
import 'package:homes/Global_Widgets/Custom_TextFields/Custom_Textfield.dart';
import 'package:homes/Global_Widgets/Selection_Containers_insidelist.dart';

// void showReportListSheet({
//   required BuildContext context,
//   required List<Map<String, dynamic>> list,
//   required Function(dynamic value, String name, BuildContext sheetContext) onSelected,
//   required String headingTest,
//   required IconData headerIcon,
//   required double height,
//   required bool showSearchBar,
//   required bool showChartStatusReport,
//   required bool showChartCategoryReport,
// }) {
//   CustomBottomSheet.show(
//     height: height,
//     context: context,
//     headerText: headingTest,
//     headerIcon: headerIcon,
//     isDismissible: true,
//     enableDrag: true,
//     child: StatefulBuilder(
//       builder: (sheetContext, outerSetState) {
//         final TextEditingController searchController = TextEditingController();
        
//         // 🔥 FIXED: Proper type casting for filtered list
//         List<Map<String, dynamic>> filteredList = _filterReports(
//           list, 
//           showChartStatusReport, 
//           showChartCategoryReport
//         );

//         return StatefulBuilder(
//           builder: (context, setState) {
//             void filter(String query) {
//               setState(() {
//                 // 🔥 FIXED: Proper type casting in search filter
//                 filteredList = _filterReports(
//                   list, 
//                   showChartStatusReport, 
//                   showChartCategoryReport,
//                   searchQuery: query.toLowerCase(),
//                 );
//               });
//             }

//             return SafeArea(
//               bottom: true,
//               child: Column(
//                 children: [
//                   if (showSearchBar)
//                     Padding(
//                       padding: const EdgeInsets.only(left: 8, right: 8, bottom: 8),
//                       child: CustomTextField(
//                         label: 'Search...',
//                         prefixIcon: Icons.search,
//                         onChanged: filter,
//                         controller: searchController,
//                         labelFontWeight: FontWeight.normal,
//                       ),
//                     ),
//                   Expanded(
//                     child: filteredList.isEmpty
//                         ? Center(
//                             child: Text(
//                               'No reports available',
//                               style: TextStyle(
//                                 color: Colors.grey[600],
//                                 fontSize: 16,
//                               ),
//                             ),
//                           )
//                         : ListView.builder(
//                             itemCount: filteredList.length,
//                             itemBuilder: (context, index) {
//                               final item = filteredList[index];

//                               return GestureDetector(
//                                 onTap: () {
//                                   // 🔥 Close bottom sheet FIRST
//                                   Navigator.of(sheetContext).pop();
                                  
//                                   // 🔥 Navigate via callback
//                                   onSelected(
//                                     item['datavalue'],
//                                     item['displayvalue'],
//                                     sheetContext,
//                                   );
//                                 },
//                                 child: Padding(
//                                   padding: const EdgeInsets.only(top: 5),
//                                   child: selectioncontainer(
//                                      context,
//                                     item['displayvalue']?.toString() ?? '',
//                                      headerIcon,
//                                      null,
//                                      null,
//                                      Colors.black87,
//                                   ),
//                                 ),
//                               );
//                             },
//                           ),
//                   ),
//                 ],
//               ),
//             );
//           },
//         );
//       },
//     ),
//   );
// }

// // 🔥 HELPER FUNCTION: Type-safe report filtering
// List<Map<String, dynamic>> _filterReports(
//   List<Map<String, dynamic>> reportsList,
//   bool showChartStatusReport,
//   bool showChartCategoryReport, {
//   String searchQuery = '',
// }) {
//   return reportsList.where((item) {
//     // 🔥 Safe type checking
//     final dataValue = item['datavalue'];
//     final displayValue = item['displayvalue']?.toString().toLowerCase() ?? '';
    
//     // Check visibility based on flags
//     bool isVisible = false;
//     if (showChartStatusReport && dataValue == 0) {
//       isVisible = true;
//     } else if (showChartCategoryReport && dataValue == 1) {
//       isVisible = true;
//     }
    
//     // Apply search filter if query exists
//     if (searchQuery.isNotEmpty) {
//       return isVisible && displayValue.contains(searchQuery);
//     }
    
//     return isVisible;
//   }).toList().cast<Map<String, dynamic>>();
// }


void showReportListSheet({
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