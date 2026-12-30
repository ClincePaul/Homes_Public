//----------------------------------Registration Screen controllers----------------------------------------------------------
import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:homes/Global_Widgets/CircularProgressindicators/Square_Shape_Bubble.dart';
import 'package:homes/Global_Widgets/Custom_TextFields/Custom_Textfield.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/constants/color_consts.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/Services/Http_Service.dart' show HTTPService;
import 'package:homes/View/Registration_Folder/registration_pdf_view.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/foundation.dart' show Uint8List, kIsWeb;
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';

//import 'package:url_launcher/url_launcher.dart';

class PatientRegistrationController {
  File? avatarImage;
  String? avatarImageUrl;
  int? editflagcontroller;
  int? hopaPatient;
  int? patientId;
  int? hoparegistrationform;

  TextEditingController firstNameController = TextEditingController();
  TextEditingController lastNameController = TextEditingController();
  TextEditingController dobController = TextEditingController();
  TextEditingController mobileNumberController = TextEditingController();
  TextEditingController houseNameController = TextEditingController();
  TextEditingController placeController = TextEditingController();
  TextEditingController postOfficeController = TextEditingController();
  TextEditingController districtController = TextEditingController();
  TextEditingController stateController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController whatsappNumberController = TextEditingController();
  TextEditingController abhaIdController = TextEditingController();
  TextEditingController aadharIdController = TextEditingController();
  TextEditingController mcrRegNoController = TextEditingController();
  TextEditingController passportNoController = TextEditingController();
  TextEditingController sfrNoController = TextEditingController();
  TextEditingController pinCodeController = TextEditingController();
  TextEditingController streetController = TextEditingController();
  TextEditingController countryController = TextEditingController();
  TextEditingController remarksController = TextEditingController();
  TextEditingController allergiesController = TextEditingController();
  TextEditingController bloodGroupController = TextEditingController();
  TextEditingController agecontroller = TextEditingController();

  //additional information
  TextEditingController fatherOrHusband = TextEditingController();
  TextEditingController fathOrHusName = TextEditingController();
  TextEditingController religion = TextEditingController();
  String religionDataValue = '';
  TextEditingController parish = TextEditingController();
  TextEditingController occupation = TextEditingController();
  String occupationDataValue = '';
  TextEditingController martialStatus = TextEditingController();
  String martialStatusDataValue = '';
  TextEditingController insurance = TextEditingController();
  String insuranceDataValue = '';
  TextEditingController panchayatController = TextEditingController();
  String panchayatDataValue = '';
  TextEditingController wardController = TextEditingController();
  String wardDataValue = '';
  TextEditingController rationcardnoController = TextEditingController();
  TextEditingController cardtypeController = TextEditingController();
  String cardTypeDataValue = '';
  TextEditingController panCardNOController = TextEditingController();
  TextEditingController membernameController = TextEditingController();
  ValueNotifier<String> selectedAvailabilityValue = ValueNotifier('');
  TextEditingController anualincomeController = TextEditingController();
  ValueNotifier<String> selectedHeadofFamilyValue = ValueNotifier('');

  String? gender = ''; // 'Male' or 'Female'

  //---------------------------------------------------------------------------------consider to delete
  Future<void> pickImage(ImageSource source, BuildContext context) async {
    // Check if the platform is desktop and if the source is camera
    if (kIsWeb || Platform.isWindows || Platform.isLinux || Platform.isMacOS) {
      if (source == ImageSource.camera) {
        if (context.mounted) {
          CoreConsts().showCustomSnackBar(
            leading: FontAwesomeIcons.camera,
            context: context,
            showCloseIcon: true,
            borderColor: Colors.orangeAccent,
            message: "Camera Not Supported",
            subMessage: "Camera access is only available on mobile devices.",
            color: Colors.orange.shade400,
            duration: 3,
          );
        }

        return;
      }
    }

    // Proceed to pick an image if the source is not camera on desktop
    final pickedFile = await ImagePicker().pickImage(source: source);

    if (pickedFile != null) {
      avatarImageUrl = null;
      avatarImage = File(pickedFile.path);
    } else {
      coreconst(context, 'No Image Selected (optional)',
          "You haven’t selected an image, Add one if you’d like.");
    }
  }
//-------------------------------------------------------------------------------------------considered to delete

