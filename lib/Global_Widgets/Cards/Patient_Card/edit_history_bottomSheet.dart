// import 'package:flutter/material.dart';
// import 'package:homes/Global_Widgets/CustomBottomsheet.dart';
// import 'package:homes/Models/patient_edit_history_model.dart';

// void openEditHistoryBottomSheet(
//   BuildContext context,
//   List<EditHistoryItem> historyData,
// ) {
//   CustomBottomSheet.show(
//     context: context,
//     headerIcon: Icons.edit_document,
//     headerText: 'Edit History',
//     height: 400,
//     builder: (context, scrollController) {
//       return StatefulBuilder(
//         builder: (BuildContext context, StateSetter setModalState) {
//           return

//           Column(
//             children: [
//               // 🔹 Table Header
//               Container(
//                 padding: const EdgeInsets.symmetric(
//                     vertical: 10, horizontal: 8),
//                 color: Colors.grey.shade200,
//                 child: const Row(
//                   children: [
//                     Expanded(
//                       flex: 4,
//                       child: Text(
//                         'Username',
//                         style: TextStyle(fontWeight: FontWeight.bold),
//                       ),
//                     ),
//                     Expanded(
//                       flex: 3,
//                       child: Text(
//                         'Entry Date',
//                         style: TextStyle(fontWeight: FontWeight.bold),
//                       ),
//                     ),
//                     Expanded(
//                       flex: 2,
//                       child: Center(
//                         child: Text(
//                           'Profile',
//                           style: TextStyle(fontWeight: FontWeight.bold),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),

//               const Divider(height: 1),

//               // 🔹 Table Rows
//               Expanded(
//                 child: historyData.isEmpty
//                     ? const Center(
//                         child: Text('No edit history available'),
//                       )
//                     : ListView.separated(
//                         controller: scrollController,
//                         itemCount: historyData.length,
//                         separatorBuilder: (_, __) =>
//                             const Divider(height: 1),
//                         itemBuilder: (context, index) {
//                           final item = historyData[index];

//                           return Padding(
//                             padding: const EdgeInsets.symmetric(
//                                 vertical: 10, horizontal: 8),
//                             child: Row(
//                               children: [
//                                 Expanded(
//                                   flex: 4,
//                                   child: Text(
//                                     item.userName,
//                                     style: const TextStyle(fontSize: 13),
//                                   ),
//                                 ),
//                                 Expanded(
//                                   flex: 3,
//                                   child: Text(
//                                     item.entryDate,
//                                     style: const TextStyle(fontSize: 13),
//                                   ),
//                                 ),
//                                 Expanded(
//                                   flex: 2,
//                                   child: Center(
//                                     child: IconButton(
//                                       icon: const Icon(
//                                         Icons.picture_as_pdf,
//                                         color: Colors.red,
//                                       ),
//                                       onPressed: () {
//                                         // TODO: open PDF
//                                       
//                                       },
//                                     ),
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           );
//                         },
//                       ),
//               ),
//             ],
//           );

//         },
//       );
//     },
//   );
// }

import 'dart:typed_data' show Uint8List;
import 'package:flutter/material.dart';
import 'package:homes/Controllers/patient_edit_history_controller.dart';
import 'package:homes/Global_Widgets/CustomBottomsheet.dart';
import 'package:homes/Global_Widgets/keyboard_Listeners/escape_listener.dart';
import 'package:homes/Models/patient_edit_history_model.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:provider/provider.dart';
import 'package:syncfusion_flutter_core/theme.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

