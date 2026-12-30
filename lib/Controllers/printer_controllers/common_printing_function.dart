// import 'dart:io';
// import 'dart:typed_data';
// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:homes/Global_Widgets/debug_Print.dart';
// import 'package:homes/Global_Widgets/notifications/core_consts.dart';
// import 'package:homes/Services/Http_Service.dart';
// import 'package:path_provider/path_provider.dart';
// import 'package:http/http.dart' as http;
// import 'package:font_awesome_flutter/font_awesome_flutter.dart';
// import 'package:syncfusion_flutter_pdf/pdf.dart' as sPdf;
// import 'dart:ui' show Offset, Size;

// //------------------------------------------
// // PDF resizing to A5
// //------------------------------------------
// Future<Uint8List> ensureA5Pdf(Uint8List originalPdf) async {
//   // Load the original PDF
//   final sPdf.PdfDocument document = sPdf.PdfDocument(inputBytes: originalPdf);
//   // Create a new A5 PDF document
//   final sPdf.PdfDocument newDocument = sPdf.PdfDocument();
//   // Set all pages in this document to A5
//   newDocument.pageSettings = sPdf.PdfPageSettings(
//     sPdf.PdfPageSize.a5,
//     sPdf.PdfPageOrientation.portrait,
//   );
//   // Loop through each page of the original document
//   for (int i = 0; i < document.pages.count; i++) {
//     final sPdf.PdfPage oldPage = document.pages[i];
//     // Add a new page (A5)
//     final sPdf.PdfPage newPage = newDocument.pages.add();
//     // Create a template of the old page
//     final sPdf.PdfTemplate template = oldPage.createTemplate();
//     // Draw and scale it to fit new A5 page size
//     newPage.graphics.drawPdfTemplate(
//       template,
//       const Offset(0, 0),
//       Size(
//         newPage.getClientSize().width,
//         newPage.getClientSize().height,
//       ),
//     );
//   }
//   // Save new document
//   final List<int> bytes = newDocument.saveSync();
//   // Clean up
//   document.dispose();
//   newDocument.dispose();
//   return Uint8List.fromList(bytes);
// }

// //------------------------------------------
// // Windows default printer
// //------------------------------------------
// Future<String?> getWindowsDefaultPrinter() async {
//   try {
//     // ---------- Try WMIC (Windows 7 / 10) ----------
//     final wmicResult = await Process.run(
//       'wmic',
//       ['printer', 'where', 'Default="TRUE"', 'get', 'Name'],
//     );

//     if (wmicResult.exitCode == 0) {
//       final lines = wmicResult.stdout
//           .toString()
//           .split('\n')
//           .map((e) => e.trim())
//           .where((e) => e.isNotEmpty && e.toLowerCase() != 'name')
//           .toList();

//       if (lines.isNotEmpty) {
//         return lines.first;
//       }
//     }

//     // ---------- Fallback: PowerShell (Windows 10 / 11) ----------
//     final psResult = await Process.run(
//       'powershell',
//       [
//         '-NoProfile',
//         '-Command',
//         '(Get-CimInstance Win32_Printer | Where-Object { \$_.Default -eq \$true }).Name'
//       ],
//     );

//     if (psResult.exitCode == 0) {
//       final printerName = psResult.stdout.toString().trim();
//       if (printerName.isNotEmpty) {
//         return printerName;
//       }
//     }
//   } catch (e) {
//     debugLog('⚠️ Error getting default printer: $e');
//   }

//   return null;
// }

// //------------------------------------------
// // Unified print function
// //------------------------------------------
// bool _isPrinting = false;

// Future<void> printallPdf({
//   required Uint8List pdfData,
//   required BuildContext context,
//   required  String targetPrinterName,
//   required String mobilePrinter,
// }
// ) async {
//   if (_isPrinting) return;
//   _isPrinting = true;

//   try {
//     if (pdfData.isEmpty) throw Exception('PDF data is empty.');

//     if (Platform.isWindows) {
//       // Ensure PDF is in correct format for Windows
//       pdfData = await ensureA5Pdf(pdfData);
//       // Use given printer if available, otherwise fetch Windows default
//       if (targetPrinterName.trim().isEmpty) {
//         final defaultPrinter = await getWindowsDefaultPrinter();
//         if (defaultPrinter == null || defaultPrinter.isEmpty) {
//           throw Exception('No printer specified and no default printer found on Windows.');
//         }
//         targetPrinterName = defaultPrinter;
//       }

