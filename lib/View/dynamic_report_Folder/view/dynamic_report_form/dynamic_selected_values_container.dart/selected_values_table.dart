// import 'package:flutter/material.dart';
// import 'package:homes/utils/date_converters/Date_Converter.dart';

// class DynamicSelectedValuesTable extends StatelessWidget {
//   final Map<String, dynamic> sectionData;

//   const DynamicSelectedValuesTable({
//     super.key,
//     required this.sectionData,
//   });

//   bool _isDate(String value) {
//     final regex1 = RegExp(r'^\d{2}/\d{2}/\d{4}$');
//     final regex2 = RegExp(r'^\d{4}-\d{2}-\d{2}$');
//     return regex1.hasMatch(value) || regex2.hasMatch(value);
//   }

//   @override
//   Widget build(BuildContext context) {
//     final sectionName = sectionData['sectionName'] ?? '';

//     final bool isDisplayOrder =
//         sectionName.toString().toLowerCase() == 'display order';

//     /// ❌ IMPORTANT FIX: hide stepper keys completely
//     final entries = sectionData.entries
//         .where((e) =>
//             e.key != 'sectionName' &&
//             !e.key.startsWith('stepper'))
//         .toList();

//     return Container(
//       margin: const EdgeInsets.only(right: 6),
//       padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
//       decoration: BoxDecoration(
//         color: isDisplayOrder ? Colors.yellow.shade50 : Colors.white,
//         border: Border.all(
//           color: isDisplayOrder
//               ? Colors.orange.shade300
//               : Colors.blueGrey.shade200,
//         ),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           /// SECTION NAME
//           Text(
//             sectionName,
//             style: TextStyle(
//               fontSize: 10.3,
//               fontWeight: FontWeight.w600,
//               color: isDisplayOrder
//                   ? Colors.orange.shade800
//                   : Colors.blue,
//             ),
//           ),

//           Wrap(
//             spacing: 6,
//             runSpacing: 2,
//             children: entries.map((entry) {
//               final key = entry.key;
//               final value = entry.value;

//               String displayValue = value.toString();

//               final bool isDate = _isDate(displayValue);

//               /// get stepper for this field
//               final stepperValue = sectionData['stepper$key'];

//               /// format date
//               if (isDate) {
//                 try {
//                   final parsedDate = DateTime.parse(displayValue);
//                   displayValue = formatDateToDDMMYYYY(parsedDate);
//                 } catch (_) {}
//               }

//               return RichText(
//                 text: TextSpan(
//                   children: [
//                     /// LABEL
//                     TextSpan(
//                       text: "$key : ",
//                       style: const TextStyle(
//                         fontSize: 10.5,
//                         color: Colors.blueGrey,
//                         fontWeight: FontWeight.w500,
//                       ),
//                     ),

//                     /// VALUE
//                     TextSpan(
//                       text: displayValue,
//                       style: TextStyle(
//                         fontSize: isDate ? 11 : 12,
//                         fontWeight: FontWeight.bold,
//                         color: isDate
//                             ? const Color.fromARGB(255, 21, 145, 25)
//                             : Colors.black87,
//                       ),
//                     ),

//                     /// STEP DISPLAY (ONLY HERE)
//                     if (stepperValue != null)...[
//                         const TextSpan(
//                         text: "- displayed as : ",
//                         style: TextStyle(
//                            fontSize: 10.5,
//                         color: Colors.blueGrey,
//                         fontWeight: FontWeight.w500,
//                         ),
//                       ),
//                       TextSpan(
//                         text: "$stepperValue",
//                         style: const TextStyle(
//                           fontSize: 12.5,
//                           fontWeight: FontWeight.bold,
//                           color: Colors.red,
//                         ),
//                       ),
//                     ],
//                     /// COMMA
//                     const TextSpan(
//                       text: " , ",
//                       style: TextStyle(
//                         fontSize: 11,
//                         color: Colors.blueGrey,
//                       ),
//                     ),
//                   ],
//                 ),
//               );
//             }).toList(),
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:homes/utils/date_converters/Date_Converter.dart';

class DynamicSelectedValuesTable extends StatelessWidget {
  final Map<String, dynamic> sectionData;

  const DynamicSelectedValuesTable({
    super.key,
    required this.sectionData,
  });

  bool _isDate(String value) {
    final regex1 = RegExp(r'^\d{2}/\d{2}/\d{4}$');
    final regex2 = RegExp(r'^\d{4}-\d{2}-\d{2}$');
    return regex1.hasMatch(value) || regex2.hasMatch(value);
  }

  @override
  Widget build(BuildContext context) {
    final sectionName = sectionData['sectionName'] ?? '';

    final bool isDisplayOrder =
        sectionName.toString().toLowerCase() == 'display order';

    /// STEP VALUE (ONLY ONCE)
    int? stepper;
    sectionData.forEach((key, value) {
      if (key.startsWith('stepper')) {
        stepper = value;
      }
    });

    /// REMOVE META KEYS
    final ignoreKeys = {
      'sectionName',
      'hosureportdetail',
      'displayvalue',
      'labelText',
    };

    final fields = sectionData.entries.where((e) {
      return !ignoreKeys.contains(e.key) && !e.key.startsWith('stepper');
    }).toList();

    return Container(
      margin: const EdgeInsets.only(right: 6),
      padding: const EdgeInsets.only(left: 5, right: 5, bottom: 2),
      decoration: BoxDecoration(
        color: isDisplayOrder ? Colors.yellow.shade50 : Colors.white,
        border: Border.all(
          color: isDisplayOrder
              ? Colors.orange.shade300
              : Colors.blueGrey.shade200,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// SECTION NAME
          Text(
            sectionName,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.bold,
              color: isDisplayOrder ? Colors.orange : Colors.blue,
            ),
          ),

          const SizedBox(height: 1),

          /// ONLY ONE FIELD VALUE DISPLAY
          if (fields.isNotEmpty)
            Builder(
              builder: (_) {
                final field = fields.first;
                final label = sectionData['labelText'] ?? field.key;
                final rawValue = field.value.toString();
                String value = rawValue;
                if (_isDate(value)) {
                  try {
                    final parsed = DateTime.parse(value);
                    value = formatDateToDDMMYYYY(parsed);
                  } catch (_) {}
                }

                return Row(
                  children: [
                    Text(
                      "$label : ",
                      style: const TextStyle(
                        fontSize: 11,
                        color: Colors.blueGrey,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      value,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    if (stepper != null) ...[
                      const SizedBox(width: 6),
                      const Text(
                        "order:",
                        style: TextStyle(
                          fontSize: 10,
                          color: Colors.grey,
                        ),
                      ),
                      Text(
                        "$stepper",
                        style: const TextStyle(
                          fontSize: 11,
                          color: Colors.red,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ],
                );
              },
            ),
        ],
      ),
    );
  }
}
