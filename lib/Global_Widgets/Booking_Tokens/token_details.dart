import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:homes/Models/Booking_Screen_Models/Token_Model.dart' show Token;
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:homes/constants/color_consts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

// Widget tokenDetailsInBookingConfir({
//   required BuildContext context,
//   required Token token,
//   required String consultationDate,
// }) {
//   return Container(
//     decoration: BoxDecoration(
//       border: Border.all(color: Colors.grey),
//       borderRadius: BorderRadius.circular(5),
//       gradient: LinearGradient(
//         colors: [
//           Colors.grey.shade50,
//           Colors.grey.shade50,
//         ],
//         begin: Alignment.topLeft,
//         end: Alignment.bottomRight,
//       ),
//     ),
//     height: 240,
//     child: Column(
//       children: [
//         Padding(
//           padding: const EdgeInsets.only(left: 12, right: 12, top: 4),
//           child: Align(
//             alignment: Alignment.centerLeft,
//             child: Row(
//               children: [
//                 Text(
//                   '${token.bookingTypes}',
//                   style: TextStyle(
//                     fontWeight: FontWeight.bold, // Text weight
//                     color: ColorConstants().hexToColor(
//                         token.tokenColor ?? "#000000", context), // Text color
//                   ),
//                 ),
//                 const Spacer(),
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.end,
//                   children: [
//                     const Text(
//                       'Consultation Amount',
//                       style: TextStyle(
//                           fontSize: 9, color: Color.fromARGB(255, 7, 4, 151)),
//                     ),
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.start,
//                       children: [
//                         const Icon(
//                           Icons.currency_rupee,
//                           // Replace with any FontAwesome icon
//                           color: Color.fromARGB(255, 16, 117, 2),
//                           size: 16, // Icon color
//                         ),
//                         // Space between icon and text
//                         const SizedBox(
//                           width: 4,
//                         ),
//                         // Text
//                         Text(
//                           '${(token.amount ?? 0.0) + (token.totalAmount ?? 0.0)}',
//                           textAlign: TextAlign.center,
//                           style: const TextStyle(
//                               color: Color.fromARGB(255, 16, 117, 2),
//                               fontSize: 22,
//                               fontWeight: FontWeight.bold),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ),
//         const Divider(
//           thickness: 1,
//           color: Colors.grey,
//         ),
//         const SizedBox(
//           height: 2,
//         ),
//         Text(
//           token.tokenNo.toString(),
//           style: TextStyle(
//               fontWeight: FontWeight.bold,
//               color: ColorConstants()
//                   .hexToColor(token.tokenColor ?? "#000000", context),
//               fontSize: 58),
//         ),
//         const Spacer(),
//         Row(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Icon(
//               Icons.calendar_month,
//               // Replace with any FontAwesome icon
//               color: Provider.of<ColorNotifier>(context).selectedColor,
//               size: 14, // Icon color
//             ),
//             const SizedBox(
//               width: 3,
//             ),
//             const Text(
//               'Consult Date :',
//               style: TextStyle(
//                   fontSize: 9,
//                   fontWeight: FontWeight.bold,
//                   color: Color.fromARGB(255, 7, 4, 151)),
//             ),

//             // Space between icon and text
//             // Text
//             Text(
//               ' ${DateFormat('MMMM d, yyyy').format(DateTime.parse(consultationDate))}',
//               textAlign: TextAlign.center,
//               style: const TextStyle(
//                   color: Color.fromARGB(255, 0, 0, 0),
//                   fontSize: 14,
//                   fontWeight: FontWeight.bold),
//             ),
//           ],
//         ),
//         const SizedBox(
//           height: 7,
//         ),
//         Container(
//             height: 50,
//             width: double.infinity,
//             decoration: const BoxDecoration(
//               // color: Colors.amber,
//               border: Border(
//                 top: BorderSide(
//                   color: Colors.grey, // Set the color of the top border
//                   width: 1, // Set the width of the top border
//                 ),
//               ),
//             ),
//             child: Padding(
//               padding: const EdgeInsets.only(top: 2),
//               child: Row(
//                 children: [
//                   Expanded(
//                     child: SizedBox(
//                       height: 60,

