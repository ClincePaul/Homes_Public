import 'package:flutter/material.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/Models/OPIP_Common_Models/opip_common_reports/opip_common_report_table.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:homes/View/op_ip_common_report_folder/opip_report_table/expansion_two.dart';
import 'package:homes/View/op_ip_common_report_folder/providers/expand_all_provider.dart';
import 'package:provider/provider.dart';

// class ExpansionTwoIp extends StatefulWidget {
//   final List<SecondryFilteredClassIp> filteredListIP;
//   final double columnWidth;
//   final LoginModel user;
//   final String tabCode;
//   const ExpansionTwoIp({
//     super.key,
//     required this.filteredListIP,
//     required this.columnWidth,
//     required this.user,
//     required this.tabCode,
//   });

//   @override
//   State<ExpansionTwoIp> createState() => _SecondaryFilteredTableState();
// }

// class _SecondaryFilteredTableState extends State<ExpansionTwoIp> {
//   int? expandedIndex;

//   final TextStyle dataStyle = const TextStyle(
//     fontSize: 12,
//     fontWeight: FontWeight.bold,
//     color: Colors.black,
//     height: 1.3,
//   );

//   @override
//   Widget build(BuildContext context) {
  
//     final double screenWidth = MediaQuery.of(context).size.width;

//     return Column(
//       children: List.generate(widget.filteredListIP.length, (index) {
//         final dept = widget.filteredListIP[index];

//         return Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             SizedBox(
//               width: screenWidth,
//               child: _buildDeptRow(dept, widget.columnWidth, index),
//             ),
//             if (expandedIndex == index)
//               SizedBox(
//                 width: screenWidth, // 🔥 VERY IMPORTANT
//                 child: SecondaryFilteredTable(
//                   filteredList: dept.secondryFilteredClass ?? [],
//                   columnWidth: widget.columnWidth,
//                   user: widget.user,
//                   tabCode:widget.tabCode,
//                 ),
//               ),
//           ],
//         );
//       }),
//     );
//   }

//   void toggleExpand(int index) {
//     setState(() {
//       expandedIndex = expandedIndex == index ? null : index;
//     });
//   }

//   Widget _buildDeptRow(
//       SecondryFilteredClassIp dept, double columnWidth, int index) {
//     return InkWell(
//       onTap: () => toggleExpand(index),
//       child: Padding(
//         padding: const EdgeInsets.only(top: 8),
//         child: Container(
//           color: Colors.amber.shade100,
//           child: SingleChildScrollView(
//             scrollDirection: Axis.horizontal,
//             physics: const BouncingScrollPhysics(),
//             child: IntrinsicWidth(
//               child: Row(
//                 children: [
//                   _buildCell(
//                     dept.inpatientno ?? '_',
//                     dataStyle.copyWith(fontSize: 12),
//                     columnWidth + 70,
//                     TextAlign.right,
//                   ),
//                   _buildCell(
//                     dept.totalAmount?.round().toString() ?? '_',
//                     dataStyle,
//                     columnWidth + 10,
//                     TextAlign.right,
//                   ),
//                   _buildCell(
//                     dept.concessionAmount?.round().toString() ?? '_',
//                     dataStyle,
//                     columnWidth + 10,
//                     TextAlign.right,
//                   ),
//                   _buildCell(
//                     dept.requisitionamount?.round().toString() ?? '_',
//                     dataStyle,
//                     columnWidth + 10,
//                     TextAlign.right,
//                   ),
//                   _buildArrowCell(columnWidth, index),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildCell(
//     String text,
//     TextStyle style,
//     double width, [
//     TextAlign textAlign = TextAlign.left,
//   ]) {
//     if (textAlign == TextAlign.left && width > widget.columnWidth) {
//       return Container(
//         width: width,
//         constraints: const BoxConstraints(
//           minHeight: 40,
//           maxHeight: 40,
//         ),
//         padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
//         decoration: BoxDecoration(
//           border: Border.all(width: 0.5, color: Colors.grey.shade300),
//         ),
//         child: SingleChildScrollView(
//           scrollDirection: Axis.horizontal,
//           physics: const BouncingScrollPhysics(),
//           child: Text(
//             text,
//             style: style,
//             softWrap: false,
//           ),
//         ),
//       );
//     }

//     return Container(
//       width: width,
//       height: 40,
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