  void clearAvatarImage() {
    avatarImage = null;
    avatarImageUrl = null;
  }

  void clearTextFields() {
    firstNameController.clear();
    lastNameController.clear();
    dobController.clear();
    mobileNumberController.clear();
    houseNameController.clear();
    placeController.clear();
    postOfficeController.clear();
    districtController.clear();
    stateController.clear();
    emailController.clear();
    whatsappNumberController.clear();
    abhaIdController.clear();
    aadharIdController.clear();
    mcrRegNoController.clear();
    passportNoController.clear();
    sfrNoController.clear();
    pinCodeController.clear();
    streetController.clear();
    countryController.clear();
    remarksController.clear();
    allergiesController.clear();
    bloodGroupController.clear();
    agecontroller.clear();
    fatherOrHusband.clear();
    fathOrHusName.clear();
    religion.clear();
    parish.clear();
    occupation.clear();
    martialStatus.clear();
    insurance.clear();
    panchayatController.clear();
    wardController.clear();
    membernameController.clear();
    anualincomeController.clear();
    cardtypeController.clear();
    rationcardnoController.clear();
    panCardNOController.clear();

    religionDataValue = '';
    occupationDataValue = '';
    martialStatusDataValue = '';
    insuranceDataValue = '';
    panchayatDataValue = '';
    wardDataValue = '';
    cardTypeDataValue = '';
    selectedAvailabilityValue = ValueNotifier('');
    selectedHeadofFamilyValue = ValueNotifier('');
  }

  Future<String> uploadImageAndSaveInfo(
    BuildContext context, {
    required LoginModel user,
    required int sectiondata,
    required int financialyear,
    bool Editing = false,
  }) async {
    try {
      showDialog(
          context: context,
          barrierDismissible: false,
          builder: (context) => const Center(child: CustomProgressIndicator()));
//editing will bee false if you ar at first rgistration if you ar dit dtails diting wiull b tru
      if (avatarImageUrl != null && Editing == false) {
        String imageUrl = avatarImageUrl!;

        // String imageUrl = "file/fileupload/patientprofile/" + avatarImageUrl!;

        // Save patient info with image URL
        String result = await savePatientInfo(
          imageUrl: imageUrl,
          context,
          user,
          sectiondata,
          financialyear,
        );

        return result;
      } else if (avatarImage != null || Editing == true) {
        String imageUrl = await uploadImage(avatarImage!);
        String result = await savePatientInfo(
          imageUrl: imageUrl,
          context,
          user,
          sectiondata,
          financialyear,
        );
        return result;
      } else {
        // Save patient info without image
        String result =
            await savePatientInfo(context, user, sectiondata, financialyear);
        return result;
      }
    } catch (e) {
      // Handle any other errors
      return 'Error: $e';
    }
  }

  void deleteImage() {
    avatarImage = null;
    avatarImageUrl = null;
  }

  void fetchAndDisplayPdf(
    BuildContext context, {
    String? imageUrl,
    required LoginModel user,
    required PatientRegistrationController controller,
    Map<String, dynamic>? comeBackForRebooking,
  }) async {
    // ✅ Show loading dialog immediately
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const Center(child: CustomProgressIndicator()),
    );

    String? finalImageUrl;
    String? imageUrls;

