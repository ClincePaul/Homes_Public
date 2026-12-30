import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:async'; // Import this for Timer
import 'dart:math';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:homes/Controllers/Registration_Screen_Controllers/registration_screen_controller.dart';
import 'package:homes/Controllers/Registration_Screen_Controllers/save_edited_files_controller.dart';
import 'package:homes/Controllers/otp_controller.dart';
import 'package:homes/Global_Widgets/Buttons/Custom_Button.dart';
import 'package:homes/Global_Widgets/Custom_Footers/Navigation_functions.dart';
import 'package:homes/Global_Widgets/Custom_TextFields/Custom_Textfield.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:homes/Providers/Starting_Page_Provider.dart';
import 'package:homes/constants/color_consts.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/constants/footer_codes.dart';
import 'package:homes/theme/base/app_fontsize.dart';
import 'package:homes/Services/Http_Service.dart';
import 'package:homes/View/Registration_Folder/Registration_Screen.dart';
import 'package:homes/View/Registration_Folder/registration_completed_helper.dart';
import 'package:homes/View/Registration_Folder/registration_completed_report.dart';
import 'package:homes/utils/input_formaters/digit_only_formater.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';

// this will go to pdf view screen when it bcam true
bool showpaymentmethodetable = false;

class OTPPage extends StatefulWidget {
  final LoginModel user;
  final bool? jasper;
  final bool isEditing;
  final PatientRegistrationController controller;
  final VoidCallback? onOtpVerified;
  final Map<String, dynamic>?
      comeBackForRebooking; //this is for return back to phone/appointment screen with patient id after editing

  OTPPage({
    super.key,
    required this.user,
    this.jasper = true,
    this.isEditing = false,
    required this.controller,
    this.onOtpVerified,
    this.comeBackForRebooking, //this is for return back to phone/appointment screen with patient id after editing
  }) {}
  @override
  _OTPPageState createState() => _OTPPageState();
}

class _OTPPageState extends State<OTPPage> with SingleTickerProviderStateMixin {
  TextEditingController mobileNumberController = TextEditingController();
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
  late AnimationController _shakeController;
  late Animation<Offset> _shakeAnimation;
  String statusMessage = '';

  // bool otpSentSuccessfully = false;

  @override
  void initState() {
    super.initState();
    _shakeController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    )..repeat(reverse: true);

    _shakeAnimation =
        Tween<Offset>(begin: Offset.zero, end: const Offset(0.1, 0.0))
            .animate(CurvedAnimation(
      parent: _shakeController,
      curve: Curves.elasticIn,
    ));

    // updateavailablerights();
    final result = updateAvailableRightsCommon(
      ScreenCodes.registration,
      widget.user,
      showsavebutton: showRegister,
    );

