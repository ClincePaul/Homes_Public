// import 'package:flutter/material.dart';

// class FormLeftSection extends StatefulWidget {
//   final double screenwidth;

//   const FormLeftSection({
//     super.key,
//     required this.screenwidth,
//   });

//   @override
//   State<FormLeftSection> createState() => _FormLeftSectionState();
// }

// class _FormLeftSectionState extends State<FormLeftSection> {
//   String selectedItem = 'BOOKING';

//   final List<String> items = [
//     'BOOKING',
//     'REGISTRATION',
//     'IP',
//     'OP',
//     'PHARMACY',
//   ];
  

//   @override
//   Widget build(BuildContext context) {
//     final isDesktop = widget.screenwidth > 600;

//     return Container(
//       height: isDesktop ? 285 : 60,
//       width: isDesktop ? 200 : double.infinity,
//       decoration: BoxDecoration(
//         color: Colors.grey.shade50,
//         border: isDesktop
//             ? const Border(
//                 right: BorderSide(
//                   width: 1,
//                   color: Colors.black26,
//                 ),
//               )
//             : const Border(
//                 bottom: BorderSide(
//                   width: 1,
//                   color: Colors.black26,
//                 ),
//               ),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // Heading
//           Padding(
//             padding: const EdgeInsets.only(left: 4, top: 3, bottom: 6),
//             child: Text(
//               'Section',
//               style: TextStyle(
//                 fontSize: 12,
//                 fontWeight: FontWeight.w500,
//                 color: Colors.blueGrey.shade700,
//                 letterSpacing: 0.5,
//               ),
//             ),
//           ),

//           Expanded(
//             child: isDesktop
//                 ? ListView.builder(
//                     padding: EdgeInsets.zero,
//                     itemCount: items.length,
//                     itemBuilder: (context, index) {
//                       final item = items[index];

//                       return InkWell(
//                         onTap: () {
//                           setState(() {
//                             selectedItem = item;
//                           });
//                         },
//                         child: Padding(
//                           padding: const EdgeInsets.symmetric(
//                             horizontal: 6,
//                             vertical: 3,
//                           ),
//                           child: Row(
//                             children: [
//                               Transform.scale(
//                                 scale: 0.80,
//                                 child: Radio<String>(
//                                   value: item,
//                                   groupValue: selectedItem,
//                                   materialTapTargetSize:
//                                       MaterialTapTargetSize.shrinkWrap,
//                                   visualDensity: const VisualDensity(
//                                     horizontal: -4,
//                                     vertical: -4,
//                                   ),
//                                   onChanged: (value) {
//                                     setState(() {
//                                       selectedItem = value!;
//                                     });
//                                   },
//                                 ),
//                               ),
//                               const SizedBox(width: 2), // very small gap
//                               Text(
//                                 item,
//                                 style: const TextStyle(fontSize: 13 , fontWeight: FontWeight.w600),
//                               ),
//                             ],
//                           ),
//                         ),
//                       );
//                     },
//                   )
//                 : SingleChildScrollView(
//                     scrollDirection: Axis.horizontal,
//                     child: Row(
//                       children: items.map((item) {
//                         return InkWell(
//                           onTap: () {
//                             setState(() {
//                               selectedItem = item;
//                             });
//                           },
//                           child: Row(
//                             mainAxisSize: MainAxisSize.min,
//                             children: [
//                               Transform.scale(
//                                 scale: 0.80,
//                                 child: Radio<String>(
//                                   value: item,
//                                   groupValue: selectedItem,
//                                   materialTapTargetSize:
//                                       MaterialTapTargetSize.shrinkWrap,
//                                   visualDensity: const VisualDensity(
//                                     horizontal: -4,
//                                     vertical: -4,
//                                   ),
//                                   onChanged: (value) {
//                                     setState(() {
//                                       selectedItem = value!;
//                                     });
//                                   },
//                                 ),
//                               ),
                             
//                               Text(
//                                 item,
//                                style: const TextStyle(fontSize: 13 , fontWeight: FontWeight.w600),
//                               ),
//                               const SizedBox(width: 15),
//                             ],
//                           ),
//                         );
//                       }).toList(),
//                     ),
//                   ),
//           ),
//         ],
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:homes/View/due_entry_due_collection_folder/due_entry/widgets/due_entry_form/form_controllers.dart';

