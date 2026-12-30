// import 'package:flutter/material.dart';
// import 'package:homes/Models/OPIP_Common_Models/opip_common_reports/opip_common_report_table.dart';

// class FourthInvestigationTable extends StatelessWidget {
//   final List<FourthOpening> investigations;
//   final double columnWidth;

//   const FourthInvestigationTable({
//     super.key,
//     required this.investigations,
//     required this.columnWidth,
//   });

//   final TextStyle headerStyle = const TextStyle(
//     fontSize: 11,
//     color: Colors.black87,
//     fontWeight: FontWeight.w500,
//     height: 1.2,
//   );

//   final TextStyle dataStyle = const TextStyle(
//     fontSize: 12,
//     fontWeight: FontWeight.bold,
//     color: Colors.black,
//     height: 1.3,
//   );

//   bool get _isEmpty => investigations.isEmpty;

//   @override
//   Widget build(BuildContext context) {
//     if (_isEmpty) return const SizedBox.shrink();

//     final double screenWidth = MediaQuery.of(context).size.width;

//     // Only Status column dynamic: hide if all rows null or empty
//     final showStatus =
//         investigations.any((inv) => inv.requisitionstatus != null && inv.requisitionstatus!.isNotEmpty);

//     return SizedBox(
//       width: screenWidth,
//       child: Padding(
//        padding: const EdgeInsets.symmetric(vertical: 6),
//         child: Align(
//           alignment: Alignment.centerLeft,
//           child: SingleChildScrollView(
//             scrollDirection: Axis.horizontal,
//             child: Container(
//               decoration: BoxDecoration(
//                 border: Border.all(color: Colors.grey.shade400),
//                 color: Colors.white,
//               ),
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   // HEADER
//                   Container(
//                     height: 25,
//                     color: Colors.grey.shade100,
//                     child: Row(
//                       children: [
//                         _buildHeaderCell("Ref.No", 110,TextAlign.right),
//                         _buildHeaderCell("Investigation", columnWidth + 10),
//                         if (showStatus) _buildHeaderCell("Status", columnWidth - 10),
//                         _buildHeaderCell("Total Amt", 110, TextAlign.right),
//                         _buildHeaderCell(
//                           "Concn.",
//                           110,
//                           TextAlign.right,
//                           const Color.fromARGB(255, 13, 107, 21),
//                         ),
//                         _buildHeaderCell("Amt", 110, TextAlign.right),
//                         _buildHeaderCell("Print", 60, TextAlign.center),
//                       ],
//                     ),
//                   ),
//                   // DATA ROWS
//                   ...investigations.map(
//                     (inv) => _buildDataRow(inv, showStatus),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildHeaderCell(
//     String text,
//     double width, [
//     TextAlign align = TextAlign.left,
//     Color? textColor,
//   ]) {
//     return Container(
//       width: width,
//       height: 25,
//       padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
//       decoration: BoxDecoration(
//         border: Border(
//           right: BorderSide(color: Colors.grey.shade400),
//           bottom: BorderSide(color: Colors.grey.shade400),
//         ),
//       ),
//       child: Text(
//         text,
//         style: headerStyle.copyWith(color: textColor ?? Colors.black),
//         textAlign: align,
//         overflow: TextOverflow.ellipsis,
//       ),
//     );
//   }

//   Widget _buildDataRow(FourthOpening inv, bool showStatus) {
//     return SizedBox(
//       height: 40,

//       child: Row(
//         children: [
//           _buildDataCell("${inv.code ?? '_'}", 110,TextAlign.right),
//           _buildScrollableCell(inv.investigationName ?? '_', columnWidth + 10),
//           if (showStatus)
//             _buildScrollableCell(
//               inv.requisitionstatus?.isNotEmpty == true ? inv.requisitionstatus! : '_',
//               columnWidth - 10,
//             ),
//           _buildDataCell((inv.totalAmount ?? 0) != 0 ? inv.totalAmount!.round().toString() : '_',
//               110, TextAlign.right),
//           _buildDataCell( inv.concessionAmount!.round().toString(),
//               110, TextAlign.right, const Color.fromARGB(255, 13, 107, 21)),
//           _buildDataCell(
//               (inv.requisitionamount ?? 0) != 0 ? inv.requisitionamount!.round().toString() : '_',
//               110,
//               TextAlign.right),
//               _buildPrintCell(),
//         ],
//       ),
//     );
//   }