    setState(() {
      showRegister = result.showsavebutton ?? false;
    });
  }

  int sectiondata = 0;
  int finanacialyeardata = 0;
  bool showRegister = false;
  bool guardRegistrationOTPsave = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    sectiondata =
        context.watch<startingpageprovider>().selectedsection!.toInt();
    finanacialyeardata =
        context.watch<startingpageprovider>().selectedfinancialyear!.toInt();
  }

  // Function to generate a random 4-digit OTP
  String generateOTP() {
    Random random = Random();
    return (1000 + random.nextInt(9000)).toString();
  }

  // Function to start the countdown timer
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

    // Start the timer when OTP is sent
    startTimer();

    // Get the mobile number from the mobileNumberController
    String mobileNumber = '';

    if (HTTPService.enableOTP == true) {
      mobileNumber = widget.controller.mobileNumberController.text
          .trim(); //orginal---------
    } else {
      mobileNumber = '';
    }

    // String apiUrl = "${HTTPService.emrBaseURL}/flsms/sendsms";

    // debugLog("OTP SMS LINK ====  $apiUrl");
    // final body = {
    //   "otp": otp,
    //   "smstype": "OTP",
    //   "organization": HTTPService
    //       .otp_organization_name, // "AMAY" - ayurveda , "AMAG" - General
    //   "mobileno": mobileNumber
    // };
    // try {
    //   final response = await http.post(
    //     Uri.parse(apiUrl),
    //     headers: {
    //       'Content-Type': 'application/json', // Tell server we're sending JSON
    //       // 'Authorization': 'Bearer YOUR_TOKEN', // If needed
    //     },
    //     body: jsonEncode(body),
    //   );
    //   if (response.statusCode == 200) {
    //     if (context.mounted) {
    //       CoreConsts().showCustomSnackBar(
    //           leading: FontAwesomeIcons.mobileScreen,
    //           context: context,
    //           message: "OTP sent to $mobileNumber",
    //           color: ColorConstants.successColor,
    //           duration: 1);
    //     }
    //   } else {
    //     // Handle failure response
    //     if (context.mounted) {
    //       CoreConsts().showCustomSnackBar(
    //           leading: FontAwesomeIcons.faceSadTear,
    //           context: context,
    //           message: "Failed to send OTP",
    //           color: ColorConstants.errorColor,
    //           duration: 1);
    //     }
    //   }
    // } catch (e) {
    //   if (e is SocketException) {
    //     if (context.mounted) {
    //       CoreConsts().showCustomSnackBar(
    //         leading: Icons.wifi_off,
    //         context: context,
    //         showCloseIcon: true,
    //         borderColor: ColorConstants.brightRed,
    //         message: "Network Error ",
    //         subMessage:
    //             "No internet connection was found. Check your connection or try again",
    //         color: Colors.red,
    //         duration: 3,
    //       );
    //     }
    //   }
    //   return;
    // }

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
    if (guardRegistrationOTPsave) return;
    guardRegistrationOTPsave = true;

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

        if (widget.jasper == false) {
          Future.delayed(const Duration(milliseconds: 500), () async {
            try {
              // 1️⃣ Upload image and save info
              String result = await widget.controller.uploadImageAndSaveInfo(
                context,
                Editing: widget.isEditing,
                user: widget.user,
                sectiondata: sectiondata,
                financialyear: finanacialyeardata,
              );

              setState(() {
                statusMessage = result;
              });

              // 2️⃣ Skip Jasper for edit
              final Map<String, dynamic>? serverSavedfileUrl =
                  await skipPatientJasperForEdit(
                '',
                widget.controller.hopaPatient ?? 0,
                context,
                widget.user,
              );

              final String? fileUri = serverSavedfileUrl?['fileUri'] as String?;

              // 3️⃣ Save edited file if filename exists
              if (fileUri != null && fileUri.isNotEmpty) {
                final keepEditedJaspers = SaveEditedFilesController();
                try {
                  await keepEditedJaspers.saveEditedFile(
                    fileName: fileUri,
                    hopapatient: widget.controller.hopaPatient ?? 0,
                    entryUser: widget.user.data?.userdata.suuser ?? 0,
                  );
                } catch (e) {
                  // Log error but continue
                  if (mounted) {
                    CoreConsts().showCustomSnackBar(
                      context: context,
                      showCloseIcon: false,
                      borderColor: ColorConstants.brightRed,
                      message: "Sorry",
                      subMessage: "failed to keep your edited information",
                      color: ColorConstants.brightRed,
                      duration: 3,
                    );
                  }
                }
              }
            } catch (error) {
              // 4️⃣ Show error message but continue
              if (mounted) {
                CoreConsts().showCustomSnackBar(
                  leading: FontAwesomeIcons.exclamation,
                  context: context,
                  showCloseIcon: true,
                  borderColor: ColorConstants.brightRed,
                  message: "Sorry",
                  subMessage: "failed to save your edited information",
                  color: ColorConstants.brightRed,
                  duration: 3,
                );
              }
            } finally {
              // 5️⃣ Cleanup
              guardRegistrationOTPsave = false;
              widget.controller.clearTextFields();
              widget.controller.clearAvatarImage();
              setState(() {});

              // 6️⃣ Navigate back to registration screen regardless of success/failure
              if (context.mounted) {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) => PatientRegistrationPage(
                      user: widget.user,
                      availableRights: const [],
                      comeBackForRebooking: {
                        "ScreenName":
                            widget.comeBackForRebooking?["ScreenName"],
                        "patientId": widget.comeBackForRebooking?["patientId"],
                        "ShowButton": true
                      },
                    ),
                  ),
                );
              }
            }
          });
        } else {
          Future.delayed(const Duration(milliseconds: 500), () async {
            try {
              String result = await widget.controller.uploadImageAndSaveInfo(
                context,
                Editing: widget.isEditing,
                user: widget.user,
                sectiondata: sectiondata,
                financialyear: finanacialyeardata,
              );

              setState(() {
                statusMessage = result;
              });

              if (context.mounted && result != "Error") {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => BillReceiptPage(
                      hopapatient: result,
                      receiptType: 'R',
                      user: widget.user,
                    ),
                  ),
                );
              }

              widget.controller.clearTextFields();
              widget.controller.clearAvatarImage();
              setState(() {});
            } catch (error) {
              if (mounted) {
                CoreConsts().showCustomSnackBar(
                  leading: FontAwesomeIcons.exclamation,
                  context: context,
                  showCloseIcon: true,
                  borderColor: ColorConstants.brightRed,
                  message: "Sorry",
                  subMessage: "Registration attempt failed, please try again.",
                  color: ColorConstants.brightRed,
                  duration: 3,
                );
              }
            } finally {
              guardRegistrationOTPsave = false; // ✅ released
            }
          });
        }
      }
      return;
    } else {
      // ❌ OTP invalid or expired
      if (!otpExpired) {
        if (mounted) {
          setState(() {
            isOtpInvalid = true;
          });
        }

        _shakeController.forward();

        Future.delayed(const Duration(milliseconds: 600), () {
          if (mounted) {
            setState(() {
              otpControllers.forEach((c) => c.clear());
              isOtpInvalid = false;
            });
          }
          guardRegistrationOTPsave = false; // ✅ release here
        });

        focusOnFirstOtpField();
      } else {
        if (mounted) {
          setState(() {
            otpVisible = [false, false, false, false];
          });
        }
        guardRegistrationOTPsave = false; // ✅ release here
      }
    }
  }

  // @override
  // void dispose() {
  //   countdownTimer?.cancel(); // Cancel the countdown timer
  //   _shakeController.dispose(); // Dispose the animation controller
  //   otpFocusNodes.forEach((focusNode) => focusNode.dispose());
  //   mobileNumberController.dispose();
  //   super.dispose();
  // }
  @override
  void dispose() {
    countdownTimer?.cancel();
    _shakeController.dispose();
    mobileNumberController.dispose();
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
    final mobileNumberController =
        ModalRoute.of(context)?.settings.arguments as String?;

    double screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      body: Center(
        child: Container(
          width: 700,
          height: screenWidth > 600 ? 270 : 340,
          padding: const EdgeInsets.only(
            bottom: 10,
            left: 16,
            right: 16,
          ),
          decoration: BoxDecoration(
            color: ColorConstants.tintWhite,
            border: Border.all(color: Colors.black, width: 1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              const SizedBox(
                height: 15,
              ),
              Align(
                alignment: Alignment.topLeft,
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 20),
                  child: Text(
                    "OTP VERIFICATION",
                    style: TextStyle(
                      fontSize: FontSizes.heading(context),
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                ),
              ),
              screenWidth > 600
                  ? Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Container(
                              decoration: BoxDecoration(
                                color: ColorConstants.tintWhite,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: CustomTextField(
                                controller: TextEditingController(
                                  text: mobileNumberController,
                                ),

                                label: "Phone Number",

                                labelColor: Colors.black,
                                labelFontWeight: FontWeight
                                    .bold, // Or any other font weight you'd like
                                prefixIcon:
                                    Icons.phone, // Use the phone icon as prefix
                                readOnly:
                                    true, // Make it read-only like the original TextField
                                //style: TextStyle(fontSize: 18, color: Colors.black), // Style for the text input
                                onChanged: (value) {
                                  // Add any logic you might want when the value changes
                                },
                                validateField: (value) {
                                  // Add validation logic here if needed
                                  return null; // Return null for no error
                                },
                              )),
                        ),
                        const SizedBox(width: 16),
                        CustomButton(
                          onPressed: isOtpButtonDisabled
                              ? () {} // Pass a no-op function when OTP button is disabled
                              : (otpExpired ? resetOTP : sendOTP),
                          text: otpExpired ? "Resend OTP" : "Verify OTP",
                          prefixicon: Icons.send,
                          backgroundColor:
                              Provider.of<ColorNotifier>(context).selectedColor,
                          fontSize: FontSizes.body(context),
                          textColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                            vertical: 17,
                            horizontal: 14,
                          ),
                        )
                      ],
                    )
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Container(
                            decoration: BoxDecoration(
                              color: ColorConstants.tintWhite,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: CustomTextField(
                              controller: TextEditingController(
                                text: mobileNumberController,
                              ),

                              label: "Phone Number",

                              labelColor: Colors.black,
                              labelFontWeight: FontWeight
                                  .bold, // Or any other font weight you'd like
                              prefixIcon:
                                  Icons.phone, // Use the phone icon as prefix
                              readOnly:
                                  true, // Make it read-only like the original TextField

                              validateField: (value) {
                                // Add validation logic here if needed
                                return null; // Return null for no error
                              },
                            )),
                        const SizedBox(height: 16),
                        CustomButton(
                          onPressed: isOtpButtonDisabled
                              ? () {} // Pass a no-op function when OTP button is disabled
                              : (otpExpired ? resetOTP : sendOTP),
                          text: otpExpired ? "Resend OTP" : "Verify OTP",
                          prefixicon: Icons.send,
                          backgroundColor:
                              Provider.of<ColorNotifier>(context).selectedColor,
                          textColor: Colors.white,
                          fontSize: FontSizes.body(context),
                          padding: const EdgeInsets.symmetric(
                            vertical: 18,
                            horizontal: 12,
                          ),
                        )
                      ],
                    ),
              const SizedBox(height: 20),

              // Row(
              //   mainAxisAlignment: MainAxisAlignment.center,
              //   children: List.generate(4, (index) {
              //     return Padding(
              //       padding: EdgeInsets.symmetric(
              //         horizontal: screenWidth > 600 ? 20 : 5,
              //       ),
              //       child: AnimatedContainer(
              //         duration: const Duration(milliseconds: 300),
              //         width: otpVisible[index] && !otpExpired && !isOtpInvalid
              //             ? 50
              //             : 0,
              //         height: otpVisible[index] && !otpExpired && !isOtpInvalid
              //             ? 50
              //             : 0,
              //         curve: Curves.easeInOut,
              //         child: AnimatedOpacity(
              //           opacity:
              //               otpVisible[index] && !otpExpired && !isOtpInvalid
              //                   ? 1.0
              //                   : 0.0,
              //           duration: const Duration(milliseconds: 300),
              //           child: AnimatedBuilder(
              //             animation: _shakeController,
              //             builder: (context, child) {
              //               return Transform.translate(
              //                 offset: otpExpired
              //                     ? _shakeAnimation.value
              //                     : Offset.zero,
              //                 child: TextField(
              //                   controller: otpControllers[index],
              //                   focusNode: otpFocusNodes[index],
              //                   inputFormatters: [
              //                     FilteringTextInputFormatter
              //                         .digitsOnly, // ✅ only digits allowed
              //                   ],
              //                   maxLength: 1,
              //                   decoration: InputDecoration(
              //                     counterText: "",
              //                     border: OutlineInputBorder(
              //                       borderSide: BorderSide(
              //                         color: isOtpInvalid
              //                             ? Colors.red
              //                             : Colors.green,
              //                         width: 5,
              //                       ),
              //                     ),
              //                   ),
              //                   textAlign: TextAlign.center,
              //                   keyboardType: TextInputType.number,
              //                   textInputAction:
              //                       index < otpControllers.length - 1
              //                           ? TextInputAction.next
              //                           : TextInputAction.done,
              //                   onChanged: (value) {
              //                     if (value.length == 1) {
              //                       if (index < otpControllers.length - 1) {
              //                         FocusScope.of(context).requestFocus(
              //                             otpFocusNodes[index + 1]);
              //                       } else {
              //                         FocusScope.of(context)
              //                             .unfocus(); // dismiss keyboard
              //                         if (showRegister == true) {
              //                           validateOTP();
              //                         }
              //                       }
              //                     } else if (value.isEmpty && index > 0) {
              //                       FocusScope.of(context)
              //                           .requestFocus(otpFocusNodes[index - 1]);
              //                     }
              //                   },
              //                   style: const TextStyle(
              //                       fontSize: 18, fontWeight: FontWeight.bold),
              //                 ),
              //               );
              //             },
              //           ),
              //         ),
              //       ),
              //     );
              //   }),
              // ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(4, (index) {
                  return Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: screenWidth > 600 ? 20 : 5,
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
                        opacity:
                            otpVisible[index] && !otpExpired && !isOtpInvalid
                                ? 1.0
                                : 0.0,
                        duration: const Duration(milliseconds: 300),
                        child: AnimatedBuilder(
                          animation: _shakeController,
                          builder: (context, child) {
                            return Transform.translate(
                              offset: otpExpired
                                  ? _shakeAnimation.value
                                  : Offset.zero,
                              child: RawKeyboardListener(
                                focusNode:
                                    FocusNode(), // for backspace detection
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
                                        color: isOtpInvalid
                                            ? Colors.red
                                            : Colors.green,
                                        width: 5,
                                      ),
                                    ),
                                  ),
                                  textAlign: TextAlign.center,
                                  keyboardType: TextInputType.number,
                                  textInputAction:
                                      index < otpControllers.length - 1
                                          ? TextInputAction.next
                                          : TextInputAction.done,
                                  onChanged: (value) {
                                    if (value.length == 1) {
                                      if (index < otpControllers.length - 1) {
                                        FocusScope.of(context).requestFocus(
                                            otpFocusNodes[index + 1]);
                                      } else {
                                        FocusScope.of(context).unfocus();
                                        if (showRegister == true) {
                                          validateOTP();
                                        }
                                      }
                                    }
                                    // BACKSPACE → go to previous
                                    else if (value.isEmpty && index > 0) {
                                      FocusScope.of(context).requestFocus(
                                          otpFocusNodes[index - 1]);
                                    }
                                  },
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                  );
                }),
              ),

              const SizedBox(height: 10),
              Text(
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
              const SizedBox(height: 10),
              if (isOtpInvalid)
                const Text(
                  "Invalid OTP. Please try again.",
                  style: TextStyle(
                      fontSize: 16,
                      color: Colors.red,
                      fontWeight: FontWeight.w500),
                ),
              const SizedBox(height: 5),
              if (otp.isNotEmpty)
                Align(
                  alignment: AlignmentGeometry.centerRight,
                  child: Text(
                    "Your Otp : $otp",
                    style: TextStyle(
                        fontSize: 14,
                        color: isOtpInvalid
                            ? Colors.red
                            : Color.fromARGB(255, 10, 124, 14),
                        fontWeight: FontWeight.bold),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
