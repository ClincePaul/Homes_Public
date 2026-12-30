import 'package:flutter/material.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/Models/OPIP_Common_Models/opip_common_reports/opip_common_report_table.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:homes/View/op_ip_common_report_folder/opip_report_table/expansion_two.dart';
import 'package:homes/View/op_ip_common_report_folder/opip_report_table/expansion_two_ip.dart';
import 'package:homes/View/op_ip_common_report_folder/providers/expand_all_provider.dart';
import 'package:provider/provider.dart';

// class SimplePatientTable extends StatefulWidget {
//   final PatientInvestigation patient;
//   final LoginModel user;
//   final String tabCode;

//   const SimplePatientTable({
//     super.key,
//     required this.patient,
//     required this.user,
//     required this.tabCode,
//   });

//   @override
//   State<SimplePatientTable> createState() => _SimplePatientTableState();
// }

// class _SimplePatientTableState extends State<SimplePatientTable> {
//   bool _isExpanded = false;
  
//   final TextStyle headerStyle = const TextStyle(
//     fontSize: 11,
//     color: Colors.black,
//     fontWeight: FontWeight.w600,
//     height: 1.2,
//   );

//   final TextStyle dataStyle = const TextStyle(
//     fontSize: 13,
//     fontWeight: FontWeight.bold,
//     height: 1.3,
//   );

//   void dropDownClicked() {
//     setState(() {
//       _isExpanded = !_isExpanded;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     final double screenWidth = MediaQuery.of(context).size.width;
//     double columnWidth = screenWidth > 700 ? 160 : 90;
//     final patientType = widget.patient.patientType;
//     final filteredList = widget.patient.secondryFilteredClass;
//     final filteredListIP = widget.patient.secondryFilteredClassIp;

//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         /// 🔥 HEADER + DATA (WIDTH LOCKED)
//         SizedBox(
//           width: screenWidth,
//           child: SingleChildScrollView(
//             scrollDirection: Axis.horizontal,
//             physics: const ClampingScrollPhysics(),
//             child: IntrinsicWidth(
//               child: Column(
//                 children: [
//                   /// HEADER
//                   Container(
//                     color: Colors.grey.shade200,
//                     child: Row(
//                       children: [
//                         _buildCell("", headerStyle, columnWidth + 70),
//                         _buildCell("Total Amt", headerStyle, columnWidth + 10,
//                             TextAlign.right),
//                         _buildCell("Concn", headerStyle, columnWidth + 10,
//                             TextAlign.right),
//                         _buildCell("Amt", headerStyle, columnWidth + 10,
//                             TextAlign.right),
//                         _buildexpandCell(headerStyle, columnWidth,
//                             TextAlign.center),
//                       ],
//                     ),
//                   ),

//                   /// DATA ROW
//                   InkWell(
//                     onTap: dropDownClicked,
//                     child: Container(
//                       color: Colors.grey.shade50,
//                       child: Row(
//                         children: [
//                           _buildCell(widget.patient.patientNo ?? '_', dataStyle,
//                               columnWidth + 70, TextAlign.right),
//                           _buildCell(
//                             widget.patient.totalAmount?.round().toString() ??
//                                 '_',
//                             dataStyle,
//                             columnWidth + 10,
//                             TextAlign.right,
//                           ),
//                           _buildCell(
//                             widget.patient.concessionAmount
//                                     ?.round()
//                                     .toString() ??
//                                 '_',
//                             dataStyle,
//                             columnWidth + 10,
//                             TextAlign.right,
//                           ),
//                           _buildCell(
//                             widget.patient.requisitionamount
//                                     ?.round()
//                                     .toString() ??
//                                 '_',
//                             dataStyle,
//                             columnWidth + 10,
//                             TextAlign.right,
//                           ),
//                           _buildArrowCell(columnWidth),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ),