    try {
      if (avatarImageUrl != null && avatarImageUrl!.isNotEmpty) {
        finalImageUrl = avatarImageUrl!;
        imageUrls =
            'http://localhost:${HTTPService.portforimagesaving}/ppfile/filedownload/patientprofile/$finalImageUrl';
      } else if (avatarImage != null) {
        finalImageUrl = await uploadImage(avatarImage!);

        // imageUrls = '${HTTPService().emrBaseURL}/file/filedownload/patientprofile/$finalImageUrl';
        imageUrls =
            'http://localhost:${HTTPService.portforimagesaving}/ppfile/filedownload/patientprofile/$finalImageUrl';
      }

      debugLog('your uploading image url is  == $imageUrls');

      // Handle DOB formatting
      String formattedDOB = '';
      if (dobController.text.isNotEmpty) {
        try {
          DateTime selectedDate =
              DateFormat('dd/MM/yyyy').parse(dobController.text);
          formattedDOB = DateFormat('yyyy/MM/dd').format(selectedDate);
        } catch (e) {
          Navigator.pop(context); // Close dialog
          CoreConsts().showCustomSnackBar(
            leading: FontAwesomeIcons.triangleExclamation,
            context: context,
            message: 'Invalid date format!',
            color: const Color.fromARGB(255, 226, 27, 27),
          );
          return;
        }
      }

      final String apiUrl =
          // '${HTTPService().jasperbaseurl}/pp-jasper/jrcommonpreport/jrhoparegistrationform/0/PatientRegForm';
          '${HTTPService.jasperbaseurl}/jremrtoken/jrdynamiccriteriareport/jrhoparegistrationform/0/PatientRegFormHomes';

      final userData = {
        "group": {
          "firstname": firstNameController.text.toUpperCase(),
          "lastname": lastNameController.text.toUpperCase(),
          "hopapatient": hopaPatient ?? 0,
          "hoparegistrationform": hoparegistrationform ?? 1,
          "dateofbirth": formattedDOB.isEmpty ? null : formattedDOB,
          "mobilenumber": mobileNumberController.text,
          "landphone": "",
          "housename": houseNameController.text.toUpperCase(),
          "houseno": "",
          "pin": pinCodeController.text,
          "street": streetController.text,
          "postoffice": postOfficeController.text.toUpperCase(),
          "country": selectedData[0]['Country'],
          "district": selectedData[2]['District'],
          "state": selectedData[1]['State'],
          "hrsuqualification": 1,
          "nominee": "",
          "relation": 0,
          "aadharno": aadharIdController.text,
          "bloodgroup": bloodGroupController.text.toString(),
          "foreginpatient": 0,
          "imageurl": imageUrls,
          "email": emailController.text,
          "srfno": sfrNoController.text,
          "passportno": passportNoController.text,
          "abhaid": abhaIdController.text,
          "uhid": "",
          "whatsappno": whatsappNumberController.text,
          "mcrregistrationno": mcrRegNoController.text,
          "gender": gender.toString(),
          "editflag": editflagcontroller ?? 1,
          "districtname": controller.districtController.text,
          "statename": controller.stateController.text,
          "countryname": controller.countryController.text,
          "verified": true,
          "entryuserid": user.data?.userdata.suuser,
          "remarks": remarksController.text,
          "allergies": allergiesController.text,
          "religion": int.tryParse(religionDataValue),
          "individualstatus": int.tryParse(martialStatusDataValue),
          "occupation": int.tryParse(occupationDataValue),
          "insurance": int.tryParse(insuranceDataValue),
          "panchayat": int.tryParse(panchayatDataValue),
          "ward": int.tryParse(wardDataValue),
          "fatherhusband": fatherOrHusband.text == 'Husband'
              ? 'H'
              : fatherOrHusband.text == 'Father'
                  ? 'F'
                  : "",
          "fatherhusbandname": fathOrHusName.text,
          "parishname": parish.text,
          "rationcard": rationcardnoController.text,
          "pancardno": panCardNOController.text,
          "cardtype": cardTypeDataValue,
          "membername": membernameController.text,
          "anualincome": int.tryParse(anualincomeController.text),
          "availability": selectedAvailabilityValue.value == 'yes'
              ? 'Y'
              : selectedAvailabilityValue.value == 'no'
                  ? 'N'
                  : "",
          "headoffamily": selectedHeadofFamilyValue.value == 'yes'
              ? 'Y'
              : selectedHeadofFamilyValue.value == 'no'
                  ? 'N'
                  : "",
        }
      };

      debugLog('API URL of jasper view in registration is : $apiUrl');
      debugLog('API URL of jasper view in registration json : $userData');
      final response = await http.post(
        Uri.parse(apiUrl),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(userData),
      );

      Navigator.pop(context); // ✅ Hide loading dialog
      if (response.statusCode == 200) {
        final pdfData = response.bodyBytes;

        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => PdfView(
                pdfData: pdfData,
                user: user,
                controller: controller,
                comeBackForRebooking: comeBackForRebooking ?? {}),
            settings: RouteSettings(arguments: mobileNumberController.text),
          ),
        );
      } else {
        CoreConsts().showCustomSnackBar(
          leading: FontAwesomeIcons.faceSadTear,
          context: context,
          message: "Failed to generate PDF data",
          color: ColorConstants.errorColor,
          duration: 1,
        );
      }
    } catch (e) {
      Navigator.pop(context); // Ensure dialog is closed on error
      if (e is SocketException) {
        CoreConsts().showCustomSnackBar(
          leading: Icons.wifi_off,
          context: context,
          showCloseIcon: true,
          borderColor: ColorConstants.brightRed,
          message: "Network Error",
          subMessage:
              "No internet connection was found. Check your connection or try again",
          color: Colors.red,
          duration: 3,
        );
      } else {
        CoreConsts().showCustomSnackBar(
          leading: Icons.location_off,
          context: context,
          showCloseIcon: true,
          borderColor: ColorConstants.brightOrange2,
          message: "Location not found !!",
          subMessage: "Failed to generate PDF data",
          color: Colors.deepOrange,
          duration: 3,
        );
      }
    }
  }

