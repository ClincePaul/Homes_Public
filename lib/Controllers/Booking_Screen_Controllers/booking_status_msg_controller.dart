import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:http/http.dart' as http;
import 'package:homes/Services/Http_Service.dart' show HTTPService;
import 'package:homes/Models/Booking_Screen_Models/future_booked_msg_model.dart';

class BookingStatusMsgController {
  Future<FutureBookedMsgModel?> fetchFutureBookedMsg({
    required int hosuHospital,
    required int hopapatient,
    required int hosudoctor,
    required DateTime datePassed,
    required int hospitalCentreCode,
  }) async {
    try {
      final hasNet = await _hasNetwork();
      if (!hasNet) return null;

      final date = datePassed.toIso8601String().split("T")[0];

      final hospitalCode = hospitalCentreCode != 0 ?  hospitalCentreCode :hosuHospital;

      final apiUrl =
          "${HTTPService.emrBaseURL}/flcommon/common/flhopapatientappointmentcheckV2%20$hosudoctor,$hopapatient,$hospitalCode,'$date'";

      debugLog('patient already booked to this doctor controller = $apiUrl');
      final response = await http
          .get(Uri.parse(apiUrl))
          .timeout(const Duration(seconds: 30));

      if (response.statusCode != 200) {
        return null;
      }

      final data = json.decode(response.body);

      return FutureBookedMsgModel.fromJson(data);
    } catch (_) {
      // completely silent failure
      return null;
    }
  }

  Future<bool> _hasNetwork() async {
    try {
      final result = await InternetAddress.lookup('google.com');
      return result.isNotEmpty && result[0].rawAddress.isNotEmpty;
    } catch (_) {
      return false;
    }
  }
}