// Widget _buildPrintCell() {
//   return Container(
//     width: 60,
//     height: 40,
//     decoration: BoxDecoration(
//       border: Border(
//         right: BorderSide(color: Colors.grey.shade300),
//         bottom: BorderSide(color: Colors.grey.shade300),
//       ),
//     ),
//     child: IconButton(
//       icon: const Icon(Icons.print, size: 20, color: Colors.blue),
//       onPressed: () {
//         // TODO: Add your print logic here
//         debugPrint("Print button clicked!");
//       },
//     ),
//   );
// }

//   Widget _buildDataCell(
//     String text,
//     double width, [
//     TextAlign align = TextAlign.left,
//     Color? textColor,
//   ]) {
//     return Container(
//       width: width,
//       height: 35,
//       padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
//       decoration: BoxDecoration(
//         border: Border(
//           right: BorderSide(color: Colors.grey.shade300),
//           bottom: BorderSide(color: Colors.grey.shade300),
//         ),
//       ),
//       child: Text(
//         text,
//         style: dataStyle.copyWith(color: textColor ?? Colors.black),
//         textAlign: align,
//         overflow: TextOverflow.ellipsis,
//         maxLines: 2,
//       ),
//     );
//   }

//   Widget _buildScrollableCell(String text, double width ,) {
//     return Container(
//       width: width,
//       height: 40,
//       padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
//       decoration: BoxDecoration(
//         border: Border(
//           right: BorderSide(color: Colors.grey.shade300),
//           bottom: BorderSide(color: Colors.grey.shade300),
//         ),
//       ),
//       child: SingleChildScrollView(
//         scrollDirection: Axis.horizontal,
//         physics: const BouncingScrollPhysics(),
//         child: SizedBox(
//           child: Text(
//             text,
//             style: dataStyle,
//             softWrap: false,
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/Buttons/Custom_Icon_Button.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/Models/OPIP_Common_Models/opip_common_reports/opip_common_report_table.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:homes/View/IPBilling_Folder/Bill_Print_Screen.dart';
import 'package:homes/View/OP_Billing_Folder/Bill_Print_Screen.dart';
import 'package:provider/provider.dart';

class FourthInvestigationTable extends StatelessWidget {
  final List<FourthOpening> investigations;
  final double columnWidth;
  final LoginModel user;
  final String tabCode;

  const FourthInvestigationTable({
    super.key,
    required this.investigations,
    required this.columnWidth,
    required this.user,
    required this.tabCode,
  });

  final TextStyle headerStyle = const TextStyle(
    fontSize: 11,
    color: Colors.black87,
    fontWeight: FontWeight.w500,
    height: 1.2,
  );

