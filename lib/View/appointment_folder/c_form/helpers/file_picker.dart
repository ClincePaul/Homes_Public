import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';

class FilePickerHelper {
  static Future<File?> pickFile() async {
    try {
      final FilePickerResult? result =
          await FilePicker.platform.pickFiles(
        type: FileType.image,
        allowMultiple: false,
      );

      if (result != null && result.files.isNotEmpty) {
        final String? path = result.files.first.path;

        if (path != null) {
          return File(path);
        }
      }

      return null;
    } catch (e) {
      debugLog('File picker error: $e');
      return null;
    }
  }
}

 