//                       child: Align(
//                         alignment: Alignment.center,
//                         child: Column(
//                           children: [
//                             const Text(
//                               "Reporting Time",
//                               style: TextStyle(
//                                   color: Color.fromARGB(255, 7, 4, 151),
//                                   fontWeight: FontWeight.w500,
//                                   fontSize: 11),
//                             ),
//                             const SizedBox(
//                               height: 2,
//                             ),
//                             Row(
//                               mainAxisAlignment: MainAxisAlignment.center,
//                               children: [
//                                 Icon(
//                                   FontAwesomeIcons
//                                       .clock, // Replace with any FontAwesome icon
//                                   color: Provider.of<ColorNotifier>(context)
//                                       .selectedColor,
//                                   size: 14, // Icon color
//                                 ),
//                                 const SizedBox(width: 5),
//                                 Text(
//                                   token.reportingTime ?? '0:0',
//                                   style: const TextStyle(
//                                       fontWeight: FontWeight.w500,
//                                       color: Colors.black,
//                                       fontSize: 16),
//                                 ),
//                               ],
//                             )
//                           ],
//                         ),
//                       ),
//                       // You can specify a height if needed
//                     ),
//                   ),
//                   const VerticalDivider(
//                     color: Colors.grey, // Set the color of the divider
//                     thickness: 2, // Set the thickness of the divider
//                     width:
//                         20, // Set the width of the divider (space it occupies)
//                     indent: 5, // Add space from the top
//                     endIndent: 5, // Add space from the bottom
//                   ),
//                   Expanded(
//                     child: SizedBox(
//                       // Example color for the second container
//                       height: 50,

//                       child: Align(
//                         alignment: Alignment.center,
//                         child: Column(
//                           children: [
//                             const Text(
//                               "Consultation Time",
//                               style: TextStyle(
//                                   color: Color.fromARGB(255, 7, 4, 151),
//                                   fontWeight: FontWeight.w500,
//                                   fontSize: 11),
//                             ),
//                             const SizedBox(
//                               height: 2,
//                             ),
//                             Row(
//                               mainAxisAlignment: MainAxisAlignment.center,
//                               children: [
//                                 Icon(
//                                   FontAwesomeIcons
//                                       .clock, // Replace with any FontAwesome icon
//                                   color: Provider.of<ColorNotifier>(context)
//                                       .selectedColor,
//                                   size: 14, // Icon color
//                                 ),
//                                 const SizedBox(width: 5),
//                                 Text(
//                                   token.consultationTime ?? '0:0',
//                                   style: const TextStyle(
//                                       fontWeight: FontWeight.bold,
//                                       color: Colors.black,
//                                       fontSize: 16),
//                                 ),
//                               ],
//                             )
//                           ],
//                         ),
//                       ), // You can specify a height if needed
//                     ),
//                   ),
//                 ],
//               ),
//             )),
//       ],
//     ),
//   );
// }