//       await _printToWindowsPrinter(pdfData, context, targetPrinterName);
//     } else {
//       // Mobile: always use the provided printer name
//       await _printUsingMobile(pdfData, context, mobilePrinter);
//     }
//   } catch (e) {
//     if (context.mounted) {
//       Future.microtask(() {
//         CoreConsts().showCustomSnackBar(
//           leading: FontAwesomeIcons.faceSadTear,
//           context: context,
//           message: 'Print Failed',
//           subMessage: e.toString(),
//           color: Colors.red,
//         );
//       });
//     }
//   } finally {
//     _isPrinting = false;
//   }
// }

// //------------------------------------------
// // Windows printing using SumatraPDF
// //------------------------------------------
// Future<void> _printToWindowsPrinter(
//     Uint8List pdfData, BuildContext context, String targetPrinterName) async {
//   try {
//     final tempDir = await getTemporaryDirectory();
//     final tempPath = '${tempDir.path}/temp_print.pdf';
//     final file = File(tempPath);
//     await file.writeAsBytes(pdfData);

//     final exePath = await _prepareSumatraPDF();

//     final printSettings = 'page=a5,fit,nodialog';

//     final result = await Process.run(exePath, [
//       '-print-to',
//       targetPrinterName,
//       '-print-settings',
//       printSettings,
//       '-silent',
//       tempPath,
//     ]);

//     debugLog('📦 SumatraPDF exit code: ${result.exitCode}');
//     if (result.stderr.toString().isNotEmpty) debugLog(result.stderr);

//     if (result.exitCode != 0) {
//       throw Exception('SumatraPDF printing error: ${result.stderr}');
//     }

//     if (await file.exists()) await file.delete();

//     if (context.mounted) {
//       CoreConsts().showCustomSnackBar(
//         leading: FontAwesomeIcons.checkCircle,
//         context: context,
//         message: 'Print Successful',
//         subMessage: 'Document sent to "$targetPrinterName"',
//         color: Colors.green,
//       );
//     }
//   } catch (e) {
//     if (context.mounted) {
//       CoreConsts().showCustomSnackBar(
//         leading: FontAwesomeIcons.faceSadTear,
//         context: context,
//         message: 'Print Failed',
//         subMessage: e.toString(),
//         color: Colors.red,
//       );
//     }
//   }
// }

// Future<String> _prepareSumatraPDF() async {
//   final byteData =
//       await rootBundle.load('assets/Sumatra/SumatraPDF-3.5.2-64.exe');
//   final appDir = await getApplicationSupportDirectory();
//   final exePath = '${appDir.path}/SumatraPDF.exe';
//   final exeFile = File(exePath);

//   if (!exeFile.existsSync()) {
//     await exeFile.writeAsBytes(byteData.buffer.asUint8List());

//     debugLog('📦 SumatraPDF extracted to $exePath');
//   }

//   return exePath;
// }

// //------------------------------------------
// // Mobile printing / upload
// //------------------------------------------

// Future<void> _printUsingMobile(
//     Uint8List pdfData, BuildContext context, String printerName) async {
//   try {
//     pdfData = await ensureA5Pdf(pdfData);

//     final tempDir = await getTemporaryDirectory();
//     final filePath = '${tempDir.path}/print_temp.pdf';
//     final file = File(filePath);
//     await file.writeAsBytes(pdfData);

//     await uploadFileToServer(file, context, printerName);
//   } catch (e) {
//     if (context.mounted) {
//       CoreConsts().showCustomSnackBar(
//         context: context,
//         message: 'Upload Failed',
//         subMessage: e.toString(),
//         color: Colors.red,
//       );
//     }
//   }
// }

// //------------------------------------------
// // Upload PDF to server for mobile printing
// //------------------------------------------
// Future<String> uploadFileToServer(
//     File fileToUpload, BuildContext context, String printerName) async {
//   String uploadUrl =
//       // '${'http://localhost:7170'}/fileupload/emr/printdocument';
//       '${HTTPService.emrBaseURL}/file/fileupload/emr/printdocument';

