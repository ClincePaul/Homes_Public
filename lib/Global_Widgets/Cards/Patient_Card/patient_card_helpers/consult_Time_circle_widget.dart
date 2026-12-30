
import 'package:flutter/material.dart';
import 'package:homes/constants/color_consts.dart';

class TimeCircleWidget extends StatelessWidget {
  final String time;
  final int count;
  final double screenWidth;
  final String? tokencolor;

  const TimeCircleWidget({
    super.key,
    required this.time,
    required this.count,
    required this.screenWidth,
    this.tokencolor
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        // Main Circle
        Center(
          child: Container(
            width: screenWidth > 600 ? 67 : 60,
            height: screenWidth > 600 ? 67 : 60,
            alignment: Alignment.center,
            decoration:BoxDecoration(
              shape: BoxShape.circle,
              color: ColorConstants().hexToColor(tokencolor ?? "#0D47A1", context),
            ),
            child: Text(
              time,
              style: TextStyle(
                color: Colors.white,
                fontSize: screenWidth > 600 ? 13 : 11.5,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),

        // Top-right badge
        Positioned(
          top: -8,
          right: 3,
          child: Container(
            width: screenWidth > 600 ? 28 : 24,
            height: screenWidth > 600 ? 28 : 24,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: ColorConstants().hexToColor(tokencolor ?? "#E57373", context),
                border: Border.all(
        color: Colors.white,
        width: 2,
      ),
            ),
            
            child: Text(
              '$count',
              style: TextStyle(
                color: Colors.white,
                fontSize: screenWidth > 600 ? 12.5 : 10,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
