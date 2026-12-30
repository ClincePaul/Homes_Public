
import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/CustomBottomsheet.dart';
import 'package:homes/Models/AdvanceSearch_Models/AdvanceSearch_Model.dart';
import 'package:homes/theme/base/app_fontsize.dart';



  void showGridViewDialog({
    required BuildContext context,
    required List<TextEditingController> firstDataController,
    required List<TextEditingController> lastDataController,
    required List<TextEditingController> betweenDateController,
    required List<TextEditingController> dateController,
    required List<String> selectedOperators,
    required List<SearchItem> searchItems,
  }) {
    CustomBottomSheet.show(
      headerIcon: Icons.article_outlined,
      headerText: "Entered Details",
      context: context,
      builder: (context, ScrollController) {
        return Column(
          children: [
            Expanded(
              child: Column(
                children: [
                  // Add some space between the divider and the table

                  Expanded(
                    child: SingleChildScrollView(
                      scrollDirection: Axis.vertical, // Vertical scrolling
                      child: SingleChildScrollView(
                        scrollDirection:
                            Axis.horizontal, // Horizontal scrolling
                        child: Padding(
                          padding: const EdgeInsets.only(
                            left: 10,
                            right: 10,
                            top: 10,
                          ),
                          child: Table(
                            border: TableBorder.all(
                              color: Colors.black.withOpacity(0.3), // Border color
                              width: 1, // Border width
                            ),
                            columnWidths: const {
                              0: FixedColumnWidth(
                                  110), // Fixed width for first column
                              1: FixedColumnWidth(
                                  180), // Fixed width for second column
                              2: FixedColumnWidth(
                                  140), // Fixed width for third column
                              3: FixedColumnWidth(
                                  180), // Fixed width for fourth column
                            },
                            children: [
                              TableRow(
                                decoration: BoxDecoration(
                                  color: Colors.grey[
                                      100], // Light gray for the header row
                                ),
                                children: [
                                  buildTableHeader('Label',context),
                                  buildTableHeader('First Data',context),
                                  buildTableHeader('Operator', isOperator:true,context), // Highlighting the "Operator" header
                                  buildTableHeader('Last Data',context),
                                ],
                              ),
                              // Table rows with data
                              for (int index = 0;
                                  index < searchItems.length;
                                  index++)
                                // Only show rows with entered data or controllers not empty
                                if (firstDataController[index]
                                        .text
                                        .isNotEmpty ||
                                    lastDataController[index]
                                        .text
                                        .isNotEmpty ||
                                    betweenDateController[index]
                                        .text
                                        .isNotEmpty ||
                                    dateController[index].text.isNotEmpty)
                                  TableRow(
                                    children: [
                                      buildTableCell(
                                          searchItems[index].searchlabel,
                                          index,context),
                                      buildTableCell(
                                        // First Data: Check if enteredData or _dateController are empty and show "No Data" if both are empty.
                                        firstDataController[index]
                                                    .text
                                                    .isEmpty &&
                                                dateController[index]
                                                    .text
                                                    .isEmpty
                                            ? 'No Data' // If both are empty, show 'No Data'
                                            : firstDataController[index]
                                                    .text
                                                    .isNotEmpty
                                                ? firstDataController[index]
                                                    .text // If enteredData is not empty, show it
                                                : dateController[index]
                                                    .text, // Otherwise, show value from _dateController
                                        index,
                                        context
                                      ),
                                      buildTableCell(
                                        // Operator: Default to "Exact" if no operator is chosen, otherwise show the selected operator
                                      selectedOperators.length > index &&
                                                selectedOperators[index]
                                                    .isNotEmpty
                                            ? selectedOperators[index]
                                            : 'Like', // Default to "Exact" if no operator is selected
                                        index,
                                        context,
                                        isOperator:
                                            true, // Applying style for "Operator" column
                                      ),
                                      buildTableCell(
                                        // For "number" or "mobile" search type with "between" operator, show different values in Last Data column
                                        lastDataController[index]
                                                    .text
                                                    .isEmpty &&
                                                betweenDateController[index]
                                                    .text
                                                    .isEmpty
                                            ? 'No Data' // If both are empty, show 'No Data'
                                            : lastDataController[index]
                                                    .text
                                                    .isNotEmpty
                                                ? lastDataController[index]
                                                    .text // If enteredData is not empty, show it
                                                : betweenDateController[index]
                                                    .text, // Otherwise, show value from _dateController
                                        index,
                                        context
                                      ),
                                    ],
                                  ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
               
                ],
              ),
            ),
          ],
        );
      },
    );
  }




Widget buildTableCell(String data, int index,BuildContext context, {bool isOperator = false}) {
    return TableCell(
      child: Padding(
        padding: const EdgeInsets.only(left: 8, right: 8, top: 10, bottom: 10),
        child: Text(
          data,
          style: TextStyle(
            fontSize: FontSizes.subHeading(context)-1,
            fontWeight: isOperator ? FontWeight.bold : FontWeight.w600,
            color: isOperator ? Colors.blueGrey.shade500 : Colors.black,
          ),
        ),
      ),
    );
  }

  Widget buildTableHeader(String label,BuildContext context,{bool isOperator = false}) {
    return TableCell(
      child: Padding(
        padding: const EdgeInsets.all(3),
        child: Text(
          label,
          style: TextStyle(
            fontWeight: FontWeight.w500,
            fontSize: FontSizes.body(context),
            color: isOperator ? Colors.blueGrey.shade500 : Colors.black,
          ),
        ),
      ),
    );
  }


