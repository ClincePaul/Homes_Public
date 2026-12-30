
import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/Buttons/Custom_Icon_Button.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:provider/provider.dart';

class SlideUpDialog extends StatelessWidget {
  final double width;
  final double height;

  final List<Widget> children;
  final Color? backgroundcolor;
  final VoidCallback? cancelFunction;
  final Color? borderColor;
  final double? borderWidth;

  const SlideUpDialog({
    Key? key,
   
    required this.width,
    required this.height,
    required this.children,
    this.backgroundcolor,
    this.cancelFunction,
    this.borderColor,
    this.borderWidth,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(0),
      ),
      
      backgroundColor: Colors.transparent,
      child: Stack(
        children: [
          // Main dialog content
          Container(
            width: width,
            height: height,
            decoration: BoxDecoration(
              color: backgroundcolor ?? Colors.white,
              borderRadius: BorderRadius.circular(0),
              border: Border.all(
                color: borderColor ?? Colors.transparent,
                width: borderWidth ?? 1.5,
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: children,
            ),
          ),
          // Close button
          Positioned(
            top: -2,
            right: 0,
            child: Container(
              height: 40,
              width: 38,
              decoration: BoxDecoration(
                color: Provider.of<ColorNotifier>(context).selectedColor,
                borderRadius: BorderRadius.circular(0),
              ),
              child: Center(
                child: CustomIconButton(
                  onTap: () {
                    if (cancelFunction != null) {
                      cancelFunction!();
                    } else {
                      Navigator.pop(context);
                    }
                  },
                  icon: Icons.close,
                  iconSize: 18,
                  iconColor: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
