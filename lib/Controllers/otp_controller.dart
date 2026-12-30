import 'dart:convert';
import 'package:homes/Services/Http_Service.dart' show HTTPService;
import 'package:http/http.dart' as http;

class OtpController {
  Future<bool> sendOtp({
    required String mobileNumber,
    required String otp,
  }) async {
    
    final apiUrl = "${HTTPService.emrBaseURL}/flsms/sendsms";

    final body = {
      "otp": otp,
      "smstype": "OTP",
      "organization": HTTPService.otp_organization_name,
      "mobileno": mobileNumber,
    };

    try {
      final response = await http.post(
        Uri.parse(apiUrl),
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode(body),
      );

      return response.statusCode == 200;
    } catch (e) {
      return false;
    }
  }
}