//         /// 🔥 EXPANSION AREA (ALSO WIDTH LOCKED)
//         if (_isExpanded)
//           AnimatedContainer(
//             duration: const Duration(milliseconds: 200),
//             curve: Curves.easeInOut,
//             child: Column(
//               children: [
//                 const SizedBox(height: 5),
//                 if (patientType == 'IP') ...[
//                   SizedBox(
//                     width: screenWidth, // 🔥 VERY IMPORTANT
//                     child: ExpansionTwoIp(
//                       tabCode: widget.tabCode,
//                       filteredListIP: filteredListIP ?? [],
//                       columnWidth: columnWidth,
//                       user: widget.user,
//                     ),
//                   ),
//                 ] else if (patientType == 'OP')
//                   SizedBox(
//                     width: screenWidth, // 🔥 VERY IMPORTANT
//                     child: SecondaryFilteredTable(
//                       filteredList: filteredList ?? [],
//                       columnWidth: columnWidth,
//                       user: widget.user,
//                       tabCode: widget.tabCode,
//                     ),
//                   ),
//               ],
//             ),
//           ),
//       ],
//     );
//   }

//   Widget _buildCell(
//     String text,
//     TextStyle style,
//     double width, [
//     TextAlign textAlign = TextAlign.left,
//   ]) {
//     return Container(
//       width: width,
//       padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
//       decoration: BoxDecoration(
//         border: Border.all(width: 0.5, color: Colors.grey.shade300),
//       ),
//       child: Text(
//         text,
//         style: style,
//         textAlign: textAlign,
//         overflow: TextOverflow.ellipsis,
//       ),
//     );
//   }

