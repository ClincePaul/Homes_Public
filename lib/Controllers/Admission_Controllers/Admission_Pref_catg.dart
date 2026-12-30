import 'dart:convert';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:http/http.dart' as http;
import 'package:homes/Services/HTTP_Service.dart';

class AdmissionPrefCatg {
  /// Fetches the preferred category list from the server.
  Future<Map<String, dynamic>?> fetchPrefCatg() async {
    final String url =
        '${HTTPService.emrBaseURL}/fladmisssioncommon/common/rnddhosubedcategory';

   debugLog('AdmissionPrefCatg url is  == $url');
    try {
      final http.Response response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        try {
          final Map<String, dynamic> responseBody = json.decode(response.body);
          return responseBody;
        } catch (e) {
          throw FormatException('Invalid JSON format: ${e.toString()}');
        }
      } else {
        throw HttpException(
          'Request failed with status: ${response.statusCode}',
          uri: Uri.parse(url),
        );
      }
    } on http.ClientException catch (e) {
      throw HttpException('HTTP client error: ${e.message}', uri: Uri.parse(url));
    } on FormatException catch (e) {
      throw FormatException('Response format error: ${e.message}');
    } catch (e) {
      throw Exception('Unexpected error occurred: ${e.toString()}');
    }
  }
}

class HttpException implements Exception {
  final String message;
  final Uri? uri;

  HttpException(this.message, {this.uri});

  @override
  String toString() => uri != null ? 'HttpException: $message (URI: $uri)' : 'HttpException: $message';
}
