import 'dart:io';
import 'package:path/path.dart' as p;
import 'package:homes/Global_Widgets/debug_Print.dart' show debugLog;

Future<File> getConfigFile() async {
  try {
    // Get the directory of the executable (works in release mode)
    final exePath = Platform.resolvedExecutable;
    final exeDir = Directory(p.dirname(exePath));
    final exeConfigPath = p.join(exeDir.path, 'configfile.json');
    final exeFile = File(exeConfigPath);

    // If config exists next to EXE → use it
    if (await exeFile.exists()) {
      debugLog('📄 Using config from EXE folder: ${exeFile.path}');
      return exeFile;
    }
  } catch (e) {
   //
  }

  // 🔄 Fallback for debug mode → project root
  final debugConfigPath = p.join(Directory.current.path, 'configfile.json');
  debugLog('🧩 Using debug config at: $debugConfigPath');
  return File(debugConfigPath);
}