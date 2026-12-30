
import 'package:flutter/material.dart';


//--patient cards lefyt and right side  indicator size --------------------------------------------------------------------
Widget buildIndicator(Color color) {
  return Container(
    width: 3, // Width of the thin strip
    height: 112,
    color: color,
    // margin: const EdgeInsets.only(right: 1), // Space between strips
  );
}

Widget buildleftIndicator(Color color, String consultationname, double width) {
  return Container(
    width: width, // Increased width to accommodate rotated text
    height: 112,
    color: color,
    alignment: Alignment.center,
    child: RotatedBox(
      quarterTurns: 3, // Rotate 270 degrees counter-clockwise
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Padding(
          padding: const EdgeInsets.only(bottom: 2),
          child: Text(
            consultationname,
            style: const TextStyle(
              color: Colors.white, // Adjust based on background
              fontSize: 9,
              fontWeight: FontWeight.bold,
              height: 0.2,
              letterSpacing: 3,
            ),
            // overflow: TextOverflow.visible,
          ),
        ),
      ),
    ),
  );
}

// table header of expandedinfo method------------------------------------------------------------------
class TableHeader extends StatelessWidget {
  final String text;
  final TextAlign align;
  final Color? textColor;

  const TableHeader(this.text, this.align, this.textColor, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: Text(
        text,
        style: TextStyle(
          fontWeight: FontWeight.w500,
          fontSize: 11,
          color: textColor ?? Colors.blueGrey.shade800,
        ),
        textAlign: align,
      ),
    );
  }
}


Widget patientblockText() {
  return const Text(
    'BLOCKED',
    style: TextStyle(
        fontWeight: FontWeight.bold, color: Color(0xFFE57373), fontSize: 20.5),
  );
}