void openEditHistoryBottomSheet(
  BuildContext context,
  List<EditHistoryItem> historyData,
) {
  const TextStyle headerTextStyle = TextStyle(
      fontWeight: FontWeight.w400, color: Colors.black87, fontSize: 12);
  const TextStyle bodyTextStyle =
      TextStyle(fontWeight: FontWeight.bold, color: Colors.black, fontSize: 12);

  // ------------------ persist expanded states ------------------
  final pdfController = PdfController();
  List<bool> expandedStates = List<bool>.filled(historyData.length, false);

  CustomBottomSheet.show(
    context: context,
    headerIcon: Icons.edit_document,
    headerText: 'Edit History',
    builder: (context, scrollController) {
      List<Uint8List?> pdfBytes =
          List<Uint8List?>.filled(historyData.length, null);
      List<bool> isLoading = List<bool>.filled(historyData.length, false);
      return StatefulBuilder(
        builder: (BuildContext context, StateSetter setModalState) {
          return EscBackHandler(
            child: Column(
              children: [
                // ------------------ Table Header ------------------
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
                  color: Colors.grey.shade100,
                  child: const Row(
                    children: [
                      Expanded(
                        flex: 4,
                        child: Text(
                          'Username',
                          style: headerTextStyle,
                        ),
                      ),
                      Expanded(
                        flex: 3,
                        child: Text(
                          'Entry Date',
                          style: headerTextStyle,
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Padding(
                          padding: EdgeInsets.only(right: 15),
                          child: Align(
                            alignment: Alignment.centerRight,
                            child: Text(
                              'Profile',
                              style: headerTextStyle,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
            
                const Divider(height: 1),
                const SizedBox(height: 4),
            
                // ------------------ Body ------------------
                Expanded(
                  child: historyData.isEmpty
                      ?const Center(child: Text('No edit history available'))            
                      : ListView.builder(
                          itemCount: historyData.length,
                          itemBuilder: (context, index) {
                            final item = historyData[index];
                            final cardColor = expandedStates[index]
                                ? const Color.fromARGB(255, 255, 249, 240)
                                : const Color.fromARGB(255, 235, 248, 250);
            
                            return Card(
                              margin: const EdgeInsets.symmetric(
                                  horizontal: 4, vertical: 4),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(2),
                                side: BorderSide(
                                  color: Colors.blueGrey.shade100,
                                  width: 1,
                                ),
                              ),
                              elevation: 0,
                              color: cardColor,
                              child: ExpansionTile(
                                tilePadding:
                                    const EdgeInsets.symmetric(horizontal: 8),
                                childrenPadding: const EdgeInsets.symmetric(
                                    horizontal: 4, vertical: 6),
                                title: Row(
                                  children: [
                                    Expanded(
                                      flex: 4,
                                      child: Text(
                                        item.userName,
                                        style: bodyTextStyle,
                                      ),
                                    ),
                                    Expanded(
                                      flex: 3,
                                      child: Text(
                                        item.entryDate,
                                        style: bodyTextStyle,
                                      ),
                                    ),
                                    Expanded(
                                      flex: 2,
                                      child: Align(
                                        alignment: Alignment.centerRight,
                                        child: Icon(
                                          Icons.picture_as_pdf,
                                          color:
                                              Provider.of<ColorNotifier>(context)
                                                  .selectedColor,
                                          size: 23,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                trailing: const SizedBox.shrink(),
            
                                // ------------------ toggle color ------------------
                                onExpansionChanged: (isExpanded) async {
                                  setModalState(() {
                                    expandedStates[index] = isExpanded;
                                  });
            
                                  if (isExpanded && pdfBytes[index] == null) {
                                    // Fetch PDF only once
                                    setModalState(() {
                                      isLoading[index] = true;
                                    });
                                    try {
                                      final bytes = await pdfController
                                          .fetchPdf(item.pdfFile);
                                      setModalState(() {
                                        pdfBytes[index] = bytes;
            
                                        isLoading[index] = false;
                                      });
                                    } catch (e) {
                                      setModalState(() {
                                        isLoading[index] = false;
                                      });
                                    }
                                  }
                                },
            
                                children: [
                                  const Divider(),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 8, vertical: 4),
                                    child: isLoading[index]
                                        ? const Center(
                                            child: CircularProgressIndicator())
                                        : pdfBytes[index] != null
                                            ? SizedBox(
                                                height: 500,
                                                child: SfPdfViewerTheme(
                                                  data:
                                                      const SfPdfViewerThemeData(
                                                    backgroundColor: Colors
                                                        .white, // 👈 white background
                                                  ),
                                                  child: SfPdfViewer.memory(
                                                    pdfBytes[index]!,
                                                  ),
                                                ),
                                              )
                                            : const Text('No PDF available'),
                                  )
                                ],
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
  );


}


