// import 'dart:async';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:font_awesome_flutter/font_awesome_flutter.dart';
// import 'package:homes/Global_Widgets/Buttons/Custom_Button.dart';
// import 'package:homes/Global_Widgets/Buttons/Custom_Icon_Button.dart';
// import 'package:homes/Global_Widgets/Custom_TextFields/Custom_Textfield.dart';
// import 'package:homes/Global_Widgets/textfield_validator.dart';
// import 'package:homes/Providers/Color_Changer_provider.dart';
// import 'package:provider/provider.dart';

// class OTPVerificationOverlay extends StatefulWidget {
//   final TextEditingController? mobilenumber;
//   final TextEditingController? patientid;
//   const OTPVerificationOverlay({super.key, this.mobilenumber, this.patientid});

//   @override
//   _OTPVerificationOverlayState createState() => _OTPVerificationOverlayState();
// }

// class _OTPVerificationOverlayState extends State<OTPVerificationOverlay>
//     with SingleTickerProviderStateMixin {
//   TextEditingController phoneNumberController = TextEditingController();
//   TextEditingController patientIdController = TextEditingController();

//   List<TextEditingController> otpControllers =
//       List.generate(4, (_) => TextEditingController());
//   String otp = "";
//   String statusMessage = '';
//   final Color darkBlue = const Color(0xFF001F3F);
//   final Color lightBlue = const Color(0xFF003366);
//   final FocusNode _phonenumberfocusnode = FocusNode();
//   final FocusNode _patientidfocusnode = FocusNode();

//   @override
//   void initState() {
//     super.initState();
//     if (widget.mobilenumber != null) {
//       phoneNumberController.text = widget.mobilenumber?.text ?? '';
//     }
//     if (widget.patientid != null) {
//       patientIdController.text = widget.patientid?.text ?? '';
//     }
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       FocusScope.of(context).requestFocus(_phonenumberfocusnode);
//     });
//   }

//   void validateOTP() {
//     if (mounted) {
//       Future.delayed(const Duration(milliseconds: 500), () async {
//         Navigator.pop(context, {
//           'verified': true,
//           'phoneNumber': phoneNumberController.text,
//           'patientId': patientIdController.text,
//         }); //
//         setState(() {});
//       });
//     }
//   }

//   @override
//   void dispose() {
//     phoneNumberController.dispose();
//     patientIdController.dispose();
//     for (var controller in otpControllers) {
//       controller.dispose();
//     }
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: () => FocusScope.of(context).unfocus(),
//       child: Scaffold(
//         backgroundColor: Colors.black.withOpacity(0.5),
//         body: Center(
//           child: Container(
//               constraints: const BoxConstraints(maxWidth: 400),
//               margin: const EdgeInsets.symmetric(horizontal: 20),
//               padding: const EdgeInsets.all(25),
//               decoration: BoxDecoration(
//                 border: Border.all(
//                   width: 4,
//                   color: Provider.of<ColorNotifier>(context).selectedColor,
//                 ),
//                 gradient: LinearGradient(
//                   begin: Alignment.topLeft,
//                   end: Alignment.bottomRight,

//                   // colors: [darkBlue, lightBlue],
//                   colors: [Colors.grey.shade200, Colors.grey.shade200],
//                 ),
//                 borderRadius: BorderRadius.circular(3),
//                 boxShadow: [
//                   BoxShadow(
//                     // ignore: deprecated_member_use
//                     color: Colors.black.withOpacity(0.3),
//                     blurRadius: 20,
//                     spreadRadius: 5,
//                   ),
//                 ],
//               ),
//               child: Column(
//                   mainAxisSize: MainAxisSize.min,
//                   crossAxisAlignment: CrossAxisAlignment.stretch,
//                   children: [
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         const Text(
//                           'Verify Your Number',
//                           style: TextStyle(
//                             fontSize: 15,
//                             fontWeight: FontWeight.bold,
//                             color: Colors.black,
//                           ),
//                         ),
//                         CustomIconButton(
//                           onTap: () {
//                             Navigator.pop(context, {'verified': false});
//                           },
//                           icon: Icons.close,
//                           iconColor:
//                               Provider.of<ColorNotifier>(context).selectedColor,
//                           iconSize: 22,
//                         )
//                       ],
//                     ),
//                     const SizedBox(height: 15),
//                     CustomTextField(
//                       controller: phoneNumberController,
//                       label: 'Phone Number',
//                       labelColor: Colors.blueGrey.shade700,
//                       labelfontsize: 14,
//                       labelFontWeight: FontWeight.bold,
//                       keyboardType: TextInputType.phone,
//                       prefixIcon: FontAwesomeIcons.phone,
//                       inputFormatters: [
//                        
//                         LengthLimitingTextInputFormatter(10)
//                       ],
//                       focusNode: _phonenumberfocusnode,
//                       onSubmitted: (_) => FocusScope.of(context)
//                           .requestFocus(_patientidfocusnode),
//                       textColor: Colors.black,
//                       suffixIcon: null, // You can set a suffixIcon if needed
//                       validateField: (value) =>
//                           TextFieldValidator.validatePhoneNumber(value),
//                       readOnly: false,
//                       isRequired:
//                           true, // Make this true if the field is required
//                       //focusNode: focusNode, // If you have a focus node
//                       maxLines:
//                           1, // If you want it to be a single-line text field
//                     ),
//                     const SizedBox(height: 18),
//                     CustomTextField(
//                       controller: patientIdController,
//                       focusNode: _patientidfocusnode,
//                       label: 'Patient ID',
//                       labelColor: Colors.blueGrey.shade700,
//                       labelfontsize: 14,
//                       labelFontWeight: FontWeight.bold,
//                       keyboardType: TextInputType.phone,
//                       prefixIcon: FontAwesomeIcons.idCard,
//                       textColor: Colors.black,
//                       inputFormatters: [
//                         OnlyDigitsFormatter(),
//                       ],
//                       onSubmitted: (_) {
//                         validateOTP();
//                       },

//                       validateField: (value) =>
//                           TextFieldValidator.validateUserName(value),
//                       readOnly: false,
//                       isRequired:
//                           true, // Make this true if the field is required
//                       // focusNode: focusNode, // If you have a focus node
//                       maxLines:
//                           1, // Since patient ID seems like a single-line field
//                     ),
//                     const SizedBox(
//                       height: 20,
//                     ),
                   
//                     CustomButton(
//                       onPressed: () {
//                         validateOTP();
//                       },
//                       text: "Verify",
//                       backgroundColor:
//                           Provider.of<ColorNotifier>(context).selectedColor,
//                       textColor: Colors.white,
//                       icon: Icons.send,
//                       padding: const EdgeInsets.symmetric(
//                         vertical: 18,
//                         horizontal: 12,
//                       ),
//                     ),
//                   ]
//                   )
//                   ),
//         ),
//       ),
//     );
//   }
// }
