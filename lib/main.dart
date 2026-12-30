// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:homes/Global_Widgets/IP_Billing_States/Choice_Chip.dart';
// import 'package:homes/Global_Widgets/IP_Billing_States/IP_Bill_State.dart';
// import 'package:homes/Global_Widgets/IP_Billing_States/Search_Patient_State.dart';
// import 'package:homes/Global_Widgets/OP_Billing_States/Billing_States.dart';
// import 'package:homes/Global_Widgets/OP_Billing_States/Choice_Chip_State.dart';
// import 'package:homes/Global_Widgets/TOKEN_STATE.dart';
// import 'package:homes/Global_Widgets/Timer_Service.dart';
// import 'package:homes/Providers/Color_Changer_provider.dart';
// import 'package:homes/Providers/DoctorTile_doctoravailabledates.dart';
// import 'package:homes/Providers/Globalproviders.dart';
// import 'package:homes/Providers/patientcard_provider.dart';
// import 'package:homes/View/Login_Screen.dart';
// import 'package:homes/Providers/Starting_Page_Provider.dart';
// import 'package:homes/page_Transition_animation.dart';
// import 'package:provider/provider.dart';

// Future<void> main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   SystemChrome.setPreferredOrientations([
//     DeviceOrientation.portraitUp,
//     DeviceOrientation.portraitDown,
//   ]);
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   // This widget is the root of your application.
//   @override
//   Widget build(BuildContext context) {
//     return MultiProvider(
//       providers: [
//         ChangeNotifierProvider(create: (context) => TimerService()),
//         ChangeNotifierProvider(create: (context) => TokenProvider()),
//         ChangeNotifierProvider(
//           create: (context) => ColorNotifier(),
//         ),
//         ChangeNotifierProvider(create: (context) => Globalproviders()),
//         ChangeNotifierProvider(create: (context) => PatientcardProvider()),
//         ChangeNotifierProvider(create: (context) => Availabilitybottomsheet()),
//         ChangeNotifierProvider(create: (context) => startingpageprovider()),
//         ChangeNotifierProvider(create: (context) => BillingState()),
//         ChangeNotifierProvider(create: (context) => ChoiceChipProvider()),
//         ChangeNotifierProvider(create: (context) => IPChoiceChipProvider()),
//         ChangeNotifierProvider(create: (context) => IPBillingState()),
//         ChangeNotifierProvider(create: (context) => IPPatientSearchState()),
//       ],
//       child: MaterialApp(
//         title: 'Patient Report',
//         theme: ThemeData(
//           useMaterial3: true,
//           scaffoldBackgroundColor: Colors.white,
//           pageTransitionsTheme: PageTransitionsTheme(
//             builders: {
//               TargetPlatform.android: CustomPageTransitionBuilder(),
//               TargetPlatform.iOS: CustomPageTransitionBuilder(),
//               TargetPlatform.windows: CustomPageTransitionBuilder(),
//               TargetPlatform.macOS: CustomPageTransitionBuilder(),
//               TargetPlatform.linux: CustomPageTransitionBuilder(),
//             },
//           ),
//         ),
//         debugShowCheckedModeBanner: false,
//        // home: const SplashScreen(),
//        home: const LoginPage(
//                   section: false,
//                 ),
//       ),
//     );
//   }
// }

//above is the orginal code -------------------------------------------------------------------------------------//
//for getting the full screen size in windows build-------------------------------------------------------------//
import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fvp/fvp.dart' as fvp;
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Services/Http_Service.dart';
import 'package:homes/config_file.dart';
import 'package:homes/theme/animations/page_transition_animation.dart';
import 'package:homes/utils/platform_checker/platform_utils.dart';
import 'package:window_manager/window_manager.dart';
import 'package:provider/provider.dart';
// Global Widgets
import 'package:homes/Global_Widgets/IP_Billing_States/Choice_Chip.dart';
import 'package:homes/Global_Widgets/OP_Billing_States/Choice_Chip_State.dart';
import 'package:homes/Global_Widgets/Booking_Tokens/TOKEN_STATE.dart';
// Providers
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:homes/Providers/Starting_Page_Provider.dart';
import 'package:homes/Providers/patientcard_provider.dart';
// Screens
import 'package:homes/View/splash_screen.dart';

final GlobalKey<NavigatorState> showAutomaticLogoutDialogue =
    GlobalKey<NavigatorState>();
Timer? showAutomaticLogoutTimer;
bool isMidnightTimerStarted = false;

// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   fvp.registerWith();

//   // Initialize window manager
//   if (PlatformUtils.isComputer()) {
//     await windowManager.ensureInitialized();
//     WindowOptions windowOptions = const WindowOptions(
//       center: true,
//       backgroundColor: Colors.transparent,
//       skipTaskbar: false,
//       titleBarStyle: TitleBarStyle.normal,
//       title: 'Homes',
//     );
//     // Apply options and show maximized
//     windowManager.waitUntilReadyToShow(windowOptions, () async {
//       await windowManager.show();
//       // await Future.delayed(const Duration(milliseconds: 100));
//       await windowManager.focus();
//       await windowManager.maximize(); // Make window fully occupy screen
//     });
//   }