//code for fetching blood group-------------------------------------------------------------------------

  // Future<List<Patient>> fetchBloodGroups(BuildContext context) async {
  //   final url =
  //       "${HTTPService.emrBaseURL}/flcommon/common/flladropdownbloodgroup";

  //   debugLog('Registration screen blood groups url is: $url');
  //   try {
  //     final response = await http.get(Uri.parse(url));
  //     if (response.statusCode == 200) {
  //       final data = jsonDecode(response.body);

  //       List<Patient> bloodGroups = [];
  //       for (var item in data['data']['data']) {
  //         bloodGroups.add(Patient.fromJson(item));
  //       }
  //       return bloodGroups;
  //     } else {
  //       throw Exception("Failed to load blood groups");
  //     }
  //   } catch (e) {
  //     if (e is SocketException) {
  //       if (context.mounted) {
  //         CoreConsts().showCustomSnackBar(
  //           leading: Icons.wifi_off,
  //           context: context,
  //           showCloseIcon: true,
  //           borderColor: ColorConstants.brightRed,
  //           message: "Network Error",
  //           subMessage:
  //               "No internet connection was found. Check your connection or try again.",
  //           color: Colors.red,
  //           duration: 3,
  //         );
  //       }
  //     } else {
  //       // Handle other exceptions (e.g., failed to fetch location)
  //       if (context.mounted) {
  //         CoreConsts().showCustomSnackBar(
  //           leading: Icons.bloodtype,
  //           context: context,
  //           showCloseIcon: true,
  //           borderColor: ColorConstants.brightOrange2,
  //           message: "Blood group load failed.",
  //           subMessage: "Unable to load blood group. Please try again.",
  //           color: Colors.deepOrange,
  //           duration: 3,
  //         );
  //       }
  //     }

  //     //rethrow; // Optionally rethrow the error if you want to handle it further up the stack
  //     return [];
  //   }
  // }

//blood group code ends here-----------------------------------------------------------------------------

