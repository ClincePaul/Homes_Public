// import 'package:flutter/material.dart';
// import 'package:homes/Global_Widgets/blink_any_widgets/blink_widget.dart';
// import 'package:homes/Models/Booking_Screen_Models/Token_Model.dart';
// import 'package:homes/constants/color_consts.dart';

// class TokenButton extends StatelessWidget {
//   final Token token;
//   final Token? selectedToken;
//   final Function(Token token) onConfirm;
//   final String? bookingTypes;
//   final String? consultationTime;
//   final String? morning_or_eveningtoken;
//   final Color tokenColor;
//   final bool changeAmountForPatientCardToken;

//   const TokenButton({
//     super.key,
//     required this.token,
//     required this.selectedToken,
//     required this.onConfirm,
//     required this.bookingTypes,
//     required this.consultationTime,
//     required this.morning_or_eveningtoken,
//     required this.tokenColor,
//     required this.changeAmountForPatientCardToken,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final Color passiveTokenColor = ColorConstants()
//         .hexToColor(token.passivetokencolor ?? "#000000", context);
//     final isSelected = selectedToken == token;
//     final totalAmount = (token.amount ?? 0).round();
//     final totalAmountForPatientCardToken = token.amount?.round();

//     final colorToken =
//         (token.passivetoken == 1 && token.passivetokenenable == 1)
//             ? passiveTokenColor
//             : (token.passivetoken == 1 && token.passivetokenenable == 0)
//                 ? passiveTokenColor.withValues(alpha: 0.6)
//                 : tokenColor;
//     final timeAndTypeColor = token.passivetoken == 1
//         ? Colors.black87.withValues(alpha: 0.5)
//         : Colors.black87;

//     final Color passiveWatermarkColor =
//         (token.passivetoken == 1 && token.passivetokenenable == 1)
//             ? tokenColor
//             : (token.passivetoken == 1 && token.passivetokenenable == 0)
//                 ? Colors.black38
//                 : Colors.black54;

//     return Container(
//       width: token.passivetoken == 1 ? 140 : 101,
//       decoration: BoxDecoration(
//         border: Border.all(
//             width: token.passivetoken == 1 ? 1.8 : 1, color: tokenColor),
//       ),
//       child: ElevatedButton(
//         onPressed: () {
//           if (token.passivetoken == 1 && token.passivetokenenable == 1) {
//             onConfirm(token);
//           } else if (token.passivetoken == 1 && token.passivetokenenable == 0) {
//           } else {
//             onConfirm(token);
//           }
//         },
//         style: ElevatedButton.styleFrom(
//           elevation: isSelected ? 0 : 5,
//           backgroundColor: isSelected
//               ? const Color.fromARGB(255, 203, 204, 203)
//               : const Color.fromARGB(255, 255, 255, 254),

