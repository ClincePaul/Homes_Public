import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:homes/Controllers/Registration_Screen_Controllers/Edit_Patientdata_Controller.dart';
import 'package:homes/Controllers/Registration_Screen_Controllers/Registration_Place_Controller.dart';
import 'package:homes/Controllers/Registration_Screen_Controllers/registration_screen_controller.dart';
import 'package:homes/Controllers/Registration_Screen_Controllers/Registration_Screen_Pincode_Controller.dart';
import 'package:homes/Controllers/Registration_Screen_Controllers/bloodgroup_controller.dart';
import 'package:homes/Global_Widgets/Buttons/Custom_Icon_Button.dart';
import 'package:homes/Global_Widgets/Buttons/floating_action_button/Common_Floatingactionbutton.dart';
import 'package:homes/Global_Widgets/Buttons/Custom_Button.dart';
import 'package:homes/Global_Widgets/Custom_Footers/Custom_Footer.dart';
import 'package:homes/Global_Widgets/Custom_Footers/Navigation_functions.dart';
import 'package:homes/Global_Widgets/Custom_Footers/advance_search_navigation.dart';
import 'package:homes/Global_Widgets/Custom_Footers/quick_search_navigation.dart';
import 'package:homes/Global_Widgets/Custom_TextFields/Custom_Textfield.dart';
import 'package:homes/Global_Widgets/Date_Pickers/Scrolling_DatePicker.dart';
import 'package:homes/Global_Widgets/Dialogue_Boxes/error_dialogue_boxes_helper_method.dart';
import 'package:homes/Global_Widgets/Cards/Patient_Card/Patient_BookingCard.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Models/Registration_Screen_Models/blood_group_model.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:homes/Providers/Starting_Page_Provider.dart';
import 'package:homes/View/Phone_Booking_folder/phone_booking_screen.dart';
import 'package:homes/View/appointment_folder/Booking_Screen.dart';
import 'package:homes/constants/footer_codes.dart';
import 'package:homes/theme/base/app_fontsize.dart';
import 'package:homes/Services/Http_Service.dart';
import 'package:homes/View/Base_Page.dart';
import 'package:homes/View/Registration_Folder/Additional_Info_Folder/additional_info.dart';
import 'package:homes/View/Registration_Folder/Registrationscreen_helper_classes.dart';
import 'package:homes/View/Registration_Folder/Unsaved_Changes_Mixin.dart';
import 'package:homes/Global_Widgets/CircularProgressindicators/Square_Shape_Bubble.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/Models/Patient_Model.dart';
import 'package:homes/Models/Registration_Screen_Models/Registration_Screen_Pincode_Model.dart';
import 'package:homes/Global_Widgets/Appbars/CommonAppbar.dart';
import 'package:homes/constants/color_consts.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:homes/View/Registration_Folder/blood_group_sheet.dart';
import 'package:homes/constants/assets_image_constants.dart';
import 'package:homes/utils/input_formaters/digit_only_formater.dart';
import 'package:homes/utils/input_formaters/reg_custom_char_formater.dart';
import 'package:homes/utils/textfield_validators/textfield_validator.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';

class PatientRegistrationPage extends StatefulWidget {
  final LoginModel user;
  final String? phonenumberfromadv;
  final List<realavailableoptiondetails> availableRights;
  final int? hopapatient;
  final Map<String, dynamic>? comeBackForRebooking;

  const PatientRegistrationPage({
    super.key,
    required this.user,
    required this.availableRights,
    this.phonenumberfromadv,
    this.hopapatient,
    this.comeBackForRebooking,
  });

  @override
  State<PatientRegistrationPage> createState() =>
      _PatientRegistrationPageState();
}

