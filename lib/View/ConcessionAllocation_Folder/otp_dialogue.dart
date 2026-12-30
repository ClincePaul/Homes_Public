import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:homes/Controllers/otp_controller.dart';
import 'package:homes/Global_Widgets/Buttons/Custom_Button.dart';
import 'package:homes/Global_Widgets/Custom_TextFields/Custom_Textfield.dart';
import 'package:homes/Global_Widgets/Dialogue_Boxes/Big_Dialoguebox.dart';
import 'package:homes/Global_Widgets/keyboard_listeners/escape_listener.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:homes/Services/Http_Service.dart';
import 'package:homes/constants/color_consts.dart';
import 'package:homes/theme/base/app_fontsize.dart';
import 'package:homes/utils/input_formaters/digit_only_formater.dart';
import 'package:provider/provider.dart';

class ConcessionOtp extends StatefulWidget {
  final String mobileNo;
  final VoidCallback onValidateComplete;
  const ConcessionOtp({
    super.key,
    required this.mobileNo,
    required this.onValidateComplete,
  });

  @override
  State<ConcessionOtp> createState() => _ConcessionOtpState();
}

class _ConcessionOtpState extends State<ConcessionOtp> {
  List<TextEditingController> otpControllers =
      List.generate(4, (_) => TextEditingController());
  List<FocusNode> otpFocusNodes = List.generate(4, (_) => FocusNode());
  List<bool> otpVisible = [false, false, false, false]; // OTP box visibility
  String otp = "";
  int remainingTime = 120;
  Timer? countdownTimer;
  bool otpExpired = false;
  bool isOtpInvalid = false; // Flag for invalid OTP
  bool isOtpButtonDisabled = false; // Flag to disable the OTP button
  String statusMessage = '';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      sendOTP();
    });
  }

  String generateOTP() {
    Random random = Random();
    return (1000 + random.nextInt(9000)).toString();
  }

  void startTimer() {
    if (countdownTimer == null || !countdownTimer!.isActive) {
      // Check if the timer is not already running
      countdownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
        if (mounted && remainingTime > 0) {
          // Check if mounted before calling setState
          setState(() {
            remainingTime--;
          });
        } else if (mounted && remainingTime == 0) {
          setState(() {
            otpExpired = true;
            otpVisible = [false, false, false, false]; // Close OTP boxes
            otpControllers.forEach(
                (controller) => controller.clear()); // Clear OTP fields
            isOtpButtonDisabled = false; // Re-enable the OTP button
          });
          countdownTimer?.cancel();
        }
      });
    }
  }

  Future<void> sendOTP() async {
    if (!mounted) return; // Early exit if the widget is not mounted

    setState(() {
      otp = generateOTP();
      otpExpired = false;
      remainingTime = 120;
      otpVisible = [false, false, false, false];
      isOtpButtonDisabled = true; // Disable the OTP button once it's pressed
    });

    // Show OTP boxes one by one with a delay
    for (int i = 0; i < otpVisible.length; i++) {
      Future.delayed(Duration(milliseconds: 150 * (i + 1)), () {
        if (mounted) {
          // Check if mounted before calling setState
          setState(() {
            otpVisible[i] = true;
          });
        }
      });
    }

    focusOnFirstOtpField();

    startTimer();

    String mobileNumber = '';

    if (HTTPService.enableOTP == true && widget.mobileNo.isNotEmpty) {
      mobileNumber = widget.mobileNo.trim(); //orginal---------
    } else {
      mobileNumber = '';
    }

    final success = await OtpController().sendOtp(
      mobileNumber: mobileNumber,
      otp: otp,
    );

    if (!mounted) return;

    if (success) {
      CoreConsts().showCustomSnackBar(
        leading: FontAwesomeIcons.mobileScreen,
        context: context,
        message: "OTP sent to $mobileNumber",
        color: ColorConstants.successColor,
        duration: 1,
      );

    } else {
      CoreConsts().showCustomSnackBar(
        leading: FontAwesomeIcons.faceSadTear,
        context: context,
        message: "Failed to send OTP",
        color: ColorConstants.errorColor,
        duration: 1,
      );
    }
  }

  void focusOnFirstOtpField() {
    if (otpFocusNodes.isNotEmpty) {
      Future.delayed(const Duration(milliseconds: 300), () {
        if (mounted) {
          FocusScope.of(context).requestFocus(otpFocusNodes[0]);
        }
      });
    }
  }

  void resetOTP() {
    if (!mounted) return; // Early exit if the widget is not mounted

    setState(() {
      otp = "";
      otpControllers = List.generate(4, (_) => TextEditingController());
      otpVisible = [false, false, false, false];
      otpExpired = false;
      remainingTime = 20;
      isOtpInvalid = false;
    });
    sendOTP();
  }

  void validateOTP() {
    String enteredOTP =
        otpControllers.map((controller) => controller.text).join('');

    if (enteredOTP == otp && remainingTime > 0 && otp.isEmpty == false) {
      if (mounted) {
        CoreConsts().showCustomSnackBar(
          leading: FontAwesomeIcons.circleCheck,
          context: context,
          message: 'OTP Verified!',
          color: ColorConstants.successColor,
        );
      }
      Navigator.pop(context);
      widget.onValidateComplete();
      return;
    } else {
      if (!otpExpired) {
        if (mounted) {
          setState(() {
            isOtpInvalid = true;
          });
        }

        Future.delayed(const Duration(milliseconds: 600), () {
          if (mounted) {
            setState(() {
              otpControllers.forEach((c) => c.clear());
              isOtpInvalid = false;
            });
          }
        });
        focusOnFirstOtpField();
      } else {
        if (mounted) {
          setState(() {
            otpVisible = [false, false, false, false];
          });
        }
      }
    }
  }

  @override
  void dispose() {
    countdownTimer?.cancel();
    for (final controller in otpControllers) {
      controller.dispose();
    }
    for (final focusNode in otpFocusNodes) {
      focusNode.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    return EscBackHandler(
      child: SlideUpDialog(
        height: 300,
        width: 450,
        children: [
          Align(
            alignment: Alignment.topLeft,
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Text(
                "OTP VERIFICATION",
                style: TextStyle(
                  fontSize: FontSizes.subHeading(context),
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
                decoration: BoxDecoration(
                  color: ColorConstants.tintWhite,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: CustomTextField(
                  controller: TextEditingController(
                    text: widget.mobileNo,
                  ),

                  label: "Phone Number",

                  labelColor: Colors.black,
                  labelFontWeight:
                      FontWeight.bold, // Or any other font weight you'd like
                  prefixIcon: Icons.phone, // Use the phone icon as prefix
                  readOnly:
                      true, // Make it read-only like the original TextField

                  validateField: (value) {
                    // Add validation logic here if needed
                    return null; // Return null for no error
                  },
                )),
          ),
          if (otpExpired) ...[
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: CustomButton(
                onPressed: resetOTP,
                text: "Resend OTP",
                prefixicon: Icons.send,
                backgroundColor:
                    Provider.of<ColorNotifier>(context).selectedColor,
                textColor: Colors.white,
                fontSize: FontSizes.subHeading(context),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(4)),
                padding: const EdgeInsets.symmetric(
                  vertical: 18,
                  horizontal: 12,
                ),
              ),
            ),
          ],
          SizedBox(
            height: screenWidth > 600 ? 16 : 6,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(4, (index) {
              return Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: screenWidth > 600 ? 15 : 6,
                ),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  width: otpVisible[index] && !otpExpired && !isOtpInvalid
                      ? 50
                      : 0,
                  height: otpVisible[index] && !otpExpired && !isOtpInvalid
                      ? 50
                      : 0,
                  curve: Curves.easeInOut,
                  child: AnimatedOpacity(
                      opacity: otpVisible[index] && !otpExpired && !isOtpInvalid
                          ? 1.0
                          : 0.0,
                      duration: const Duration(milliseconds: 300),
                      child: RawKeyboardListener(
                        focusNode: FocusNode(), // for backspace detection
                        onKey: (event) {
                          if (event.logicalKey ==
                                  LogicalKeyboardKey.backspace &&
                              otpControllers[index].text.isEmpty &&
                              index > 0) {
                            FocusScope.of(context)
                                .requestFocus(otpFocusNodes[index - 1]);
                          }
                        },
                        child: TextField(
                          controller: otpControllers[index],
                          focusNode: otpFocusNodes[index],
                          inputFormatters: [OnlyDigitsFormatter()],
                          maxLength: 1,
                          decoration: InputDecoration(
                            counterText: "",
                            border: OutlineInputBorder(
                              borderSide: BorderSide(
                                color: isOtpInvalid ? Colors.red : Colors.green,
                                width: 5,
                              ),
                            ),
                          ),
                          textAlign: TextAlign.center,
                          keyboardType: TextInputType.number,
                          textInputAction: index < otpControllers.length - 1
                              ? TextInputAction.next
                              : TextInputAction.done,
                          onChanged: (value) {
                            if (value.length == 1) {
                              if (index < otpControllers.length - 1) {
                                FocusScope.of(context)
                                    .requestFocus(otpFocusNodes[index + 1]);
                              } else {
                                FocusScope.of(context).unfocus();

                                validateOTP();
                              }
                            }
                            // BACKSPACE → go to previous
                            else if (value.isEmpty && index > 0) {
                              FocusScope.of(context)
                                  .requestFocus(otpFocusNodes[index - 1]);
                            }
                          },
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      )),
                ),
              );
            }),
          ),
          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.only(left: 4, right: 4),
            child: Text(
              textAlign: TextAlign.center,
              otpExpired
                  ? "OTP Expired Please Click Resend OTP"
                  : "Resend OTP In: $remainingTime sec",
              style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                  color: otpExpired
                      ? Colors.red
                      : const Color.fromARGB(255, 1, 53, 12)),
            ),
          ),
          const SizedBox(height: 10),
          if (isOtpInvalid)
            const Text(
              "Invalid OTP. Please try again.",
              style: TextStyle(
                  fontSize: 16, color: Colors.red, fontWeight: FontWeight.w500),
            ),
          const SizedBox(height: 5),
          if (otp.isNotEmpty && !isOtpInvalid)
            Padding(
              padding: const EdgeInsets.only(right: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  const Text(
                    "User OTP: ",
                    style: TextStyle(
                        fontSize: 13,
                        color: Colors.black87,
                        fontWeight: FontWeight.bold),
                  ),
                  Text(
                    otp,
                    style: const TextStyle(
                        fontSize: 18,
                        color: Color.fromARGB(255, 7, 107, 10),
                        fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
        
        ],
      ),
    );
  }
}