//   if (PlatformUtils.isComputer() == false) {
//     SystemChrome.setPreferredOrientations([
//       DeviceOrientation.portraitUp,
//       DeviceOrientation.portraitDown,
//     ]);
//   }

//   //===================================== for generating config file in windows  =============================================================//
//   if (HTTPService.generateConfigFile) {
//     final File configFile = await getConfigFile();
//     Map<String, dynamic> configData = {};

//     if (await configFile.exists()) {
//       try {
//         final contents = await configFile.readAsString();
//         configData = jsonDecode(contents);
//         debugLog('✅ Config loaded: $configData');
//       } catch (e) {
//         //
//       }
//     } else {
//       final defaultConfig = {
//         "ip": "pp.amalaims.org",
//         "port": "9494",
//         "appVersion": "1.0.0",
//         "sendOtp": false,
//         "sendSms": false,
//         "smsOrgName": "AMAG",
//         "dataBaseName": "AMAGDBC01.dbo",
//         "isTestServer": false,
//         "linkedHospitalToDomain": '',
//         "linkedFromHospitalName": 'Amala_General',
//       };
//       try {
//         await configFile
//             .writeAsString(JsonEncoder.withIndent('  ').convert(defaultConfig));
//         debugLog('🆕 Created new configfile.json at: ${configFile.path}');
//         configData = defaultConfig;
//       } catch (e) {
//         //
//       }
//     }
//     runApp(MyApp(config: configData));
//   }
// //check splash screen for enabling HTTPService().applyConfig
// //=================================== for generating config file in windows  =============================================================//

//   if (HTTPService.generateConfigFile == false) {
//     runApp(const MyApp());
//   }
// }

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  if (!kIsWeb) fvp.registerWith();

  // Window manager: desktop only
  if (!kIsWeb && PlatformUtils.isComputer()) {
    await windowManager.ensureInitialized();
    const windowOptions = WindowOptions(
      center: true,
      backgroundColor: Colors.transparent,
      skipTaskbar: false,
      titleBarStyle: TitleBarStyle.normal,
      title: 'Homes',
    );
    windowManager.waitUntilReadyToShow(windowOptions, () async {
      await windowManager.show();
      await windowManager.focus();
      await windowManager.maximize();
    });
  }

  if (!kIsWeb && !PlatformUtils.isComputer()) {
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
  }

  if (!HTTPService.generateConfigFile) {
    runApp(const MyApp());
    return;
  }

  Map<String, dynamic> configData = {
    "ip": "pp.amalaims.org",
    "port": "9494",
    "appVersion": "1.0.0",
    "sendOtp": false,
    "sendSms": false,
    "smsOrgName": "AMAG",
    "dataBaseName": "AMAGDBC01.dbo",
    "isTestServer": false,
    "linkedHospitalToDomain": '',
    "linkedFromHospitalName": 'Amala_General',
  };

  // Web can't use files, so it keeps the defaults above
  if (!kIsWeb) {
    try {
      final File configFile = await getConfigFile();
      if (await configFile.exists()) {
        configData = jsonDecode(await configFile.readAsString());
        debugLog('✅ Config loaded: $configData');
      } else {
        await configFile.writeAsString(
            const JsonEncoder.withIndent('  ').convert(configData));
        debugLog('🆕 Created new configfile.json at: ${configFile.path}');
      }
    } catch (e) {
      debugLog('Config error: $e');
    }
  }

  runApp(MyApp(config: configData));
}
class MyApp extends StatelessWidget {
  final Map<String, dynamic>? config;
  const MyApp({super.key, this.config});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => TokenProvider()),
        ChangeNotifierProvider(create: (_) => ColorNotifier()),
        ChangeNotifierProvider(create: (_) => PatientcardProvider()),
        ChangeNotifierProvider(create: (_) => startingpageprovider()),
        ChangeNotifierProvider(create: (_) => ChoiceChipProvider()),
        ChangeNotifierProvider(create: (_) => IPChoiceChipProvider()),
      ],
      child: MaterialApp(
        navigatorKey: showAutomaticLogoutDialogue,
        title: 'Patient Report',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          scaffoldBackgroundColor: Colors.white,
          pageTransitionsTheme: PageTransitionsTheme(
            builders: {
              TargetPlatform.android: CustomPageTransitionBuilder(),
              TargetPlatform.iOS: CustomPageTransitionBuilder(),
              TargetPlatform.windows: CustomPageTransitionBuilder(),
              TargetPlatform.macOS: CustomPageTransitionBuilder(),
              TargetPlatform.linux: CustomPageTransitionBuilder(),
            },
          ),
        ),
        home: SplashScreen(config: config ?? {}),
      ),
    );
  }
}