class _PatientRegistrationPageState extends State<PatientRegistrationPage>
    with UnsavedChangesMixin<PatientRegistrationPage> {
  final PlaceController placeController = PlaceController();
  final AddressController addressController = AddressController();
  final TextEditingController _genderTextController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final GlobalKey<CustomTextFieldState> dOBkey =
      GlobalKey<CustomTextFieldState>();
  final GlobalKey<CustomTextFieldState> districtKey =
      GlobalKey<CustomTextFieldState>();
  final GlobalKey<CustomTextFieldState> stateKey =
      GlobalKey<CustomTextFieldState>();
  final GlobalKey<GenderDropdownState> genderDropdownKey = GlobalKey();

  final FocusNode _lastNameFocusNode = FocusNode();
  final FocusNode _ageFocusNode = FocusNode();
  final FocusNode _emailFocusNode = FocusNode();
  final FocusNode _whatsAppNoFocusNode = FocusNode();
  final FocusNode _streetFocusNode = FocusNode();
  final FocusNode _pinCodeFocusNode = FocusNode();
  final FocusNode _postOfficeFocusNode = FocusNode();
  final FocusNode _abhaIdFocusNode = FocusNode();
  final FocusNode _adharIdFocusNode = FocusNode();
  final FocusNode _mcrNoFocusNode = FocusNode();
  final FocusNode _passportNoFocusNode = FocusNode();
  final FocusNode _allergiesFocusNode = FocusNode();
  final FocusNode _remarksFocusNode = FocusNode();
  final FocusNode _districtfocusnode = FocusNode();
  final FocusNode _statefocusnode = FocusNode();
  final FocusNode _countryfocusnode = FocusNode();
  final FocusNode _bloodGroupfocusnode = FocusNode();
  final FocusNode _genderfocusnode = FocusNode();

  late FocusNode _firstNameFocusNode = FocusNode();
  late FocusNode _houseNameFocusNode = FocusNode();
  late FocusNode _mobileNoFocusNode = FocusNode();
  late PatientRegistrationController _controller;
  late PatientController _patientController;
  List<BloodGroup> bloodGroups = [];
  late Future<List<Patient>> demo;

  String statedatavalue = "";
  String districtdatavalue = "";
  String countrydatavalue = "";
  String? _age;
  String? _selectedGender;
  // String? _lastCheckedFirstName;
  // String? _lastCheckedHouseName;
  // String? _lastcheckedmobileno;
  String?
      _lastProcessedDOB; //for checking dob to avoid multile pop up of gender dropdown

  int scrollDurationMs = 50;
  int bottomsheetpatientcount = 0;
  int sectiondata = 0;
  int finanacialyeardata = 0;

  bool showpatienthistory = false;
  bool isEditing = false;
  bool isSaved = false;
  bool isSaveButtonVisible = true;
  bool isRegisterButtonVisible = false;
  bool _isLoading = false;
  bool showeditdetails = false;
  bool showpatientinfo = false;
  bool neednavigation = false;
  bool isMobile = false;
  bool bottomSheetEditDetailsOpened = false;
  bool guardPreviewAndSave = false;
  bool showblockscreen = false;
  bool showunblockscreen = false;
  bool goToPhoneBooking = false;

  List<realavailableoptiondetails> availableRights = [];

  @override
  void initState() {
    super.initState();
    _firstNameFocusNode = FocusNode();
    _houseNameFocusNode = FocusNode();
    _mobileNoFocusNode = FocusNode();

    _controller = PatientRegistrationController();
    _patientController = PatientController();

    _setupFocusListenersIfNotEditing();

    _controller.dobController.addListener(() {
      _calculateAge(_controller.dobController.text);
    });

    _ageFocusNode.addListener(() {
      if (!_ageFocusNode.hasFocus) {
        final ageValue = _controller.agecontroller.text.trim();
        if (ageValue.isNotEmpty && ageValue != _age) {
          _calculateDOBFromAge(ageValue);
        }
      }
    });

    _controller.bloodGroupController.addListener(() {
      final value = _controller.bloodGroupController.text.trim();
      if (value.isNotEmpty) {
        FocusScope.of(context).requestFocus(_whatsAppNoFocusNode);
      }
    });

    // _controller.districtController.addListener(() {
    //   final value = _controller.districtController.text.trim();
    //   if (value.isNotEmpty) {
    //     FocusScope.of(context).requestFocus(_abhaIdFocusNode);
    //   }
    // });

    if (widget.phonenumberfromadv != null || widget.hopapatient != null) {
      TextEditingController phoneNumberfromadv = TextEditingController();

      phoneNumberfromadv.text = widget.phonenumberfromadv.toString();
      int hopapatientNo = widget.hopapatient ?? 0;

      WidgetsBinding.instance.addPostFrameCallback((_) {
        // This runs after the first frame is rendered
        if (mounted) {
          _showOTPVerificationOverlay(
              context, phoneNumberfromadv, hopapatientNo);
        }
      });
    }

    final result = updateAvailableRightsCommon(
      ScreenCodes.registration,
      widget.user,
      patientinfoavailable: showpatientinfo,
      bookingscreenavailable: neednavigation,
      showeditdetails: showeditdetails,
      patienthistoryavailable: showpatienthistory,
      showBlockScreen: showblockscreen,
      showUnBlockScreen: showunblockscreen,
      phoneBookingScreenAvailable: goToPhoneBooking,
    );
    availableRights = result.availableRights;
    showpatientinfo = result.patientinfoavailable ?? false;
    neednavigation = result.bookingscreenavailable ?? false;
    showeditdetails = result.showeditdetails ?? false;
    showpatienthistory = result.patienthistoryavailable ?? false;
    showblockscreen = result.showBlockScreen ?? false;
    showunblockscreen = result.showUnBlockScreen ?? false;
    goToPhoneBooking = result.phoneBookingScreenAvailable ?? false;

    _controller.mobileNumberController.addListener(() {
      final mobileText = _controller.mobileNumberController.text.trim();

      // Auto-fill WhatsApp number only if it's empty and mobile number is complete (10 digits)
      if (mobileText.length == 10 &&
          _controller.whatsappNumberController.text.isEmpty) {
        setState(() {
          _controller.whatsappNumberController.text = mobileText;
        });
      }

      // Clear WhatsApp number if mobile number is cleared
      if (mobileText.isEmpty) {
        setState(() {
          _controller.whatsappNumberController.text = '';
        });
      }
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    sectiondata =
        context.watch<startingpageprovider>().selectedsection!.toInt();
    finanacialyeardata =
        context.watch<startingpageprovider>().selectedfinancialyear!.toInt();
  }

  void _setupFocusListenersIfNotEditing() {
    // Focus mobile number after first frame
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (bottomSheetEditDetailsOpened != true) {
        _mobileNoFocusNode.requestFocus();
      }
    });

    _firstNameFocusNode.addListener(() {
      if (!_firstNameFocusNode.hasFocus &&
          bottomSheetEditDetailsOpened != true) {
        _checkNameAndHouseFields();
      }
    });

    _houseNameFocusNode.addListener(() {
      if (!_houseNameFocusNode.hasFocus &&
          bottomSheetEditDetailsOpened != true) {
        _checkNameAndHouseFields();
      }
    });

    _mobileNoFocusNode.addListener(() {
      if (!_mobileNoFocusNode.hasFocus &&
          bottomSheetEditDetailsOpened != true) {
        _checkMobileField();
      }
    });

    _controller.dobController.addListener(() {
      final value = _controller.dobController.text.trim();
      // Skip if value hasn't changed meaningfully
      if (value == _lastProcessedDOB) return;
      _lastProcessedDOB = value;
      if (value.isNotEmpty && (_controller.gender?.isEmpty ?? true)) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (bottomSheetEditDetailsOpened != true) {
            genderDropdownKey.currentState?.openDropdown();
          }
        });
      }
    });
  }

  void _calculateDOBFromAge(String ageString) {
    if (ageString.isNotEmpty && ageString != _age) {
      // Only calculate if age is manually entered
      try {
        int age = int.parse(ageString);
        if (age > 0 && age <= 150) {
          // Reasonable age validation
          DateTime today =
              DateTime.tryParse(CoreConsts.currentdate) ?? DateTime.now();
          DateTime calculatedDOB = DateTime(
            today.year - age,
            today.month,
            today.day,
          );

          String formattedDOB = DateFormat('dd/MM/yyyy').format(calculatedDOB);

          setState(() {
            _controller.dobController.text = formattedDOB;
          });
        } else {
          // Invalid age, clear DOB
          setState(() {
            _controller.dobController.text = '';
          });
        }
      } catch (e) {
        // If parsing fails, clear DOB
        setState(() {
          _controller.dobController.text = '';
        });
      }
    }
  }

  void _loadBloodGroups() async {
    final result = await fetchBloodGroups(context);

    setState(() {
      bloodGroups = result;
    });

    if (bloodGroups.isNotEmpty && context.mounted) {
      showBloodGroupBottomSheet(
          context: context, bloodGroups: bloodGroups, controller: _controller);
    }
  }

  void _calculateAge(String dobString) {
    if (dobString.isNotEmpty) {
      try {
        DateTime dob = DateFormat('dd/MM/yyyy').parse(dobString);
        DateTime today =
            DateTime.tryParse(CoreConsts.currentdate) ?? DateTime.now();
        //--------------------------------------remove the below sction for showing the dob correctly------------------------------------------------------------

        // int age = today.year - dob.year;
        // if (today.month < dob.month ||
        //     (today.month == dob.month && today.day < dob.day)) {
        //   age--; // Adjust for if birthday hasn't occurred yet this year
        // }
//---------------------------------------------- till this part--------------------------------------------------------------

        String age =
            dateDifferenceFormatted(dob, today); //===============> on this one

        setState(() {
          _age = age; // Update the age dynamically
        });
      } catch (e) {
        setState(() {
          _age = null; // If parsing fails, reset age
        });
      }
    } else {
      setState(() {
        _age = null; // Reset age if DOB is empty
      });
    }
  }

  String dateDifferenceFormatted(DateTime from, DateTime to) {
    // Ensure from is before to
    if (to.isBefore(from)) {
      final temp = from;
      from = to;
      to = temp;
    }

    int yearDiff = to.year - from.year;
    int monthDiff = to.month - from.month;
    int dayDiff = to.day - from.day;

    // Handle negative days
    if (dayDiff < 0) {
      final previousMonth =
          DateTime(to.year, to.month, 0); // last day of previous month
      dayDiff += previousMonth.day;
      monthDiff--;
    }

    // Handle negative months
    if (monthDiff < 0) {
      monthDiff += 12;
      yearDiff--;
    }

    return '${yearDiff}Y-${monthDiff}M-${dayDiff}D';
  }

  @override
  void dispose() {
    _controller.dispose();
    _firstNameFocusNode.dispose();
    _lastNameFocusNode.dispose();
    _ageFocusNode.dispose();
    _emailFocusNode.dispose();
    _mobileNoFocusNode.dispose();
    _whatsAppNoFocusNode.dispose();
    _houseNameFocusNode.dispose();
    _streetFocusNode.dispose();
    _pinCodeFocusNode.dispose();
    _postOfficeFocusNode.dispose();
    _abhaIdFocusNode.dispose();
    _adharIdFocusNode.dispose();
    _mcrNoFocusNode.dispose();
    _passportNoFocusNode.dispose();
    _allergiesFocusNode.dispose();
    _remarksFocusNode.dispose();
    _bloodGroupfocusnode.dispose();
    _districtfocusnode.dispose();
    _statefocusnode.dispose();
    _countryfocusnode.dispose();
    _genderfocusnode.dispose();

    super.dispose();
  }

  void _checkNameAndHouseFields() {
    final firstName = _controller.firstNameController.text.trim();
    final houseName = _controller.houseNameController.text.trim();

    // ✅ Skip if either is empty
    if (firstName.isEmpty || houseName.isEmpty) return;

    // ✅ Skip if no change
    // if (_lastCheckedFirstName == firstName &&
    //     _lastCheckedHouseName == houseName) {
    //   return;
    // }

    // ✅ Update cache
    // _lastCheckedFirstName = firstName;
    // _lastCheckedHouseName = houseName;

    // ✅ Call
    _handlePreCheck(context, false);
  }

  void _checkMobileField() {
    final mobile = _controller.mobileNumberController.text.trim();

    if (mobile.length != 10) return;

    // _lastcheckedmobileno = mobile;

    _handlePreCheck(context, true);
  }

  void setSelectedState(value) {
    statedatavalue = _controller.stateController.text.toString();
  }

  void setSelectedDistrict(value) {
    districtdatavalue = _controller.districtController.text.toString();
  }

  void setSelectedcountry(value) {
    countrydatavalue = _controller.countryController.text.toString();
  }

  Future<void> _fetchAddressDetails() async {
    String pincode = _controller.pinCodeController.text;

    if (pincode.isNotEmpty) {
      setState(() {
        _isLoading = true;
      });
      try {
        Address address = await addressController.getAddress(pincode, context);

        setState(() {
          _isLoading = false;
          _controller.stateController.text = address.state.toUpperCase();
          _controller.districtController.text = address.district.toUpperCase();
          _controller.countryController.text = address.country.toUpperCase();
          _controller.postOfficeController.text = address.Name.toUpperCase();
        });
      } catch (e) {
        // Handle any error here (network error, invalid pincode, etc.)

        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  void _showOTPVerificationOverlay(
    BuildContext parrentcontext,
    TextEditingController? phonenumber,
    int hopapatient,
  ) async {
    final phoneNumber = phonenumber?.text ?? '';

    if (hopapatient == 0) {
      debugLog('Missing phone or patient ID after dialog.');
      return;
    }
    setState(() {
      bottomSheetEditDetailsOpened = true;
    });
    _fetchEditPatient(hopapatient, phoneNumber, context);
  }

  Future<void> _fetchEditPatient(
      int hopapatient, String phoneNumber, BuildContext context) async {
    // Initialize formattedDOB as an empty string.
    String formattedDOB = '';

    try {
      // Fetch the patient data
      Patient patient = await _patientController.fetchEditpatientData(
          hopapatient, phoneNumber, context);
      setState(() {
        isEditing = true;
      });

      if (patient.dateofbirth.isNotEmpty) {
        try {
          // Try parsing in the format you expect from the backend
          DateTime selectedDate;

          // First try parsing as 'yyyy-MM-dd' (common backend format)
          try {
            selectedDate = DateFormat('yyyy-MM-dd').parse(patient.dateofbirth);
          } catch (e) {
            // If that fails, try parsing as 'dd/MM/yyyy'
            selectedDate = DateFormat('dd/MM/yyyy').parse(patient.dateofbirth);
          }

          formattedDOB = DateFormat('dd/MM/yyyy').format(selectedDate);
        } catch (e) {
          formattedDOB = patient.dateofbirth; // Use original value as fallback
        }
      }

      // If formattedDOB is still empty, set it to the original value (if it's a valid date)
      if (formattedDOB.isEmpty) {
        formattedDOB =
            patient.dateofbirth; // Use original value if formatting failed
      }

      final genderMap = {
        'M': 'MALE',
        'F': 'FEMALE',
        'O': 'OTHER',
      };

      // Now assign the formatted DOB (or original value) to the controller
      _controller.dobController.text = formattedDOB;

      // Continue assigning other fields as usual
      _controller.firstNameController.text = patient.firstname.toUpperCase();
      _controller.pinCodeController.text = patient.pin.toString();
      _controller.streetController.text = patient.street.toUpperCase();
      _controller.lastNameController.text = patient.lastname.toUpperCase();
      _controller.aadharIdController.text = patient.aadharno.toUpperCase();
      _controller.mobileNumberController.text =
          patient.mobilenumber.toUpperCase();
      _controller.houseNameController.text = patient.housename.toUpperCase();
      _controller.districtController.text = patient.districtname.toUpperCase();
      _controller.stateController.text = patient.statename.toUpperCase();
      _controller.countryController.text = patient.countryname.toUpperCase();
      _controller.emailController.text = patient.email ?? '';
      final patientGender = patient.gender.toUpperCase();
      _selectedGender = patientGender;
      _controller.gender = patientGender;

// ✅ This updates what is shown in the RawAutocomplete field
      _genderTextController.text = genderMap[patientGender] ?? '';
      _controller.bloodGroupController.text = patient.bloodgroup;
      _controller.passportNoController.text = patient.passportno.toUpperCase();
      _controller.editflagcontroller = patient.editflag;
      _controller.postOfficeController.text = patient.postoffice.toUpperCase();
      _controller.mcrRegNoController.text =
          patient.mcrregistrationno!.toUpperCase();
      _controller.whatsappNumberController.text =
          patient.whatsappno.toUpperCase();
      _controller.hopaPatient = patient.hopapatient;
      _controller.patientId = patient.patientid;
      _controller.hoparegistrationform = patient.hoparegistrationform;
      _controller.abhaIdController.text = patient.abhaid.toUpperCase();
      _controller.remarksController.text =
          patient.remarks!.toUpperCase().toString();
      _controller.allergiesController.text =
          patient.allergies!.toUpperCase().toString();
      _controller.avatarImageUrl = patient.imageurl;
      _controller.agecontroller.text = patient.age!.toString();
      _controller.rationcardnoController.text = patient.rationcard.toString();
      _controller.panCardNOController.text = patient.panCardno.toString();
      _controller.cardtypeController.text =
          patient.cardtypecontroller.toString();
      _controller.membernameController.text =
          patient.membernameController.toString();
      _controller.anualincomeController.text = patient.anualincome.toString();

      _controller.religionDataValue = patient.religion.toString();
      _controller.occupationDataValue = patient.occupation.toString();
      _controller.martialStatusDataValue = patient.individualstatus.toString();
      _controller.insuranceDataValue = patient.insurance.toString();
      _controller.panchayatDataValue = patient.panchayat.toString();
      _controller.wardDataValue = patient.ward.toString();

      _controller.cardTypeDataValue = patient.cardTypeDataValue.toString();

      final Map<String, String> availableMap = {'Y': 'yes', 'N': 'no'};
      _controller.selectedAvailabilityValue.value =
          availableMap[patient.availability] ?? '';
      _controller.selectedHeadofFamilyValue.value =
          availableMap[patient.headoffamily] ?? '';

      final relation =
          patient.fatherOrHusbandcontroller.toString().trim().toLowerCase();

      _controller.fatherOrHusband.text = relation == 'h'
          ? 'Husband'
          : relation == 'f'
              ? 'Father'
              : '';

      _controller.fathOrHusName.text =
          patient.fathOrHusNamecontroller.toString();
      _controller.religion.text = patient.religioncontroller.toString();
      _controller.parish.text = patient.parishController.toString();
      _controller.occupation.text = patient.occupationController.toString();
      _controller.martialStatus.text =
          patient.martialStatusController.toString();
      _controller.insurance.text = patient.insuranceController.toString();
      _controller.panchayatController.text =
          patient.panchayatController.toString();
      _controller.wardController.text = patient.wardController.toString();
    } catch (e) {
      // Catch any errors that occur during the fetch or date parsing
    }
  }

  bool _preCheckLoading = false;
  Future<void> _handlePreCheck(BuildContext context, bool ismobile) async {
    final firstName = _controller.firstNameController.text.trim();
    final mobileNumber = _controller.mobileNumberController.text.trim();
    final houseName = _controller.houseNameController.text.trim();

    // ❌ Show snackbar if all fields are empty
    if (firstName.isEmpty && mobileNumber.isEmpty && houseName.isEmpty) {
      if (context.mounted) {
        CoreConsts().showCustomSnackBar(
          leading: FontAwesomeIcons.circleExclamation,
          context: context,
          message: "Input Required",
          subMessage: "Enter at least one field to proceed.",
          color: ColorConstants.errorColor,
        );
      }
      return;
    }

    if (_preCheckLoading) return;
    _preCheckLoading = true;

    try {
      final patientList = await _controller.ShowPatientsPreviousVisits(
        context,
        user: widget.user,
        firstNameController: ismobile ? '' : firstName,
        mobileNumberController: ismobile ? mobileNumber : '',
        houseNameController: ismobile ? '' : houseName,
        offset: 15,
      );

      // ✅ Only show bottom sheet if list is not empty
      if (patientList.isNotEmpty) {
        setState(() {
          bottomsheetpatientcount = patientList.first['count'] ??
              0; //for hide the next button in bottom sheet
        });
        _showPatientBottomSheet(context, patientList);
      }
    } catch (e) {
      if (context.mounted) {
        CoreConsts().showCustomSnackBar(
          leading: FontAwesomeIcons.faceSadTear,
          context: context,
          message: "Error",
          subMessage: "Something went wrong while fetching data.",
          color: ColorConstants.errorColor,
        );
      }
    } finally {
      _preCheckLoading = false;
    }
  }

  bool _preCheckOnlyLoading = false;
  Future<List<dynamic>> _handlePreCheckOnly(BuildContext context,
      {int offset = 0}) async {
    if (_preCheckOnlyLoading) {
      return [];
    }
    _preCheckOnlyLoading = true;
    try {
      final patientList = await _controller.ShowPatientsPreviousVisits(
        context,
        user: widget.user,
        firstNameController: _controller.firstNameController.text,
        mobileNumberController: _controller.mobileNumberController.text,
        houseNameController: _controller.houseNameController.text,
        offset: offset,
      );

      return patientList;
    } catch (e) {
      // Handle error
      return [];
    } finally {
      _preCheckOnlyLoading = false;
    }
  }

  void _showPatientBottomSheet(BuildContext context, List<dynamic> patients) {
    final ScrollController previousVisitsOfPatientScrollController =
        ScrollController();
    List<dynamic> allPatients = List.from(patients); // ✅ Rename to allPatients
    int currentOffset = allPatients.length;
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      isDismissible: false,
      enableDrag: false,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(0)),
      ),
      builder: (context) {
        final height = MediaQuery.of(context).size.height * 0.80;

        // ✅ Wrap in StatefulBuilder
        return StatefulBuilder(builder: (context, setState) {
          // ✅ Declare the scroll controller

          return SizedBox(
            height: height,
            child: Column(
              children: [
                // Header
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
                  child: Row(
                    children: [
                      Icon(
                        Icons.group,
                        size: 22,
                        color: Colors.blueGrey.shade600,
                      ),
                      const SizedBox(
                        width: 6,
                      ),
                      Text(
                        "Similar Profiles",
                        style: TextStyle(
                          fontSize: FontSizes.heading(context),
                          fontWeight: FontWeight.bold,
                          color: Colors.blueGrey.shade700,
                        ),
                      ),
                      const SizedBox(
                        width: 5,
                      ),
                      Text(
                        "(${allPatients.length})",
                        style: TextStyle(
                          fontSize: FontSizes.subHeading(context),
                          fontWeight: FontWeight.bold,
                          color: Colors.blueGrey.shade700,
                        ),
                      ),
                      const Spacer(),
                      CustomIconButton(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        icon: Icons.cancel,
                        iconColor:
                            Provider.of<ColorNotifier>(context, listen: false)
                                .selectedColor,
                      )
                    ],
                  ),
                ),

                Expanded(
                  child: Stack(
                    children: [
                      patients.isEmpty
                          ? const Center(
                              child: Text(
                                "No previous visits found.",
                                style:
                                    TextStyle(fontSize: 16, color: Colors.grey),
                              ),
                            )
                          : ListView.builder(
                              controller:
                                  previousVisitsOfPatientScrollController, // ✅ Attach controller
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 4),

                              //  itemCount: patients.length,
                              itemCount: allPatients.length,
                              itemBuilder: (context, index) {
                                //final patient = patients[index];
                                final patient = allPatients[index];

                                return Padding(
                                  padding: const EdgeInsets.only(top: 7),
                                  child: PatientCard(
                                    goToPhoneBooking: goToPhoneBooking,
                                    clearDataBeforeNavigatingtoBlock: () {
                                      cleardatafroBlock();
                                    },
                                    showendactionpane: (showblockscreen ||
                                        showunblockscreen ||
                                        showeditdetails),
                                    showedgecoloronrightside:
                                        (showblockscreen ||
                                            showunblockscreen ||
                                            showeditdetails),
                                    showunblockscreen: showunblockscreen,
                                    showblockscreen: showblockscreen,
                                    showPatientBlockScreen:
                                        (showblockscreen || showunblockscreen),
                                    whichScreen: 'Registration_Screen',
                                    goToBookingNotPatientInfo: true,
                                    goToBookingFunction: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) =>
                                              PatientBookingScreen(
                                            user: widget.user,
                                            patientNo: patient['patientno']
                                                .toString(), // Pass the patient ID to the booking screen
                                            doctorName: patient[
                                                    'consultantname'] ??
                                                "".toString(), // Pass the consultant name to the booking screen
                                            availableRights: const [],
                                          ),
                                        ),
                                      );
                                    },
                                    consultationcancellation: false,
                                    enablebookingfrombottomsheet:
                                        neednavigation,
                                    showleftsideedgecolor: true,
                                    showpatintinfo: showpatientinfo,

                                    bookdoctorfromanotherscreen:
                                        neednavigation, //make thsi true if yopu want to book doctor from patinthistory
                                    forbedscreensize: false,
                                    needelevation: 0.0,
                                    borderColor: Colors.blueGrey.shade200,
                                    advancesearchslideaction: showeditdetails,
                                    showstartaction: true,
                                    showpatienteditdetails: showeditdetails,
                                    message: patient['consultantname'] ??
                                        "Consultation",
                                    messagefontsize: 10,
                                    user: widget.user,
                                    patientId: patient['patientno'].toString(),
                                    // image: ,
                                    name: patient['patientname'] ?? '',
                                    age: patient['age'].toString(),
                                    sex: (patient['sex']?.toLowerCase() == 'm')
                                        ? 'Male'
                                        : 'Female',
                                    houseName: patient['housename'] ?? '',
                                    postoffice: patient['postoffice'] ?? '',
                                    lastvisiteddate:
                                        patient['lastvisitdate'] ?? '',
                                    image: patient['photourl'] ?? '',
                                    phone: patient['mobileno'] ?? '',
                                    hopapatint: patient['hopapatient'] ?? 0,

                                    lastvisistconsultantname:
                                        patient['lastvisistconsultantname'] ??
                                            '',
                                    concession: patient['concession'] ?? '',
                                    credit: patient['credit'] ?? '',
                                    creditcolor: patient['creditcolor'] ?? '',
                                    concessioncolor:
                                        patient['concessioncolor'] ?? '',
                                    admittedstatus:
                                        patient['admittedstatus'] ?? 0,
                                    admittedstatuscolor:
                                        patient['admittedstatuscolor'] ?? '',
                                    inpatientno: patient['inpatientno'] ?? '',
                                    mlcstatus: patient['mlcstatus'] ?? 0,
                                    mlcstatuscolor:
                                        patient['mlcstatuscolor'] ?? '',
                                    discardstatus: patient['discardmessage'],

                                    bednumber: patient['bednumber'] ?? '',
                                    wardnumber: patient['wardnumber'] ?? '',
                                    admittedate: patient['admittedate'] ?? '',
                                    admittedconsultant:
                                        patient['admittedconsultant'] ?? '',
                                    showCreditIndicator: showpatienthistory,

                                    jsonData: (patient['consultationdetails']
                                            as List<dynamic>?)
                                        ?.cast<Map<String, dynamic>>(),

                                    admissionData: (patient['admissiondetails']
                                            as List<dynamic>?)
                                        ?.cast<Map<String, dynamic>>(),

                                    bookingData: (patient['bookingdetails']
                                            as List<dynamic>?)
                                        ?.cast<Map<String, dynamic>>(),

                                    hopapatientblocking:
                                        patient['hopapatientblocking'],
                                    patientBlockDetails:
                                        (patient['patientblockiing']
                                                as List<dynamic>?)
                                            ?.cast<Map<String, dynamic>>(),
                                    // consultantname:patient['consultantname']?? '',
                                  ),
                                );
                              },
                            ),
                      if (patients.isNotEmpty && bottomsheetpatientcount >= 15)
                        Positioned(
                          right: 10,
                          bottom: 10,
                          child: SizedBox(
                            height: 35,
                            width: 35,
                            child: FloatingActionButton(
                              heroTag: 'refreshFAB',
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(0)),
                              mini: true,
                              backgroundColor:
                                  Provider.of<ColorNotifier>(context)
                                      .selectedColor,
                              child: const Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.keyboard_double_arrow_right,
                                    color: Colors.white,
                                    size: 18,
                                  ),
                                  Text(
                                    'Next',
                                    style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                        fontSize: 10),
                                  ),
                                ],
                              ),
                              onPressed: () async {
                                currentOffset += 15;

                                final newPatients = await _handlePreCheckOnly(
                                  context,
                                  offset: currentOffset,
                                );

                                setState(() {
                                  allPatients =
                                      newPatients; // replace instead of append
                                  currentOffset = allPatients
                                      .length; // update current offset
                                });
                              },
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          );
        });
      },
    ).whenComplete(() {
      // Dispose after bottom sheet is closed
      previousVisitsOfPatientScrollController.dispose();
    });
  }

  void cleardatafroBlock() {
    setState(() {
      Navigator.pop(context);
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_controller.dobController.text.isNotEmpty) {
      _controller.agecontroller.text = _age.toString();
    } else {
      _controller.agecontroller.text = _controller.agecontroller.text;
    }
    final screenwidth = MediaQuery.of(context).size.width;

    return WillPopScope(
      onWillPop: onWillPop,
      child: Scaffold(
        appBar: CommonAppbar(
          user: widget.user,
          name: widget.user.data?.userdata.username ?? '',
          dept: widget.user.data?.userdata.department ?? '',
          showActions: true,
          showbaseButton: true,
          optionCode: ScreenCodes.registration,
          baseFunction: () {
            _performbackaction();
          },
        ),
        body: WillPopScope(
            onWillPop: () async {
              _performbackaction();
              return false;
            },
            child: Stack(
              children: [
                Container(
                  color: ColorConstants.scaffoldBackgroundColor,
                  width: double.infinity,
                  height: double.infinity,
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        Container(
                          height: 30,
                          width: double.infinity,
                          decoration: const BoxDecoration(
                            // color: const Color.fromARGB(255, 240, 186, 204),
                            color: ColorConstants.tintWhite,
                            border: Border(
                              bottom: BorderSide(
                                color: ColorConstants
                                    .blueGrey, // Color of the bottom border
                              ),
                            ),
                          ),
                          child: const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.app_registration,
                                size: 18,
                                color: ColorConstants
                                    .commonappbarcolor, // Icon color
                              ),
                              SizedBox(width: 8), // Space between icon and text
                              Text(
                                'PATIENT REGISTRATION',
                                style: TextStyle(
                                  color: ColorConstants
                                      .commonappbarcolor, // Text color
                                  fontSize: 12, // Text size
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Center(
                          child: ConstrainedBox(
                            constraints: const BoxConstraints(maxWidth: 800),
                            child: SingleChildScrollView(
                              padding: const EdgeInsets.only(
                                  left: 14, right: 14, bottom: 5, top: 2),
                              child: Form(
                                key: formKey,
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.stretch,
                                  children: [
                                    const SizedBox(
                                      height: 5,
                                    ),
                                    Row(
                                      children: [
                                        const Text(
                                          'Patient Details',
                                          style: TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.bold,
                                            color: ColorConstants
                                                .commonappbarcolor,
                                          ),
                                        ),
                                        const Spacer(),
                                        SizedBox(
                                          height: 25,
                                          child: CustomButton(
                                              icon: Icons.refresh,
                                              text: 'Refresh',
                                              fontSize: 11,
                                              backgroundColor:
                                                  Colors.grey.shade100,
                                              borderColor: Colors.black12,
                                              textColor: Colors.black,
                                              iconcolor: Colors.black,
                                              padding: const EdgeInsets.only(
                                                  left: 3,
                                                  right: 3,
                                                  top: 0,
                                                  bottom: 0),
                                              onPressed: () {
                                                _selectedGender =
                                                    null; // better than ''
                                                _controller.gender = '';
                                                _genderTextController
                                                    .clear(); // 🔥 IMPORTANT
                                                _controller.clearTextFields();
                                                _controller.clearAvatarImage();
                                              }),
                                        )
                                      ],
                                    ),

                                    const SizedBox(height: 8),

                                    Container(
                                      padding: const EdgeInsets.all(
                                          10), // Padding inside the container
                                      decoration: BoxDecoration(
                                        border: Border.all(
                                          color: Colors.grey, // Border color
                                          width: 1, // Border width
                                        ),
                                      ),
                                      child: Column(
                                        children: [
                                          SizedBox(
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Expanded(
                                                  flex: 1,
                                                  child: CustomTextField(
                                                    isRequired: true,
                                                    validateField: (string) =>
                                                        TextFieldValidator
                                                            .validatePhoneNumber(
                                                                string),
                                                    controller: _controller
                                                        .mobileNumberController,
                                                    label: 'Mobile No',
                                                    prefixiconcolor:
                                                        ColorConstants
                                                            .brightRed,
                                                    inputFormatters: [
                                                      OnlyDigitsFormatter(),
                                                      LengthLimitingTextInputFormatter(
                                                          10),
                                                    ],
                                                    focusNode:
                                                        _mobileNoFocusNode,
                                                    onSubmitted: (_) => FocusScope
                                                            .of(context)
                                                        .requestFocus(
                                                            _firstNameFocusNode),
                                                    keyboardType:
                                                        TextInputType.phone,
                                                    prefixIcon: Icons.call,
                                                    showhelpertext: true,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),

                                          const SizedBox(
                                            height: 3,
                                          ), //==========>newly addd

                                          Row(
                                            children: [
                                              Expanded(
                                                child: CustomTextField(
                                                  isRequired: true,
                                                  controller: _controller
                                                      .firstNameController,
                                                  prefixiconcolor:
                                                      ColorConstants.brightRed,
                                                  label: 'First Name',
                                                  prefixIcon: Icons.person,
                                                  inputFormatters: [
                                                    CustomCharFormatter(),
                                                  ],
                                                  showhelpertext: true,
                                                  focusNode:
                                                      _firstNameFocusNode,
                                                  onSubmitted: (_) => FocusScope
                                                          .of(context)
                                                      .requestFocus(
                                                          _lastNameFocusNode),
                                                  validateField: (string) {
                                                    return TextFieldValidator
                                                        .validateName(string);
                                                  },
                                                ),
                                              ),

                                              const SizedBox(width: 8),
                                              // Space between fields
                                              Expanded(
                                                child: CustomTextField(
                                                  isRequired: false,
                                                  controller: _controller
                                                      .lastNameController,
                                                  label: 'Last Name',
                                                  prefixIcon: Icons.person,
                                                  showhelpertext: true,
                                                  inputFormatters: [
                                                    FilteringTextInputFormatter
                                                        .allow(
                                                      RegExp(r'[a-zA-Z\s()/]'),
                                                    ),
                                                  ],

                                                  //below is the true code----------------------------------------------
                                                  focusNode: _lastNameFocusNode,

                                                  onSubmitted: (_) {
                                                    FocusScope.of(context)
                                                        .requestFocus(
                                                            _houseNameFocusNode);
                                                  },
                                                ),
                                              ),
                                            ],
                                          ),

                                          const SizedBox(
                                            height: 3,
                                          ),
                                          SizedBox(
                                            child: Row(
                                              children: [
                                                Expanded(
                                                  child: CustomTextField(
                                                    controller: _controller
                                                        .houseNameController,
                                                    label: 'House Name',
                                                    prefixiconcolor:
                                                        ColorConstants
                                                            .brightRed,
                                                    isRequired: true,
                                                    validateField: (string) {
                                                      return TextFieldValidator
                                                          .validateName(string);
                                                    },
                                                    showhelpertext: true,
                                                    focusNode:
                                                        _houseNameFocusNode,
                                                    onSubmitted: (_) async {
                                                      final input = _controller
                                                          .dobController.text;
                                                      DateTime? selectedDate;

                                                      try {
                                                        selectedDate =
                                                            DateFormat(
                                                                    'dd/MM/yyyy')
                                                                .parseStrict(
                                                                    input);
                                                      } catch (e) {
                                                        selectedDate =
                                                            null; // Or handle the error
                                                      }

                                                      final currentDate = DateTime
                                                              .tryParse(CoreConsts
                                                                  .currentdate) ??
                                                          DateTime(
                                                              2000); // fallback
                                                      final picked =
                                                          await CustomDatePicker
                                                              .show(
                                                        context,
                                                        initialDate:
                                                            selectedDate ??
                                                                currentDate,
                                                        firstDate:
                                                            DateTime(1900),
                                                        lastDate: currentDate,
                                                      );

                                                      if (picked != null) {
                                                        // Format the selected date to 'dd/MM/yyyy'
                                                        String formattedDate =
                                                            '${picked.day.toString().padLeft(2, '0')}/'
                                                            '${picked.month.toString().padLeft(2, '0')}/'
                                                            '${picked.year}';

                                                        // Set the formatted date in the controller's text
                                                        _controller
                                                                .dobController
                                                                .text =
                                                            formattedDate;
                                                      }
                                                    },
                                                    prefixIcon: Icons.house,
                                                  ),
                                                )
                                              ],
                                            ),
                                          ),

                                          //dob gender, circularavatar container---------------------------------------

                                          SizedBox(
                                            height: 175,
                                            width: double.infinity,
                                            child: Row(
                                              children: [
                                                Expanded(
                                                    child: Column(
                                                  children: [
                                                    const SizedBox(
                                                      height: 4,
                                                    ),
                                                    CustomTextField(
                                                      key: dOBkey,
                                                      isRequired: true,
                                                      readOnly: true,
                                                      controller: _controller
                                                          .dobController,
                                                      prefixiconcolor:
                                                          ColorConstants
                                                              .brightRed,
                                                      label: 'Dob',
                                                      focusNode: _ageFocusNode,
                                                      onTap: () async {
                                                        final input =
                                                            _controller
                                                                .dobController
                                                                .text;
                                                        DateTime? selectedDate;

                                                        try {
                                                          selectedDate =
                                                              DateFormat(
                                                                      'dd/MM/yyyy')
                                                                  .parseStrict(
                                                                      input);
                                                        } catch (e) {
                                                          selectedDate =
                                                              null; // Or handle the error
                                                        }

                                                        final picked =
                                                            await CustomDatePicker
                                                                .show(
                                                          context,
                                                          initialDate:
                                                              selectedDate ??
                                                                  DateTime.parse(
                                                                      CoreConsts
                                                                          .currentdate),
                                                          firstDate:
                                                              DateTime(1900),
                                                          lastDate: DateTime
                                                              .parse(CoreConsts
                                                                  .currentdate),
                                                        );

                                                        if (picked != null) {
                                                          // Format the selected date to 'dd/MM/yyyy'
                                                          String formattedDate =
                                                              '${picked.day.toString().padLeft(2, '0')}/'
                                                              '${picked.month.toString().padLeft(2, '0')}/'
                                                              '${picked.year}';

                                                          // Set the formatted date in the controller's text
                                                          _controller
                                                                  .dobController
                                                                  .text =
                                                              formattedDate;
                                                        }
                                                      },
                                                      validateField: (string) {
                                                        return TextFieldValidator
                                                            .validateName(
                                                                string);
                                                      },
                                                      prefixIcon:
                                                          Icons.calendar_month,
                                                    ),
                                                    if (_age == null)
                                                      const SizedBox(
                                                        height: 6,
                                                      ),
                                                    if (_age != null)
                                                      Align(
                                                          alignment: Alignment
                                                              .centerRight,
                                                          child:
                                                              GestureDetector(
                                                            onTap: () {
                                                              _controller
                                                                  .dobController
                                                                  .clear();
                                                              _controller
                                                                  .agecontroller
                                                                  .clear();
                                                            },
                                                            child: Text(
                                                              'Clear Dob',
                                                              style: TextStyle(
                                                                fontStyle:
                                                                    FontStyle
                                                                        .italic,
                                                                fontSize:
                                                                    FontSizes.body(
                                                                            context) -
                                                                        2,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold,
                                                                color: Colors
                                                                    .blueGrey
                                                                    .shade600,
                                                              ),
                                                            ),
                                                          )),
                                                    SizedBox(
                                                      height:
                                                          _age == null ? 6 : 6,
                                                    ),
                                                    Expanded(
                                                      child: CustomTextField(
                                                          isRequired: false,
                                                          controller: _controller
                                                              .agecontroller,
                                                          label: 'Age',
                                                          prefixIcon: Icons
                                                              .calendar_month,
                                                          readOnly: false,
                                                          keyboardType:
                                                              TextInputType
                                                                  .number,
                                                          inputFormatters: [
                                                            OnlyDigitsFormatter(),
                                                            LengthLimitingTextInputFormatter(
                                                                3)
                                                          ],
                                                          focusNode:
                                                              _ageFocusNode,
                                                          validateField:
                                                              TextFieldValidator
                                                                  .validateAgeField,
                                                          onChanged: (value) {
                                                            handleAgeInputChange(
                                                                value,
                                                                _controller
                                                                    .agecontroller);
                                                          },
                                                          onSubmitted: (_) {
                                                            handleAgeSubmit(
                                                              context: context,
                                                              controller:
                                                                  _controller
                                                                      .agecontroller,
                                                              existingAge: _age,
                                                              nextFocusNode:
                                                                  _genderTextController
                                                                          .text
                                                                          .isEmpty
                                                                      ? _genderfocusnode
                                                                      : _whatsAppNoFocusNode,
                                                              onValidAgeChanged:
                                                                  _calculateDOBFromAge,
                                                            );
                                                          }),
                                                    ),
                                                    SizedBox(
                                                      height:
                                                          _age != null ? 2 : 0,
                                                    ),
                                                    GenderDropdown(
                                                        key: genderDropdownKey,
                                                        selectedGender:
                                                            _selectedGender,
                                                        genderTextController:
                                                            _genderTextController,
                                                        bloodGroupController:
                                                            _controller
                                                                .bloodGroupController,
                                                        onChanged: (value) {
                                                          setState(() {
                                                            _selectedGender =
                                                                value;
                                                            _controller.gender =
                                                                value!;
                                                          });
                                                        },
                                                        onLoadBloodGroups: () {
                                                          FocusScope.of(context)
                                                              .requestFocus(
                                                                  _whatsAppNoFocusNode);
                                                        }),
                                                  ],
                                                )),
                                                const SizedBox(
                                                  width: 8,
                                                ),
                                                Column(
                                                  children: [
                                                    Container(
                                                      width: 140,
                                                      height:
                                                          164, // Adjust the height of the container
                                                      decoration: BoxDecoration(
                                                          border: Border.all(
                                                              color:
                                                                  Colors.grey,
                                                              width: 1),
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      10)),
                                                      child: Center(
                                                        child: Column(
                                                          children: [
                                                            const SizedBox(
                                                              height: 6,
                                                            ),
                                                            Stack(
                                                              children: [
                                                                CircleAvatar(
                                                                  backgroundColor:
                                                                      Colors
                                                                          .grey
                                                                          .shade200,
                                                                  radius: 50,
                                                                  backgroundImage: _controller
                                                                              .avatarImage !=
                                                                          null
                                                                      ? FileImage(
                                                                          _controller
                                                                              .avatarImage!) as ImageProvider<
                                                                          Object>
                                                                      : (_controller.avatarImageUrl != null &&
                                                                              _controller.avatarImageUrl != ""
                                                                          ? NetworkImage(
                                                                              //"${HTTPService().emrBaseURL}/file/getFile/image/${_controller.avatarImageUrl!}")
                                                                              "${HTTPService.emrBaseURL}/file/filedownload/patientprofile/${_controller.avatarImageUrl!}") as ImageProvider<Object>
                                                                          : const AssetImage(CommonImages.boyimage)),
                                                                  child: (_controller.avatarImage == null &&
                                                                          _controller.avatarImageUrl ==
                                                                              null &&
                                                                          _controller.avatarImageUrl ==
                                                                              "")
                                                                      ? Icon(
                                                                          Icons
                                                                              .account_circle,
                                                                          size:
                                                                              40,
                                                                          color:
                                                                              Provider.of<ColorNotifier>(context).selectedColor,
                                                                        )
                                                                      : null,
                                                                ),
                                                                if (_controller
                                                                            .avatarImage !=
                                                                        null ||
                                                                    (_controller.avatarImageUrl !=
                                                                            null &&
                                                                        _controller.avatarImageUrl !=
                                                                            ""))
                                                                  Positioned(
                                                                    top: 0,
                                                                    right: 0,
                                                                    child:
                                                                        GestureDetector(
                                                                      onTap:
                                                                          () {
                                                                        _controller
                                                                            .deleteImage();
                                                                        setState(
                                                                            () {}); // Trigger rebuild after deletion
                                                                      },
                                                                      child:
                                                                          Container(
                                                                        decoration:
                                                                            BoxDecoration(
                                                                          color:
                                                                              Provider.of<ColorNotifier>(context).selectedColor,
                                                                          shape:
                                                                              BoxShape.circle,
                                                                          border: Border.all(
                                                                              color: Colors.white,
                                                                              width: 2),
                                                                        ),
                                                                        child:
                                                                            const Icon(
                                                                          Icons
                                                                              .close,
                                                                          color:
                                                                              Colors.white,
                                                                          size:
                                                                              20,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ),
                                                              ],
                                                            ),
                                                            const SizedBox(
                                                                height: 6),
                                                            Row(
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .center,
                                                              children: [
                                                                Expanded(
                                                                  child:
                                                                      CustomButton(
                                                                    onPressed:
                                                                        () async {
                                                                      await _controller.pickImage(
                                                                          ImageSource
                                                                              .gallery,
                                                                          context);
                                                                      setState(
                                                                          () {}); // Trigger rebuild after image selection
                                                                    },
                                                                    icon: Icons
                                                                        .photo_library,
                                                                    backgroundColor:
                                                                        Colors
                                                                            .white, // Button color
                                                                    textColor: Provider.of<ColorNotifier>(
                                                                            context)
                                                                        .selectedColor,
                                                                    borderColor:
                                                                        Colors
                                                                            .white,
                                                                    // Border color (same as background)
                                                                    borderWidth:
                                                                        1.0, // Border width
                                                                    padding: const EdgeInsets
                                                                        .symmetric(
                                                                        horizontal:
                                                                            14,
                                                                        vertical:
                                                                            10.0),
                                                                    fontSize:
                                                                        16.0,
                                                                    // Optional: for shadow effect
                                                                    shape:
                                                                        const RoundedRectangleBorder(
                                                                      borderRadius:
                                                                          BorderRadius
                                                                              .only(
                                                                        // bottomLeft: Radius.circular(20), // Bottom-left corner
                                                                        bottomLeft:
                                                                            Radius.circular(10), // Bottom-right corner
                                                                      ),
                                                                    ),
                                                                    buttonSize:
                                                                        const Size(
                                                                            double.infinity,
                                                                            48),
                                                                    iconSize:
                                                                        24, // Custom width and height
                                                                  ),
                                                                ),
                                                                Expanded(
                                                                  child:
                                                                      CustomButton(
                                                                    onPressed:
                                                                        () async {
                                                                      await _controller.pickImage(
                                                                          ImageSource
                                                                              .camera,
                                                                          context);
                                                                      setState(
                                                                          () {}); // Trigger rebuild after image selection
                                                                    },

                                                                    icon: Icons
                                                                        .camera_alt,
                                                                    backgroundColor:
                                                                        Colors
                                                                            .white, // Button color
                                                                    textColor: Provider.of<ColorNotifier>(
                                                                            context)
                                                                        .selectedColor,
                                                                    borderColor:
                                                                        Colors
                                                                            .white, // Border color (same as background)
                                                                    borderWidth:
                                                                        1.0, // Border width
                                                                    padding: const EdgeInsets
                                                                        .symmetric(
                                                                        horizontal:
                                                                            14,
                                                                        vertical:
                                                                            10.0),
                                                                    fontSize:
                                                                        16.0,
                                                                    // Optional: for shadow effect
                                                                    shape:
                                                                        const RoundedRectangleBorder(
                                                                      borderRadius:
                                                                          BorderRadius
                                                                              .only(
                                                                        // bottomLeft: Radius.circular(20), // Bottom-left corner
                                                                        bottomRight:
                                                                            Radius.circular(10), // Bottom-right corner
                                                                      ),
                                                                    ),

                                                                    buttonSize:
                                                                        const Size(
                                                                            double.infinity,
                                                                            48),
                                                                    iconSize:
                                                                        24,
                                                                  ),
                                                                ),
                                                              ],
                                                            )
                                                          ],
                                                        ),
                                                      ),
                                                    ),
                                                    const SizedBox(
                                                      height: 3,
                                                    )
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ),

                                          //mobile and whatsapp number added --------------------------------------------
                                          const SizedBox(
                                            height: 2,
                                          ),
                                          SizedBox(
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Expanded(
                                                    child: CustomTextField(
                                                  controller: _controller
                                                      .bloodGroupController,
                                                  label: "Blood Group",
                                                  prefixIcon: Icons.bloodtype,
                                                  focusNode:
                                                      _bloodGroupfocusnode,
                                                  textFontWeight:
                                                      FontWeight.bold,
                                                  textfontsize:
                                                      FontSizes.body(context),
                                                  iconsize: 20,
                                                  readOnly: true,
                                                  prefixiconcolor: Provider.of<
                                                              ColorNotifier>(
                                                          context)
                                                      .selectedColor,
                                                  keyboardType:
                                                      TextInputType.text,
                                                  isRequired:
                                                      false, // Set to true if needed
                                                  suffixIcon: const Icon(
                                                      Icons.arrow_drop_down),
                                                  contentpadding:
                                                      const EdgeInsets
                                                          .symmetric(
                                                          horizontal: 10,
                                                          vertical: 10),
                                                  onTap: () {
                                                    _loadBloodGroups(); // Your method to load blood group list
                                                  },
                                                )),
                                                const SizedBox(
                                                  width: 8,
                                                ),
                                                Expanded(
                                                  child: CustomTextField(
                                                    // validateField: (string) =>
                                                    //     TextFieldValidator.validatePhoneNumber(
                                                    //         string),
                                                    controller: _controller
                                                        .whatsappNumberController,
                                                    onSubmitted: (_) =>
                                                        FocusScope.of(context)
                                                            .requestFocus(
                                                                _emailFocusNode),
                                                    label: 'WhatsApp No',

                                                    focusNode:
                                                        _whatsAppNoFocusNode,

                                                    isRequired: false,

                                                    keyboardType:
                                                        TextInputType.phone,
                                                    inputFormatters: [
                                                      OnlyDigitsFormatter(),
                                                      LengthLimitingTextInputFormatter(
                                                          10),
                                                    ],
                                                    prefixIcon: FontAwesomeIcons
                                                        .whatsapp,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),

                                          const SizedBox(height: 4),

                                          // email added in patientdetails -----------------------------------------------
                                        ],
                                      ),
                                    ),

                                    const SizedBox(
                                      height: 16,
                                    ),

                                    //Communication detail section starts from here---------------------------------------------

                                    const Text(
                                      'Communication Details',
                                      style: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.bold,
                                          color:
                                              Color.fromARGB(255, 0, 33, 117)),
                                    ),

                                    const SizedBox(height: 8),

                                    Container(
                                      padding: const EdgeInsets.all(
                                          10), // Padding inside the container
                                      decoration: BoxDecoration(
                                        border: Border.all(
                                          color: Colors.grey, // Border color
                                          width: 1, // Border width
                                        ),
                                      ),

                                      child: Column(
                                        children: [
                                          SizedBox(
                                            child: Row(
                                              children: [
                                                Expanded(
                                                  child: CustomTextField(
                                                    showhelpertext: true,
                                                    // validateField: (string) =>
                                                    //     TextFieldValidator.validateEmail(string),
                                                    controller: _controller
                                                        .emailController,
                                                    label: 'Email',
                                                    focusNode: _emailFocusNode,
                                                    onSubmitted: (_) =>
                                                        FocusScope.of(context)
                                                            .requestFocus(
                                                                _streetFocusNode),
                                                    forceUpperCase:
                                                        false, // 👈 disable the global uppercase formatter
                                                    // inputFormatters: [
                                                    //   FilteringTextInputFormatter
                                                    //       .allow(RegExp(
                                                    //           r'[a-zA-Z0-9@._-]')),
                                                    //   TextInputFormatter
                                                    //       .withFunction(
                                                    //           (oldValue,
                                                    //               newValue) {
                                                    //     return TextEditingValue(
                                                    //       text: newValue.text
                                                    //           .toLowerCase(), // 👈 enforce lowercase
                                                    //       selection: newValue
                                                    //           .selection,
                                                    //     );
                                                    //   }),
                                                    // ],

                                                    keyboardType: TextInputType
                                                        .emailAddress,
                                                    prefixIcon: Icons.email,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),

                                          //below container  country controller api parameter give the number 3 didnt even set yet----------------------------------
                                          SizedBox(
                                            child: Column(children: [
                                              Row(
                                                children: [
                                                  Expanded(
                                                    child: CustomTextField(
                                                      showhelpertext: true,
                                                      controller: _controller
                                                          .streetController,
                                                      label: 'Street',
                                                      focusNode:
                                                          _streetFocusNode,
                                                      onSubmitted: (_) =>
                                                          FocusScope.of(context)
                                                              .requestFocus(
                                                                  _pinCodeFocusNode),
                                                      prefixIcon:
                                                          Icons.signpost,
                                                    ),
                                                  ),
                                                  const SizedBox(
                                                    width: 8,
                                                  ),
                                                  Expanded(
                                                    child: CustomTextField(
                                                      showhelpertext: true,
                                                      controller: _controller
                                                          .pinCodeController,
                                                      label: 'Pin Code',
                                                      focusNode:
                                                          _pinCodeFocusNode,
                                                      onSubmitted: (_) async {
                                                        if (_controller
                                                            .pinCodeController
                                                            .text
                                                            .isNotEmpty) {
                                                          await _fetchAddressDetails(); // Wait for address to populate

                                                          bool isAnyEmpty = _controller
                                                                  .postOfficeController
                                                                  .text
                                                                  .isEmpty ||
                                                              _controller
                                                                  .districtController
                                                                  .text
                                                                  .isEmpty ||
                                                              _controller
                                                                  .stateController
                                                                  .text
                                                                  .isEmpty ||
                                                              _controller
                                                                  .countryController
                                                                  .text
                                                                  .isEmpty;

                                                          if (isAnyEmpty) {
                                                            FocusScope.of(
                                                                    context)
                                                                .requestFocus(
                                                                    _postOfficeFocusNode);
                                                          } else {
                                                            FocusScope.of(
                                                                    context)
                                                                .requestFocus(
                                                                    _abhaIdFocusNode);
                                                          }
                                                        } else {
                                                          FocusScope.of(context)
                                                              .requestFocus(
                                                                  _postOfficeFocusNode);
                                                        }
                                                      },

                                                      inputFormatters: [
                                                        OnlyDigitsFormatter(),
                                                      ],
                                                      prefixIcon: Icons
                                                          .person_pin_sharp,

                                                      // Automatically fetch address when pincode is entered
                                                      // if (value.length == 6) {
                                                      //   _fetchAddressDetails();
                                                      // }
                                                      onChanged: (value) {
                                                        if (value.length == 6) {
                                                          () async {
                                                            await _fetchAddressDetails();
                                                          }();
                                                        }
                                                      },
                                                    ),
                                                  ),
                                                  if (_isLoading)
                                                    const Center(
                                                      child:
                                                          CustomProgressIndicator(),
                                                    ),
                                                ],
                                              ),
                                              Row(
                                                children: [
                                                  Expanded(
                                                    child: CustomTextField(
                                                      showhelpertext: true,
                                                      controller: _controller
                                                          .postOfficeController,
                                                      prefixiconcolor:
                                                          ColorConstants
                                                              .brightRed,
                                                      validateField: (string) {
                                                        return TextFieldValidator
                                                            .validateName(
                                                                string);
                                                      },
                                                      isRequired: true,
                                                      label: 'Post Office',
                                                      focusNode:
                                                          _postOfficeFocusNode,
                                                      onSubmitted: (_) {
                                                        FocusScope.of(context)
                                                            .requestFocus(
                                                                _abhaIdFocusNode);
                                                      },
                                                      prefixIcon:
                                                          Icons.post_add,
                                                    ),
                                                  ),
                                                  const SizedBox(
                                                    width: 8,
                                                  ),
                                                  Expanded(
                                                    child: CustomTextField(
                                                      showhelpertext: true,
                                                      key: districtKey,
                                                      isRequired: false,
                                                      readOnly: false,
                                                      suffixIcon: const Icon(
                                                        Icons.arrow_drop_down,
                                                        size: 32,
                                                      ),
                                                      suffixiconpressed: () {
                                                        districtKey.currentState
                                                            ?.showOptions(
                                                                context);
                                                      },
                                                      // validateField: (string) =>
                                                      //     TextFieldValidator
                                                      //         .validateNonEmpty(
                                                      //             string),
                                                      controller: _controller
                                                          .districtController,
                                                      onSubmitted: (_) {
                                                        FocusScope.of(context)
                                                            .requestFocus(
                                                                _statefocusnode);
                                                      },

                                                      label: 'District',
                                                      prefixIcon:
                                                          Icons.location_city,
                                                      placeController:
                                                          placeController,
                                                      apiParameter: 1,
                                                      searchType: 'District',
                                                      focusNode:
                                                          _districtfocusnode,
                                                      inputFormatters: [
                                                        TextInputFormatter
                                                            .withFunction(
                                                          (oldValue, newValue) {
                                                            return TextEditingValue(
                                                              text: newValue
                                                                  .text
                                                                  .toUpperCase(),
                                                              selection: newValue
                                                                  .selection,
                                                            );
                                                          },
                                                        ),
                                                      ],

                                                      onSelectedValue:
                                                          setSelectedDistrict,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              const SizedBox(
                                                height: 3,
                                              ),
                                              Row(
                                                children: [
                                                  Expanded(
                                                    child: CustomTextField(
                                                      isRequired: false,
                                                      readOnly: false,
                                                      key: stateKey,
                                                      // validateField: (string) =>
                                                      //     TextFieldValidator
                                                      //         .validateNonEmpty(
                                                      //             string),
                                                      controller: _controller
                                                          .stateController,
                                                      label: 'State',
                                                      prefixIcon:
                                                          Icons.pin_drop,
                                                      focusNode:
                                                          _statefocusnode,
                                                      onSubmitted: (_) {
                                                        FocusScope.of(context)
                                                            .requestFocus(
                                                                _countryfocusnode);
                                                      },

                                                      suffixIcon: const Icon(
                                                        Icons.arrow_drop_down,
                                                        size: 32,
                                                      ),
                                                      suffixiconpressed: () {
                                                        stateKey.currentState
                                                            ?.showOptions(
                                                                context);
                                                      },

                                                      placeController:
                                                          placeController,
                                                      apiParameter: 2,
                                                      searchType: 'State',
                                                      onSelectedValue:
                                                          setSelectedState,
                                                      inputFormatters: [
                                                        TextInputFormatter
                                                            .withFunction(
                                                          (oldValue, newValue) {
                                                            return TextEditingValue(
                                                              text: newValue
                                                                  .text
                                                                  .toUpperCase(),
                                                              selection: newValue
                                                                  .selection,
                                                            );
                                                          },
                                                        ),
                                                      ],
                                                    ),
                                                  ),

                                                  const SizedBox(
                                                    width: 8,
                                                  ),

                                                  //country api parameter number  didnt set yet--------------------------------------------------------------
                                                  Expanded(
                                                    child: CustomTextField(
                                                      isRequired: false,
                                                      readOnly: true,
                                                      // validateField: (string) =>
                                                      //     TextFieldValidator
                                                      //         .validateNonEmpty(
                                                      //             string),
                                                      controller: _controller
                                                          .countryController,
                                                      label: 'Country',
                                                      prefixIcon: Icons.public,
                                                      focusNode:
                                                          _countryfocusnode,
                                                      placeController:
                                                          placeController,
                                                      apiParameter:
                                                          3, //add the api parameter number to country
                                                      searchType: 'Country',
                                                      onSelectedValue:
                                                          setSelectedcountry,
                                                      onChanged: (value) {},
                                                    ),
                                                  ),
                                                ],
                                              )
                                            ]),
                                          ),
                                        ],
                                      ),
                                    ),

                                    //General detail screen start from here -------------------------------------------------
                                    const SizedBox(
                                      height: 16,
                                    ),
                                    const Text(
                                      'General Details',
                                      style: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.bold,
                                          color:
                                              Color.fromARGB(255, 0, 33, 117)),
                                    ),

                                    const SizedBox(
                                      height: 8,
                                    ),

                                    Container(
                                      padding: const EdgeInsets.all(
                                          10), // Padding inside the container
                                      decoration: BoxDecoration(
                                        border: Border.all(
                                          color: Colors.grey, // Border color
                                          width: 1, // Border width
                                        ),
                                      ),
                                      child: Column(children: [
                                        Row(
                                          children: [
                                            Expanded(
                                              child: CustomTextField(
                                                // validateField: (string) =>
                                                //     TextFieldValidator.validateNonEmpty(string),
                                                controller: _controller
                                                    .abhaIdController,
                                                label: 'ABHA ID',
                                                inputFormatters: [
                                                  FilteringTextInputFormatter
                                                      .allow(RegExp(
                                                          r'[0-9!@#\$%^&*(),.?":{}|<>_\-=+\/\[\]\\]')),
                                                ],
                                                focusNode: _abhaIdFocusNode,
                                                onSubmitted: (_) =>
                                                    FocusScope.of(context)
                                                        .requestFocus(
                                                            _adharIdFocusNode),
                                                prefixIcon:
                                                    Icons.badge_outlined,
                                              ),
                                            ),
                                            const SizedBox(
                                              width: 8,
                                            ),
                                            Expanded(
                                              child: CustomTextField(
                                                // validateField: (string) =>
                                                //     TextFieldValidator.validateNonEmpty(
                                                //         string),
                                                controller: _controller
                                                    .aadharIdController,
                                                label: 'Aadhar ID',
                                                inputFormatters: [
                                                  FilteringTextInputFormatter
                                                      .allow(RegExp(
                                                          r'[0-9!@#\$%^&*(),.?":{}|<>_\-=+\/\[\]\\]')),
                                                ],
                                                focusNode: _adharIdFocusNode,
                                                onSubmitted: (_) =>
                                                    FocusScope.of(context)
                                                        .requestFocus(
                                                            _mcrNoFocusNode),
                                                keyboardType:
                                                    TextInputType.number,
                                                prefixIcon: Icons.receipt,
                                              ),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(
                                          height: 14,
                                        ),
                                        Row(
                                          children: [
                                            Expanded(
                                              child: CustomTextField(
                                                controller: _controller
                                                    .mcrRegNoController,
                                                label: 'MCR No.',
                                                focusNode: _mcrNoFocusNode,
                                                onSubmitted: (_) => FocusScope
                                                        .of(context)
                                                    .requestFocus(
                                                        _passportNoFocusNode),
                                                prefixIcon: Icons.edit_document,
                                                inputFormatters: [
                                                  FilteringTextInputFormatter
                                                      .allow(RegExp(
                                                          r'[0-9!@#\$%^&*(),.?":{}|<>_\-=+\/\[\]\\]')),
                                                ],
                                              ),
                                            ),
                                            const SizedBox(
                                              width: 8,
                                            ),
                                            Expanded(
                                              child: CustomTextField(
                                                controller: _controller
                                                    .passportNoController,
                                                label: 'Passport No',
                                                focusNode: _passportNoFocusNode,
                                                onSubmitted: (_) => FocusScope
                                                        .of(context)
                                                    .requestFocus(
                                                        _allergiesFocusNode),
                                                prefixIcon: Icons.flight,
                                                inputFormatters: [
                                                  FilteringTextInputFormatter
                                                      .allow(RegExp(
                                                          r'[a-zA-Z0-9 ]')),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(
                                          height: 14,
                                        ),
                                        Row(
                                          children: [
                                            //Allergies didnt set yet--------------------------------------------------------------------------------
                                            Expanded(
                                              child: CustomTextField(
                                                controller: _controller
                                                    .allergiesController,
                                                label: 'Allergies',
                                                focusNode: _allergiesFocusNode,
                                                onSubmitted: (_) =>
                                                    FocusScope.of(context)
                                                        .requestFocus(
                                                            _remarksFocusNode),
                                                prefixIcon:
                                                    Icons.coronavirus_outlined,
                                              ),
                                            ),

                                            const SizedBox(
                                              width: 8,
                                            ),

                                            //Remarks didnt set yet-----------------------------------------------------------------------------------

                                            Expanded(
                                              child: CustomTextField(
                                                controller: _controller
                                                    .remarksController,
                                                label: 'Remarks',
                                                focusNode: _remarksFocusNode,
                                                prefixIcon: Icons.comment,
                                              ),
                                            ),
                                          ],
                                        )
                                      ]),
                                    ),
                                    SizedBox(
                                      height: screenwidth > 600 ? 10 : 60,
                                    ),
                                    if (_isLoading)
                                      const SizedBox(
                                        height: 15,
                                      ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            )),
        floatingActionButton:
            Row(mainAxisAlignment: MainAxisAlignment.end, children: [
          if (widget.comeBackForRebooking != null &&
              (widget.comeBackForRebooking?['ScreenName'] == 'Booking_Screen' ||
                  widget.comeBackForRebooking?['ScreenName'] ==
                      'Phone_Booking') &&
              widget.comeBackForRebooking?['patientId'] != null &&
              widget.comeBackForRebooking?['ShowButton'] == true) ...[
            commonFloatingActionButton(
                context: context,
                height: 40,
                width: 46,
                herotag: 'comeBack_btn',
                buttonname: widget.comeBackForRebooking?['ScreenName'] ==
                        'Booking_Screen'
                    ? "Consult"
                    : "Phone",
                topicon: widget.comeBackForRebooking?['ScreenName'] ==
                        'Booking_Screen'
                    ? FontAwesomeIcons.userDoctor
                    : Icons.phone_in_talk,
                SizedBoxheight_between_topicon_and_text: 2,
                buttoncolor: Provider.of<ColorNotifier>(context).selectedColor,
                topiconsize: 20,
                onPressed: () {
                  if (widget.comeBackForRebooking?['ScreenName'] ==
                      'Booking_Screen') {
                    Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                            builder: (context) => PatientBookingScreen(
                                  user: widget.user,
                                  availableRights: const [],
                                  patientNo:
                                      widget.comeBackForRebooking?['patientId'],
                                )));
                  } else if (widget.comeBackForRebooking?['ScreenName'] ==
                      'Phone_Booking') {
                    Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                            builder: (context) => PhoneBookingScreen(
                                  user: widget.user,
                                  availableRights: const [],
                                  patientNo:
                                      widget.comeBackForRebooking?['patientId'],
                                )));
                  }
                }),
            const SizedBox(
              width: 10,
            ),
          ],
          commonFloatingActionButton(
              context: context,
              height: 42,
              width: 52,
              herotag: 'add_info',
              buttonname: 'Add Info',
              buttonTextFontSize: 10,
              topicon: Icons.person_add,
              SizedBoxheight_between_topicon_and_text: 2,
              buttoncolor: Provider.of<ColorNotifier>(context).selectedColor,
              topiconsize: 20,
              onPressed: () {
                openAdditionalInfoBottomsheet(
                    context: context, controller: _controller);
              }),
      
        ]),
        bottomNavigationBar: CustomFooter(
          currentType: "${ScreenCodes.registration}",
          availableRights:
              availableRights, // Pass the available rights to footer
          availableOptions: const [], // No options are passed here
          user: widget.user,
          showRights: true, // Display the available rights in footer
          onAvailableRightSelected: _handleAvailableRightAction,
        ),
      ),
    );
  }

  void _handleAvailableRightAction(
      String selectedRight, String rightstype, BuildContext context) {
    // Based on the rightstype, perform actions
    switch (rightstype) {
      case "2":
        _performeditdetailaction(context);
        //_performDeleteAction(selectedRight, context);  // Implement your DELETE action logic here
        break;
      case "3":
        showpatientsearch(
            context: context,
            user: widget.user,
            neednavigation: (neednavigation || goToPhoneBooking),
            searchfromopbillingscreen: false,
            searchfromipbillingscreeen: false,
            searchfrombookingscreen: neednavigation,
            showPhoneTokensInsteadOfAllTokens: false,
            postponeAvailable: false,
            searchFromIpConsultation: false);
        //_performDeleteAction(selectedRight, context);  // Implement your DELETE action logic here
        break;
      //case "7":
      // Navigator.push(context,
      //     MaterialPageRoute(builder: (context) => CForm(user: widget.user)));
      //break;
      case "9":
        _performViewAction(context);
        // _performSaveAction(selectedRight, context);  // Implement your SAVE action logic here
        break;
      case "21":
        quickSearchNavigator(
          context: context,
          user: widget.user,
          neednavigation: true,
          searchfromopbillingscreen: false,
          searchfromipbillingscreeen: false,
          searchfrombookingscreen: neednavigation,
          phoneBookingScreen: false,
          showeditDetails: false,
          searchFromIPConsultation: false,
        );
        break;

      default:
        break;
    }
  }

  void _performeditdetailaction(BuildContext context) async {
    _showOTPVerificationOverlay(context, null, 0);
  }

  void _performViewAction(BuildContext context) async {
    if (guardPreviewAndSave) return; // 🔒 guard
    guardPreviewAndSave = true;
    try {
      if (formKey.currentState!.validate()) {
        _controller.fetchAndDisplayPdf(
          context,
          user: widget.user,
          controller: _controller,
          comeBackForRebooking: widget.comeBackForRebooking,
        );

        if (!context.mounted) return;

        setState(() {
          isSaved = true;
          isSaveButtonVisible = false; // Hide the button after save
        });
      } else {
        if (!context.mounted) return;

        CoreConsts().showCustomSnackBar(
          leading: FontAwesomeIcons.circleExclamation,
          context: context,
          subMessage: "Please fill in all required fields to continue.",
          borderColor: ColorConstants.brightOrange2,
          message: 'Fill all the required fields',
          color: Colors.orange.shade700,
        );
      }
    } finally {
      // 🔓 Always release the guard
      guardPreviewAndSave = false;
    }
  }

  void _performbackaction() {
    if (_controller.firstNameController.text.isEmpty &&
        _controller.dobController.text.isEmpty &&
        (_controller.gender?.isEmpty ?? true) &&
        _controller.mobileNumberController.text.isEmpty &&
        _controller.houseNameController.text.isEmpty &&
        _controller.postOfficeController.text.isEmpty) {
      Navigator.pushReplacement(
          context,
          MaterialPageRoute(
              builder: (context) =>
                  BasePage(user: widget.user, section: false)));
    } else {
      showLeaveWithoutConsultingDialog.show(
        context: context,
        confirmButtonColor: Colors.white,
        headerBackgroundColor: Colors.red.shade600,
        heading: 'Leave Registration Screen?',
        message:
            'You have unsaved data in the current screen. Do you want to Leave?',
        cancelButtonText: 'No',
        confirmButtonText: 'Yes',
        headingTextColor: Colors.white,
        cancelbuttoncolor: Colors.red.shade600,
        confirmbuttontextcolor: Colors.grey.shade700,
        cancelButtonTextcolor: Colors.white,
        onConfirm: () {
          Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                  builder: (context) =>
                      BasePage(user: widget.user, section: false)));
        },
      );
    }
  }


}
