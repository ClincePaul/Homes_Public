import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/Appbars/CommonAppbar.dart';
import 'package:homes/Global_Widgets/Booking_Tokens/Token_Overlay.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/constants/color_consts.dart';

class TokenOverlayScreen extends StatelessWidget {
  final VoidCallback onRefresh;
  final LoginModel user;
  final dynamic doctor;
  final int patientId;
  final String date;
  final dynamic patient;
  final dynamic selectedToken;
  final bool showPhoneTokensInsteadOfAllTokens;
  final String? buttonText3;
  final bool? showConfirmButton;
  final bool changeAmountForPatientCardToken;
  final int hospitalcentreCode;

  const TokenOverlayScreen({
    super.key,
    required this.onRefresh,
    required this.user,
    required this.doctor,
    required this.patientId,
    required this.date,
    required this.patient,
    required this.selectedToken,
    required this.showPhoneTokensInsteadOfAllTokens,
    this.buttonText3,
    this.showConfirmButton,
    required this.changeAmountForPatientCardToken,
    required this.hospitalcentreCode,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: showPhoneTokensInsteadOfAllTokens
          ? const Color.fromARGB(255, 236, 250, 237)
          : Colors.white,
      appBar: CommonAppbar(
        user: user,
        name: user.data?.userdata.username ?? '',
        dept: user.data?.userdata.department ?? '',
        showActions: true,
        gotohome: false,
        // showBackButton: true,
      ),
      body: WillPopScope(
        onWillPop: () async {
          // Navigate to a new screen when the back button is pressed
          CoreConsts().showCustomSnackBar(
              leading: Icons.reply,
              context: context,
              borderColor: ColorConstants.brightOrange2,
              message: "No back action",
              subMessage: "Use the above back button to return.",
              color: Colors.orange.shade700);

          // Prevent the back button from working (don't pop the current screen)
          return false;
        },
        child: Column(
          children: [
            Expanded(
              child: TokenOverlayWidget(
                onRefresh: onRefresh,
                user: user,
                doctor: doctor,
                patientId: patientId,
                date: date,
                patient: patient,
                selectedToken: selectedToken,
                showPhoneTokensInsteadOfAllTokens:
                    showPhoneTokensInsteadOfAllTokens,
                showConfirmButton: showConfirmButton,
                buttonText3: buttonText3,
                changeAmountForPatientCardToken:
                    changeAmountForPatientCardToken,
                hospitalcentreCode: hospitalcentreCode,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
