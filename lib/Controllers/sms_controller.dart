import 'dart:convert';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Services/Http_Service.dart' show HTTPService;
import 'package:http/http.dart' as http;

class SMSController {
  static Future<void> sendBookingSMS({
    required String mobileno,
    required String tokenNo,
    required String doctorName,
    required String bookingDate,
    required String consultationTime,
    required String organization,
    required String smstype,
    required String bookingFromDate,
    required bool isBookingSms,
    required String patientID,
    required String patientName,
  }) async {
    try {
      final smsUrl = "${HTTPService.emrBaseURL}/flsms/sendsms";

      final Map<String, String> body;

   if(isBookingSms == true){
      body = {
        "smstype": smstype,
        "organization": organization,
        "mobileno": mobileno,
        "token": tokenNo,
        "doctorname": doctorName,
        "bookingdate": bookingDate,
        "consultationtime": consultationTime,
        "name" : patientName,
        "patientid":patientID
      };
   }else{
     body = {
              "smstype": smstype,
              "organization":  organization,
              "mobileno": mobileno, 
              "token": tokenNo,  // Extract token number
              "doctorname": doctorName,  // You can dynamically add this if it's in your data
              "bookingfromdate":bookingFromDate,  // Extract booking date
              "bookingdate": bookingDate,  // Extract booking date
              "consultationtime":consultationTime, // Use the postpone consultation time from the token
              "name" : patientName,
              "patientid":patientID
            };
   }
      

      debugLog("Sending SMS after booking with body: $body");

      final response = await http
          .post(
            Uri.parse(smsUrl),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode(body),
          )
          .timeout(const Duration(seconds: 15));

      if (response.statusCode == 200) {
        debugLog("SMS Sent successfully.");
      } else {
        debugLog("Failed to send SMS. Status Code: ${response.statusCode}");
      }
    } catch (e) {
      debugLog("Error sending SMS: $e");
    }
  }
}
