import 'package:flutter/material.dart';
import 'package:homes/constants/color_consts.dart';
import 'package:homes/theme/base/app_fontsize.dart';
class InwardNotchContainer extends StatelessWidget {
  final String? colorHex;
  final String? text;
  final Color? textcolor;
  final double? width;
  final IconData? icon;
  final Color? iconColor;
  final double? textfontSize;
  
  const InwardNotchContainer({
    super.key,
    required this.colorHex,
    required this.text,
    required this.textcolor,
    this.width,
    this.icon,
    this.iconColor,
    this.textfontSize
  });

@override
Widget build(BuildContext context) {
  return SizedBox(
    width: width ?? 90, // Ensure the desired width is applied
    height: 13,
    child: ClipPath(
      clipper: InwardOutwardTriangleClipper(),
      child: Container(
        color: ColorConstants().hexToColor(colorHex ?? '#000000' , context),
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: Center(
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                if(icon != null)...[
                Icon(icon , size: 11, color:iconColor ?? Colors.white,),
               const SizedBox(width: 7,),
                ],
                Text(
                  text ?? '',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: textfontSize ?? FontSizes.body(context) - 2,
                    color: textcolor ?? Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}

}

class InwardOutwardTriangleClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();

    // Start at top-left
    path.moveTo(0, 0);

    // Inward notch on left
    path.lineTo(size.width * 0.08, size.height / 2);
    path.lineTo(0, size.height);

    // Bottom-right corner
    path.lineTo(size.width * 0.92, size.height);

    // Outward triangle on right
    path.lineTo(size.width, size.height / 2);
    path.lineTo(size.width * 0.92, 0);

    // Close the path
    path.lineTo(size.width * 0.08, 0);

    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
