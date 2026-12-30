// platform_utils.dart

import 'dart:io';

class PlatformUtils {
  static bool isComputer() {
    return Platform.isWindows ||
        Platform.isLinux ||
        Platform.isMacOS;
  }
}