class FormLeftSection extends StatefulWidget {
  final double screenwidth;
  final DueEntryFormControllers controllers;

  const FormLeftSection({
    super.key,
    required this.screenwidth,
    required this.controllers,
  });

  @override
  State<FormLeftSection> createState() => _FormLeftSectionState();
}

class _FormLeftSectionState extends State<FormLeftSection> {
  final List<Map<String, dynamic>> items = [
    {
      'itemName': 'BOOKING',
      'billType': 'B',
    },
    {
      'itemName': 'REGISTRATION',
      'billType': 'R',
    },
    {
      'itemName': 'IP',
      'billType': 'I',
    },
    {
      'itemName': 'OP',
      'billType': 'O',
    },
    {
      'itemName': 'PHARMACY',
      'billType': 'P',
    },
  ];

  // void selectItem(Map<String, dynamic> item) {
  //   widget.controllers.selectedBillType.value = item['billType'];
  //   debugPrint('Selected Item: ${item['itemName']}');
  // }
  void selectItem(Map<String, dynamic> item) {
  // Don't clear if same item is already selected
  if (widget.controllers.selectedBillType.value == item['billType']) {
    return;
  }

  widget.controllers.selectedBillType.value = item['billType'];

  // Clear fields when section changes
  widget.controllers.recNoController.clear();
  widget.controllers.amountController.clear();
  widget.controllers.dueController.clear();
  widget.controllers.dueAmountInWords?.value = '';
  debugPrint('Selected Item: ${item['itemName']}');
}

  @override
  Widget build(BuildContext context) {
    final isDesktop = widget.screenwidth > 600;

    return Container(
      height: isDesktop ? 285 : 60,
      width: isDesktop ? 200 : double.infinity,
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        border: isDesktop
            ? const Border(
                right: BorderSide(
                  width: 1,
                  color: Colors.black26,
                ),
              )
            : const Border(
                bottom: BorderSide(
                  width: 1,
                  color: Colors.black26,
                ),
              ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(
              left: 4,
              top: 3,
              bottom: 6,
            ),
            child: Text(
              'Section',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: Colors.blueGrey.shade700,
                letterSpacing: 0.5,
              ),
            ),
          ),
          Expanded(
            child: ValueListenableBuilder<String>(
              valueListenable: widget.controllers.selectedBillType,
              builder: (context, selectedBillType, child) {
                return isDesktop
                    ? ListView.builder(
                        padding: EdgeInsets.zero,
                        itemCount: items.length,
                        itemBuilder: (context, index) {
                          final item = items[index];

                          return InkWell(
                            onTap: () => selectItem(item),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 6,
                                vertical: 3,
                              ),
                              child: Row(
                                children: [
                                  Transform.scale(
                                    scale: 0.80,
                                    child: Radio<String>(
                                      value: item['billType'],
                                      groupValue: selectedBillType,
                                      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                      visualDensity: const VisualDensity(
                                        horizontal: -4,
                                        vertical: -4,
                                      ),
                                      onChanged: (_) => selectItem(item),
                                    ),
                                  ),
                                  const SizedBox(width: 2),
                                  Text(
                                    item['itemName'],
                                    style: const TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      )
                    : SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: items.map((item) {
                            return InkWell(
                              onTap: () => selectItem(item),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Transform.scale(
                                    scale: 0.80,
                                    child: Radio<String>(
                                      value: item['billType'],
                                      groupValue: selectedBillType,
                                      materialTapTargetSize:
                                          MaterialTapTargetSize.shrinkWrap,
                                      visualDensity: const VisualDensity(
                                        horizontal: -4,
                                        vertical: -4,
                                      ),
                                      onChanged: (_) => selectItem(item),
                                    ),
                                  ),
                                  Text(
                                    item['itemName'],
                                    style: const TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  const SizedBox(width: 15),
                                ],
                              ),
                            );
                          }).toList(),
                        ),
                      );
              },
            ),
          ),
        ],
      ),
    );
  }
}