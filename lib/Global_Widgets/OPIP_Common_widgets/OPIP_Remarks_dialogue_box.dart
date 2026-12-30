import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/Buttons/Custom_Button.dart';
import 'package:homes/Global_Widgets/Buttons/Custom_Icon_Button.dart';
import 'package:homes/Global_Widgets/Custom_TextFields/Custom_Textfield.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:homes/theme/base/app_fontsize.dart';
import 'package:provider/provider.dart';

class RemarksDialog extends StatefulWidget {
  final TextEditingController controller;
  final VoidCallback onSave;
  final VoidCallback? onSubmited;

  const RemarksDialog({
    super.key,
    required this.controller,
    required this.onSave,
    this.onSubmited,
  });

  @override
  State<RemarksDialog> createState() => _RemarksDialogState();
}

class _RemarksDialogState extends State<RemarksDialog>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _headingAnimation;
  late Animation<Offset> _buttonAnimation;
  late Animation<Offset> _iconAnimation;
  final FocusNode opipremarksFocusnode = FocusNode();

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration:
          const Duration(milliseconds: 500), // Duration for the slide animation
      vsync: this,
    )..forward();

    _headingAnimation = Tween<Offset>(
            begin: const Offset(0, -1), end: Offset.zero)
        .animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
    _buttonAnimation = Tween<Offset>(
            begin: const Offset(1, 0), end: Offset.zero)
        .animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
    _iconAnimation = Tween<Offset>(begin: const Offset(1, 0), end: Offset.zero)
        .animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    WidgetsBinding.instance.addPostFrameCallback((_) {
      opipremarksFocusnode.requestFocus();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(0),
      ),
      backgroundColor: Colors.white,
      elevation: 16,
      child: Container(
        width: MediaQuery.of(context).size.width * 0.3,
        padding: const EdgeInsets.only(left: 14, right: 14, top: 5, bottom: 5),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Slide-in Heading and Cancel Icon
            SlideTransition(
              position: _headingAnimation,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Remarks',
                    style: TextStyle(
                      fontSize: FontSizes.heading(context),
                      fontWeight: FontWeight.bold,
                      color: Provider.of<ColorNotifier>(context).selectedColor,
                    ),
                  ),
                  SlideTransition(
                    position: _iconAnimation,
                    // child: IconButton(
                    //   icon: Icon(
                    //     Icons.cancel,
                    //     color:
                    //         Provider.of<ColorNotifier>(context).selectedColor,
                    //   ),
                    //   onPressed: () {
                    //     widget.controller.clear();
                    //     Navigator.of(context).pop(); // Close the dialog
                    //   },
                    // ),
                    child: CustomIconButton(
                      onTap: () {
                        widget.controller.clear();
                        Navigator.of(context).pop();
                      },
                      icon: Icons.cancel,
                      iconColor:
                          Provider.of<ColorNotifier>(context).selectedColor,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 5),

            CustomTextField(
              label: 'Enter remarks here...',
              maxLines: 4,
              prefixIcon: Icons.message,
              controller: widget.controller,
              focusNode:  opipremarksFocusnode,
              onSubmitted: widget.onSubmited == null
    ? null
    : (value) {
        widget.onSubmited!();
         Navigator.of(context).pop();
      },
            ),

            const SizedBox(height: 8),
            // Slide-in Save Button
            SlideTransition(
              position: _buttonAnimation,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  CustomButton(
                    onPressed: () {
                      // Call the onSave callback with the remarks
                      widget.onSave();
                      Navigator.of(context).pop(); // Close the dialog
                    },
                    icon: Icons.save_as_rounded,
                    text: 'Save',
                    backgroundColor:
                        Provider.of<ColorNotifier>(context).selectedColor,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(2)),
                    fontSize: FontSizes.body(context),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
