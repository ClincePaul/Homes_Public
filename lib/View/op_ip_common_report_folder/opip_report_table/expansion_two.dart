import 'package:flutter/material.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/Models/OPIP_Common_Models/opip_common_reports/opip_common_report_table.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:homes/View/op_ip_common_report_folder/opip_report_table/expansion_three.dart';
import 'package:homes/View/op_ip_common_report_folder/providers/expand_all_provider.dart';
import 'package:provider/provider.dart';

// class SecondaryFilteredTable extends StatefulWidget {
//   final List<SecondryFilteredClass> filteredList;
//   final double columnWidth;
//   final LoginModel user;
//   final String tabCode;
//   const SecondaryFilteredTable({
//     super.key,
//     required this.filteredList,
//     required this.columnWidth,
//     required this.user,
//     required this.tabCode,

//   });

//   @override
//   State<SecondaryFilteredTable> createState() => _SecondaryFilteredTableState();
// }

// class _SecondaryFilteredTableState extends State<SecondaryFilteredTable> {
//   int? expandedIndex;

//   final TextStyle dataStyle = const TextStyle(
//     fontSize: 12,
//     fontWeight: FontWeight.bold,
//     color: Colors.black87,
//     height: 1.3,
//   );

//   @override
//   Widget build(BuildContext context) {
//     final double screenWidth = MediaQuery.of(context).size.width;

//     return Column(
//       children: List.generate(widget.filteredList.length, (index) {
//         final dept = widget.filteredList[index];

//         return Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
            
//             /// 🔥 FIXED ROW (WIDTH LOCKED)
//             SizedBox(
//               width: screenWidth,
//               child: _buildDeptRow(dept, widget.columnWidth, index),
//             ),

//             /// 🔥 EXPANSION ALSO LOCKED
//             if (expandedIndex == index)
//               SizedBox(
//                 width: screenWidth,
//                 child: ThirdOpeningTable(
//                   thirdList: dept.thirdOpening ?? [],
//                   columnWidth: widget.columnWidth,
//                   user: widget.user,
//                   tabCode: widget.tabCode,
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
//       SecondryFilteredClass dept, double columnWidth, int index) {
//     return InkWell(
//       onTap: () => toggleExpand(index),
//       child: Padding(
//         padding: const EdgeInsets.only(top: 8),
//         child: Container(
//           color: widget.tabCode == 'O' ? Colors.lightBlue.shade50 : Colors.amber.shade50,

//           /// 🔥 SCROLL INSIDE (NOT EXPAND OUTSIDE)
//           child: SingleChildScrollView(
//             scrollDirection: Axis.horizontal,
//             physics: const BouncingScrollPhysics(),

//             child: IntrinsicWidth(
//               child: Row(
//                 children: [
//                   _buildCell(
//                     dept.name ?? '_',
//                     dataStyle.copyWith(fontSize: 11),
//                     columnWidth + 70,
//                     TextAlign.center,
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


class SecondaryFilteredTable extends StatefulWidget {
  final List<SecondryFilteredClass> filteredList;
  final double columnWidth;
  final LoginModel user;
  final String tabCode;

  const SecondaryFilteredTable({
    super.key,
    required this.filteredList,
    required this.columnWidth,
    required this.user,
    required this.tabCode,
  });

  @override
  State<SecondaryFilteredTable> createState() => _SecondaryFilteredTableState();
}

class _SecondaryFilteredTableState extends State<SecondaryFilteredTable> {
  Set<int> expandedIndexes = {};
  bool _lastExpandAll = false;

  final TextStyle dataStyle = const TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.bold,
    color: Colors.black87,
    height: 1.3,
  );

  // 🔥 MANUAL TOGGLE (works independently)
  void toggleExpand(int index) {
    setState(() {
      if (expandedIndexes.contains(index)) {
        expandedIndexes.remove(index);
      } else {
        expandedIndexes.add(index);
      }
    });
  }

  // 🔥 GLOBAL SYNC (Expand All / Collapse All)
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final expandAll = context.watch<ExpandAllProvider>().expandAll;

    // prevent repeated execution
    if (_lastExpandAll == expandAll) return;

    _lastExpandAll = expandAll;

    if (expandAll) {
      expandedIndexes =
          List.generate(widget.filteredList.length, (i) => i).toSet();
    } else {
      expandedIndexes.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;

    return Column(
      children: List.generate(widget.filteredList.length, (index) {
        final dept = widget.filteredList[index];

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
                child: ThirdOpeningTable(
                  thirdList: dept.thirdOpening ?? [],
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
      SecondryFilteredClass dept, double columnWidth, int index) {
    return InkWell(
      onTap: () => toggleExpand(index),
      child: Padding(
        padding: const EdgeInsets.only(top: 8),
        child: Container(
          height: 35,
          decoration: BoxDecoration(
            color: widget.tabCode == 'O'
              ? Colors.lightBlue.shade50
              : Colors.amber.shade50,
            border: Border.all(width: 1,color: Colors.black38)
          ),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: IntrinsicWidth(
              child: Row(
                children: [
                  _buildCell(
                    dept.name ?? '_',
                    dataStyle.copyWith(fontSize: 12),
                    widget.columnWidth + 60,
                    TextAlign.left,
                  ),
                  _buildCell(
                    dept.totalAmount?.round().toString() ?? '_',
                    dataStyle,
                    widget.columnWidth + 10,
                    TextAlign.right,
                  ),
                  _buildCell(
                    dept.concessionAmount?.round().toString() ?? '_',
                    dataStyle,
                    widget.columnWidth + 10,
                    TextAlign.right,
                  ),
                  _buildCell(
                    dept.requisitionamount?.round().toString() ?? '_',
                    dataStyle,
                    widget.columnWidth + 10,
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