  final TextStyle dataStyle = const TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.bold,
    color: Colors.black,
    height: 1.3,
  );

  bool get _isEmpty => investigations.isEmpty;

  @override
  Widget build(BuildContext context) {
    if (_isEmpty) return const SizedBox.shrink();

    final double screenWidth = MediaQuery.of(context).size.width;

    // Only Status column dynamic: hide if all rows null or empty
    final showStatus = investigations.any((inv) =>
        inv.requisitionstatus != null && inv.requisitionstatus!.isNotEmpty);

    const double rowHeight = 40;

    return SizedBox(
      width: screenWidth,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Align(
          alignment: Alignment.centerLeft,
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade400),
                color: Colors.white,
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // LEFT TABLE (all columns except Print)
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // HEADER ROW
                      Container(
                        height: 25,
                        color: Colors.grey.shade100,
                        child: Row(
                          children: [
                            _buildHeaderCell("Ref.No", 120, TextAlign.right),
                            _buildHeaderCell("Investigation", columnWidth + 60),
                            if (showStatus)
                              _buildHeaderCell("Status", columnWidth-20 ),
                            _buildHeaderCell("Total Amt", 120, TextAlign.right),
                            _buildHeaderCell("Concn.", 120, TextAlign.right,
                                const Color.fromARGB(255, 13, 107, 21)),
                            _buildHeaderCell("Amt", 120, TextAlign.right),
                          ],
                        ),
                      ),
                      // DATA ROWS
                      ...investigations.map(
                        (inv) => _buildDataRowWithoutPrint(inv, showStatus),
                      ),
                    ],
                  ),
                  // RIGHT TABLE (single PRINT column)
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _buildHeaderCell("Receipt", 60, TextAlign.center),
                      Container(
                          width: 60,
                          height: rowHeight * investigations.length,
                          decoration: BoxDecoration(
                            border: Border(
                              right: BorderSide(color: Colors.grey.shade300),
                              bottom: BorderSide(color: Colors.grey.shade300),
                            ),
                          ),
                          child: Center(
                            child: CustomIconButton(
                              icon: Icons.remove_red_eye,
                              iconColor: Provider.of<ColorNotifier>(context).selectedColor,
                              buttonSize: 20,
                              iconSize: 20,
                              onTap: () {
                                final printCode = investigations.first.code;
                                if (printCode != null || printCode != 0) {
                                 if(tabCode == 'O'){
                                    Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => BillPrintScreen(
                                        user:user,
                                        code: printCode ?? 0,
                                        patientid: TextEditingController(),
                                        whichScreen :'OPIPReport',
                                        printAutomaticallyFromInitState: false,
                                      ),
                                    ),
                                  );
                                 }else if(tabCode == 'I'){
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => BillPrintScreenIP(
                                        user:user,
                                        code: printCode ?? 0,
                                        patientid: TextEditingController(),
                                        whichScreen :'OPIPReport',
                                        printAutomaticallyFromInitState: false,
                                      ),
                                    ),
                                  );
                                 }
                                 
                                }
                              },
                            ),
                          )),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // DATA ROW without Print button
  Widget _buildDataRowWithoutPrint(FourthOpening inv, bool showStatus) {
    return SizedBox(
      height: 40,
      child: Row(
        children: [
          _buildDataCell("${inv.code ?? '_'}", 120, TextAlign.right),
          _buildScrollableCell(inv.investigationName ?? '_', columnWidth + 60),
          if (showStatus)
            _buildScrollableCell(
              inv.requisitionstatus?.isNotEmpty == true
                  ? inv.requisitionstatus!
                  : '_',
              columnWidth-20,
            ),
          _buildDataCell(
              (inv.totalAmount ?? 0) != 0
                  ? inv.totalAmount!.round().toString()
                  : '_',
              120,
              TextAlign.right),
          _buildDataCell(inv.concessionAmount!.round().toString(), 120,
              TextAlign.right, const Color.fromARGB(255, 13, 107, 21)),
          _buildDataCell(
              (inv.requisitionamount ?? 0) != 0
                  ? inv.requisitionamount!.round().toString()
                  : '_',
              120,
              TextAlign.right),
        ],
      ),
    );
  }

  Widget _buildHeaderCell(
    String text,
    double width, [
    TextAlign align = TextAlign.left,
    Color? textColor,
  ]) {
    return Container(
      width: width,
      height: 25,
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
      decoration: BoxDecoration(
        border: Border(
          right: BorderSide(color: Colors.grey.shade400),
          bottom: BorderSide(color: Colors.grey.shade400),
        ),
      ),
      child: Text(
        text,
        style: headerStyle.copyWith(color: textColor ?? Colors.black),
        textAlign: align,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }

  Widget _buildDataCell(
    String text,
    double width, [
    TextAlign align = TextAlign.left,
    Color? textColor,
  ]) {
    return Container(
      width: width,
      height: 35,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      decoration: BoxDecoration(
        border: Border(
          right: BorderSide(color: Colors.grey.shade300),
          bottom: BorderSide(color: Colors.grey.shade300),
        ),
      ),
      child: Text(
        text,
        style: dataStyle.copyWith(color: textColor ?? Colors.black),
        textAlign: align,
        overflow: TextOverflow.ellipsis,
        maxLines: 2,
      ),
    );
  }

  Widget _buildScrollableCell(String text, double width) {
    return Container(
      width: width,
      height: 40,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      decoration: BoxDecoration(
        border: Border(
          right: BorderSide(color: Colors.grey.shade300),
          bottom: BorderSide(color: Colors.grey.shade300),
        ),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        child: Center(
          child: SizedBox(
            child: Text(
              text,
              style: dataStyle,
              softWrap: false,
            ),
          ),
        ),
      ),
    );
  }
}
