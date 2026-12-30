import 'dart:convert';
import 'dart:typed_data';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Models/patient_edit_history_model.dart';
import 'package:homes/Services/Http_Service.dart' show HTTPService;
import 'package:http/http.dart' as http;

class ShowPatientEditHistory {

  Future<EditHistoryResponse> fetchEditHistory(int hopaPatient) async {
    final String apiUrl =
        '${HTTPService.jasperbaseurl}/flcommon/common/flpatientregistrationformhistory%20$hopaPatient';
   debugLog('fetchEditHistory api url is  = $apiUrl');
    try {
      final response = await http
          .get(Uri.parse(apiUrl));

      if (response.statusCode == 200) {
        final responseBody = json.decode(response.body) as Map<String, dynamic>;
        return EditHistoryResponse.fromJson(responseBody);
      } else {
        throw Exception(
            'Failed to load edit history. Status code: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching edit history: $e');
    }
  }
}



//show edited history jaspers-----------------



class PdfController {
  Future<Uint8List> fetchPdf(String url) async {
    try {
      final response = await http.get(Uri.parse(url));
     
      if (response.statusCode == 200) {
        return response.bodyBytes;
      } else {
        throw Exception('Failed to fetch PDF: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching PDF: $e');
    }
  }
}
