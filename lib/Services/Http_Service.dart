import 'package:homes/Models/Login_Screen_Model.dart';


//-------------------------------------Thrissur Amala Hospital TEST domain-------------------------------------------------//
//-------------------------------------Thrissur Amala Hospital TEST domain-------------------------------------------------//
//-------------------------------------Thrissur Amala Hospital TEST domain-------------------------------------------------//
// class HTTPService {
//   static const bool generateConfigFile = false;
//   static int moduleNo = 8;
//   static bool isLoading = false;
//   static String emrBaseURL = 'http://122.15.161.229:9494';
//   static String jasperbaseurl = 'http://122.15.161.229:9494';

//   static String linkedHospitalToDomain = ''; //Amala live url
//   static String linkedFromHospitalName = 'amala general test';

//   static String portforimagesaving = '9494';
//   static String advancesearchdatabasename = 'AMAGDBE01.dbo';
//   static String logindatabasename = 'AMAGDBC01.dbo';

//   static String currentversion = '2026100901';
//   static bool enableOTP = false;
//   static bool enableSMS = false;
//   static String otp_organization_name = 'AMAG';
//   static String textserver = 'Beta Testing';

//   static List<printers> availablePrinters = [];
//   static String defaultprinter = '';
//   static String labelPrinter = '';
//   static String cardPrinter = '';
//   static String mobilePrinter ='';
//   //below codes is only used to giev color to the bottom sheets selected printers
//   static int? cardPrinterCode;
//   static int? labelPrinterCode;
//   static int? mobilePriunterCode;
//   void applyConfig(Map<String, dynamic> config) {}
// //---------------------------********* IMPORTANT NOTE **********---------------------------------------------------------------------
//   // change app icon
// }



// -------------------------------------Thrissur Amala Hospital links LIVE domain-------------------------------------------------//
// -------------------------------------Thrissur Amala Hospital links LIVE domain-------------------------------------------------//
// -------------------------------------Thrissur Amala Hospital links LIVE domain-------------------------------------------------//
  class HTTPService {
  static const bool generateConfigFile = false;
  static int moduleNo = 8;       
  static bool isLoading = false;
  static String emrBaseURL = 'http://reg.amalaims.org:9898';
  static String jasperbaseurl = 'http://reg.amalaims.org:9898';
  static String linkedHospitalToDomain = 'http://reg.amalaims.org:59898'; //amala ayu 
  static String linkedFromHospitalName = 'amala general';
  static String portforimagesaving = '9898';
  static String logindatabasename='AMAGDBC01.dbo';

  static List<printers> availablePrinters = [];
  static String defaultprinter = '';   //flutter build apk --target-platform=android-arm64 --split-per-abi
  static String labelPrinter = '';
  static String cardPrinter = '';
  static String mobilePrinter ='';
  void applyConfig(Map<String, dynamic> config) {}

  static bool enableOTP = true;
  static bool enableSMS = true;
  static String otp_organization_name = 'AMAG';
  static String textserver = ''; 
  static String currentversion = '2026112001'; // '2026072101'; 

//below codes is only used to giev color to the bottom sheets selected printers
  static int? cardPrinterCode;
  static int? labelPrinterCode;
  static int? mobilePriunterCode;
//---------------------------********* IMPORTANT NOTE **********------------------------------------------// change app icon
 }

