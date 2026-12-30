import 'dart:convert';

import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Models/Booking_Screen_Models/Doctor_List_Model.dart';
import 'package:homes/Services/Http_Service.dart' show HTTPService;
import 'package:http/http.dart' as http;

class DoctorListController {
 
  Future<DoctorsList?> doctorCards() async {
     
     String apiUrl = '${HTTPService.emrBaseURL}/flcommon/common/flhosuconsultantlist';
  
      debugLog('doctors url is  == $apiUrl');

    try {
      final response = await http.get(Uri.parse(apiUrl));

      if (response.statusCode == 200) {
       
        // Decode JSON string to a Map
        final Map<String, dynamic> responseBody = json.decode(response.body);

        // Convert to DoctorsList object
        return DoctorsList.fromJson(responseBody);
      } else {
        return null;
      }
    } catch (e) {
      return null;
    }
  }
}