//   Widget _buildArrowCell(double width, int index) {
//     return InkWell(
//       onTap: () => toggleExpand(index),
//       child: Container(
//         width: width,
//         height: 40,
//         alignment: Alignment.center,
//         decoration: BoxDecoration(
//           border: Border.all(width: 0.5, color: Colors.grey.shade300),
//         ),
//         child: Icon(
//           expandedIndex == index
//               ? Icons.keyboard_arrow_up
//               : Icons.keyboard_arrow_down,
//           color: Provider.of<ColorNotifier>(context).selectedColor,
//           size: 22,
//         ),
//       ),
//     );
//   }
// }


class ExpansionTwoIp extends StatefulWidget {
  final List<SecondryFilteredClassIp> filteredListIP;
  final double columnWidth;
  final LoginModel user;
  final String tabCode;

  const ExpansionTwoIp({
    super.key,
    required this.filteredListIP,
    required this.columnWidth,
    required this.user,
    required this.tabCode,
  });

  @override
  State<ExpansionTwoIp> createState() => _ExpansionTwoIpState();
}

class _ExpansionTwoIpState extends State<ExpansionTwoIp> {
  Set<int> expandedIndexes = {};
  bool _lastExpandAll = false;

  final TextStyle dataStyle = const TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.bold,
    color: Colors.black,
    height: 1.3,
  );

  // 🔥 manual toggle
  void toggleExpand(int index) {
    setState(() {
      if (expandedIndexes.contains(index)) {
        expandedIndexes.remove(index);
      } else {
        expandedIndexes.add(index);
      }
    });
  }

  // 🔥 sync with global ExpandAllProvider
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final expandAll = context.watch<ExpandAllProvider>().expandAll;

    if (_lastExpandAll == expandAll) return;

    _lastExpandAll = expandAll;

    if (expandAll) {
      expandedIndexes =
          List.generate(widget.filteredListIP.length, (i) => i).toSet();
    } else {
      expandedIndexes.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;

    return Column(
      children: List.generate(widget.filteredListIP.length, (index) {
        final dept = widget.filteredListIP[index];

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// ROW
            SizedBox(
              width: screenWidth,
              child: _buildDeptRow(dept, widget.columnWidth, index),
            ),

            /// EXPANSION
            if (expandedIndexes.contains(index))
              SizedBox(
                width: screenWidth,
                child: SecondaryFilteredTable(
                  filteredList: dept.secondryFilteredClass ?? [],
                  columnWidth: widget.columnWidth,
                  user: widget.user,
                  tabCode: widget.tabCode,
                ),
              ),
          ],
        );
      }),
    );
  }

  Widget _buildDeptRow(
      SecondryFilteredClassIp dept, double columnWidth, int index) {
    return InkWell(
      onTap: () => toggleExpand(index),
      child: Padding(
        padding: const EdgeInsets.only(top: 8),
        child: Container(
          height: 35,
          decoration: BoxDecoration(
            color: Colors.amber.shade100,
            border: Border.all(width: 1,color: Colors.black26)
          ),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: IntrinsicWidth(
              child: Row(
                children: [
                  _buildCell(
                    dept.inpatientno ?? '_',
                    dataStyle.copyWith(fontSize: 12.5),
                    columnWidth + 60,
                    TextAlign.left,
                  ),
                  _buildCell(
                    dept.totalAmount?.round().toString() ?? '_',
                    dataStyle,
                    columnWidth + 10,
                    TextAlign.right,
                  ),
                  _buildCell(
                    dept.concessionAmount?.round().toString() ?? '_',
                    dataStyle,
                    columnWidth + 10,
                    TextAlign.right,
                  ),
                  _buildCell(
                    dept.requisitionamount?.round().toString() ?? '_',
                    dataStyle,
                    columnWidth + 10,
                    TextAlign.right,
                  ),
                  _buildArrowCell(columnWidth, index),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCell(
    String text,
    TextStyle style,
    double width,
    TextAlign textAlign,
  ) {
    return Container(
      width: width,
      height: 40,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      decoration: BoxDecoration(
        border: Border.all(width: 0.5, color: Colors.grey.shade300),
      ),
      child: Text(
        text,
        style: style,
        textAlign: textAlign,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }

  Widget _buildArrowCell(double width, int index) {
    return InkWell(
      onTap: () => toggleExpand(index),
      child: Container(
        width: width,
        height: 40,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          border: Border.all(width: 0.5, color: Colors.grey.shade300),
        ),
        child: Icon(
          expandedIndexes.contains(index)
              ? Icons.keyboard_arrow_up
              : Icons.keyboard_arrow_down,
          color: Provider.of<ColorNotifier>(context).selectedColor,
          size: 22,
        ),
      ),
    );
  }
}