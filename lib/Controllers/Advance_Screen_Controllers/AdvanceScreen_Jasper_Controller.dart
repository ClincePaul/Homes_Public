


import 'dart:typed_data';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Services/Http_Service.dart' show HTTPService;
import 'package:http/http.dart' as http;


class JasperReportController {
  Future<Uint8List?> fetchPdfReport(int responseCode) async {
   
    final url =
        '${HTTPService.jasperbaseurl}/jrcommon/jrcommonbreport/jrcommonreceiptprint($responseCode,\'A\',1)/0/PatientAdvanceReciept';
       debugLog('Advance fund Jasper Controller url is  === : $url');
    try {
      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
     
        return response.bodyBytes;
      } else {
     
        return null;
      }
    } catch (e) {
      return null;
    }
  }
}
