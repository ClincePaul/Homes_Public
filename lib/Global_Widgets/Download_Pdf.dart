
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:file_picker/file_picker.dart';
import 'package:intl/intl.dart';

class PdfSaver {
  static Future<void> downloadPdf(Uint8List pdfBytes, String fileName, BuildContext context) async {
    try {
      // On Android 9 and below, request storage permission
      if (Platform.isAndroid) {
        final sdkInt = await _getAndroidSdkInt();
        if (sdkInt != null && sdkInt <= 28) {
          final status = await Permission.storage.request();
          if (!status.isGranted) {
            // Show message and open app settings for permission manually
            _showSnackBar(context, "Storage permission denied", "Please grant storage permission to save the file.", Colors.red);
            openAppSettings();
            return;
          }
        }
      }

      // Ask user to pick a folder where to save the PDF
      final String? outputPath = await FilePicker.platform.getDirectoryPath(
        dialogTitle: 'Select folder to save PDF',
      );

      if (outputPath == null) {
        _showSnackBar(context, "Cancelled", "No folder selected.", Colors.orange);
        return;
      }

      // Build final file path with timestamp
      final timestamp = DateFormat('yyyyMMdd_HHmmss').format(DateTime.parse(CoreConsts.currentdate));
      final fullPath = '$outputPath/$fileName-$timestamp.pdf';

      // Save file
      final file = File(fullPath);
      await file.writeAsBytes(pdfBytes);

      _showSnackBar(context, "Success", "PDF saved to $fullPath", Colors.green);
    } catch (e) {
      _showSnackBar(context, "Failed", "Could not save PDF. Try again.", Colors.red);
    }
  }

  static Future<int?> _getAndroidSdkInt() async {
    try {
      // Use platform channel or device_info_plus package for this
      // To keep this minimal, let's just return null here.
      // If you want, add device_info_plus and get sdkInt.
      return null;
    } catch (e) {
      return null;
    }
  }

  static void _showSnackBar(BuildContext context, String title, String message, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: color,
        content: Text('$title: $message'),
        duration:const Duration(seconds: 3),
      ),
    );
  }
}
