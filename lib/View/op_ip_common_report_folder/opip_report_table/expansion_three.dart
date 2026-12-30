import 'package:flutter/material.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/Models/OPIP_Common_Models/opip_common_reports/opip_common_report_table.dart';
import 'package:homes/View/op_ip_common_report_folder/opip_report_table/expansion_four.dart';
import 'package:homes/View/op_ip_common_report_folder/providers/expand_all_provider.dart';
import 'package:provider/provider.dart';

// class ThirdOpeningTable extends StatefulWidget {
//   final List<ThirdOpening> thirdList;
//   final double columnWidth;
//   final LoginModel user;
//   final String tabCode;

//   const ThirdOpeningTable({
//     super.key,
//     required this.thirdList,
//     required this.columnWidth,
//     required this.user,
//     required this.tabCode,
//   });

//   @override
//   State<ThirdOpeningTable> createState() => _ThirdOpeningTableState();
// }

// class _ThirdOpeningTableState extends State<ThirdOpeningTable> {
//   int? expandedIndex;

//   final TextStyle dataStyle = const TextStyle(
//     fontSize: 12,
//     fontWeight: FontWeight.bold,
//     color: Colors.black87,
//     height: 1.3,
//   );

//   void toggleExpand(int index) {
//     setState(() {
//       expandedIndex = expandedIndex == index ? null : index;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     final double screenWidth = MediaQuery.of(context).size.width;

//     return Column(
//       children: List.generate(widget.thirdList.length, (index) {
//         final item = widget.thirdList[index];

//         return Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [

//             /// 🔥 FIXED ROW (WIDTH LOCKED)
//             SizedBox(
//               width: screenWidth,
//               child: Padding(
//                 padding: const EdgeInsets.only(top: 6, bottom: 6),
//                 child: Container(
//                  color: Colors.grey.shade200,
//                 // color: widget.tabCode == 'O' ? Colors.lightBlue.shade50 : Colors.red.shade50,

//                   child: SingleChildScrollView(
//                     scrollDirection: Axis.horizontal,
//                     physics: const BouncingScrollPhysics(),

//                     child: IntrinsicWidth(
//                       child: Row(
//                         children: [
//                           _buildCell(
//                             item.requisitionno.toString(),
//                             widget.columnWidth + 70,
//                             TextAlign.right,
//                             index,
//                           ),
//                           _buildCell(
//                             item.totalamount?.round().toString() ?? '_',
//                             widget.columnWidth + 10,
//                             TextAlign.right,
//                             index,
//                           ),
//                           _buildCell(
//                             item.concessionamount?.round().toString() ?? '_',
//                             widget.columnWidth + 10,
//                             TextAlign.right,
//                             index,
//                           ),
//                           _buildCell(
//                             item.requisitionamount?.round().toString() ?? '_',
//                             widget.columnWidth + 10,
//                             TextAlign.right,
//                             index,
//                           ),
//                           _buildArrowCell(widget.columnWidth, index),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//             ),

//             /// 🔥 EXPANSION (LOCK WIDTH AGAIN)
//             if (expandedIndex == index &&  (item.investigations?.isNotEmpty ?? false))
//               SizedBox(
//                 width: screenWidth,
//                 child: Padding(
//                   padding: const EdgeInsets.only(top: 6, bottom: 6,),
//                   child: FourthInvestigationTable(
//                     investigations: item.investigations ?? [],
//                     columnWidth: widget.columnWidth,
//                     user: widget.user,
//                     tabCode: widget.tabCode,
//                   ),
//                 ),
//               ),
//           ],
//         );
//       }),
//     );
//   }

//   Widget _buildCell(
//     String text,
//     double width,
//     TextAlign textAlign,
//     int index,
//   ) {
//     return InkWell(
//       onTap: () => toggleExpand(index),
//       child: Container(
//         width: width,
//         height: 40,
//         padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
//         decoration: BoxDecoration(
//           border: Border.all(width: 0.5, color: Colors.grey.shade300),
//         ),
//         child: Text(
//           text,
//           style: dataStyle,
//           textAlign: textAlign,
//           overflow: TextOverflow.ellipsis,
//         ),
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
//           size: 22,
//           color: Colors.blue,
//         ),
//       ),
//     );
//   }
// }



