import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:homes/Global_Widgets/Booking_Tokens/TOKEN_STATE.dart';
import 'package:homes/Global_Widgets/Booking_Tokens/Token_Button.dart';
import 'package:homes/Global_Widgets/CustomBottomsheet.dart';
import 'package:homes/Global_Widgets/keyboard_Listeners/escape_listener.dart';
import 'package:homes/utils/date_converters/Date_Converter.dart';
import 'package:homes/Models/Booking_Screen_Models/Doctor_Model.dart';
import 'package:homes/Models/Booking_Screen_Models/Token_Model.dart';
import 'package:homes/Global_Widgets/Booking_Tokens/Token_Overlay_Screen.dart';
import 'package:homes/Global_Widgets/Dialogue_Boxes/Error_DialogueBox.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/Models/Patient_Card_Model.dart';
import 'package:homes/Providers/Starting_Page_Provider.dart';
import 'package:homes/constants/color_consts.dart';
import 'package:homes/constants/assets_image_constants.dart';
import 'package:provider/provider.dart';

void openDoctorTokenHolding({
  required BuildContext context,
  required PatientCardModel patient,
  required LoginModel user,
  required String buttonText3,
  required bool showPhoneTokensInsteadOfAllTokens,
  required bool showConfirmButton,
  required String tokenHistoryTokenType,
  required int hospitalcentreCode,
}) {
  final int sectiondata =
      context.read<startingpageprovider>().selectedsection!.toInt();
  final int finanacialyeardata =
      context.read<startingpageprovider>().selectedfinancialyear!.toInt();
  final tokenProvider = context.read<TokenProvider>();
  final List<Token> tokens = mapPatientTokensToTokenModel(patient);

  bool _guardTokenConfirmation = false;

  if (!context.mounted) return;

  CustomBottomSheet.show(
    context: context,
    headerIcon: FontAwesomeIcons.stethoscope,
    headericonSize: 14,
    gapbtheadbody: 8,
    headerText: 'Requested Consultation',
    backgroundColor: Colors.white,
    builder: (context, scrollController) {
      return Container(
        padding: const EdgeInsets.only(left: 4, right: 4, bottom: 2),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(8),
                itemCount: tokens.length,
                itemBuilder: (context, index) {
                  final token = tokens[index];

                  return EscBackHandler(
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 15),
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade100,
                        border: Border.all(color: Colors.grey.shade400),
                        borderRadius: BorderRadius.circular(5),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            flex: 5,
                            child: SingleChildScrollView(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  // Username
                                  if (token.doctordetails?.username.isNotEmpty ==
                                      true) ...[
                                    Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        const FaIcon(
                                          FontAwesomeIcons.userDoctor,
                                          size: 14.5,
                                          color: Color(0xFF37474F),
                                        ),
                                        const SizedBox(width: 6),
                                        Expanded(
                                          child: Text(
                                            token.doctordetails!.username,
                                            softWrap: true,
                                            maxLines:
                                                null, // 🔥 allow unlimited lines
                                            style: const TextStyle(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 12,
                                              color: Color(0xFF37474F),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 10),
                                  ],
                    
                                  // Clinical Unit
                                  if (token.doctordetails?.clinicalUnit
                                          .isNotEmpty ==
                                      true) ...[
                                    Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        const Icon(
                                          Icons.group,
                                          size: 14,
                                          color: Color(0xFF37474F),
                                        ),
                                        const SizedBox(width: 6),
                                        Expanded(
                                          child: Text(
                                            token.doctordetails!.clinicalUnit,
                                            softWrap: true,
                                            maxLines: null,
                                            style: const TextStyle(
                                              fontSize: 11,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 10),
                                  ],
                    
                                  // Date
                                  if (token.bookingDate != null) ...[
                                    Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        const Icon(
                                          Icons.calendar_month,
                                          size: 18,
                                          color: Color(0xFF37474F),
                                        ),
                                        const SizedBox(width: 6),
                                        Expanded(
                                          child: Text(
                                            formatDateToDDMMYYYY(
                                                token.bookingDate!),
                                            softWrap: true,
                                            maxLines: null,
                                            style: const TextStyle(
                                              fontSize: 14,
                                              color: Colors.black87,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          SizedBox(
                            width: 101,
                            child: TokenButton(
                              changeAmountForPatientCardToken: true,
                              token: token,
                              selectedToken: tokenProvider.selectedToken,
                              tokenColor: ColorConstants().hexToColor(
                                  token.tokenColor ?? "#000000", context),
                              onConfirm: (token) async {
                                if (_guardTokenConfirmation) return;
                                _guardTokenConfirmation = true;
                                try {
                                  await tokenProvider.confirmAppointment(
                                    user: user,
                                    token: token,
                                    patientId:
                                        int.tryParse(patient.hoppid ?? '0') ?? 0,
                                    hosufinancialyear: finanacialyeardata,
                                    sucompany: sectiondata,
                                    context: context,
                                    hospitalcentreCode: hospitalcentreCode
                                    
                                  );
                    
                                  if (!context.mounted) return;
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => TokenOverlayScreen(
                                        changeAmountForPatientCardToken: true,
                                        buttonText3: buttonText3,
                                        showConfirmButton: showConfirmButton,
                                        showPhoneTokensInsteadOfAllTokens:
                                            showPhoneTokensInsteadOfAllTokens,
                                       hospitalcentreCode: hospitalcentreCode,
                                        onRefresh: () {
                                          Navigator.pop(context);
                                        },
                                        user: user,
                                        // doctor: widget.doctor!,
                                        doctor: token.doctordetails,
                                        patientId:
                                            int.tryParse(patient.hoppid ?? '0') ??
                                                0,
                                        date: token.bookingDate.toString(),
                                        patient: patient,
                                        selectedToken:
                                            tokenProvider.selectedToken!,
                                      ),
                                    ),
                                  );
                                } catch (error) {
                                  if (!context.mounted) return;
                                  showDialog(
                                    context: context,
                                    barrierDismissible: false,
                                    builder: (context) => ErrorDialogWidget(
                                      logoutdesign: false,
                                      title: 'Confirmation error',
                                      message:
                                          'The token is already on hold. Choose another one',
                                      imagePath: CommonImages.confirmationerror,
                                      buttonText: 'Retry',
                                      onfirstbuttonpressed: () {
                                        Navigator.of(context).pop();
                                      },
                                      showSecondButton: false,
                                      buttonTexttwo: 'Yes',
                                    ),
                                  );
                                } finally {
                                  _guardTokenConfirmation = false;
                                }
                              },
                              bookingTypes: '${token.bookingTypes}',
                              consultationTime: '${token.consultationTime}',
                              morning_or_eveningtoken:
                                  token.mrngOrEvng == 0 ? 'Morning' : 'Evening',
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      );
    },
  );
}

List<Token> mapPatientTokensToTokenModel(PatientCardModel patient) {
  final List<Token> tokens = [];

  final tokenArry = patient.tokenarry;
  if (tokenArry == null || tokenArry.isEmpty) return tokens;

  for (final item in tokenArry) {
    final bookingJson = item['booking'];

    if (bookingJson is! Map<String, dynamic>) continue;

    // -------------------------------
    // Parse Doctor (if available)
    // -------------------------------
    // Doctor? doctor;

    // final doctorList = bookingJson['doctordetails'];
    // if (doctorList is List && doctorList.isNotEmpty) {
    //   final doctorJson = doctorList.first;
    //   if (doctorJson is Map<String, dynamic>) {
    //     doctor = Doctor.fromJson(doctorJson);
    //   }
    // }

    Doctor? doctor;

    final doctorJson = bookingJson['doctordetails'];
    if (doctorJson is Map<String, dynamic> && doctorJson.isNotEmpty) {
      doctor = Doctor.fromJson(doctorJson);
    }

    // -------------------------------
    // Parse Token
    // -------------------------------
    final token = Token.fromJson(bookingJson);

    // -------------------------------
    // Attach Doctor to Token
    // -------------------------------
    token.doctordetails = doctor;

    tokens.add(token);
  }

  return tokens;
}