// Widget _buildexpandCell(
//   TextStyle style,
//   double width, [
//   TextAlign textAlign = TextAlign.left,
// ]) {
//   return Consumer<ExpandAllProvider>(
//     builder: (context, provider, _) {
//       return InkWell(
//         onTap: () {
//           provider.toggle();
//         },
//         child: Container(
//           width: width,
//           padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
//           decoration: BoxDecoration(
//             color: Colors.blue.shade100,
//             border: Border.all(width: 0.5, color: Colors.grey.shade300),
//           ),
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Text(
//                 provider.expandAll ? 'Collapse All' : 'Expand All',
//                 style: style,
//               ),
//               const SizedBox(width: 2),
//               Icon(
//                 provider.expandAll
//                     ? Icons.unfold_less
//                     : Icons.unfold_more,
//                 color: Colors.black54,
//               ),
//             ],
//           ),
//         ),
//       );
//     },
//   );
// }
//   Widget _buildArrowCell(double width) {
//     return InkWell(
//       onTap: dropDownClicked,
//       child: Container(
//         width: width,
//         height: 35,
//         alignment: Alignment.center,
//         decoration: BoxDecoration(
//           border: Border.all(width: 0.5, color: Colors.grey.shade300),
//         ),
//         child: Icon(
//           _isExpanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
//           color: Provider.of<ColorNotifier>(context).selectedColor,
//           size: 22,
//         ),
//       ),
//     );
//   }
// }
//}


// class SimplePatientTable extends StatefulWidget {
//   final PatientInvestigation patient;
//   final LoginModel user;
//   final String tabCode;


//   const SimplePatientTable({
//     super.key,
//     required this.patient,
//     required this.user,
//     required this.tabCode,
//   });


//   @override
//   State<SimplePatientTable> createState() => _SimplePatientTableState();
// }


// class _SimplePatientTableState extends State<SimplePatientTable> {
//   bool _isExpanded = false;


//   final TextStyle headerStyle = const TextStyle(
//     fontSize: 11,
//     color: Colors.black,
//     fontWeight: FontWeight.w600,
//     height: 1.2,
//   );


//   final TextStyle dataStyle = const TextStyle(
//     fontSize: 13,
//     fontWeight: FontWeight.bold,
//     height: 1.3,
//   );


//   void dropDownClicked(ExpandAllProvider provider) {
//     setState(() {
//       // IMPORTANT FIX:
//       // If global expand is ON, we override it locally instead of blocking
//       if (provider.expandAll) {
//         _isExpanded = !_isExpanded;
//       } else {
//         _isExpanded = !_isExpanded;
//       }
//     });
//   }


//   @override
//   Widget build(BuildContext context) {
//     final provider = context.watch<ExpandAllProvider>();


//     final bool forceExpand = provider.expandAll;


//     final double screenWidth = MediaQuery.of(context).size.width;
//     double columnWidth = screenWidth > 700 ? 160 : 90;


//     final patientType = widget.patient.patientType;
//     final filteredList = widget.patient.secondryFilteredClass;
//     final filteredListIP = widget.patient.secondryFilteredClassIp;


//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         SizedBox(
//           width: screenWidth,
//           child: SingleChildScrollView(
//             scrollDirection: Axis.horizontal,
//             physics: const ClampingScrollPhysics(),
//             child: IntrinsicWidth(
//               child: Column(
//                 children: [
//                   Container(
//                     color: Colors.grey.shade200,
//                     child: Row(
//                       children: [
//                         _buildCell("", headerStyle, columnWidth + 70),
//                         _buildCell("Total Amt", headerStyle, columnWidth + 10, TextAlign.right),
//                         _buildCell("Concn", headerStyle, columnWidth + 10, TextAlign.right),
//                         _buildCell("Amt", headerStyle, columnWidth + 10, TextAlign.right),
//                         _buildexpandCell(headerStyle, columnWidth, TextAlign.center),
//                       ],
//                     ),
//                   ),


//                   InkWell(
//                     onTap: () => dropDownClicked(provider),
//                     child: Container(
//                       color: Colors.grey.shade50,
//                       child: Row(
//                         children: [
//                           _buildCell(widget.patient.patientNo ?? '_', dataStyle, columnWidth + 70, TextAlign.right),
//                           _buildCell(widget.patient.totalAmount?.round().toString() ?? '_', dataStyle, columnWidth + 10, TextAlign.right),
//                           _buildCell(widget.patient.concessionAmount?.round().toString() ?? '_', dataStyle, columnWidth + 10, TextAlign.right),
//                           _buildCell(widget.patient.requisitionamount?.round().toString() ?? '_', dataStyle, columnWidth + 10, TextAlign.right),
//                           _buildArrowCell(columnWidth),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ),


//         /// ✅ FIXED EXPANSION LOGIC
//         if (forceExpand || _isExpanded)
//           AnimatedContainer(
//             duration: const Duration(milliseconds: 200),
//             curve: Curves.easeInOut,
//             child: Column(
//               children: [
//                 const SizedBox(height: 5),
//                 if (patientType == 'IP')
//                   SizedBox(
//                     width: screenWidth,
//                     child: ExpansionTwoIp(
//                       tabCode: widget.tabCode,
//                       filteredListIP: filteredListIP ?? [],
//                       columnWidth: columnWidth,
//                       user: widget.user,
//                     ),
//                   )
//                 else
//                   SizedBox(
//                     width: screenWidth,
//                     child: SecondaryFilteredTable(
//                       filteredList: filteredList ?? [],
//                       columnWidth: columnWidth,
//                       user: widget.user,
//                       tabCode: widget.tabCode,
//                     ),
//                   ),
//               ],
//             ),
//           ),
//       ],
//     );
//   }


//   Widget _buildCell(
//     String text,
//     TextStyle style,
//     double width, [
//     TextAlign textAlign = TextAlign.left,
//   ]) {
//     return Container(
//       width: width,
//       padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
//       decoration: BoxDecoration(
//         border: Border.all(width: 0.5, color: Colors.grey.shade300),
//       ),
//       child: Text(
//         text,
//         style: style,
//         textAlign: textAlign,
//         overflow: TextOverflow.ellipsis,
//       ),
//     );
//   }


//   Widget _buildexpandCell(
//     TextStyle style,
//     double width, [
//     TextAlign textAlign = TextAlign.left,
//   ]) {
//     return Consumer<ExpandAllProvider>(
//       builder: (context, provider, _) {
//         return InkWell(
//           onTap: () => provider.toggle(),
//           child: Container(
//             width: width,
//             padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
//             decoration: BoxDecoration(
//               color: Colors.blue.shade100,
//               border: Border.all(width: 0.5, color: Colors.grey.shade300),
//             ),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 Text(
//                   provider.expandAll ? 'Collapse All' : 'Expand All',
//                   style: style,
//                 ),
//                 const SizedBox(width: 2),
//                 Icon(
//                   provider.expandAll
//                       ? Icons.unfold_less
//                       : Icons.unfold_more,
//                   color: Colors.black54,
//                 ),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }


//   Widget _buildArrowCell(double width) {
//     return InkWell(
//       onTap: () => dropDownClicked(context.read<ExpandAllProvider>()),
//       child: Container(
//         width: width,
//         height: 35,
//         alignment: Alignment.center,
//         decoration: BoxDecoration(
//           border: Border.all(width: 0.5, color: Colors.grey.shade300),
//         ),
//         child: Icon(
//           _isExpanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
//           color: Provider.of<ColorNotifier>(context).selectedColor,
//           size: 22,
//         ),
//       ),
//     );
//   }
// }


class SimplePatientTable extends StatefulWidget {
  final PatientInvestigation patient;
  final LoginModel user;
  final String tabCode;
  final bool isInitiallyExpanded;

  const SimplePatientTable({
    super.key,
    required this.patient,
    required this.user,
    required this.tabCode,
    this.isInitiallyExpanded = false,
  });

  @override
  State<SimplePatientTable> createState() => _SimplePatientTableState();
}

class _SimplePatientTableState extends State<SimplePatientTable> {
  //bool _isExpanded = false;
  late bool _isExpanded;

  /// TRACK PREVIOUS GLOBAL STATE
  bool _lastExpandAll = false;

  final TextStyle headerStyle = const TextStyle(
    fontSize: 11,
    color: Colors.black,
    fontWeight: FontWeight.w600,
    height: 1.2,
  );

  final TextStyle dataStyle = const TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.bold,
    height: 1.3,
  );


  @override
void initState() {
  super.initState();
  _isExpanded = widget.isInitiallyExpanded;
}

void dropDownClicked() {
  setState(() {
    _isExpanded = !_isExpanded;
  });
}

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
  

    final expandAll = context.watch<ExpandAllProvider>().expandAll;

    /// PREVENT UNNECESSARY REBUILD
    if (_lastExpandAll == expandAll) return;

    _lastExpandAll = expandAll;

    if (expandAll) {
      _isExpanded = true;
    } else {
      _isExpanded = false;
    }
  }

  @override
  Widget build(BuildContext context) {
     
    context.watch<ExpandAllProvider>();

    final double screenWidth = MediaQuery.of(context).size.width;
    double columnWidth = screenWidth > 700 ? 160 : 90;

    final patientType = widget.patient.patientType;
    final filteredList = widget.patient.secondryFilteredClass;
    final filteredListIP = widget.patient.secondryFilteredClassIp;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: screenWidth,
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            physics: const ClampingScrollPhysics(),
            child: IntrinsicWidth(
              child: Column(
                children: [
                  /// HEADER
                  Container(
                    color: Colors.grey.shade200,
                    child: Row(
                      children: [
                        _buildCell(
                          "",
                          headerStyle,
                          columnWidth + 60,
                        ),

                        _buildCell(
                          "Total Amt",
                          headerStyle,
                          columnWidth + 10,
                          TextAlign.right,
                        ),

                        _buildCell(
                          "Concn",
                          headerStyle,
                          columnWidth + 10,
                          TextAlign.right,
                        ),

                        _buildCell(
                          "Amt",
                          headerStyle,
                          columnWidth + 10,
                          TextAlign.right,
                        ),

                        _buildexpandCell(
                          headerStyle,
                          columnWidth,
                          TextAlign.center,
                        ),
                      ],
                    ),
                  ),

                  /// DATA ROW
                  InkWell(
                    onTap: dropDownClicked,
                    child: Container(
                      color: Colors.grey.shade50,
                      child: Row(
                        children: [
                          _buildCell(
                            widget.patient.patientNo ?? '_',
                            dataStyle,
                            columnWidth + 60,
                            TextAlign.left,
                          ),

                          _buildCell(
                            widget.patient.totalAmount
                                    ?.round()
                                    .toString() ??
                                '_',
                            dataStyle,
                            columnWidth + 10,
                            TextAlign.right,
                          ),

                          _buildCell(
                            widget.patient.concessionAmount
                                    ?.round()
                                    .toString() ??
                                '_',
                            dataStyle,
                            columnWidth + 10,
                            TextAlign.right,
                          ),

                          _buildCell(
                            widget.patient.requisitionamount
                                    ?.round()
                                    .toString() ??
                                '_',
                            dataStyle,
                            columnWidth + 10,
                            TextAlign.right,
                          ),

                          _buildArrowCell(
                            columnWidth,
                            _isExpanded,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),

        /// EXPANSION AREA
        if (_isExpanded)
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeInOut,
            child: Column(
              children: [
                const SizedBox(height: 5),

                if (patientType == 'IP')
                  SizedBox(
                    width: screenWidth,
                    child: ExpansionTwoIp(
                      tabCode: widget.tabCode,
                      filteredListIP: filteredListIP ?? [],
                      columnWidth: columnWidth,
                      user: widget.user,
                    ),
                  )
                else
                  SizedBox(
                    width: screenWidth,
                    child: SecondaryFilteredTable(
                      filteredList: filteredList ?? [],
                      columnWidth: columnWidth,
                      user: widget.user,
                      tabCode: widget.tabCode,
                    ),
                  ),
              ],
            ),
          ),
      ],
    );
  }

  Widget _buildCell(
    String text,
    TextStyle style,
    double width, [
    TextAlign textAlign = TextAlign.left,
  ]) {
    return Container(
      width: width,
      padding: const EdgeInsets.symmetric(
        horizontal: 8,
        vertical: 8,
      ),
      decoration: BoxDecoration(
       
        border: Border.all(
          width: 0.5,
          // color: widget.tabCode == 'I' ?  Colors.red.shade300 : Colors.blue.shade300,
          color: Colors.blueGrey.shade200
        ),
      ),
      child: Text(
        text,
        style: style,
        textAlign: textAlign,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }

  Widget _buildexpandCell(
    TextStyle style,
    double width, [
    TextAlign textAlign = TextAlign.left,
  ]) {
    return Consumer<ExpandAllProvider>(
      builder: (context, provider, _) {
        return InkWell(
          onTap: () => provider.toggle(),
          child: Container(
            width: width,
            padding: const EdgeInsets.symmetric(
              horizontal: 8,
              vertical: 8,
            ),
            decoration: BoxDecoration(
              color: Colors.blue.shade100,
              border: Border.all(
                width: 0.5,
                color: Colors.grey.shade300,
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  provider.expandAll
                      ? 'Collapse All'
                      : 'Expand All',
                  style: style,
                ),
              ],
            ),
          ),
        );
      },
    );
  }


  Widget _buildArrowCell(
    double width,
    bool isRowExpanded,
  ) {
    return InkWell(
      onTap: dropDownClicked,
      child: Container(
        width: width,
        height: 35,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          border: Border.all(
            width: 0.5,
            color: Colors.grey.shade300,
          ),
        ),
        child: Icon(
          isRowExpanded
              ? Icons.keyboard_arrow_up
              : Icons.keyboard_arrow_down,
          color: Provider.of<ColorNotifier>(context).selectedColor,
          size: 22,
        ),
      ),
    );
  }
}