//   debugLog(' upload file to server link is  == $uploadUrl');
//   var request = http.MultipartRequest('POST', Uri.parse(uploadUrl));
//   request.files
//       .add(await http.MultipartFile.fromPath('file', fileToUpload.path));

//   final response = await request.send();
//   if (response.statusCode == 200) {
//     var responseData = await response.stream.bytesToString();
//     var jsonResponse = jsonDecode(responseData);
//     final fileUri = jsonResponse['fileuri'];
//     await _callPrintFileApi(context, fileUri, printerName);
//     return fileUri;
//   } else {
//     throw Exception('Failed to upload file');
//   }
// }

// //------------------------------------------
// // Call server API to print file
// //------------------------------------------
// Future<void> _callPrintFileApi(
//     BuildContext context, String fileName, String printerName) async {
//   //final url = Uri.parse('${'http://localhost:7177'}/printfile'); //tst
//   final url = Uri.parse('${HTTPService.emrBaseURL}/flpdf/printfile');

//   final body = {
//     "heading1": fileName,
//     "heading2": printerName,
//   };

//   try {
//     final response = await http.post(
//       url,
//       headers: {'Content-Type': 'application/json'},
//       body: jsonEncode(body),
//     );

//     if ((response.statusCode == 201 || response.statusCode == 200) &&
//         context.mounted) {
//       final data = jsonDecode(response.body);
//       CoreConsts().showCustomSnackBar(
//         leading: FontAwesomeIcons.fileUpload,
//         context: context,
//         message: 'Printed Successfully',
//         subMessage: '✅ File: ${data['heading1']}\nPrinter: ${data['heading2']}',
//         color: Colors.green,
//       );
//     } else if (context.mounted) {
//       CoreConsts().showCustomSnackBar(
//         leading: FontAwesomeIcons.triangleExclamation,
//         context: context,
//         message: 'Print Failed',
//         subMessage: 'Failed to print PDF data',
//         color: Colors.red,
//       );
//     }
//   } catch (e) {
//     debugLog('🔥 Error in print API: $e');
//   }
// }

import 'dart:io';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/Services/Http_Service.dart';
import 'package:homes/Controllers/printer_controllers/labelcard_zpl_function.dart';
import 'package:homes/utils/platform_checker/platform_utils.dart';
import 'package:path_provider/path_provider.dart';
import 'package:http/http.dart' as http;
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:syncfusion_flutter_pdf/pdf.dart' as sPdf;

//------------------------------------------
// PDF resizing to A5
//------------------------------------------
Future<Uint8List> ensureA5Pdf(Uint8List originalPdf) async {
  // Load the original PDF
  final sPdf.PdfDocument document = sPdf.PdfDocument(inputBytes: originalPdf);
  // Create a new A5 PDF document
  final sPdf.PdfDocument newDocument = sPdf.PdfDocument();
  // Set all pages in this document to A5
  newDocument.pageSettings = sPdf.PdfPageSettings(
    sPdf.PdfPageSize.a5,
    sPdf.PdfPageOrientation.portrait,
  );
  // Loop through each page of the original document
  for (int i = 0; i < document.pages.count; i++) {
    final sPdf.PdfPage oldPage = document.pages[i];
    // Add a new page (A5)
    final sPdf.PdfPage newPage = newDocument.pages.add();
    // Create a template of the old page
    final sPdf.PdfTemplate template = oldPage.createTemplate();
    // Draw and scale it to fit new A5 page size
    newPage.graphics.drawPdfTemplate(
      template,
      const Offset(0, 0),
      Size(
        newPage.getClientSize().width,
        newPage.getClientSize().height,
      ),
    );
  }
  // Save new document
  final List<int> bytes = newDocument.saveSync();
  // Clean up
  document.dispose();
  newDocument.dispose();
  return Uint8List.fromList(bytes);
}

