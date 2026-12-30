import 'dart:convert';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Models/Booking_Screen_Models/Doctor_Detail_Screen_ClinicalUnit_Model.dart';
import 'package:homes/Models/Booking_Screen_Models/Doctor_Detail_Screen_Consultant_Model.dart';
import 'package:homes/Models/Booking_Screen_Models/Doctor_Detail_Screen_Token_Model.dart' show Token;
import 'package:homes/Models/Booking_Screen_Models/Doctor_Detail_Screen_User_Model.dart';
import 'package:homes/Models/Booking_Screen_Models/Doctor_Details_Screen_DateType_Model.dart';
import 'package:homes/Models/Booking_Screen_Models/Doctor_Details_Screen_FormatType_Model.dart';
import 'package:homes/Services/Http_Service.dart' show HTTPService;

import 'package:http/http.dart' as http;


class Datetype {
  final String apiUrl = '${HTTPService.emrBaseURL}/flcommon/common/flladropdown%2034';
  
  Future<DataModel> fetchData() async {
         debugLog('format url is  ==$apiUrl');
    final response = await http.get(Uri.parse(apiUrl));

    if (response.statusCode == 200) {
      // If the server returns a 200 OK response, parse the JSON.
      return DataModel.fromJson(jsonDecode(response.body));
    } else {
      // If the response is not OK, throw an exception.
      throw Exception('Failed to load data');
    }
  }
  
}




//class for formate type ---------------------------------------------------------

class formatetype {
  final String apiUrl = '${HTTPService.emrBaseURL}/flcommon/common/flladropdown%2055';

  Future<FormateType> fetchData() async {
    final response = await http.get(Uri.parse(apiUrl));
     
    if (response.statusCode == 200) {
      // If the server returns a 200 OK response, parse the JSON.
      return FormateType.fromJson(jsonDecode(response.body));
    } else {
      // If the response is not OK, throw an exception.
      throw Exception('Failed to load data');
    }
  }

}





//class  for consultants ----------------------------------------------------------------------------

class ConsultantsService {
  final String apiUrl =
      '${HTTPService.emrBaseURL}/flcommon/common/flladropdown%2036';

  Future<Consultants> fetchConsultants() async {
     debugLog('consultants details in doctor detail screen is ==$apiUrl');
    final response = await http.get(Uri.parse(apiUrl));

    if (response.statusCode == 200) {
      return Consultants.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to load consultants data');
    }
  }
}






//class  for  User ----------------------------------------------------------------------------
class UsersService {
  final String apiUrl = '${HTTPService.emrBaseURL}/flcommon/common/flladropdown%2038';

  Future<Users> fetchUsers() async {
   
    final response = await http.get(Uri.parse(apiUrl));

    if (response.statusCode == 200) {
      return Users.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to load users data');
    }
  }
}





class DoctorDetailTokenService {
  final String apiUrl = '${HTTPService.emrBaseURL}/flcommon/common/flladropdown%2035';

  Future<Token> fetchTokendetails() async {
 
    try {
      final response = await http.get(Uri.parse(apiUrl));

      if (response.statusCode == 200) {
        return Token.fromJson(jsonDecode(response.body));
      } else {
        throw Exception('Failed to load token data: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching token data: $e');
    }
  }
}






class ClinicalunitService {
  final String apiUrl = '${HTTPService.emrBaseURL}/flcommon/common/flladropdown%2037';

  Future<Clinicalunits> fetchClinicalunits() async {
   
    try {
      final response = await http.get(Uri.parse(apiUrl));

      if (response.statusCode == 200) {
        return Clinicalunits.fromJson(jsonDecode(response.body));
      } else {
        throw Exception('Failed to load token data: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching token data: $e');
    }
  }
}