class ThirdOpeningTable extends StatefulWidget {
  final List<ThirdOpening> thirdList;
  final double columnWidth;
  final LoginModel user;
  final String tabCode;

  const ThirdOpeningTable({
    super.key,
    required this.thirdList,
    required this.columnWidth,
    required this.user,
    required this.tabCode,
  });

  @override
  State<ThirdOpeningTable> createState() => _ThirdOpeningTableState();
}

class _ThirdOpeningTableState extends State<ThirdOpeningTable> {
  Set<int> expandedIndexes = {};
  bool _lastExpandAll = false;

  final TextStyle dataStyle = const TextStyle(
    fontSize: 12.4,
    fontWeight: FontWeight.bold,
    color: Colors.black87,
    height: 1.3,
  );

  // 🔥 MANUAL TOGGLE
  void toggleExpand(int index) {
    setState(() {
      if (expandedIndexes.contains(index)) {
        expandedIndexes.remove(index);
      } else {
        expandedIndexes.add(index);
      }
    });
  }

  // 🔥 SYNC WITH GLOBAL EXPAND ALL
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final expandAll = context.watch<ExpandAllProvider>().expandAll;

    if (_lastExpandAll == expandAll) return;

    _lastExpandAll = expandAll;

    if (expandAll) {
      expandedIndexes =
          List.generate(widget.thirdList.length, (i) => i).toSet();
    } else {
      expandedIndexes.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;

    return Column(
      children: List.generate(widget.thirdList.length, (index) {
        final item = widget.thirdList[index];

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// ROW
            SizedBox(
              width: screenWidth,
              child: Padding(
                padding: const EdgeInsets.only(top: 8, bottom: 4),
                child: Container(
                  height: 35,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    border: Border.all(width: 1,color: Colors.black26)
                  ),
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: IntrinsicWidth(
                      child: Row(
                        children: [
                          _buildCell(
                            item.requisitionno.toString(),
                            widget.columnWidth + 60,
                            TextAlign.left,
                            index,
                          ),
                          _buildCell(
                            item.totalamount?.round().toString() ?? '_',
                            widget.columnWidth + 10,
                            TextAlign.right,
                            index,
                          ),
                          _buildCell(
                            item.concessionamount?.round().toString() ?? '_',
                            widget.columnWidth + 10,
                            TextAlign.right,
                            index,
                          ),
                          _buildCell(
                            item.requisitionamount?.round().toString() ?? '_',
                            widget.columnWidth + 10,
                            TextAlign.right,
                            index,
                          ),
                          _buildArrowCell(widget.columnWidth, index),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),

            /// EXPANSION
            if (expandedIndexes.contains(index) &&
                (item.investigations?.isNotEmpty ?? false))
              SizedBox(
                width: screenWidth,
                child: Padding(
                  padding: const EdgeInsets.only(top: 6, bottom: 6),
                  child: FourthInvestigationTable(
                    investigations: item.investigations ?? [],
                    columnWidth: widget.columnWidth,
                    user: widget.user,
                    tabCode: widget.tabCode,
                  ),
                ),
              ),
          ],
        );
      }),
    );
  }

  Widget _buildCell(
    String text,
    double width,
    TextAlign textAlign,
    int index,
  ) {
    return InkWell(
      onTap: () => toggleExpand(index),
      child: Container(
        width: width,
        height: 40,
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
        decoration: BoxDecoration(
          border: Border.all(width: 0.5, color: Colors.grey.shade300),
        ),
        child: Text(
          text,
          style: dataStyle,
          textAlign: textAlign,
          overflow: TextOverflow.ellipsis,
        ),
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
          size: 22,
          color: Colors.blue,
        ),
      ),
    );
  }
}