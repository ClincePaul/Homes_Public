import 'dart:io';
import 'dart:typed_data';
import 'dart:convert';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Services/Http_Service.dart' show HTTPService;
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';

// Future<String> storingpdfdatainsystemCache(
//     Uint8List pdfData) async {
//   try {


//     // 1. Store PDF in temp directory
//     final tempDir = await getTemporaryDirectory();
//     final filePath = '${tempDir.path}/print_temp.pdf';
//     final file = File(filePath);
//     await file.writeAsBytes(pdfData);


//     // 2. Upload to server
//     String uploadUrl =
//         '${HTTPService.emrBaseURL}/file/fileupload/emr/document';

//     debugLog('upload file to server link is == $uploadUrl');

//     var request =
//         http.MultipartRequest('POST', Uri.parse(uploadUrl));
//     request.files.add(
//       await http.MultipartFile.fromPath('file', file.path),
//     );

//     final response = await request.send();

//     if (response.statusCode == 200) {
//       var responseData = await response.stream.bytesToString();
//       var jsonResponse = jsonDecode(responseData);
//       final fileUri = jsonResponse['fileuri'];


//       // If later needed, you can also return fileUri
//       return fileUri;
//     } else {
//       throw Exception('Failed to upload file');
//     }
//   } catch (e) {
//     throw Exception(e.toString());
//   }
// }


//below function is for saving edited patients file in server and clearing that cache from our system above code doesnot clear the cache

Future<String> storingpdfdatainsystemCache(Uint8List pdfData) async {
  File? file; // Declare here so we can delete later
  try {
  

    // 1. Store PDF in temp directory
    final tempDir = await getTemporaryDirectory();
    final filePath = '${tempDir.path}/print_temp.pdf';
    file = File(filePath);
    await file.writeAsBytes(pdfData);

 
    // 2. Upload to server
    String uploadUrl =
        '${HTTPService.emrBaseURL}/file/fileupload/emr/document';

    debugLog('upload file to server link is == $uploadUrl');

    var request = http.MultipartRequest('POST', Uri.parse(uploadUrl));
    request.files.add(
      await http.MultipartFile.fromPath('file', file.path),
    );

    final response = await request.send();

    if (response.statusCode == 200) {
      var responseData = await response.stream.bytesToString();
      var jsonResponse = jsonDecode(responseData);
      final fileUri = jsonResponse['fileuri'];

      return fileUri;
    } else {
      throw Exception('Failed to upload file');
    }
  } catch (e) {
    throw Exception(e.toString());
  } finally {
    // 3. Clean up the temp file
    try {
      if (file != null && await file.exists()) {
        await file.delete();
        debugLog('Temporary file deleted from cache');
      }
    } catch (e) {
      //
    }
  }
}