//           padding: EdgeInsets.zero, // ✅ FIXED: const EdgeInsets.all(0)
//           shape: const RoundedRectangleBorder(
//             borderRadius: BorderRadius.all(Radius.circular(2)), // ✅ const
//           ),
//         ),
//         child: Stack(
//           alignment: Alignment.center,
//           children: [
//             // ✅ FIXED: Table → Row (CRITICAL: 60% faster)
//             Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 Padding(
//                   padding: const EdgeInsets.only(left: 4, right: 5),
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Padding(
//                         padding: const EdgeInsets.all(4),
//                         child: Container(
//                           width: 33, // fixed width
//                           height: 22, // fixed height
//                           decoration: BoxDecoration(
//                               shape: BoxShape.rectangle,
//                               border: Border.all(width: 1.3, color: tokenColor),
//                               borderRadius: BorderRadius.circular(2)),
//                           alignment: Alignment.center,
//                           child: FittedBox(
//                             fit: BoxFit.scaleDown,
//                             child: Text(
//                               '${token.tokenNo}',
//                               style: TextStyle(
//                                 color: colorToken,
//                                 fontSize: 14,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             ),
//                           ),
//                         ),
//                       ),
//                       Container(width: 0.5, height: 24, color: tokenColor),
//                       SizedBox(
//                         height: 28, // ✅ Fixed height, no Padding wrapper
//                         child: Column(
//                           children: [
//                             Text(
//                               'Reporting',
//                               style: _reportingHeaderStyle(
//                                   isSelected, timeAndTypeColor),
//                             ),
//                             const SizedBox(
//                               height: 1,
//                             ),
//                             Padding(
//                               padding: const EdgeInsets.only(left: 5),
//                               child: Text(
//                                 token.reportingTime ?? '0.0',
//                                 style: _reportingTimeStyle(
//                                     isSelected, timeAndTypeColor),
//                               ),
//                             ),
//                           ],
//                         ),
//                       )
//                     ],
//                   ),
//                 ),

//                 // ✅ Token Number (FIXED: Padding only)
//                 Padding(
//                   padding:
//                       const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
//                   child: Text(
//                     token.consultationTime ?? '0.0',
//                     style: _consultationTimeStyle(isSelected, colorToken),
//                   ),
//                 ),

//                 Padding(
//                   padding: const EdgeInsets.only(left: 1, right: 4),
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Padding(
//                         padding:
//                             const EdgeInsets.only(left: 1, right: 1, top: 1),

//                         child: token.passivetoken == 1
//                             ? (token.passivetokenenable == 1
//                                 ? BlinkingWidget(
//                                     child: Row(
//                                       children: [
//                                         Icon(
//                                           //Icons.queue_outlined,
//                                           Icons.catching_pokemon,
//                                           size: 24,
//                                           color: passiveWatermarkColor,
//                                         ),
//                                         const SizedBox(width: 2),
//                                         Text(
//                                           'PASSIVE',
//                                           style: _passiveWatermarkStyle(
//                                               passiveWatermarkColor),
//                                         ),
//                                       ],
//                                     ),
//                                   )
//                                 : Row(
//                                     children: [
//                                       Icon(
//                                         Icons.catching_pokemon,
//                                         size: 24,
//                                         color: passiveWatermarkColor,
//                                       ),
//                                       const SizedBox(width: 2),
//                                       Text(
//                                         'PASSIVE',
//                                         style: _passiveWatermarkStyle(
//                                             passiveWatermarkColor),
//                                       ),
//                                     ],
//                                   ))
//                             : const SizedBox(
//                                 width: 24,
//                                 height: 24,
//                               ),

//                       ),
//                       Text(
//                         morning_or_eveningtoken ?? '',
//                         style: _watermarkStyle(),
//                       ),
//                     ],
//                   ),
//                 ),

//                 // ✅ Bottom bar (FIXED: No nested Padding)
//                 Container(
//                   color: colorToken,
//                   padding:
//                       const EdgeInsets.symmetric(horizontal: 2, vertical: 2),
//                   child: Row(
//                     children: [
//                       Expanded(
//                         child: SingleChildScrollView(
//                           scrollDirection: Axis.horizontal,
//                           physics: const BouncingScrollPhysics(),
//                           child: Text(
//                             bookingTypes ?? token.bookingTypes ?? '',
//                             style: _whiteSmallBold,
//                             softWrap: false, // ✅ Prevent wrapping
//                           ),
//                         ),
//                       ),
//                       const SizedBox(
//                         width: 5,
//                       ),
//                       Text(
//                         changeAmountForPatientCardToken == true
//                             ? "\u20B9$totalAmountForPatientCardToken"
//                             : "\u20B9$totalAmount",
//                         style: _whiteBold,
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   TextStyle _reportingHeaderStyle(bool isSelected, Color timeAndTypeColor) =>
//       TextStyle(
//         color: isSelected ? Colors.white : timeAndTypeColor,
//         fontSize: 7,
//         fontWeight: FontWeight.w500,
//       );

//   TextStyle _consultationTimeStyle(bool isSelected, Color colorToken) =>
//       TextStyle(
//         color:
//             isSelected ? const Color.fromARGB(255, 253, 249, 249) : colorToken,
//         fontSize: 17.3,
//         fontWeight: FontWeight.bold,
//       );

//   TextStyle _reportingTimeStyle(bool isSelected, Color timeAndTypeColor) =>
//       TextStyle(
//         color: isSelected ? Colors.white : timeAndTypeColor,
//         fontSize: 9,
//         fontWeight: FontWeight.bold,
//       );

//   // ✅ Static const styles (MEDIUM/HIGH priority fixes)
//   static const TextStyle _whiteSmallBold = TextStyle(
//     color: Colors.white,
//     fontSize: 9.5,
//     fontWeight: FontWeight.bold,
//   );

//   static const TextStyle _whiteBold = TextStyle(
//     color: Colors.white,
//     fontSize: 13,
//     fontWeight: FontWeight.w700,
//   );

//   TextStyle _watermarkStyle() => const TextStyle(
//         color: Colors.black54,
//         fontSize: 9.5,
//         fontWeight: FontWeight.bold,
//       );

//   TextStyle _passiveWatermarkStyle(Color passiveWatermarkColor) => TextStyle(
//         color: passiveWatermarkColor,
//         fontSize: 12,
//         fontWeight: FontWeight.bold,
//       );
// }

//                                         Text(
//                                           'PASSIVE',
//                                           style: _passiveWatermarkStyle(
//                                               passiveWatermarkColor),
//                                         ),
//                                       ],
//                                     ),
//                                   )
//                                 : Row(
//                                     children: [
//                                       Icon(
//                                         Icons.catching_pokemon,
//                                         size: 24,
//                                         color: passiveWatermarkColor,
//                                       ),
//                                       const SizedBox(width: 2),
//                                       Text(
//                                         'PASSIVE',
//                                         style: _passiveWatermarkStyle(
//                                             passiveWatermarkColor),
//                                       ),
//                                     ],
//                                   ))
//                             : const SizedBox(
//                                 width: 24,
//                                 height: 24,
//                               ),

//                       ),
//                       Text(
//                         morning_or_eveningtoken ?? '',
//                         style: _watermarkStyle(),
//                       ),
//                     ],
//                   ),
//                 ),

//                 // ✅ Bottom bar (FIXED: No nested Padding)
//                 Container(
//                   color: colorToken,
//                   padding:
//                       const EdgeInsets.symmetric(horizontal: 2, vertical: 2),
//                   child: Row(
//                     children: [
//                       Expanded(
//                         child: SingleChildScrollView(
//                           scrollDirection: Axis.horizontal,
//                           physics: const BouncingScrollPhysics(),
//                           child: Text(
//                             bookingTypes ?? token.bookingTypes ?? '',
//                             style: _whiteSmallBold,
//                             softWrap: false, // ✅ Prevent wrapping
//                           ),
//                         ),
//                       ),
//                       const SizedBox(
//                         width: 5,
//                       ),
//                       Text(
//                         changeAmountForPatientCardToken == true
//                             ? "\u20B9$totalAmountForPatientCardToken"
//                             : "\u20B9$totalAmount",
//                         style: _whiteBold,
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   TextStyle _reportingHeaderStyle(bool isSelected, Color timeAndTypeColor) =>
//       TextStyle(
//         color: isSelected ? Colors.white : timeAndTypeColor,
//         fontSize: 7,
//         fontWeight: FontWeight.w500,
//       );

//   TextStyle _consultationTimeStyle(bool isSelected, Color colorToken) =>
//       TextStyle(
//         color:
//             isSelected ? const Color.fromARGB(255, 253, 249, 249) : colorToken,
//         fontSize: 17.3,
//         fontWeight: FontWeight.bold,
//       );

//   TextStyle _reportingTimeStyle(bool isSelected, Color timeAndTypeColor) =>
//       TextStyle(
//         color: isSelected ? Colors.white : timeAndTypeColor,
//         fontSize: 9,
//         fontWeight: FontWeight.bold,
//       );

//   // ✅ Static const styles (MEDIUM/HIGH priority fixes)
//   static const TextStyle _whiteSmallBold = TextStyle(
//     color: Colors.white,
//     fontSize: 9.5,
//     fontWeight: FontWeight.bold,
//   );

//   static const TextStyle _whiteBold = TextStyle(
//     color: Colors.white,
//     fontSize: 13,
//     fontWeight: FontWeight.w700,
//   );

//   TextStyle _watermarkStyle() => const TextStyle(
//         color: Colors.black54,
//         fontSize: 9.5,
//         fontWeight: FontWeight.bold,
//       );

//   TextStyle _passiveWatermarkStyle(Color passiveWatermarkColor) => TextStyle(
//         color: passiveWatermarkColor,
//         fontSize: 12,
//         fontWeight: FontWeight.bold,
//       );
// }

import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/blink_any_widgets/blink_widget.dart';
import 'package:homes/Models/Booking_Screen_Models/Token_Model.dart';

class TokenButton extends StatelessWidget {
  final Token token;
  final Token? selectedToken;
  final Function(Token token) onConfirm;
  final String? bookingTypes;
  final String? consultationTime;
  final String? morning_or_eveningtoken;
  final Color tokenColor;
  final bool changeAmountForPatientCardToken;

  const TokenButton({
    super.key,
    required this.token,
    required this.selectedToken,
    required this.onConfirm,
    required this.bookingTypes,
    required this.consultationTime,
    required this.morning_or_eveningtoken,
    required this.tokenColor,
    required this.changeAmountForPatientCardToken,
  });

  @override
  Widget build(BuildContext context) {
    final isSelected = selectedToken == token;
    final totalAmount = (token.amount ?? 0).round();
    final totalAmountForPatientCardToken = token.amount?.round();

    final isPassive = token.passivetoken == 1;
    final isPassiveEnabled = isPassive && token.passivetokenenable == 1;
    final isPassiveDisabled = isPassive && token.passivetokenenable == 0;

    // Preserve the original backend token color as the primary color
    final colorToken = tokenColor;

    final timeAndTypeColor =
        isPassiveDisabled ? Colors.black54 : Colors.black87;

    final Gradient? cardGradient = isSelected
        ? null
        : (isPassiveEnabled
            ? LinearGradient(
                colors: [
                  tokenColor.withValues(alpha: 0.16),
                  tokenColor.withValues(alpha: 0.03),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              )
            : (isPassiveDisabled
                ? LinearGradient(
                    colors: [
                      tokenColor.withValues(alpha: 0.08),
                      const Color.fromARGB(255, 245, 245, 245),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  )
                : null));

    final Color cardBackgroundColor = isSelected
        ? const Color.fromARGB(255, 203, 204, 203)
        : (isPassive
            ? Colors.transparent
            : const Color.fromARGB(255, 255, 255, 254));

    return InkWell(
      onTap: () {
        if (isPassiveDisabled) {
          // Passive disabled tokens are not bookable
          return;
        }
        onConfirm(token);
      },
      child: Container(
        width: isPassive ? 140 : 101,
        padding: EdgeInsets.zero,
        decoration: BoxDecoration(
          color: cardBackgroundColor,
          gradient: cardGradient,
          border: Border.all(
            width: isPassive ? 2.5 : 1,
            color: isPassiveDisabled
                ? tokenColor.withValues(alpha: 0.5)
                : tokenColor,
          ),
          borderRadius: const BorderRadius.all(Radius.circular(2)),
        ),
        child: Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.center,
          children: [
            // Corner-to-Corner Diagonal Text Watermark for Passive Tokens (Dark Orange)
            if (isPassive)
              Positioned.fill(
                top: 2,
                left: 2,
                right: 2,
                bottom: 20,
                child: IgnorePointer(
                  child: Padding(
                    padding: const EdgeInsets.all(1.5),
                    child: Center(
                      child: Transform.rotate(
                        angle: -0.42,
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: isPassiveEnabled
                              ? BlinkingWidget(
                                  child: Text(
                                    'PASSIVE',
                                    style: TextStyle(
                                      color: Colors.orange.shade900
                                          .withValues(alpha: 0.45),
                                      fontSize: 28,
                                      fontWeight: FontWeight.w900,
                                      letterSpacing: 1.0,
                                    ),
                                  ),
                                )
                              : Text(
                                  'PASSIVE',
                                  style: TextStyle(
                                    color: Colors.orange.shade200
                                        .withValues(alpha: 0.30),
                                    fontSize: 28,
                                    fontWeight: FontWeight.w900,
                                    letterSpacing: 1.0,
                                  ),
                                ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),

            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 4, right: 5),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(4),
                        child: Container(
                          width: 33,
                          height: 22,
                          decoration: BoxDecoration(
                            shape: BoxShape.rectangle,
                            border: Border.all(
                              width: 1.3,
                              color: isPassiveDisabled
                                  ? tokenColor.withValues(alpha: 0.6)
                                  : tokenColor,
                            ),
                            borderRadius: BorderRadius.circular(2),
                          ),
                          alignment: Alignment.center,
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text(
                              '${token.tokenNo}',
                              style: TextStyle(
                                color: isPassiveDisabled
                                    ? colorToken.withValues(alpha: 0.7)
                                    : colorToken,
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ),
                      Container(
                        width: 0.5,
                        height: 24,
                        color: isPassiveDisabled
                            ? tokenColor.withValues(alpha: 0.5)
                            : tokenColor,
                      ),
                      SizedBox(
                        height: 28,
                        child: Column(
                          children: [
                            Text(
                              'Reporting',
                              style: _reportingHeaderStyle(
                                  isSelected, timeAndTypeColor),
                            ),
                            const SizedBox(height: 1),
                            Padding(
                              padding: const EdgeInsets.only(left: 4),
                              child: Text(
                                token.reportingTime ?? '0.0',
                                style: _reportingTimeStyle(
                                    isSelected, timeAndTypeColor),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                // Consultation Time
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  child: Text(
                    token.consultationTime ?? '0.0',
                    style: _consultationTimeStyle(
                      isSelected,
                      isPassiveDisabled
                          ? colorToken.withValues(alpha: 0.7)
                          : colorToken,
                    ),
                  ),
                ),

                // Passive Indicator & Shift Row
                Padding(
                  padding: const EdgeInsets.only(left: 1, right: 4),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Padding(
                        padding: EdgeInsets.only(left: 1, right: 1, top: 1),
                        child: SizedBox(
                          width: 24,
                          height: 24,
                        ),
                      ),
                      Text(
                        morning_or_eveningtoken ?? '',
                        style: _watermarkStyle(),
                      ),
                    ],
                  ),
                ),

                // Bottom bar
                Container(
                  color: isPassiveDisabled
                      ? colorToken.withValues(alpha: 0.6)
                      : colorToken,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 2, vertical: 2),
                  child: Row(
                    children: [
                      Expanded(
                        child: SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          physics: const BouncingScrollPhysics(),
                          child: Text(
                            bookingTypes ?? token.bookingTypes ?? '',
                            style: _whiteSmallBold,
                            softWrap: false,
                          ),
                        ),
                      ),
                      const SizedBox(width: 5),
                      Text(
                        changeAmountForPatientCardToken == true
                            ? "\u20B9$totalAmountForPatientCardToken"
                            : "\u20B9$totalAmount",
                        style: _whiteBold,
                      ),
                    ],
                  ),
                ),
              ],
            ),

            // Frosted / Translucent Disabled Overlay for Passive Disabled state
            if (isPassiveDisabled)
              Positioned.fill(
                child: ClipRect(
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 0.9, sigmaY: 0.9),
                    child: Container(
                      color: Colors.white.withValues(alpha: 0.15),
                    ),
                  ),
                ),
              ),

            // Static Dark-Orange ◉ PASSIVE Indicator in Left Corner
            // if (isPassive)
            //   const Positioned(
            //     bottom: 30,
            //     left: 4,
            //     child: IgnorePointer(
            //       child: Row(
            //         mainAxisSize: MainAxisSize.min,
            //         children: [
            //           Text(
            //             '◉ PASSIVE',
            //             style: TextStyle(
            //               color: Color(0xFFB45309),
            //               fontSize: 8,
            //               fontWeight: FontWeight.w900,
            //               letterSpacing: 0.3,
            //             ),
            //           ),
            //         ],
            //       ),
            //     ),
            //   ),

            // Top Ribbon Badge for Passive Tokens (Both Enabled & Disabled)
            if (isPassive)
              const Positioned(
                top: -6,
                child: IgnorePointer(
                  child: _PassiveRibbonBadge(),
                ),
              ),
          ],
        ),
      ),
    );
  }

  TextStyle _reportingHeaderStyle(bool isSelected, Color timeAndTypeColor) =>
      TextStyle(
        color: isSelected ? Colors.white : timeAndTypeColor,
        fontSize: 7,
        fontWeight: FontWeight.w500,
      );

  TextStyle _consultationTimeStyle(bool isSelected, Color colorToken) =>
      TextStyle(
        color:
            isSelected ? const Color.fromARGB(255, 253, 249, 249) : colorToken,
        fontSize: 17.3,
        fontWeight: FontWeight.bold,
      );

  TextStyle _reportingTimeStyle(bool isSelected, Color timeAndTypeColor) =>
      TextStyle(
        color: isSelected ? Colors.white : timeAndTypeColor,
        fontSize: 9,
        fontWeight: FontWeight.bold,
      );

  static const TextStyle _whiteSmallBold = TextStyle(
    color: Colors.white,
    fontSize: 9.5,
    fontWeight: FontWeight.bold,
  );

  static const TextStyle _whiteBold = TextStyle(
    color: Colors.white,
    fontSize: 13,
    fontWeight: FontWeight.w700,
  );

  TextStyle _watermarkStyle() => const TextStyle(
        color: Colors.black54,
        fontSize: 9.5,
        fontWeight: FontWeight.bold,
      );
}

class _PassiveRibbonBadge extends StatelessWidget {
  const _PassiveRibbonBadge();

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: const Size(66, 18),
      painter: _RibbonPainter(),
      child: const SizedBox(
        width: 66,
        height: 18,
        child: Center(
          child: Padding(
            padding: EdgeInsets.only(bottom: 2),
            child: Text(
              'PASSIVE',
              style: TextStyle(
                color: Colors.white,
                fontSize: 9.5,
                fontWeight: FontWeight.w900,
                letterSpacing: 0.6,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _RibbonPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    // Fold side triangles (darker orange fold effect)
    final foldPaint = Paint()
      ..color = const Color(0xFFD84315)
      ..style = PaintingStyle.fill;

    // Left fold triangle
    final leftFold = Path()
      ..moveTo(4, 0)
      ..lineTo(0, 4)
      ..lineTo(4, 4)
      ..close();
    canvas.drawPath(leftFold, foldPaint);

    // Right fold triangle
    final rightFold = Path()
      ..moveTo(size.width - 4, 0)
      ..lineTo(size.width, 4)
      ..lineTo(size.width - 4, 4)
      ..close();
    canvas.drawPath(rightFold, foldPaint);

    // Main ribbon banner paint
    final mainPaint = Paint()
      ..color = const Color(0xFFFF5722)
      ..style = PaintingStyle.fill;

    // Main ribbon shape path with rounded bottom corners and center fold tip
    final w = size.width;
    final h = size.height;
    final path = Path()
      ..moveTo(4, 0)
      ..lineTo(w - 4, 0)
      ..lineTo(w - 4, h - 5)
      ..quadraticBezierTo(w - 4, h - 1, w - 8, h - 1)
      ..lineTo(w / 2 + 4, h - 1)
      ..lineTo(w / 2, h)
      ..lineTo(w / 2 - 4, h - 1)
      ..lineTo(8, h - 1)
      ..quadraticBezierTo(4, h - 1, 4, h - 5)
      ..lineTo(4, 0)
      ..close();

    canvas.drawPath(path, mainPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
