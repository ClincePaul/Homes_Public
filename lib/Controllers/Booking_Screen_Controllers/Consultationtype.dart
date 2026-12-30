import 'dart:convert';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Services/Http_Service.dart' show HTTPService;
import 'package:http/http.dart' as http;

class ConsultationTypeService {
  Future<Map<String, dynamic>> fetchConsultationType(
    int hosuconsultant ,
     int hopapatient ,
      DateTime? datePassed,
      int hospitalCentreCode,
      int hosuHospital,
       ) async {

     int passingHosuHospital = hospitalCentreCode !=0 ? hospitalCentreCode : hosuHospital;
    String url =
        "${HTTPService.emrBaseURL}/flcommon/common/flhopapatientconsultationtypeV2%20$hosuconsultant,$hopapatient,'$datePassed',$passingHosuHospital";


     debugLog('consultation type patient cards leftedge color url is  == $url');

    try {
      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        final jsonResponse = json.decode(response.body);
      

        return jsonResponse as Map<String, dynamic>;
      } else {
        return {};
      }
    } catch (e) {
      rethrow;
    }
  }
}