//code forsaving datas and images in backend-------------------------------------------------------------------

  Future<String> uploadImage(File imageFile) async {
    String uploadUrl =
        '${HTTPService.emrBaseURL}/file/fileupload/patientprofile/';

    debugLog('Registration image save url is   === $uploadUrl');

    var request = http.MultipartRequest('POST', Uri.parse(uploadUrl));
    request.files
        .add(await http.MultipartFile.fromPath('file', imageFile.path));

    // Send the request
    var response = await request.send();
    final wat = Stopwatch()..start();
    // Parse the response
    if (response.statusCode == 200) {
      wat.stop();
      var responseData = await response.stream.bytesToString();
      var jsonResponse = jsonDecode(responseData);
      return jsonResponse['fileuri']; // Assuming 'fileuri' contains the URL
    } else {
      throw Exception('Failed to upload image');
    }
  }

  Future<String> savePatientInfo(
      BuildContext context, LoginModel user, int sectiondata, int financialyear,
      {String? imageUrl}) async {
    String formattedDOB = '';

    // Check if dobController.text is not empty
    if (dobController.text.isNotEmpty) {
      try {
        // Parse the date in 'dd/MM/yyyy' format
        DateTime selectedDate =
            DateFormat('dd/MM/yyyy').parse(dobController.text);

        formattedDOB = DateFormat('yyyy/MM/dd').format(selectedDate);
      } catch (e) {
        //
      }
    }

    String saveInfoUrl = '${HTTPService.emrBaseURL}/patientportal/RnSave';
    var patientInfo = {
      "group": {
        // "option": "flhopaformcommon1",
        "option": "flhopaformcommon2",
        "firstname": firstNameController.text.toString().toUpperCase(),
        "lastname": lastNameController.text.toString().toUpperCase(),
        "hopapatient": hopaPatient ?? 0,
        "hoparegistrationform": hoparegistrationform ?? 1,

        //"dateofbirth": dobController.text.isEmpty ? null : dobController.text.toString(),\
        "hosuhospital": sectiondata,
        "hosufinancialyear": financialyear,
        "dateofbirth": formattedDOB.isEmpty ? null : formattedDOB.toString(),
        "age": agecontroller.text.toString(),
        "mobilenumber": mobileNumberController.text.toString(),
        "landphone": "",
        "housename": houseNameController.text.toString().toUpperCase(),
        "houseno": "",
        "pin": pinCodeController.text.toString(),
        "street": streetController.text.toString(),
        "postoffice": postOfficeController.text.toString().toUpperCase(),
        "hrsuqualification": 1,
        "nominee": "",
        "relation": 0,
        "aadharno": aadharIdController.text.toString(),
        "bloodgroup": bloodGroupController.text.toString(),
        "foreginpatient": 0,
        "imageurl": imageUrl,
        "email": emailController.text.toString(),
        "srfno": sfrNoController.text.toString(),
        "passportno": passportNoController.text.toString(),
        "abhaid": abhaIdController.text.toString(),
        "uhid": "",
        "whatsappno": whatsappNumberController.text.toString(),
        "mcrregistrationno": mcrRegNoController.text.toString(),
        "gender": gender.toString(),
        "editflag": editflagcontroller ?? 1,
        "districtname": districtController.text,
        "statename": stateController.text,
        "countryname": countryController.text,
        "verified": true,
        "entryuserid": user.data?.userdata.suuser,
        "remarks": remarksController.text.toString(),
        "allergies": allergiesController.text.toString(),
        "religion": int.tryParse(religionDataValue),
        "individualstatus": int.tryParse(martialStatusDataValue),
        "occupation": int.tryParse(occupationDataValue),
        "insurance": int.tryParse(insuranceDataValue),
        "panchayat": int.tryParse(panchayatDataValue),
        "ward": int.tryParse(wardDataValue),

        "fatherhusband": fatherOrHusband.text == 'Husband'
            ? 'H'
            : fatherOrHusband.text == 'Father'
                ? 'F'
                : "",
        "fatherhusbandname": fathOrHusName.text,
        "parishname": parish.text,

        "rationcard": rationcardnoController.text,
        "pancardno": panCardNOController.text,
        "cardtype": cardTypeDataValue,
        "membername": membernameController.text,
        "anualincome": int.tryParse(anualincomeController.text),
        "availability": selectedAvailabilityValue.value == 'yes'
            ? 'Y'
            : selectedAvailabilityValue.value == 'no'
                ? 'N'
                : "",

        "headoffamily": selectedHeadofFamilyValue.value == 'yes'
            ? 'Y'
            : selectedHeadofFamilyValue.value == 'no'
                ? 'N'
                : "",
      }
    };

    try {
      showDialog(
          context: context,
          barrierDismissible: false,
          builder: (context) => const Center(child: CustomProgressIndicator()));

      debugLog('Registration Save controller is  == $saveInfoUrl');
      debugLog('Registration Save controller data  == $patientInfo');

      var response = await http.post(
        Uri.parse(saveInfoUrl),
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
        },
        body: jsonEncode(patientInfo),
      );

      debugLog('response of registration is  == ${response.statusCode}');
      if (response.statusCode == 200) {
        Map<String, dynamic> jsonResponse = json.decode(response.body);
        debugLog('response of registration is  == $jsonResponse');
        int? patientidfromresponse =
            jsonResponse['data']['response']['patientid'];

        if (context.mounted) {
          CoreConsts().showCustomSnackBar(
            leading: FontAwesomeIcons.circleCheck,
            context: context,
            showCloseIcon: true,
            borderColor: ColorConstants.successColor,
            message: "Success",
            subMessage: "Patient registered successfully",
            color: ColorConstants.successColor,
            duration: 3,
          );
        }

        // Return success message and the registration receipt number

        return '$patientidfromresponse';
      } else {
        if (context.mounted) {
          CoreConsts().showCustomSnackBar(
            context: context,
            showCloseIcon: true,
            borderColor: ColorConstants.brightRed,
            message: "Registration Failed !!",
            subMessage: "Failed to register patient, please try again.",
            color: Colors.red,
            duration: 3,
          );
        }

        return 'Failed to register patient: ${response.statusCode}';
      }
    } catch (e) {
      if (e is SocketException) {
        if (context.mounted) {
          CoreConsts().showCustomSnackBar(
            leading: Icons.wifi_off,
            context: context,
            showCloseIcon: true,
            borderColor: ColorConstants.brightRed,
            message: "Network Error ",
            subMessage: "Failed to register patient, please try again.",
            color: Colors.red,
            duration: 3,
          );
        }
      } else {
        if (context.mounted) {
          CoreConsts().showCustomSnackBar(
            leading: FontAwesomeIcons.exclamation,
            context: context,
            showCloseIcon: true,
            borderColor: ColorConstants.brightRed,
            message: "Registration attempt failed",
            subMessage:
                "There was an issue during registration. Please try again.",
            color: Colors.red,
            duration: 3,
          );
        }
      }

      // Catch any exception and return the error message
      return 'Error';
    }
  }

  void dispose() {
    firstNameController.dispose();
    lastNameController.dispose();
    gender = '';
    dobController.dispose();
    mobileNumberController.dispose();
    houseNameController.dispose();
    placeController.dispose();
    postOfficeController.dispose();
    districtController.dispose();
    stateController.dispose();
    emailController.dispose();
    whatsappNumberController.dispose();
    abhaIdController.dispose();
    aadharIdController.dispose();
    mcrRegNoController.dispose();
    passportNoController.dispose();
    sfrNoController.dispose();
    pinCodeController.dispose();
    streetController.dispose();
    countryController.dispose();
    remarksController.dispose();
    allergiesController.dispose();

    fatherOrHusband.dispose();
    fathOrHusName.dispose();
    religion.dispose();
    parish.dispose();
    occupation.dispose();
    martialStatus.dispose();
    insurance.dispose();
    panchayatController.dispose();
    wardController.dispose();

    rationcardnoController.dispose();
    panCardNOController.dispose();
    cardtypeController.dispose();
    membernameController.dispose();
    anualincomeController.dispose();

    // bloodgroupController.dispose();
  }

  // Future<List<dynamic>> ShowPatientsPreviousVisits(
  //   BuildContext context, {
  //   required dynamic user,
  //   required String firstNameController,
  //   required String mobileNumberController,
  //   required String houseNameController,
  //   required offset,
  // }) async {
  //   String baseUrl =
  //       "${HTTPService.emrBaseURL}/flcommon/common/flhopapatientcomparison";
  //   String queryParams =
  //       " '$firstNameController','$mobileNumberController','$houseNameController' ,'$offset'";
  //   String finalUrl = baseUrl + queryParams;

  //   bool dialogShown = false;
  //   BuildContext? dialogContext;

  //   try {

  //   if (context.mounted) {
  //     dialogShown = true;

  //      showDialog(
  //       context: context,
  //       barrierDismissible: false,
  //       builder: (_) {
  //         return const Center(
  //           child: CustomProgressIndicator(),
  //         );
  //       },
  //     );
  //   }

  //     var response = await http.get(Uri.parse(finalUrl));

  //     debugLog('url of ShowPatientsPreviousVisits is === $finalUrl');

  //     if (response.statusCode == 200) {
  //       var data = jsonDecode(response.body);

  //       if (data['success'] == true && data['data'] != null) {
  //         return data['data']['patientdetails'] ?? [];
  //       } else {
  //         return [];
  //       }
  //     } else {
  //       throw Exception("Failed: ${response.statusCode}");
  //     }
  //   } catch (e) {
  //     if (e is SocketException) {
  //       if (context.mounted) {
  //         CoreConsts().showCustomSnackBar(
  //           leading: Icons.wifi_off,
  //           context: context,
  //           showCloseIcon: true,
  //           borderColor: ColorConstants.brightRed,
  //           message: "Network Error",
  //           subMessage:
  //               "No internet connection was found. Check your connection or try again.",
  //           color: Colors.red,
  //           duration: 3,
  //         );
  //       }
  //     } else {
  //       if (context.mounted) {
  //         CoreConsts().showCustomSnackBar(
  //           leading: Icons.location_off,
  //           context: context,
  //           showCloseIcon: true,
  //           borderColor: ColorConstants.brightOrange2,
  //           message: "Profiles not found !!",
  //           subMessage:
  //               "Failed to load similar patient profiles. Please try again.",
  //           color: Colors.deepOrange,
  //           duration: 3,
  //         );
  //       }
  //     }
  //     return [];
  //   } finally {
  //     // if (dialogShown && context.mounted) {
  //     //   Navigator.of(context, rootNavigator: true).pop();
  //     // }
  //     if (dialogShown && context.mounted) {
  //     Navigator.of(context).pop();
  //   }
  //   }
  // }

  // Put this as a class-level variable in PatientRegistrationController
  bool _isPreviousVisitsLoading = false;

  Future<List<dynamic>> ShowPatientsPreviousVisits(
    BuildContext context, {
    required dynamic user,
    required String firstNameController,
    required String mobileNumberController,
    required String houseNameController,
    required offset,
  }) async {
    // Prevent multiple requests/dialogs from repeated Enter presses
    if (_isPreviousVisitsLoading) {
      return [];
    }

    _isPreviousVisitsLoading = true;

    final String baseUrl =
        "${HTTPService.emrBaseURL}/flcommon/common/flhopapatientcomparison";

    final String queryParams =
        " '$firstNameController','$mobileNumberController','$houseNameController' ,'$offset'";

    final String finalUrl = baseUrl + queryParams;

    BuildContext? dialogContext;

    try {
      // ------------------------------------------------------------
      // SHOW LOADING DIALOG
      // ------------------------------------------------------------
      if (context.mounted) {
        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (ctx) {
            // Save the dialog's own context
            dialogContext = ctx;

            return const Center(
              child: CustomProgressIndicator(),
            );
          },
        );
      }

      // ------------------------------------------------------------
      // API CALL
      // ------------------------------------------------------------
      final response = await http.get(
        Uri.parse(finalUrl),
      );

      debugLog(
        'url of ShowPatientsPreviousVisits is === $finalUrl',
      );

      // ------------------------------------------------------------
      // SUCCESS
      // ------------------------------------------------------------
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        if (data['success'] == true && data['data'] != null) {
          return data['data']['patientdetails'] ?? [];
        } else {
          return [];
        }
      }

      // ------------------------------------------------------------
      // API ERROR
      // ------------------------------------------------------------
      throw Exception(
        "Failed: ${response.statusCode}",
      );
    } catch (e) {
      // ------------------------------------------------------------
      // NETWORK ERROR
      // ------------------------------------------------------------
      if (e is SocketException) {
        if (context.mounted) {
          CoreConsts().showCustomSnackBar(
            leading: Icons.wifi_off,
            context: context,
            showCloseIcon: true,
            borderColor: ColorConstants.brightRed,
            message: "Network Error",
            subMessage:
                "No internet connection was found. Check your connection or try again.",
            color: Colors.red,
            duration: 3,
          );
        }
      }

      // ------------------------------------------------------------
      // OTHER ERROR
      // ------------------------------------------------------------
      else {
        if (context.mounted) {
          CoreConsts().showCustomSnackBar(
            leading: Icons.location_off,
            context: context,
            showCloseIcon: true,
            borderColor: ColorConstants.brightOrange2,
            message: "Profiles not found !!",
            subMessage:
                "Failed to load similar patient profiles. Please try again.",
            color: Colors.deepOrange,
            duration: 3,
          );
        }
      }

      return [];
    } finally {
      // ------------------------------------------------------------
      // CLOSE ONLY THE LOADING DIALOG
      // ------------------------------------------------------------
      if (dialogContext != null && dialogContext!.mounted) {
        Navigator.of(dialogContext!).pop();
      }

      // Allow another request after this one has completely finished
      _isPreviousVisitsLoading = false;
    }
  }

}