Widget tokenDetailsInBookingConfir({
  required BuildContext context,
  required Token token,
  required String consultationDate,
  required bool changeAmountForPatientCardToken,
}) {
  final colorToken =
      ColorConstants().hexToColor(token.tokenColor ?? "#000000", context);
  final Color passiveTokenColor = ColorConstants().hexToColor(token.passivetokencolor ?? "#000000", context);
  final tokenColor = (token.passivetoken == 1 && token.passivetokenenable ==1)
        ? passiveTokenColor
        : (token.passivetoken == 1 && token.passivetokenenable ==0) ? passiveTokenColor.withValues(alpha: 0.4) : colorToken;

  final timeAndTypeColor = (token.passivetoken == 1 && token.passivetokenenable ==1)
      ? Colors.black87 : (token.passivetoken == 1 && token.passivetokenenable ==0) ?
       Colors.black87.withValues(alpha: 0.4) : Colors.black87;

  final timeAndTypeColorText = (token.passivetoken == 1 && token.passivetokenenable ==1)
      ? const Color.fromARGB(255, 7, 4, 151) : (token.passivetoken == 1 && token.passivetokenenable ==0)? const Color.fromARGB(255, 7, 4, 151).withValues(alpha: 0.4)
      : const Color.fromARGB(255, 7, 4, 151);
      
      final passiveTextColor = (token.passivetoken == 1 && token.passivetokenenable == 1)
      ? const Color.fromARGB(255, 17, 175, 19) : (token.passivetoken == 1 && token.passivetokenenable == 0)? Colors.black87.withValues(alpha: 0.4)
      : Colors.black87;

  return Container(
    decoration: BoxDecoration(
      border: Border.all(color: tokenColor),
      borderRadius: BorderRadius.circular(5),
      gradient: LinearGradient(
        colors: [
          Colors.grey.shade50,
          Colors.grey.shade50,
        ],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
    ),
    height: 220,
    child: Column(
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 12, right: 12, top: 8),
          child: Row(
            children: [
              Container(
                width: 55, // fixed width
                height: 32, // fixed height
                decoration: BoxDecoration(
                    shape: BoxShape.rectangle,
                    border: Border.all(width: 1.3, color: tokenColor),
                    borderRadius: BorderRadius.circular(4)),
                alignment: Alignment.center,
                child: FittedBox(
                  fit: BoxFit.scaleDown, // prevents container growth
                  child: Text(
                    '${token.tokenNo}',
                    style: TextStyle(
                      color: tokenColor,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              const Spacer(),
              Column(
                children: [
                  Text(
                    "Reporting Time",
                    style: TextStyle(
                        color: timeAndTypeColorText,
                        fontWeight: FontWeight.w500,
                        fontSize: 9),
                  ),
                  const SizedBox(
                    height: 2,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      FaIcon(
                        FontAwesomeIcons
                            .clock, // Replace with any FontAwesome icon
                        color:
                            Provider.of<ColorNotifier>(context).selectedColor,
                        size: 11, // Icon color
                      ),
                      const SizedBox(width: 5),
                      Text(
                        token.reportingTime ?? '0:0',
                        style: TextStyle(
                            fontWeight: FontWeight.w600,
                            color: timeAndTypeColor,
                            fontSize: 13),
                      ),
                    ],
                  )
                ],
              ),
            ],
          ),
        ),
        const Divider(
          thickness: 1,
          color: Color.fromARGB(255, 212, 211, 211),
        ),
        Text(
          token.consultationTime ?? '0:0',
          style: TextStyle(
              fontWeight: FontWeight.bold, color: tokenColor, fontSize: 55),
        ),
        const Spacer(),
        Row(
          children: [
            // Passive text on the left
            Expanded(
              child: Align(
                alignment: Alignment.centerLeft,
                child: Padding(
                  padding: const EdgeInsets.only(left: 6),
                  child: Text(
                    token.passivetoken == 1 ? 'Passive' : '',
                    style: TextStyle(
                      color:passiveTextColor,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),

            // Consult Date in the center
            Expanded(
              flex: 2,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.calendar_month,
                    color: timeAndTypeColorText,
                    size: 14,
                  ),
                  const SizedBox(width: 3),
                  Text(
                    'Consult Date :',
                    style: TextStyle(
                      fontSize: 9,
                      fontWeight: FontWeight.bold,
                      color: timeAndTypeColorText,
                    ),
                  ),
                  Text(
                    ' ${DateFormat('MMMM d, yyyy').format(
                      DateTime.parse(consultationDate),
                    )}',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: timeAndTypeColor,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            // Empty space on the right to keep date centered
            const Expanded(
              child: SizedBox(),
            ),
          ],
        ),
        const SizedBox(
          height: 7,
        ),
        Container(
            height: 39,
            width: double.infinity,
            decoration: BoxDecoration(
              // color: Colors.amber,
              color: tokenColor,
              border: const Border(
                top: BorderSide(
                  color: Colors.grey, // Set the color of the top border
                  width: 1, // Set the width of the top border
                ),
              ),
            ),
            child: Padding(
              padding:
                  const EdgeInsets.only(top: 2, bottom: 2, left: 8, right: 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '${token.bookingTypes}',
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, // Text weight
                        color: Colors.white, // Text color
                        fontSize: 15),
                  ),
                  const VerticalDivider(
                    thickness: 1,
                    color: Colors.white,
                  ),
                  Row(
                    children: [
                      const Icon(
                        Icons.currency_rupee,
                        // Replace with any FontAwesome icon
                        color: Colors.white,
                        size: 20, // Icon color
                      ),
                      // Space between icon and text

                      // Text
                      Text(
                        changeAmountForPatientCardToken
                            ? '${(token.amount ?? 0.0).round()}'
                            // : '${((token.amount ?? 0.0) + (token.totalAmount ?? 0.0)).round()}',
                            : '${(token.amount ?? 0.0).round()}',
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 25,
                            fontWeight: FontWeight.bold),
                      ),
                    ],
                  )
                ],
              ),
            )),
      ],
    ),
  );
}
