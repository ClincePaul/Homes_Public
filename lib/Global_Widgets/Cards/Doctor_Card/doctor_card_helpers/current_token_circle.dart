
import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/blink_any_widgets/blink_widget.dart';
import 'dart:math' as math;
import 'package:homes/constants/color_consts.dart';

// ------------------------------------------------------
// Main Blinking Wrapper (ONLY this rebuilds every second)
// ------------------------------------------------------
class CurrentTokenCircle extends StatefulWidget {
  final double radius;
  final bool isOpenToWork;
  final int currentToknNo;
  final String currentTokenColor;
  final String currentTokenStatus;

  const CurrentTokenCircle({
    super.key,
    this.radius = 25,
    this.isOpenToWork = false,
    required this.currentTokenColor,
    required this.currentTokenStatus,
    required this.currentToknNo
  });

  @override
  State<CurrentTokenCircle> createState() => _CurrentTokenCircleState();
}

class _CurrentTokenCircleState extends State<CurrentTokenCircle> {


 

  @override
  Widget build(BuildContext context) {
    return BlinkingWidget(
      child: _TokenCircleStatic(
        radius: widget.radius,
        isOpenToWork: widget.isOpenToWork,
        currentTokenColor: widget.currentTokenColor,
        currentTokenStatus: widget.currentTokenStatus,
        currentToknNo: widget.currentToknNo,
      ),
    );
  }
}

// ------------------------------------------------------
// Static Token UI (never rebuilds except opacity change)
// ------------------------------------------------------
class _TokenCircleStatic extends StatelessWidget {
  final double radius;
  final bool isOpenToWork;
  final int currentToknNo;
  final String currentTokenColor;
  final String currentTokenStatus;

  const _TokenCircleStatic({
    required this.radius,
    required this.isOpenToWork,
    required this.currentTokenColor,
    required this.currentTokenStatus,
    required this.currentToknNo
  });

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: Container(
        width: radius * 2,
        height: radius * 2,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color:ColorConstants().hexToColor(currentTokenColor, context),
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            CircleAvatar(
              radius: radius * 0.68,
              backgroundColor: ColorConstants().hexToColor(currentTokenColor, context),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    currentToknNo.toString(),
                    style: const TextStyle(
                      fontSize: 18,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      height: 1.3,
                      letterSpacing: 0
                    ),
                  ),
                 const Text(
                    'token',
                    style: TextStyle(
                      fontSize: 8,
                      color: Colors.white,
                      height: 1,
                    ),
                  ),
                ],
              ),
            ),
            if (isOpenToWork)
              CustomPaint(
                size: Size(radius * 2, radius * 2),
                painter: CurvedTextPainter(
                  radius: radius,
                  text: currentTokenStatus,
                  ),
              ),
          ],
        ),
      ),
    );
  }
}

// ------------------------------------------------------
// Curved Text Painter (High Performance, Cached)
// ------------------------------------------------------
class CurvedTextPainter extends CustomPainter {
  final double radius;
  final String text;

  late final List<TextPainter> cachedCharacters;

  CurvedTextPainter({
    required this.radius,
    required this.text,
  }) {
    cachedCharacters = text
        .split('')
        .where((char) => char.isNotEmpty)
        .map(
          (char) => TextPainter(
            text: TextSpan(
              text: char,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 7,
                fontWeight: FontWeight.bold,
              ),
            ),
            textDirection: TextDirection.ltr,
          )..layout(),
        )
        .toList();
  }

  @override
  void paint(Canvas canvas, Size size) {  // <- ADD THIS COMPLETE METHOD
    const double startAngle = math.pi * 0.9;
    const double sweepAngle = math.pi * 1.85;

    final double textRadius = radius * 0.88;
    final double angleStep = sweepAngle / (text.length * 3);

    for (int i = 0; i < text.length; i++) {
      final double angle = startAngle + i * angleStep;

      final double x = size.width / 2 + math.cos(angle) * textRadius;
      final double y = size.height / 2 + math.sin(angle) * textRadius;

      canvas.save();
      canvas.translate(x, y);
      canvas.rotate(angle + math.pi / 2);

      final tp = cachedCharacters[i];
      tp.paint(
        canvas,
        Offset(-tp.width / 2, -tp.height / 2),
      );

      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(covariant CurvedTextPainter oldDelegate) {
    return oldDelegate.radius != radius || oldDelegate.text != text;
  }
}



// import 'dart:async';
// import 'package:flutter/material.dart';
// import 'package:homes/constants/color_consts.dart';

// // ------------------------------------------------------
// // Main Blinking Wrapper (ONLY this rebuilds every second)
// // ------------------------------------------------------
// class CurrentTokenCircle extends StatefulWidget {
//   final double radius;
//   final int currentToknNo;
//   final String currentTokenColor;

//   const CurrentTokenCircle({
//     Key? key,
//     this.radius = 25,
//     required this.currentTokenColor,
//     required this.currentToknNo,
//   }) : super(key: key);

//   @override
//   State<CurrentTokenCircle> createState() => _CurrentTokenCircleState();
// }

// class _CurrentTokenCircleState extends State<CurrentTokenCircle> {
//   bool visible = true;
//   Timer? _timer;

//   @override
//   void initState() {
//     super.initState();

//     // Auto-blink every 800 milliseconds
//     _timer = Timer.periodic(const Duration(milliseconds: 800), (_) {
//       setState(() {
//         visible = !visible;
//       });
//     });
//   }

//   @override
//   void dispose() {
//     _timer?.cancel();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Opacity(
//       opacity: visible ? 1.0 : 0,
//       child: _TokenCircleStatic(
//         radius: widget.radius,
//         currentTokenColor: widget.currentTokenColor,
//         currentToknNo: widget.currentToknNo,
//       ),
//     );
//   }
// }

// // ------------------------------------------------------
// // Static Token UI (never rebuilds except opacity change)
// // ------------------------------------------------------
// class _TokenCircleStatic extends StatelessWidget {
//   final double radius;
//   final int currentToknNo;
//   final String currentTokenColor;

//   const _TokenCircleStatic({
//     required this.radius,
//     required this.currentTokenColor,
//     required this.currentToknNo,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return RepaintBoundary(
//       child: CircleAvatar(
//         radius: radius,
//         backgroundColor: ColorConstants().hexToColor(currentTokenColor, context),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Text(
//               currentToknNo.toString(),
//               style: const TextStyle(
//                 fontSize: 14,
//                 color: Colors.white,
//                 fontWeight: FontWeight.bold,
//                 height: 1.5,
//               ),
//             ),
//             const Text(
//               'token',
//               style: TextStyle(
//                 fontSize: 8,
//                 color: Colors.white,
//                 height: 1,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