//------------------------------------------
// Windows default printer
//------------------------------------------
Future<String?> getWindowsDefaultPrinter() async {
  try {
    // ---------- Try WMIC (Windows 7 / 10) ----------
    final wmicResult = await Process.run(
      'wmic',
      ['printer', 'where', 'Default="TRUE"', 'get', 'Name'],
    );

    if (wmicResult.exitCode == 0) {
      final lines = wmicResult.stdout
          .toString()
          .split('\n')
          .map((e) => e.trim())
          .where((e) => e.isNotEmpty && e.toLowerCase() != 'name')
          .toList();

      if (lines.isNotEmpty) {
        return lines.first;
      }
    }

    // ---------- Fallback: PowerShell (Windows 10 / 11) ----------
    final psResult = await Process.run(
      'powershell',
      [
        '-NoProfile',
        '-Command',
        '(Get-CimInstance Win32_Printer | Where-Object { \$_.Default -eq \$true }).Name'
      ],
    );

    if (psResult.exitCode == 0) {
      final printerName = psResult.stdout.toString().trim();
      if (printerName.isNotEmpty) {
        return printerName;
      }
    }
  } catch (e) {
    debugLog('⚠️ Error getting default printer: $e');
  }

  return null;
}

//------------------------------------------
// Unified print function
//------------------------------------------
bool _isPrinting = false;

Future<void> printallPdf({
  required Uint8List pdfData,
  required BuildContext context,
  required String targetPrinterName,
  required String mobilePrinter,
  bool? labelPrinter,
  Map<String, dynamic>? labelCardProperties,
  bool? cardprinter,
}) async {
  if (_isPrinting) return;
  _isPrinting = true;

  try {
    if (PlatformUtils.isComputer()) {
      if (targetPrinterName.trim().isEmpty) {
        if (pdfData.isEmpty) throw Exception('PDF data is empty.');
        pdfData = await ensureA5Pdf(pdfData);
        final defaultPrinter = await getWindowsDefaultPrinter();
        if (defaultPrinter == null || defaultPrinter.isEmpty) {
          throw Exception(
              'No printer specified and no default printer found on Windows.');
        }
        targetPrinterName = defaultPrinter;
        await _printToWindowsPrinter(pdfData, context, targetPrinterName);
        
      } else if (targetPrinterName.trim().isNotEmpty &&
          labelPrinter != null &&
          labelPrinter == true &&
          labelCardProperties != null) {
            labelCardApiPrinting(
              context, 
              labelCardProperties,
              targetPrinterName
            );
        return;
      } else if (targetPrinterName.trim().isNotEmpty &&  cardprinter != null   && cardprinter == true &&
          labelCardProperties != null) {
              labelCardApiPrinting(
              context, 
              labelCardProperties,
              targetPrinterName
            );
      }
    } 
    else {
       if(mobilePrinter.trim().isNotEmpty && labelPrinter != null && labelPrinter == true && labelCardProperties != null){
         labelCardApiPrinting(
              context, 
              labelCardProperties,
              mobilePrinter
            );
       }else if(mobilePrinter.trim().isNotEmpty &&  cardprinter != null   && cardprinter == true &&
          labelCardProperties != null){
           labelCardApiPrinting(
              context, 
              labelCardProperties,
              mobilePrinter
            );
       }else{
         await _printUsingMobile(pdfData, context, mobilePrinter);
       }

    }
  } catch (e) {
    if (context.mounted) {
      Future.microtask(() {
        CoreConsts().showCustomSnackBar(
          leading: FontAwesomeIcons.faceSadTear,
          context: context,
          message: 'Print Failed',
          subMessage: e.toString(),
          color: Colors.red,
        );
      });
    }
  } finally {
    _isPrinting = false;
  }
}



//------------------------------------------
// Windows printing using SumatraPDF
//------------------------------------------
Future<void> _printToWindowsPrinter(
    Uint8List pdfData, BuildContext context, String targetPrinterName) async {
  try {
    final tempDir = await getTemporaryDirectory();
    final tempPath = '${tempDir.path}/temp_print.pdf';
    final file = File(tempPath);
    await file.writeAsBytes(pdfData);

    final exePath = await _prepareSumatraPDF();

    final printSettings = 'page=a5,fit,nodialog';

    final result = await Process.run(exePath, [
      '-print-to',
      targetPrinterName,
      '-print-settings',
      printSettings,
      '-silent',
      tempPath,
    ]);

    debugLog('📦 SumatraPDF exit code: ${result.exitCode}');
    if (result.stderr.toString().isNotEmpty) debugLog(result.stderr);

    if (result.exitCode != 0) {
      throw Exception('SumatraPDF printing error: ${result.stderr}');
    }

    if (await file.exists()) await file.delete();

    if (context.mounted) {
      CoreConsts().showCustomSnackBar(
        leading: FontAwesomeIcons.checkCircle,
        context: context,
        message: 'Print Successful',
        subMessage: 'Document sent to "$targetPrinterName"',
        color: Colors.green,
      );
    }
  } catch (e) {
    if (context.mounted) {
      CoreConsts().showCustomSnackBar(
        leading: FontAwesomeIcons.faceSadTear,
        context: context,
        message: 'Print Failed',
        subMessage: e.toString(),
        color: Colors.red,
      );
    }
  }
}

