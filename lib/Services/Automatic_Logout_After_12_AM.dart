import 'dart:async';

import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/Dialogue_Boxes/error_dialogue_boxes_helper_method.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:homes/View/login_folder/Login_Screen.dart';
import 'package:homes/main.dart';
import 'package:provider/provider.dart';

void scheduleMidnightDialogFromBackend(DateTime backendTime) {
  if (isMidnightTimerStarted) return; // 👈 IMPORTANT
  isMidnightTimerStarted = true;

  showAutomaticLogoutTimer?.cancel();

  DateTime nextMidnight = DateTime(
    backendTime.year,
    backendTime.month,
    backendTime.day,
    24,
  );

  if (backendTime.isAfter(nextMidnight)) {
    nextMidnight = nextMidnight.add(const Duration(days: 1));
  }

  final duration = nextMidnight.difference(backendTime);

  showAutomaticLogoutTimer = Timer(duration, () {
    showMidnightDialog();
  });
}

void resetMidnightTimerOnLogout() {
  showAutomaticLogoutTimer?.cancel();
  showAutomaticLogoutTimer = null;
  isMidnightTimerStarted = false;
}

void showMidnightDialog() {
  final context = showAutomaticLogoutDialogue.currentContext;
  if (context == null) return;
  showLeaveWithoutConsultingDialog.show(
    context: context,
    confirmButtonColor: Provider.of<ColorNotifier>(context, listen: false).selectedColor,
    headerBackgroundColor:
        Provider.of<ColorNotifier>(context, listen: false).selectedColor,
    heading: 'Session Expired',
    message:'It’s a new day! You’ll need to log out and log in again to continue',
    confirmButtonText: 'Log out',
    confirmbuttontextcolor: Colors.white,
    headingTextColor: Colors.white,
    onlyshowconfirmbutton: true,
    cancelbuttoncolor:
        Provider.of<ColorNotifier>(context, listen: false).selectedColor,
    onConfirm: () {
      resetMidnightTimerOnLogout();
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(
          builder: (context) => const LoginPage(
            section: false,
          ),
        ),
        (route) => false,
      );
    },
  );
}
