import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:homes/Controllers/reset_password_controller.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/theme/base/app_fontsize.dart';
import 'package:provider/provider.dart';

Widget backbutton(BuildContext context) {
    return TextButton.icon(
      onPressed: () {
        Navigator.pop(context);
      },
      icon: Icon(
        Icons.reply,
        size: 16, // Optional: adjust icon size
        color: Provider.of<ColorNotifier>(context, listen: false).selectedColor,
      ),
      label: Text(
        'Back',
        style: TextStyle(
          fontSize: FontSizes.body(context),
          fontWeight: FontWeight.bold,
          color:
              Provider.of<ColorNotifier>(context, listen: false).selectedColor,
        ),
      ),
      style: TextButton.styleFrom(
        padding: EdgeInsets.zero, // Optional: remove default padding
        minimumSize:const Size(0, 0), // Optional: adjust hit area if needed
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
    );
  }




// // this is th password changing function-------------------------------------------------------------------
 Future<String?> handlePasswordReset({
    required BuildContext context,
    required TextEditingController userIdController,
    required TextEditingController oldPasswordController,
    required TextEditingController newPasswordController,
    required TextEditingController retypePasswordController,
  }) async {
    final newPassword = newPasswordController.text.trim();
    final retypePassword = retypePasswordController.text.trim();
    final oldPassword = oldPasswordController.text.trim();
    final userId = userIdController.text.trim();

    if (userId.isNotEmpty &&
        oldPassword.isNotEmpty &&
        newPassword.isNotEmpty &&
        retypePassword.isNotEmpty &&
        newPassword == retypePassword) {
      final response = await postPasswordReset(
        context: context,
        userid: userId,
        oldPassword: oldPassword,
        newPassword: newPassword,
        retypePassword: retypePassword,
      );

      return response; // Return response string
    } else if (newPassword != retypePassword) {
      coreconst(context, 'Passwords do not match',
          "New password and retyped password must be the same");
    } else if (newPassword.isEmpty ||
        retypePassword.isEmpty ||
        userId.isEmpty ||
        oldPassword.isEmpty) {
      coreconst(context, 'Required Fields Missing',
          "Please fill in all the fields before proceeding.");
    }

    return null;
  }


Future<void> handlePasswordResetSubmission({
  required BuildContext context,
  required TextEditingController userIdController,
  required TextEditingController oldPasswordController,
  required TextEditingController newPasswordController,
  required TextEditingController retypePasswordController,
}) async {
  final result = await handlePasswordReset(
    context: context,
    userIdController: userIdController,
    oldPasswordController: oldPasswordController,
    newPasswordController: newPasswordController,
    retypePasswordController: retypePasswordController,
  );

  if (result != null) {
    final decoded = jsonDecode(result);
    final response = decoded['response']['response'][0];
    final message = response['message'];
    final subMessage = response['submessage'];
    final isError = decoded['code'] == 0;

    CoreConsts().showCustomSnackBar(
      context: context,
      showCloseIcon: false,
      borderColor: isError ? Colors.red : Colors.green,
      message: message,
      subMessage: subMessage,
      color: isError ? Colors.red : Colors.green,
      duration: 3,
      leading: isError ? FontAwesomeIcons.circleExclamation : FontAwesomeIcons.circleCheck,
    );
  }
}
