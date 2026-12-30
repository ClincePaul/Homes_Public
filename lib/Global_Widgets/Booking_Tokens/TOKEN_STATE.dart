import 'package:flutter/material.dart';
import 'package:homes/Controllers/Booking_Screen_Controllers/Token_controller.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Models/Booking_Screen_Models/Token_Model.dart';
import 'package:homes/Models/Login_Screen_Model.dart';

class TokenProvider extends ChangeNotifier {
  final TokenController _tokenController = TokenController();
  bool _isDisposed = false;

  Future<TokenModel?>? futureTokens; // ✅ Make it nullable

  Token? selectedToken;

  bool get isDisposed => _isDisposed;

  @override
  void dispose() {
    _isDisposed = true;
    super.dispose();
  }


  Future<void> fetchTokens(int consultationId, int patientId, String date,
      int code, bool showPhoneTokensInsteadOfAllTokens , String tokenHistoryTokenTypeCode , int hosuHospital , int hospitalCentreCode) async {
    if (_isDisposed) return;
    futureTokens = _tokenController.fetchTokens(consultationId, patientId, date,
        code, showPhoneTokensInsteadOfAllTokens , tokenHistoryTokenTypeCode , hosuHospital , hospitalCentreCode);
    notifyListeners();
  }

  // Confirm appointment method
  Future<void> confirmAppointment(
      {required LoginModel user,
      required Token token,
      required hosufinancialyear,
      required sucompany,
      required int patientId,
      required BuildContext context,
      required int hospitalcentreCode,
      }) async {
    if (_isDisposed) return;
  

    final result = await _tokenController.confirmAppointment(
        user: user,
        token: token,
        patientId: patientId,
        context: context,
        hosufinancialyear: hosufinancialyear,
        sucompany: sucompany,
        hospitalCentreCode: hospitalcentreCode,
        );
    if (result == true) {
      selectedToken = token;

      debugLog("token controllers financyal year is ==========================$hosufinancialyear");
     debugLog("token controllers section is ==========================$sucompany");
     
      notifyListeners(); // Notify listeners about the selected token
    } else {
      throw Exception("Token is already on hold");
    }
  }
}