Future<String> _prepareSumatraPDF() async {
  final byteData =
      await rootBundle.load('assets/Sumatra/SumatraPDF-3.5.2-64.exe');
  final appDir = await getApplicationSupportDirectory();
  final exePath = '${appDir.path}/SumatraPDF.exe';
  final exeFile = File(exePath);

  if (!exeFile.existsSync()) {
    await exeFile.writeAsBytes(byteData.buffer.asUint8List());

    debugLog('📦 SumatraPDF extracted to $exePath');
  }

  return exePath;
}

//------------------------------------------
// Mobile printing / upload
//------------------------------------------

Future<void> _printUsingMobile(
    Uint8List pdfData, BuildContext context, String printerName) async {
  try {
    pdfData = await ensureA5Pdf(pdfData);

    final tempDir = await getTemporaryDirectory();
    final filePath = '${tempDir.path}/print_temp.pdf';
    final file = File(filePath);
    await file.writeAsBytes(pdfData);

    await uploadFileToServer(file, context, printerName);
  } catch (e) {
    if (context.mounted) {
      CoreConsts().showCustomSnackBar(
        context: context,
        message: 'Upload Failed',
        subMessage: e.toString(),
        color: Colors.red,
      );
    }
  }
}

//------------------------------------------
// Upload PDF to server for mobile printing
//------------------------------------------
Future<String> uploadFileToServer(
    File fileToUpload, BuildContext context, String printerName) async {
  String uploadUrl =
      // '${'http://localhost:7170'}/fileupload/emr/printdocument';
      '${HTTPService.emrBaseURL}/file/fileupload/emr/printdocument';

  debugLog(' upload file to server link is  == $uploadUrl');
  var request = http.MultipartRequest('POST', Uri.parse(uploadUrl));
  request.files
      .add(await http.MultipartFile.fromPath('file', fileToUpload.path));

  final response = await request.send();
  if (response.statusCode == 200) {
    var responseData = await response.stream.bytesToString();
    var jsonResponse = jsonDecode(responseData);
    final fileUri = jsonResponse['fileuri'];
    await _callPrintFileApi(context, fileUri, printerName);
    return fileUri;
  } else {
    throw Exception('Failed to upload file');
  }
}

//------------------------------------------
// Call server API to print file
//------------------------------------------
Future<void> _callPrintFileApi(
    BuildContext context, String fileName, String printerName) async {
  //final url = Uri.parse('${'http://localhost:7177'}/printfile'); //tst
  final url = Uri.parse('${HTTPService.emrBaseURL}/flpdf/printfile');

  final body = {
    "heading1": fileName,
    "heading2": printerName,
  };

  try {
    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(body),
    );

    if ((response.statusCode == 201 || response.statusCode == 200) &&
        context.mounted) {
      final data = jsonDecode(response.body);
      CoreConsts().showCustomSnackBar(
        leading: FontAwesomeIcons.fileUpload,
        context: context,
        message: 'Printed Successfully',
        subMessage: '✅ File: ${data['heading1']}\nPrinter: ${data['heading2']}',
        color: Colors.green,
      );
    } else if (context.mounted) {
      CoreConsts().showCustomSnackBar(
        leading: FontAwesomeIcons.triangleExclamation,
        context: context,
        message: 'Print Failed',
        subMessage: 'Failed to print PDF data',
        color: Colors.red,
      );
    }
  } catch (e) {
    debugLog('🔥 Error in print API: $e');
  }
}
