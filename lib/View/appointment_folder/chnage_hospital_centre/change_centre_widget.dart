import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/Buttons/Custom_Button.dart';
import 'package:homes/Global_Widgets/blink_any_widgets/blink_widget.dart';
import 'package:homes/View/appointment_folder/chnage_hospital_centre/image_viewer.dart';
import 'package:homes/constants/color_consts.dart';

class ChangeCenterWidget extends StatefulWidget {
  final bool showChooseOption;
  final String hospitalName;
  final String address;
  final VoidCallback? changeCentrePressed;
  final bool isSelected;
  final String imageUrl;
  final VoidCallback? onSelectRadio;
  const ChangeCenterWidget({
    super.key,
    required this.showChooseOption,
    required this.hospitalName,
    required this.address,
    this.changeCentrePressed,
    required this.isSelected,
    required this.imageUrl,
    required this.onSelectRadio,
  });

  @override
  State<ChangeCenterWidget> createState() => _ChangeCenterWidgetState();
}

class _ChangeCenterWidgetState extends State<ChangeCenterWidget> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 2, bottom: 4),
      child: Container(
        height: 45,
        width: double.infinity,
        padding: const EdgeInsets.only(
          left: 2,
          right: 4,
          top: 1,
          bottom: 1,
        ),
        decoration: BoxDecoration(
          border: Border.all(width: 1, color: Colors.black26),
          color: Colors.pink.shade50,
        ),
        child: Row(
          children: [
            imageViewer(imageUrl: widget.imageUrl),

            const SizedBox(width: 5),

            Expanded(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.hospitalName,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      widget.address,
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        color: Colors.grey.shade700,
                        fontSize: 10,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(width: 5),

            /// RIGHT SIDE WIDGET
            widget.showChooseOption
                ? Radio<int>(
                    value: widget.isSelected ? 1 : 0,
                    groupValue: 1,
                    onChanged: (_) {
                      if (widget.onSelectRadio != null) {
                        widget.onSelectRadio!();
                      }
                    },
                  )
                : SizedBox(
                    height: 25,
                    child: BlinkingWidget(
                      child: CustomButton(
                        onPressed: () {
                          if (widget.changeCentrePressed != null) {
                            widget.changeCentrePressed!();
                          }
                        },
                        icon: Icons.arrow_drop_down,
                        text: 'Change Centre',
                        backgroundColor:
                            Colors.blue.shade300.withValues(alpha: 0.2),
                        borderColor: Colors.blueGrey,
                        borderWidth: 0.3,
                        textColor: ColorConstants.brightRed,
                        fontSize: 11.4,
                        fontWeight: FontWeight.bold,
                        iconSize: 25,
                        padding: const EdgeInsets.only(
                          left: 4,
                          right: 4,
                          bottom: 10,
                          top: 2,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(3),
                        ),
                      ),
                    ),
                  ),
          ],
        ),
      ),
    );
  }
}
