import 'dart:convert';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Services/Http_Service.dart' show HTTPService;
import 'package:http/http.dart' as http;

class SaveEditedFilesController {
  Future<bool> saveEditedFile({
    required String fileName,
    required int hopapatient,
    required int entryUser,
  }) async {
    String url =
        '${HTTPService.emrBaseURL}/patientportal/RnSave'; // change this

    var patientInfoSaving = {
      "group": {
        "option": "flhoparegistrationformurl1",
        'filename': fileName,
        'hopapatient': hopapatient,
        'entryuser': entryUser,
      }
    };
  

    debugLog(' save edited copy of registration form url  == $url');
    debugLog('saving data = $patientInfoSaving');

    try {
      final response = await http.post(
        Uri.parse(url),
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode(patientInfoSaving),
      );
 
      if (response.statusCode == 200 || response.statusCode == 201) {
    
        return true;
      } else {
        return false;
      }
    } catch (e) {
      return false;
    }
  }
}
