import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:homes/constants/color_consts.dart';
import 'package:homes/Global_Widgets/Buttons/Custom_Button.dart';

class ErrorDialogWidget extends StatelessWidget {
  final String title;
  final String? message;
  final double? height;
  final double? width;
  final double? messagefontsize;
  final String imagePath;
  final String? buttonText;
  final String? buttonTexttwo;
  final bool showSecondButton;
  final VoidCallback? onSecondButtonPressed;
  final VoidCallback? onfirstbuttonpressed;
  final Color? secondButtonTextColor;
  final Color? firstButtonTextColor;
  final Color? titlecolor;
  final Color? dialogueboxcolor;
  final Color? firstButtonbackgroundcolor;
  final Color? secondButtonbackgroundcolor;
  final bool? gap;
  final Color? firstButtonBorderColor;
  final Color? secondButtonBorderColor;
  final bool logoutdesign;
  final Color? topheadeercolor;
  final String? topheadermessage;

  const ErrorDialogWidget({
    Key? key,
    required this.title,
    this.message,
    this.messagefontsize,
    required this.imagePath,
    this.buttonText,
    this.buttonTexttwo,
    required this.showSecondButton,
    this.onSecondButtonPressed,
    this.secondButtonTextColor,
    this.firstButtonTextColor,
    this.titlecolor,
    this.dialogueboxcolor,
    this.height,
    this.width,
    this.onfirstbuttonpressed,
    this.firstButtonbackgroundcolor,
    this.secondButtonbackgroundcolor,
    this.gap,
    this.topheadeercolor,
    this.topheadermessage,
    this.firstButtonBorderColor,
    this.secondButtonBorderColor,
    required this.logoutdesign,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: Container(
        width: width ?? 280,
        height: height ?? 260,
        decoration: BoxDecoration(
          color: dialogueboxcolor ?? Colors.grey.shade200,
          borderRadius: BorderRadius.circular(6),
        ),
        child: SingleChildScrollView(
          physics: const ClampingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              logoutdesign
                  ? Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(6),
                          topRight: Radius.circular(6),
                        ),
                        color: topheadeercolor,
                      ),
                      height: 35,
                      child: Padding(
                        padding: const EdgeInsets.only(left: 8),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              topheadermessage.toString(),
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                fontSize: 14,
                              ),
                            ),
                            const SizedBox(width: 4),
                            const FaIcon(
                              FontAwesomeIcons.triangleExclamation,
                              color: Color.fromARGB(255, 255, 255, 13),
                              size: 18,
                            ),
                          ],
                        ),
                      ),
                    )
                  : const SizedBox.shrink(),
              SizedBox(
                height: !logoutdesign ? 100 : 80,
                width: double.infinity,
                child: Align(
                  alignment: Alignment.center,
                  child: Image.asset(
                    imagePath,
                    height: !logoutdesign ? 120 : 100,
                  ),
                ),
              ),
              const SizedBox(height: 15),
              Align(
                alignment: Alignment.center,
                child: Text(
                  title,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 17,
                    color: titlecolor ?? ColorConstants.brightRed,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 7),
              if (message != null)
                Align(
                  alignment: Alignment.center,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Text(
                      message!,
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: messagefontsize ?? 13.0,
                        color: ColorConstants.darkTextColor,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              const SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: Row(
                  children: [
                    Expanded(
                      child: CustomButton(
                        shape: const RoundedRectangleBorder(
                          borderRadius: BorderRadius.all(Radius.circular(0)),
                        ),
                        backgroundColor: firstButtonbackgroundcolor ??
                            const Color.fromRGBO(240, 243, 243, 1),
                        textColor:
                            firstButtonTextColor ?? ColorConstants.green,
                        fontSize: 16,
                        text: buttonText,
                        borderColor:
                            firstButtonBorderColor ?? Colors.transparent,
                        onPressed: () {
                          if (onfirstbuttonpressed != null) {
                            onfirstbuttonpressed!();
                          } else {
                            Navigator.pop(context);
                          }
                        },
                      ),
                    ),
                    gap == true
                        ? const SizedBox(width: 8)
                        : const SizedBox(width: 0),
                    if (showSecondButton && buttonTexttwo != null)
                      Expanded(
                        child: CustomButton(
                          shape: const RoundedRectangleBorder(
                            borderRadius: BorderRadius.all(Radius.circular(0)),
                          ),
                          backgroundColor: secondButtonbackgroundcolor ??
                              const Color.fromARGB(255, 240, 243, 243),
                          textColor: secondButtonTextColor ??
                              ColorConstants.brightRed,
                          fontSize: 16,
                          text: buttonTexttwo,
                          borderColor:
                              secondButtonBorderColor ?? Colors.transparent,
                          onPressed: onSecondButtonPressed ??
                              () {
                                Navigator.pop(context);
                              },
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
