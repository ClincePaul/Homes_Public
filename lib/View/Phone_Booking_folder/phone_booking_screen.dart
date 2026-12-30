import 'package:flutter/material.dart';
import 'dart:async';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:homes/Controllers/Booking_Screen_Controllers/Doctor_Controller.dart';
import 'package:homes/Controllers/Booking_Screen_Controllers/change_hospital_centre_controllers/change_center_dropdown_ctrl.dart';
import 'package:homes/Controllers/IP_Billing_Controllers/Patient_Bill_Search_Controller.dart';
import 'package:homes/Controllers/OP_Billing_Controllers/PatientBill_Search_Controller.dart';
import 'package:homes/Controllers/Registration_Screen_Controllers/Edit_Patientdata_Controller.dart';
import 'package:homes/Global_Widgets/Appbars/CommonAppbar.dart';
import 'package:homes/Global_Widgets/Buttons/Custom_Icon_Button.dart';
import 'package:homes/Global_Widgets/CircularProgressindicators/Square_Shape_Bubble.dart';
import 'package:homes/Global_Widgets/Custom_Footers/Custom_Footer.dart';
import 'package:homes/Global_Widgets/Custom_Footers/Navigation_functions.dart'
    hide showDoctorSearch;
import 'package:homes/Global_Widgets/Custom_Footers/advance_search_navigation.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Models/Booking_Screen_Models/chnage_hospital_centre_models/chnage_centre_model.dart';
import 'package:homes/View/appointment_folder/already_booked_messagesheet.dart';
import 'package:homes/View/appointment_folder/chnage_hospital_centre/change_centre_widget.dart';
import 'package:homes/View/appointment_folder/chnage_hospital_centre/show_center_bottom_sheet.dart';
import 'package:homes/constants/footer_codes.dart';
import 'package:homes/Global_Widgets/Custom_Footers/quick_search_navigation.dart';
import 'package:homes/Global_Widgets/Dialogue_Boxes/error_dialogue_boxes_helper_method.dart';
import 'package:homes/Global_Widgets/Cards/Doctor_Card/Doctortile.dart';
import 'package:homes/Global_Widgets/Emptywidget.dart';
import 'package:homes/Global_Widgets/Nodata_image_showing_widget.dart';
import 'package:homes/Global_Widgets/Cards/Patient_Card/Patient_BookingCard.dart';
import 'package:homes/Global_Widgets/PaymentMethodTable/paymentmethodTableStore.dart';
import 'package:homes/Global_Widgets/Qr-Code_Scanner.dart';
import 'package:homes/Global_Widgets/Search_bars/Filter_SearchBar.dart';
import 'package:homes/Global_Widgets/Search_bars/Searchbar_with_button.dart';
import 'package:homes/Global_Widgets/Tab_bar_widget.dart';
import 'package:homes/Models/Booking_Screen_Models/Date_Array_Model.dart';
import 'package:homes/Models/Booking_Screen_Models/Doctor_Model.dart';
import 'package:homes/Models/IP_Billing_Models/IP_Patient_Card_Model.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/Models/OP_BillScreen_Models/Patient_Bill_Card_Model.dart';
import 'package:homes/Models/Patient_Card_Model.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:homes/Providers/Starting_Page_Provider.dart';
import 'package:homes/View/appointment_folder/Common_methods.dart';
import 'package:homes/View/appointment_folder/doctorList.dart';
import 'package:homes/View/appointment_folder/token_dialogue_box.dart';
import 'package:homes/constants/color_consts.dart';
import 'package:date_picker_timeline/date_picker_timeline.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/theme/base/app_fontsize.dart';
import 'package:homes/Services/Http_Service.dart';
import 'package:homes/View/Base_Page.dart';
import 'package:homes/View/Registration_Folder/Registration_Screen.dart';
import 'package:homes/constants/assets_image_constants.dart';
import 'package:homes/utils/input_formaters/digit_only_formater.dart';
import 'package:flutter_material_design_icons/flutter_material_design_icons.dart';
import 'package:provider/provider.dart';

class PhoneBookingScreen extends StatefulWidget {
  final LoginModel user;
  final String? patientNo;
  final String? postoffice;
  String? doctorName;
  final List<realavailableoptiondetails> availableRights;
  final String? bookingDateFromDoctorsAvailability;

  PhoneBookingScreen({
    super.key,
    required this.user,
    this.patientNo,
    this.postoffice,
    this.doctorName,
    required this.availableRights,
    this.bookingDateFromDoctorsAvailability,
  });

  @override
  State<PhoneBookingScreen> createState() => PatientBookingScreenState();
}

class PatientBookingScreenState extends State<PhoneBookingScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  late DoctorController _doctorController;
  late PatientController _patientController;
  late PageController _pageController;
  late TextEditingController _searchController;
  late String value = '';

  final ScreenScrollController = ScrollController();
  final TextEditingController filtersearchcontroller = TextEditingController();
  final GlobalKey<PatientCardState> class1Key = GlobalKey<PatientCardState>();
  final TextEditingController departmentsearchcontroller =
      TextEditingController();
  final DatePickerController _datePickerController = DatePickerController();
  final ScrollController _datePickerScrollController = ScrollController();
  final InPatientSearchController _Ippatientdatafetchcontroller =
      InPatientSearchController();
  final PatientInfoBillingController _patientdatafetchcontroller =
      PatientInfoBillingController();
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  final FocusNode _Bookingsearchfocusnode = FocusNode();
  final FocusNode filterDoctorsFocusNode = FocusNode();

  TextEditingController searchValue = TextEditingController();

  DateTime? datePassed = DateTime.parse(CoreConsts.currentdate);
  DateTime? _lastExecutedDate;
  DateTime? startingdate;

  Timer? _dateChangeTimer;
  PatientCardModel? _selectedPatient;

  List<Doctor> _allDoctors = [];
  List<DateArryModel?> _dateWiseArr = [];
  List<Doctor>? _filteredDoctors;

  List<realavailableoptiondetails> availableRights = [];
  List<String> filteredDepartments = [];
  List<InpatientCardModel>? _searchIpPatientData;
  List<PatientBillingCardModel>? _searchPatientData;

  bool showpatieenthistory = false;
  bool showpatientinfo = false;
  bool customsearchbuttonenabled = false;
  bool showpreviousbilling = false;
  bool showRegisterButton = false;
  bool showcancelicon = false;
  bool _isSearching = false;
  bool _isDataLoaded = false;
  bool _isPatientTileTapped = false;
  bool showeditdetails = false;
  bool showcircularindicatororemptywidget = false;
  bool patientPostponeAvailable = false;
  bool controlling_index_of_tababr =
      false; // for controlling the tab bar view it will true [1:- cancel pressed in searchbarwith button] [2:- value comming from doctors dates bottom sheet not set yet]

  bool ShowTokenhistory = false;
  bool cardExpandedforTokenHistory = false;
  bool showBlockScreen = false;
  bool showUnblockScreen = false;
  bool showconfirmbutton = false;
  bool phonePostponeAvailable = false;

  String confirmButtonName = '';
  String consultationname = '';
  String consultationcolor = '';
  String? doctorfrombottomsheet;
  String buttonText1 = '';
  String searchQuery = "";
  String _currentDoctorFilter = ''; //030925
  String _currentDepartmentFilter = ''; //030925
  String filterdoctorvalue = '';
  String?
      _consultantSearchBackup; // for storing the filter doctor search value temporarly-------
  String? tokenHistoryTokenType =
      ''; // this is the token type of cardExpandedforTokenHistory

  int _selectedIndex = 2;
  int _searchedDoctorCradForAutomaticClosing = 0;
  Map<String, List<Doctor>> departmentMap = {};
  int? expandedHosuConsultantId =
      null; // this is for doctor card expansion based on search issue
  int sectiondata = 0;
  String sectionName = '';
  int finanacialyeardata = 0;
  int? selectedHospitalCode;
    String hospitalCentreAddress = '';
  String hospitalCentreImageurl = '';
      
  @override
  void initState() {
    super.initState();
    print('date passed is = ${widget.bookingDateFromDoctorsAvailability}');

    // -------------------------------------------
    // 1. Handle Doctor Name Filter (no setState needed)
    // -------------------------------------------
    if (widget.doctorName != null &&
        widget.doctorName!.isNotEmpty &&
        widget.doctorName!.toLowerCase() != "null") {
      filtersearchcontroller.text = widget.doctorName!;
      _currentDoctorFilter = widget.doctorName!;
    }

    // -------------------------------------------
    // 2. Handle Date From Token Availability
    // -------------------------------------------
    DateTime? dateFromTokenAvailability;
    if (widget.bookingDateFromDoctorsAvailability != null &&
        widget.bookingDateFromDoctorsAvailability!.isNotEmpty) {
      dateFromTokenAvailability =
          DateTime.tryParse(widget.bookingDateFromDoctorsAvailability!);
    }

    // -------------------------------------------
    // 3. Filter Departments Immediately (cheap operation)
    // -------------------------------------------
    filteredDepartments = departmentMap.keys.where((clinicalUnit) {
      return clinicalUnit
          .toLowerCase()
          .contains(departmentsearchcontroller.text.toLowerCase());
    }).toList();

    // -------------------------------------------
    // 4. Update Rights (NO setState needed here)
    // -------------------------------------------
    final result = updateAvailableRightsCommon(
      ScreenCodes.phoneAppointment,
      widget.user,
      registrationscreenavailable: showRegisterButton,
      patientinfoavailable: showpatientinfo,
      patienthistoryavailable: showpatieenthistory,
      showpreviousbilling: showpreviousbilling,
      showcancelicon: showcancelicon,
      showedit_details_in_patientcard: showeditdetails,
      patientPostponeAvailable: patientPostponeAvailable,
      ShowTokenhistory: ShowTokenhistory,
      showBlockScreen: showBlockScreen,
      showUnBlockScreen: showUnblockScreen,
      buttonText3: confirmButtonName,
      showConfirmButton: showconfirmbutton,
      phonePostponeAvailable: phonePostponeAvailable,
    );

    // Assign directly (faster than setState)
    availableRights = result.availableRights;
    showRegisterButton = result.registrationscreenavailable ?? false;
    showpatientinfo = result.patientinfoavailable ?? false;
    showpatieenthistory = result.patienthistoryavailable ?? false;
    showcancelicon = result.showcancelicon ?? false;
    patientPostponeAvailable = result.patientPostponeAvailable ?? false;
    ShowTokenhistory = result.ShowTokenhistory ?? false;
    showpreviousbilling = result.showpreviousbilling ?? false;
    showeditdetails = result.showedit_details_in_patientcard ?? false;
    showBlockScreen = result.showBlockScreen ?? false;
    showUnblockScreen = result.showUnBlockScreen ?? false;
    showconfirmbutton = result.showConfirmButton ?? false;
    confirmButtonName = result.buttonText3 ?? 'Save';
    phonePostponeAvailable = result.phonePostponeAvailable ?? false;

    // -------------------------------------------
    // 6. Focus node listener
    // -------------------------------------------
    filterDoctorsFocusNode.addListener(() {
      if (filterDoctorsFocusNode.hasFocus) {
        _scrollUpScreen();
      }
    });

    // -------------------------------------------
    // 7. Controllers
    // -------------------------------------------
    _tabController = TabController(length: 2, vsync: this);
    _doctorController = DoctorController();
    _patientController = PatientController();
    _filteredDoctors = [];
    _pageController = PageController(initialPage: _selectedIndex);
    _searchController = TextEditingController();

    // -------------------------------------------
    // 8. ONE Post Frame Callback (merged & optimized)
    // -------------------------------------------
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // Focus search textbox
      _Bookingsearchfocusnode.requestFocus();

      // Apply doctor filter
      if (_currentDoctorFilter.isNotEmpty) {
        Future.microtask(() => _filterDoctors(_currentDoctorFilter));
      }

      // Apply date
      if (dateFromTokenAvailability != null) {
        datePassed = dateFromTokenAvailability;
        startingdate = dateFromTokenAvailability;
      }

      // Auto-search for patient number
      if (widget.patientNo != null && mounted) {
        searchValue.text = widget.patientNo.toString();
        customSearchButtonPressed(
            searchValue: searchValue.text, showOpenDoctorTokenHolding: true);
      }
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    sectiondata =
        context.watch<startingpageprovider>().selectedsection!.toInt();
    sectionName = context.watch<startingpageprovider>().selectedsectionname!;
    hospitalCentreAddress = context.watch<startingpageprovider>().address!;
    hospitalCentreImageurl = context.watch<startingpageprovider>().imageUrl!;
    finanacialyeardata = context.watch<startingpageprovider>().selectedfinancialyear!.toInt();
  }

  // @override
  // void dispose() {
  //   _tabController.dispose();
  //   _doctorController.dispose();
  //   _searchController.dispose();
  //   _pageController.dispose();
  //   _Bookingsearchfocusnode.dispose();
  //   filterDoctorsFocusNode.dispose();
  //   ScreenScrollController.dispose();
  //   _dateChangeTimer?.cancel();
  //   super.dispose();
  // }

  @override
void dispose() {
  _tabController.dispose();
  _doctorController.dispose();
  _searchController.dispose();
  _pageController.dispose();
  _Bookingsearchfocusnode.dispose();
  filterDoctorsFocusNode.dispose();
  ScreenScrollController.dispose();
  _datePickerScrollController.dispose();
  filtersearchcontroller.dispose();
  departmentsearchcontroller.dispose();
  searchValue.dispose();
  _dateChangeTimer?.cancel();
  super.dispose();
}

  void _scrollUpScreen() {
    if (ScreenScrollController.hasClients) {
      ScreenScrollController.animateTo(
        235.0,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    }
  }


  Future<void> _searchPatients(
      String searchValue, bool showOpenDoctorTokenHolding) async {
    PaymentMethodStore().clear();

    try {
      final patients = await _patientController.fetchPatients(
        searchValue: searchValue,
        context: context,
      );

      if (!mounted) return; // 🔒 important

      if (patients.isNotEmpty) {
        setState(() {
          _selectedPatient = patients.first;
          _resetDoctorLists();
        });

//----------------------------------------------------------------------
        final tokenHoldList = _selectedPatient?.tokenarry;
        final age = _selectedPatient?.age;

        if (tokenHoldList?.isNotEmpty == true &&
            showOpenDoctorTokenHolding == true &&
            age != 'Date of birth not defined' &&
            (_selectedPatient?.hopapatientblocking ?? 0) == 0) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            openDoctorTokenHolding(
              context: context,
              patient: _selectedPatient!,
              user: widget.user,
              buttonText3: confirmButtonName,
              showPhoneTokensInsteadOfAllTokens: true,
              showConfirmButton: showconfirmbutton,
              tokenHistoryTokenType: tokenHistoryTokenType ?? '',
              hospitalcentreCode: selectedHospitalCode ?? 0
            );
          });
        }
//------------------------------------------------------------------------------
        _handlePatientTileTap(_selectedPatient!.hoppid!);
      } else {
        _resetState();
      }
    } catch (error) {
      _resetState();

      if (!mounted) return;

      CoreConsts().showCustomSnackBar(
        context: context,
        showCloseIcon: false,
        borderColor: ColorConstants.brightRed,
        message: "Patient Not Found !!",
        subMessage: "Try searching for a new ID or register.",
        color: Colors.red,
        duration: 3,
        onButton1Pressed: () {
          ScaffoldMessenger.of(context).hideCurrentSnackBar();
        },
        button1Text: "Close",
        onButton2Pressed: showRegisterButton
            ? () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => PatientRegistrationPage(
                      user: widget.user,
                      availableRights: const [],
                    ),
                  ),
                );
              }
            : null,
        button2Text: showRegisterButton ? 'Registration' : null,
      );
    }

    if (_selectedPatient?.patienttype == "OP") {
      _searchOpPatient(searchValue);
    }
    if (_selectedPatient?.patienttype == "IP") {
      _searchIPPatient(searchValue);
    }
  }

  void _handlePatientTileTap(String patientId) {
    setState(() {
      _isPatientTileTapped = true;
    });
    if (!_isDataLoaded && _selectedPatient != null) {
      filterdoctorvalue = filtersearchcontroller.text.trim();
      _doctorController.fetchDoctorsAndUpdateLists(
          context,
          selectedHospitalCode,
          patientId,
          dateDay: datePassed ?? DateTime.parse(CoreConsts.currentdate),
          filterdoctorvalue,
          sectiondata);
      _doctorController.recentDoctorsStream.listen((List<Doctor> doctors) {
        setState(() {
          _isDataLoaded = true;
        });
      });
      _doctorController.allDoctorsStream.listen((List<Doctor> doctors) {
        setState(() {
          _allDoctors = doctors;
          _filteredDoctors = List.from(doctors);
          // Initialize filtered doctors
          _isDataLoaded = true;
          _groupDoctorsByClinicalUnit();
          String doctorvalue = widget.doctorName ?? "";
          if (doctorvalue.isNotEmpty && doctorvalue.toLowerCase() != "null") {
            doctorname(doctorvalue);
          }
        });
      });
      _doctorController.dateWiseArrStream.listen((List<DateArryModel> date) {
        setState(() {
          _dateWiseArr = date;
          _isDataLoaded = true;
          if (date.isNotEmpty) {
            startingdate = date[0].tokenDate;
          }
        });
      });
    }
  }

//command this below resentdoctorlist function to make the search properly
  void _resetDoctorLists() {
    setState(() {
      _isPatientTileTapped = false;

      _allDoctors = [];
      _filteredDoctors = null;
      if (controlling_index_of_tababr == true) {
        _tabController.index = 0;
      }
      _isDataLoaded = false;
      // _tabController.index =0; // form comming back from department to doctors tab
    });
  }

//-----------------------------------------------------------------------------

  void _resetState() {
    setState(() {
      _isPatientTileTapped = false;
      _selectedPatient = null;
      _allDoctors = [];
      _filteredDoctors = null;
      if (controlling_index_of_tababr == true) {
        _tabController.index = 0;
      }
      // _tabController.index = 0;
    });
  }

  void customSearchButtonPressed({
    required String searchValue,
    required bool showOpenDoctorTokenHolding,
  }) {
    FocusScope.of(context).unfocus(); //remove focus from textfield
    setState(() {
      _isSearching = true;
      _scrollUpScreen();
    });

    _searchPatients(searchValue, showOpenDoctorTokenHolding).then((value) {
      setState(() {
        HTTPService.isLoading = false;
        _isSearching = false;
      });
    });
  }

  void _filterDoctors(String? searchText) {
    setState(() {
      _currentDoctorFilter = searchText ?? ''; //030925
      if (searchText == null || searchText.isEmpty) {
        _filteredDoctors = List.from(_allDoctors);
      } else {
        List<Doctor> exactMatches = _allDoctors
            .where((doctor) =>
                doctor.username.toLowerCase() == searchText.toLowerCase() ||
                doctor.clinicalUnit.toLowerCase() == searchText.toLowerCase() ||
                doctor.hosuconsultant!.toString() == searchText)
            .toList();

        // If exact matches exist, use them
        if (exactMatches.isNotEmpty) {
          _filteredDoctors = exactMatches;
        } else {
          _filteredDoctors = _allDoctors
              .where((doctor) =>
                  doctor.username
                      .toLowerCase()
                      .contains(searchText.toLowerCase()) ||
                  doctor.clinicalUnit
                      .toLowerCase()
                      .contains(searchText.toLowerCase()) ||
                  doctor.hosuconsultant!.toString().contains(searchText))
              .toList();
        }
      }
    });
  }

  Future<void> _handleDateChange(DateTime selectedDate) async {
    setState(() {
      _isPatientTileTapped = true;
      _allDoctors = [];
    });

    filterdoctorvalue = filtersearchcontroller.text.trim();
    if (_isPatientTileTapped && _selectedPatient != null) {
      await _doctorController.fetchDoctorsAndUpdateLists(
          context,
          selectedHospitalCode,
          _selectedPatient!.hoppid!,
          dateDay: selectedDate,
          filterdoctorvalue,
          sectiondata);

      _doctorController.recentDoctorsStream.listen((List<Doctor> doctors) {
        setState(() {
          _isDataLoaded = true;
        });
      });

      _doctorController.allDoctorsStream.listen((List<Doctor> doctors) {
        setState(() {
          _allDoctors = doctors;
          _filteredDoctors = List.from(doctors); // Initialize filtered doctors

          _isDataLoaded = true;
        });
        if (_currentDoctorFilter.isNotEmpty) {
          _filterDoctors(_currentDoctorFilter);
        } //030925
      });
      _doctorController.dateWiseArrStream.listen((List<DateArryModel> date) {
        setState(() {
          _dateWiseArr = date;
          _isDataLoaded = true;
        });
      });
    }
  }

  Future<void> _searchIPPatient(String id) async {
    int patientId = int.tryParse(id) ?? 0;
    try {
      final data = await _Ippatientdatafetchcontroller.fetchInPatientInfo(
          patientId, context);
      if (data.isNotEmpty) {
        setState(() {
          _searchIpPatientData = data;
        });
      } else {
        setState(() {
          _searchIpPatientData = null;
        });
      }
    } catch (e) {
      setState(() {
        _searchIpPatientData = null;
      });
    }
  }

  Future<void> _searchOpPatient(String id) async {
    int patientId = int.tryParse(id) ?? 0;
    try {
      final data = await _patientdatafetchcontroller.fetchPatientInfo(
          patientId, context);
      if (data.isNotEmpty) {
        setState(() {
          _searchPatientData = data;
        });
      } else {
        setState(() {
          _searchPatientData = null;
        });
      }
    } catch (e) {
      setState(() {
        _searchPatientData = null;
      });
    }
  }

  void doctorname(String doctor) {
    setState(() {
      filtersearchcontroller.text = doctor;
    });

    doctorfrombottomsheet = doctor;

    _filterDoctors(doctor);

    widget.doctorName = null;
  }

  void _groupDoctorsByClinicalUnit() {
    departmentMap = {};
    _currentDepartmentFilter = departmentsearchcontroller.text; //030925
    //String searchText = departmentsearchcontroller.text;
    for (var doctor in _allDoctors) {
      if (!departmentMap.containsKey(doctor.clinicalUnit)) {
        departmentMap[doctor.clinicalUnit] = [];
      }
      departmentMap[doctor.clinicalUnit]!.add(doctor);
    }
    if (_currentDepartmentFilter.trim().isEmpty) {
      //030925
      // Show all departments if search is empty
      filteredDepartments = departmentMap.keys.toList();
    } else {
      final query = _currentDepartmentFilter.toLowerCase(); //030925

      filteredDepartments = departmentMap.keys
          .where((dept) => dept.toLowerCase().startsWith(query))
          .toList();
    }
  }

  void _reapplyFilters() {
    if (_currentDoctorFilter.isNotEmpty && _tabController.index == 0) {
      _filterDoctors(_currentDoctorFilter);
    }
    if (_currentDepartmentFilter.isNotEmpty && _tabController.index == 1) {
      _groupDoctorsByClinicalUnit();
    }
  } //030925

  Future<void> safeSetDateAndAnimate(DateTime date) async {
    const maxRetries = 5;
    const retryDelay = Duration(milliseconds: 100);

    for (int attempt = 0; attempt < maxRetries; attempt++) {
      try {
        _datePickerController.setDateAndAnimate(date);
        return; // Success!
      } catch (e) {
        await Future.delayed(retryDelay);
      }
    }
  }

  DateTime? handleDateWiseArr() {
    if (_dateWiseArr.isNotEmpty) {
      return _dateWiseArr
          .first!.tokenDate; // Return the tokenDate if the list is not empty
    } else {
      return DateTime.parse(
          CoreConsts.currentdate); // Return current date or handle as needed
    }
  }

  Future<void> waitForDateWiseArr(
      {Duration timeout = const Duration(seconds: 5)}) async {
    final completer = Completer<void>();
    StreamSubscription? sub;

    sub =
        _doctorController.dateWiseArrStream.listen((List<DateArryModel> date) {
      if (date.isNotEmpty && !completer.isCompleted) {
        _dateWiseArr = date;
        completer.complete();
        sub?.cancel();
      }
    });

    // Safety timeout (so UI doesn’t hang forever)
    await completer.future.timeout(timeout, onTimeout: () {
      sub?.cancel();
    });
  }

  void onCancelPressed() {
    setState(() {
      cardExpandedforTokenHistory = false;
      tokenHistoryTokenType = '';
      _isPatientTileTapped = false;
      _selectedPatient = null;
      _allDoctors = [];
      _filteredDoctors = null;
      _isDataLoaded = false;
      _dateWiseArr.clear();
      datePassed = handleDateWiseArr();
      _currentDoctorFilter = ''; //030925
      _currentDepartmentFilter = ''; //030925
      filtersearchcontroller.clear();
      widget.doctorName = null;
      controlling_index_of_tababr = true;
      _consultantSearchBackup = '';
      departmentsearchcontroller.clear();
      consultationcolor = '';
      consultationname = '';
      showcircularindicatororemptywidget = false;
         selectedHospital = null;
      selectedHospitalCode = sectiondata;
    });
  }

  Future<void> _handleProviderDate(
      String selectedDatefromBottomSheet,
      int selectedDoctorFromBottomSheet,
      bool controllingIndexOfTababr,
      bool showexpandedCard,
      String tokenHistoryTokenTypename) async {
    final String providerDateStr = selectedDatefromBottomSheet;
    final int doctorfromsheet = selectedDoctorFromBottomSheet;
    controlling_index_of_tababr = controllingIndexOfTababr;

    final DateTime? providerDate = (providerDateStr.isNotEmpty)
        ? DateTime.tryParse(providerDateStr)
        : null;

    if (providerDate != null) {
      _lastExecutedDate = providerDate;

      // Scroll selected date to left end first
      await _scrollToSelectedDate(providerDate);

      await safeSetDateAndAnimate(providerDate);

      HTTPService.isLoading = true;
      customSearchButtonPressed(
          searchValue: searchValue.text, showOpenDoctorTokenHolding: false);

      setState(() {
        datePassed = providerDate;
        doctorname(doctorfromsheet.toString());
        cardExpandedforTokenHistory = showexpandedCard;
        tokenHistoryTokenType = tokenHistoryTokenTypename;
      });

      await _handleDateChange(providerDate);
      setState(() {});
    }
  }

  Future<void> _scrollToSelectedDate(DateTime selectedDate) async {
    // Find index of selected date in _dateWiseArr
    final int dateIndex = _dateWiseArr.indexWhere(
      (date) =>
          date?.year == selectedDate.year &&
          date?.month == selectedDate.month &&
          date?.day == selectedDate.day,
    );

    if (dateIndex != -1 && _datePickerScrollController.hasClients) {
      const double itemWidth = 68.0;
      const double padding = 10.0; // Your horizontal padding
      final ScrollController controller = _datePickerScrollController;
      final double viewportWidth = controller.position.viewportDimension;

      // Calculate target position: center date or ensure it's visible
      final double itemCenter = (dateIndex * itemWidth) + (itemWidth / 2);
      final double targetScroll = itemCenter - (viewportWidth / 2);

      // Ensure we don't scroll beyond bounds
      final double maxScroll = controller.position.maxScrollExtent;
      final double boundedScroll = targetScroll.clamp(0.0, maxScroll);

      await controller.animateTo(
        boundedScroll,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void onrefreshPressed() {
    searchValue.text = '';
    onCancelPressed();
    _Bookingsearchfocusnode.requestFocus();
        selectedHospital = null;
    selectedHospitalCode = sectiondata;
  }


  HospitalCentreModel? selectedHospital;
  void chnageHospitalCentreDropDown() async {
    final hospitals = await HospitalController.fetchHospitals(
      context: context,
    );
    if (!mounted) return;
    if (hospitals.isEmpty) return;
    showHospitalCentreSheet(
      context: context,
      hospitals: hospitals,
      sectionData: sectiondata,
      previouslySelectedCode: selectedHospitalCode, // 🔥 IMPORTANT
      onselected: (selected) {
        setState(() {
          selectedHospital = selected;
          selectedHospitalCode = selected.code;
        });
        if (selectedHospitalCode != null) {
          customSearchButtonPressed(
              searchValue: searchValue.text, showOpenDoctorTokenHolding: false);
        }
      },
    );
  }
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 200, 250, 204),
      key: _scaffoldKey, // Add the scaffold key here
      appBar: CommonAppbar(
        user: widget.user,
        name: widget.user.data?.userdata.username ?? '',
        dept: widget.user.data?.userdata.department ?? '',
        showActions: true,
        showbaseButton: true,
        optionCode:ScreenCodes.phoneAppointment,
        baseFunction: () {
          _performbackaction();
        },
      ),
      body: WillPopScope(
        onWillPop: () async {
          _performbackaction();
          return false;
        },
        child: RefreshIndicator(
          backgroundColor: Provider.of<ColorNotifier>(context)
              .selectedColor, // Background color of the refresh area
          color: Colors.white,
          onRefresh: () async {
            HTTPService.isLoading = true;
            cardExpandedforTokenHistory = false;
            tokenHistoryTokenType = '';
            customSearchButtonPressed(
                searchValue: searchValue.text,
                showOpenDoctorTokenHolding: false);
          },
          child: SingleChildScrollView(
            controller: ScreenScrollController,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 6, right: 6, top: 4),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          SearchBarWithButton(
                            searchValue: searchValue, // Pass the controller
                            hintText: "Patient ID...",
                            focusNode: _Bookingsearchfocusnode,
                            inputFormatters: [OnlyDigitsFormatter()],
                            onPressed: () {
                              customSearchButtonPressed(
                                  searchValue: searchValue.text,
                                  showOpenDoctorTokenHolding: true);
                            },
                            // Use the callback for button press
                            onSubmitted: (query) {
                              setState(() {
                                _isSearching = true;
                              });
                              widget.patientNo == null;
                              handleDateWiseArr();
                              _searchPatients(query, true).then((value) {
                                setState(() {
                                  _isSearching = false;
                                });
                              });
                              //
                            },
                            onCancelPressed: () {
                              onCancelPressed();
                            },
                          ),

                          const Spacer(),

                          if ((_selectedPatient?.hopapatientblocking ?? 0) == 0)
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                CustomIconButton(
                                  onTap: () {
                                    scanBarcode(context, searchValue);
                                  },
                                  icon: Icons.qr_code_scanner,
                                  iconSize: screenWidth < 600 ? 23 : 26,
                                  buttonSize: screenWidth < 600 ? 23 : 32,
                                ),
                                const SizedBox(width: 8),
                                CustomIconButton(
                                  onTap: () {
                                    onrefreshPressed();
                                  },
                                  icon: MdiIcons.refreshCircle,
                                  iconSize: screenWidth < 600 ? 23 : 26,
                                  buttonSize: screenWidth < 600 ? 23 : 32,
                                ),
                                const SizedBox(width: 8),
                                CustomIconButton(
                                  onTap: () async {
                                    await loadDoctorListForBookingScreen(
                                        context: context,
                                        user: widget.user,
                                        forPhoneBooking: true,
                                        hospitalCentreCode: selectedHospitalCode ?? 0 
                                        );
                                  },
                                  icon: FontAwesomeIcons.userDoctor,
                                  iconSize: screenWidth < 600 ? 23 : 26,
                                  buttonSize: screenWidth < 600 ? 23 : 32,
                                  iconColor: Colors.blueGrey.shade800,
                                ),
                                const SizedBox(width: 3),
                              ],
                            ),
                          //this menu icon is used for advanced search
                        ],
                      ),
                      const SizedBox(
                        height: 5,
                      ),
                      if (_selectedPatient != null) ...[
                        PatientCard(
                          dobNotDefinedCloseDialogue: () {   
                            onCancelPressed();
                          },
                          showPostponeOptionInAppointmentCard:
                              phonePostponeAvailable,
                          clearDataBeforeNavigatingtoBlock: () {
                            onCancelPressed();
                          },
                          showendactionpane: (showBlockScreen ||
                              showUnblockScreen ||
                              showpreviousbilling ||
                              showeditdetails),
                          showedgecoloronrightside: (showBlockScreen ||
                              showUnblockScreen ||
                              showpreviousbilling ||
                              showeditdetails),
                          showblockscreen: showBlockScreen,
                          showunblockscreen: showUnblockScreen,
                          showPatientBlockScreen:
                              (showBlockScreen || showUnblockScreen),
                          whichScreen:
                              'Phone_Booking', //never change name , get error every where
                          goToBookingNotPatientInfo: false,
                          consultationcancellation: showcancelicon,
                          consultationcolor: consultationcolor,
                          consultationname: consultationname,
                          key: class1Key,
                          bookdoctorfromanotherscreen: false,
                          enablebookingfrombottomsheet: false,
                          showleftsideedgecolor: true,
                          showpatintinfo: showpatientinfo,
                          showpatienteditdetails:
                              showeditdetails, //if there is booking available
                          forbedscreensize: false,
                          availableRights: widget.availableRights,
                          patientbill: _searchPatientData?[0],
                          ippatientbill: _searchIpPatientData?[0],
                          patienttype: _selectedPatient?.patienttype ?? "OP",
                          showBillingIndicator: showpreviousbilling,
                          user: widget.user,
                          name: _selectedPatient?.patientName ?? '',
                          index: filtersearchcontroller.text !=
                                  doctorfrombottomsheet
                              ? 0
                              : null,
                          doctorname: doctorname,
                          showCreditIndicator:
                              (showpatieenthistory || showpatientinfo),
                          showstartaction: true,
                          lastvisiteddate:
                              _selectedPatient?.lastvisiteddate ?? '',
                          tokenstatus: _selectedPatient?.tokenstatus,
                          age: _selectedPatient?.age,
                          sex: _selectedPatient?.gender,
                          postoffice: _selectedPatient?.postoffice ?? '',
                          image: _selectedPatient?.imageUrl,
                          phone: _selectedPatient?.phoneNumber,
                          hopapatint: int.parse(_selectedPatient!.hoppid!),
                          houseName: _selectedPatient?.address,
                          discardstatus: _selectedPatient?.discardmessage,
                          patientId: _selectedPatient?.pid,
                          location: _selectedPatient?.place,
                          dateOfAdmission: _selectedPatient?.lastVisited,
                          // docName: _selectedPatient?.registrationDate,
                          jsonData: _selectedPatient?.consultationdetails,
                          admissionData: _selectedPatient?.admissiondetails,
                          bookingData: _selectedPatient?.bookingdetails,
                          ward: _selectedPatient?.patientType,
                          lastvisistconsultantname:
                              _selectedPatient?.lastvisistconsultantname,
                          concession: _selectedPatient?.concession,
                          credit: _selectedPatient?.credit,
                          creditcolor: _selectedPatient?.creditcolor,
                          concessioncolor: _selectedPatient?.concessioncolor,
                          admittedstatus: _selectedPatient?.admittedstatus,
                          admittedstatuscolor:
                              _selectedPatient?.admittedstatuscolor,
                          inpatientno: _selectedPatient?.inpatientno,
                          mlcstatus: _selectedPatient?.mlcstatus,
                          mlcstatuscolor: _selectedPatient?.mlcstatuscolor,
                          bednumber: _selectedPatient?.bednumber,
                          wardnumber: _selectedPatient?.wardnumber,
                          admittedate: _selectedPatient?.admittedate,
                          admittedconsultant:
                              _selectedPatient?.admittedconsultant,
                          hopapatientblocking:
                              _selectedPatient?.hopapatientblocking,
                          patientBlockDetails:
                              _selectedPatient?.patientBlockingDetails,
                          // isSlidable: true,
                        ),
                        const SizedBox(
                          height: 7,
                        ),
                        if (_isPatientTileTapped && _selectedPatient != null)
                          if (startingdate != null &&
                              (_selectedPatient?.hopapatientblocking ?? 0) ==
                                  0) ...[
                             ChangeCenterWidget(
                              showChooseOption: false,
                              address: selectedHospital?.address ?? hospitalCentreAddress,
                              hospitalName:selectedHospital?.hospitalName ?? sectionName,
                              imageUrl: selectedHospital?.hospitalLogo ?? hospitalCentreImageurl,
                              isSelected: false,
                              onSelectRadio: null,
                              changeCentrePressed: () {
                                chnageHospitalCentreDropDown();
                              },
                            ),
                            SizedBox(
                              height: 90,
                              width: double
                                  .infinity, // ensures the Stack fills horizontal space
                              child: Stack(
                                children: [
                                  // Center date picker with horizontal scroll + scrollbar
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal:
                                            10), // Leave space for arrows 150
                                    child: Scrollbar(
                                      thumbVisibility: true,
                                      radius: const Radius.circular(0),
                                      controller: _datePickerScrollController,
                                      interactive: true,
                                      scrollbarOrientation:
                                          ScrollbarOrientation.bottom,
                                      child: SingleChildScrollView(
                                        controller: _datePickerScrollController,
                                        scrollDirection: Axis.horizontal,
                                        child: SizedBox(
                                          width: _dateWiseArr.length *
                                              68, // Each day box is ~70 pixels wide
                                          child: DatePicker(
                                            // selectedDateForPicker,
                                            startingdate!,
                                            controller: _datePickerController,
                                            height: 95,
                                            daysCount: _dateWiseArr.length,

                                            // initialSelectedDate:
                                            //     selectedDateForPicker,
                                            initialSelectedDate: startingdate!,
                                            deactivatedColor: Colors.red,
                                            inactiveDates:
                                                getInActiveDays(_dateWiseArr),
                                            selectionColor:
                                                Provider.of<ColorNotifier>(
                                                        context)
                                                    .selectedColor,

                                            onDateChange: (DateTime date) {
                                              _dateChangeTimer?.cancel();
                                              HTTPService.isLoading = true;

                                              customSearchButtonPressed(
                                                  searchValue: searchValue.text,
                                                  showOpenDoctorTokenHolding:
                                                      false);

                                              showcircularindicatororemptywidget =
                                                  true;

                                              setState(() {
                                                cardExpandedforTokenHistory =
                                                    false;
                                                tokenHistoryTokenType = '';
                                                datePassed = date;
                                              });
                                              _handleDateChange(date)
                                                  .then((value) {
                                                Future.delayed(
                                                    const Duration(
                                                        milliseconds: 50), () {
                                                  _reapplyFilters();
                                                });
                                                setState(() {});
                                              });
                                            },
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            )
                          ]
                      ]
                    ],
                  ),
                ),
                const SizedBox(
                  height: 3,
                ),
                if ((_selectedPatient?.hopapatientblocking ?? 0) == 0) ...[
                  Padding(
                    padding: const EdgeInsets.only(left: 8, right: 8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        TabBarWidget(
                          tabHeight: 40,
                          onTap: (index) {
                            if (index == 0) {
                              cardExpandedforTokenHistory = false;
                              tokenHistoryTokenType = '';
                              final text = _consultantSearchBackup?.trim();
                              // for showing circular progress indicator insted of empty widget
                              if (text != null && text.isNotEmpty) {
                                filtersearchcontroller.text = text;
                              }
                              if (filtersearchcontroller.text.isNotEmpty &&
                                  _currentDoctorFilter.isNotEmpty &&
                                  _consultantSearchBackup!.isNotEmpty) {
                                customSearchButtonPressed(
                                    searchValue: searchValue.text,
                                    showOpenDoctorTokenHolding: false);
                              }
                              if (_allDoctors.isNotEmpty &&
                                  _selectedPatient != null &&
                                  datePassed != null) {
                                showcircularindicatororemptywidget = true;
                              }
                            } else if (index == 1) {
                              cardExpandedforTokenHistory = false;
                              tokenHistoryTokenType = '';
                              // Leaving Consultant tab to Clinical Dept.
                              if (filtersearchcontroller.text
                                  .trim()
                                  .isNotEmpty) {
                                _consultantSearchBackup =
                                    filtersearchcontroller.text.trim();
                              }

                              filtersearchcontroller.text = '';
                              controlling_index_of_tababr =
                                  false; //dont go back to consultation list tab bar view
                              if (filtersearchcontroller.text.isNotEmpty ||
                                  _currentDoctorFilter.isNotEmpty ||
                                  (_consultantSearchBackup?.isNotEmpty ??
                                      false)) {
                                customSearchButtonPressed(
                                    searchValue: searchValue.text,
                                    showOpenDoctorTokenHolding: false);
                              }

                              if (_allDoctors.isNotEmpty &&
                                  _selectedPatient != null &&
                                  datePassed != null) {
                                showcircularindicatororemptywidget = true;
                              }
                              // for showing circular progress indicator insted of empty widget
                            }
                          },
                          tabs: [
                            // Consultant Tab with Icon and Text
                            Tab(
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const FaIcon(
                                    FontAwesomeIcons.userDoctor,
                                    size: 18,
                                  ), // Icon for Consultant Tab
                                  const SizedBox(
                                    width: 12,
                                  ),
                                  Text(
                                    'Consultants',
                                    style: TextStyle(
                                      fontSize:
                                          FontSizes.subHeading(context) - 1,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            // Clinical Department Tab with Icon and Text
                            Tab(
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(
                                    Icons.medical_services,
                                    size: 18,
                                  ), // Icon for Clinical Department Tab
                                  const SizedBox(
                                    width: 12,
                                  ),
                                  Text(
                                    'Clinical\nDepartments',
                                    style: TextStyle(
                                      fontSize:
                                          FontSizes.subHeading(context) - 1,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            // Additional Tabs can be added here
                          ],
                          tabController: _tabController,
                        ),

                        SizedBox(
                          height: MediaQuery.sizeOf(context).height *
                              0.64, // specify height
                          child: TabBarView(
                            controller: _tabController,
                            children: [
                              if (_filteredDoctors != null &&
                                  _isPatientTileTapped &&
                                  _selectedPatient != null &&
                                  datePassed != null)
                                if (HTTPService.isLoading)
                                  const SizedBox(
                                    child: CustomProgressIndicator(),
                                  )
                                else
                                  _isSearching == false
                                      ? Column(
                                          children: [
                                            Row(
                                              children: [
                                                const SizedBox(
                                                  height: 10,
                                                ),

                                                SearchBarWidget(
                                                    width:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .width *
                                                            0.780,
                                                    hintText:
                                                        "Search Consultants / Dept...",
                                                    onTapOutside: (p0) =>
                                                        FocusScope.of(context)
                                                            .unfocus(),
                                                    popUpMenu: () => null,
                                                    needPopUp: false,
                                                    needOnChanged: true,
                                                    needonclear: true,
                                                    externalfocusnode:
                                                        filterDoctorsFocusNode,
                                                    onCleared: () {
                                                      expandedHosuConsultantId =
                                                          null;
                                                      cardExpandedforTokenHistory =
                                                          false;
                                                      tokenHistoryTokenType =
                                                          '';
                                                      showcircularindicatororemptywidget =
                                                          true;
                                                      filtersearchcontroller
                                                          .text = '';
                                                      _consultantSearchBackup =
                                                          '';
                                                      _currentDoctorFilter = '';
                                                      customSearchButtonPressed(
                                                          searchValue:
                                                              searchValue.text,
                                                          showOpenDoctorTokenHolding:
                                                              false);
                                                      Future.delayed(
                                                          const Duration(
                                                              milliseconds:
                                                                  100), () {
                                                        filterDoctorsFocusNode
                                                            .requestFocus();
                                                      });
                                                      _searchedDoctorCradForAutomaticClosing++;
                                                    },
                                                    cancelpressfunction: true,
                                                    onCancelPressed: () {
                                                      expandedHosuConsultantId =
                                                          null;
                                                      cardExpandedforTokenHistory =
                                                          false;
                                                      tokenHistoryTokenType =
                                                          '';
                                                      filtersearchcontroller
                                                          .text = '';
                                                      _consultantSearchBackup =
                                                          '';
                                                      _currentDoctorFilter = '';
                                                      customSearchButtonPressed(
                                                          searchValue:
                                                              searchValue.text,
                                                          showOpenDoctorTokenHolding:
                                                              false);
                                                      Future.delayed(
                                                          const Duration(
                                                              milliseconds:
                                                                  100), () {
                                                        filterDoctorsFocusNode
                                                            .requestFocus();
                                                      });

                                                      _searchedDoctorCradForAutomaticClosing++;
                                                    },
                                                    needController:
                                                        false, // ✅ important
                                                    externalController:
                                                        filtersearchcontroller,
                                                    onChanged: (value) {
                                                      expandedHosuConsultantId =
                                                          null;
                                                      cardExpandedforTokenHistory =
                                                          false;
                                                      tokenHistoryTokenType =
                                                          '';
                                                      _currentDoctorFilter =
                                                          value; //030925
                                                      _filterDoctors(value);

                                                      _searchedDoctorCradForAutomaticClosing++;
                                                    }),

                                                //for advance doctor search ----------------------------------------------
                                                const Spacer(),

                                                CustomIconButton(
                                                  icon: FontAwesomeIcons
                                                      .userDoctor,
                                                  iconColor: Provider.of<
                                                              ColorNotifier>(
                                                          context)
                                                      .selectedColor,
                                                  iconSize: 25,
                                                  buttonSize: 40,
                                                  onTap: () {
                                                    showDoctorSearch(
                                                        context, widget.user);
                                                  },
                                                ),

                                                const SizedBox(
                                                  width: 4,
                                                )
                                                //-----------------------------------------------
                                              ],
                                            ),
                                            Expanded(
                                              child: ListView.builder(
                                                itemCount:
                                                    _filteredDoctors?.length ??
                                                        0,
                                                itemBuilder: (context, index) {
                                                  final doctor =
                                                      _filteredDoctors![index];
                                                  return buildDoctorTile(
                                                      doctor);
                                                },
                                              ),
                                            )
                                          ],
                                        )
                                      : const SizedBox.shrink()
                              else
                                _allDoctors.isNotEmpty &&
                                        _selectedPatient != null &&
                                        datePassed != null
                                    ? ListView.builder(
                                        itemCount: _allDoctors.length,
                                        itemBuilder: (context, index) {
                                          Doctor doctor = _allDoctors[index];
                                          return buildDoctorTile(doctor);
                                        },
                                      )
                                    : showcircularindicatororemptywidget == true
                                        ? const Center(
                                            child: CustomProgressIndicator())
                                        : Center(
                                            child: showemptywidget(
                                                'No consultants listed.',
                                                FontAwesomeIcons.userDoctor,
                                                'Kindly search for a patient to begin'),
                                          ),

                              // for department filteration--------------------------------------------------------------------------------
                              // for department filteration--------------------------------------------------------------------------------
                              // for department filteration--------------------------------------------------------------------------------

                              if (_filteredDoctors != null &&
                                  _isPatientTileTapped &&
                                  _selectedPatient != null &&
                                  datePassed != null)
                                if (HTTPService.isLoading)
                                  const SizedBox(
                                    child: CustomProgressIndicator(),
                                  )
                                else
                                  Column(
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          SearchBarWidget(
                                            needonclear:
                                                false, //because of this false this onclear do not work
                                            hintText: "Search Departments...",
                                            onTapOutside: (p0) =>
                                                FocusScope.of(context)
                                                    .unfocus(),
                                            popUpMenu: () {
                                              return null;
                                            },
                                            // width: MediaQuery.of(context).size.width /2,
                                            width: MediaQuery.of(context)
                                                    .size
                                                    .width *
                                                0.780,
                                            needController: false,
                                            needPopUp: false,
                                            needOnChanged: true,
                                            externalfocusnode:
                                                filterDoctorsFocusNode,
                                            externalController:
                                                departmentsearchcontroller,
                                            onChanged: (value /*030925*/) {
                                              expandedHosuConsultantId = null;
                                              cardExpandedforTokenHistory =
                                                  false;
                                              tokenHistoryTokenType = '';
                                              _currentDepartmentFilter =
                                                  value; //030925
                                              setState(() {
                                                _groupDoctorsByClinicalUnit(); //030925
                                              });
                                            },
                                          ),
                                          const Spacer(),
                                          CustomIconButton(
                                            icon: FontAwesomeIcons.userDoctor,
                                            iconColor:
                                                Provider.of<ColorNotifier>(
                                                        context)
                                                    .selectedColor,
                                            iconSize: 25,
                                            buttonSize: 40,
                                            onTap: () {
                                              showDoctorSearch(
                                                  context, widget.user);
                                            },
                                          ),
                                          const SizedBox(
                                            width: 4,
                                          )
                                        ],
                                      ),
                                      Expanded(
                                        child: ListView.builder(
                                          itemCount: filteredDepartments.length,
                                          padding:
                                              const EdgeInsets.only(bottom: 15),
                                          itemBuilder: (context, deptIndex) {
                                            final clinicalUnit =
                                                filteredDepartments[deptIndex];
                                            final doctorsInUnit =
                                                departmentMap[clinicalUnit]!;

                                            return Container(
                                              margin: const EdgeInsets.only(
                                                  bottom:
                                                      15), // replaces previous Padding
                                              decoration: BoxDecoration(
                                                color: const Color.fromARGB(
                                                    255,
                                                    247,
                                                    247,
                                                    247), // background color
                                                border: Border.all(
                                                    color: Colors
                                                        .black12), // border color
                                                borderRadius:
                                                    BorderRadius.circular(
                                                        1), // rounded corners
                                              ),
                                              child: ExpansionTile(
                                                enableFeedback: true,
                                                shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(3),
                                                ),
                                                collapsedShape:
                                                    RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(3),
                                                ),
                                                title: Row(
                                                  children: [
                                                    Icon(
                                                      Icons.group,
                                                      size: 20,
                                                      color: Provider.of<
                                                                  ColorNotifier>(
                                                              context)
                                                          .selectedColor,
                                                    ),
                                                    const SizedBox(width: 7),
                                                    Expanded(
                                                      // ensures ellipsis works
                                                      child: Text(
                                                        clinicalUnit,
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                        maxLines: 1,
                                                        style: TextStyle(
                                                          fontWeight:
                                                              FontWeight.bold,
                                                          color: Colors.blueGrey
                                                              .shade900,
                                                          fontSize: 11,
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                                iconColor:
                                                    Provider.of<ColorNotifier>(
                                                            context)
                                                        .selectedColor,
                                                collapsedIconColor:
                                                    Provider.of<ColorNotifier>(
                                                            context)
                                                        .selectedColor,
                                                children: [
                                                  ListView.builder(
                                                    shrinkWrap: true,
                                                    physics:
                                                        const NeverScrollableScrollPhysics(),
                                                    itemCount:
                                                        doctorsInUnit.length,
                                                    itemBuilder:
                                                        (context, doctorIndex) {
                                                      final doctor =
                                                          doctorsInUnit[
                                                              doctorIndex];
                                                      return buildDoctorTile(
                                                          doctor);
                                                    },
                                                  ),
                                                ],
                                              ),
                                            );
                                          },
                                        ),
                                      )
                                    ],
                                  )
                              else
                                _allDoctors.isNotEmpty &&
                                        _selectedPatient != null &&
                                        datePassed != null
                                    ? Expanded(
                                        child: ListView.builder(
                                          itemCount: filteredDepartments.length,
                                          padding:
                                              const EdgeInsets.only(bottom: 15),
                                          itemBuilder: (context, deptIndex) {
                                            final clinicalUnit =
                                                filteredDepartments[deptIndex];
                                            final doctorsInUnit =
                                                departmentMap[clinicalUnit]!;

                                            return Padding(
                                              padding: const EdgeInsets.only(
                                                  bottom: 15),
                                              child: ExpansionTile(
                                                enableFeedback: true,
                                                shape: RoundedRectangleBorder(
                                                  side: const BorderSide(
                                                      color: Colors.black12),
                                                  borderRadius:
                                                      BorderRadius.circular(3),
                                                ),
                                                collapsedShape:
                                                    RoundedRectangleBorder(
                                                  side: const BorderSide(
                                                      color: Colors.black12),
                                                  borderRadius:
                                                      BorderRadius.circular(3),
                                                ),
                                                title: Text(
                                                  clinicalUnit,
                                                  style: TextStyle(
                                                    fontWeight: FontWeight.bold,
                                                    color: Colors
                                                        .blueGrey.shade900,
                                                    fontSize: 12,
                                                  ),
                                                ),
                                                iconColor:
                                                    Provider.of<ColorNotifier>(
                                                            context)
                                                        .selectedColor,
                                                collapsedIconColor:
                                                    Provider.of<ColorNotifier>(
                                                            context)
                                                        .selectedColor,
                                                children: [
                                                  ListView.builder(
                                                    shrinkWrap:
                                                        true, // important for nested ListView
                                                    physics:
                                                        const NeverScrollableScrollPhysics(),
                                                    itemCount:
                                                        doctorsInUnit.length,
                                                    itemBuilder:
                                                        (context, doctorIndex) {
                                                      final doctor =
                                                          doctorsInUnit[
                                                              doctorIndex];
                                                      return buildDoctorTile(
                                                          doctor);
                                                    },
                                                  ),
                                                ],
                                              ),
                                            );
                                          },
                                        ),
                                      )
                                    : (datePassed != null &&
                                            _filteredDoctors != null &&
                                            _isPatientTileTapped &&
                                            _selectedPatient != null &&
                                            datePassed!.isBefore(
                                                DateTime.tryParse(CoreConsts
                                                        .currentdate) ??
                                                    DateTime.now()))
                                        ? shownodataimageandmessage(
                                            context,
                                            CommonImages.calendererror,
                                            140,
                                            240,
                                            'selected date is not valid. !!',
                                            true,
                                            'Choose a date on or after ${DateTime.parse(CoreConsts.currentdate).toLocal().toString().split(' ')[0]}',
                                            Colors.grey.shade700)
                                        : showcircularindicatororemptywidget ==
                                                true
                                            ? const Center(
                                                child:
                                                    CustomProgressIndicator())
                                            : Center(
                                                child: showemptywidget(
                                                    'No departments listed.',
                                                    FontAwesomeIcons
                                                        .peopleGroup,
                                                    'Kindly search for a patient to begin'),
                                              ),
                            ],
                          ),
                        ),

                        // Wrap TabBarView in Expanded to take all available space
                      ],
                    ),
                  ),
                ] else ...[
                  const SizedBox(
                    height: 70,
                  ),
                  const EmptyWidget(
                    message:
                        ' This patient is currently blocked. \n Please unblock to continue',
                    messageTextColor: Color.fromARGB(255, 250, 120, 120),
                    color: Color(0xFFE57373),
                    main: 'Blocked patient',
                    mainTextColor: Color(0xFFD32F2F),
                    icon: Icons.no_accounts,
                    iconsize: 48,
                  )
                ]
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: CustomFooter(
        currentType: "${ScreenCodes.phoneAppointment}",
        availableRights: availableRights, // Pass the available rights to footer
        availableOptions: const [], // No options are passed here
        user: widget.user,
        showRights: true, // Display the available rights in footer
        onAvailableRightSelected: _handleAvailableRightAction,
      ),
    );
  }

  void _handleAvailableRightAction(
      String selectedRight, String rightstype, BuildContext context) {
    // Based on the rightstype, perform actions
    switch (rightstype) {
      case "3":
        showpatientsearch(
            context: context,
            user: widget.user,
            neednavigation: true,
            searchfromopbillingscreen: false,
            searchfromipbillingscreeen: false,
            searchfrombookingscreen: false,
            showPhoneTokensInsteadOfAllTokens:
                true, // change advance search navigation to phone booking
            postponeAvailable: phonePostponeAvailable,
            searchFromIpConsultation: false);
        break;
      case "11":
        _performbackaction();
        break;

      case "21":
        quickSearchNavigator(
          context: context,
          user: widget.user,
          neednavigation: true,
          searchfromopbillingscreen: false,
          searchfromipbillingscreeen: false,
          searchfrombookingscreen: false,
          phoneBookingScreen: true,
          showeditDetails: showeditdetails,
          searchFromIPConsultation: false,
        );
        break;

      default:
        break;
    }
  }

  Widget buildDoctorTile(Doctor? doctor) {
    return DoctorTile(
      onTap: () async {
        // final res = await fetchConsultationData(
        //   doctor?.hosuconsultant ?? 0,
        //   int.tryParse(searchValue.text) ?? 0,
        //   datePassed!,
        // );

        // if (res != null) {
        //   setState(() {
        //     consultationname = res['consultationtypename'];
        //     consultationcolor = res['color'];
        //   });
        // }

          fetchConsultationData(
          doctor?.hosuconsultant ?? 0,
          int.tryParse(searchValue.text) ?? 0,
          datePassed!,
          selectedHospitalCode ?? 0,
          sectiondata
        ).then((res1) {
          if (res1 != null && mounted) {
            setState(() {
              consultationname = res1['consultationtypename'];
              consultationcolor = res1['color'];
            });
          }
        }).catchError((e) {
          debugLog("First API failed: $e");
        });

        fetchAlreadyBookedMessage(
          datePassed: datePassed!,
          hopapatient: int.tryParse(_selectedPatient?.hoppid ?? '0') ?? 0,
          hosuDoctor: doctor?.hosuconsultant ?? 0,
          hosuHospital: sectiondata,
          hospitalCentreCode: selectedHospitalCode ?? 0
        ).then((res1) {
          if (!mounted || res1 == null) return;

          final bookingList = res1.data?.bookingdata;
          if (bookingList?.first.bookingstatus.isEmpty ?? true) return;

          BookingStatusSheet.show(
            context: context,
            model: res1,
            patient: _selectedPatient,
            user: widget.user,
            showPatientInfo: showpatientinfo
          );
        }).catchError((e) {
          debugLog("Booking API failed: $e");
        });
        
      },
      showConfirmButton: showconfirmbutton,
      buttonText3: confirmButtonName,
      ShowTokenhistory: true,
      needEndSliding: true,
      showPhoneTokensInsteadOfAllTokens: true,
      fromadvancesearch: false,
      showinvestigationimage: false,
      class1Key: class1Key,
      experience: doctor?.experience ?? '',
      displayenglish: doctor?.displayenglish ?? '',
      consultationremarks: doctor?.consultationremarks ?? '',
      hosuconsultant: doctor?.hosuconsultant,
      patient: _selectedPatient,
      user: widget.user,
      rating: doctor?.reviewStar.toDouble().toString() ?? '0.0',
      imageUrl: doctor?.imageUrl,
      opDays: doctor?.opDays ?? [],
      consultationdays: doctor?.consultationdays ?? [],
      patientName: _selectedPatient?.patientName ?? '',
      date: datePassed?.toIso8601String() ?? '',
      name: doctor?.username ?? '',
      clinicalUnit: doctor?.clinicalUnit ?? '',
      currenttoken: doctor?.currenttoken,
      qualification: doctor?.qualification,
      doctor: doctor,
      hopId: int.tryParse(_selectedPatient?.hoppid ?? '0') ?? 0,
      leavemessage: doctor?.leavemessage ?? '',
      leavestatus: doctor?.leavestatus ?? false,
      recentlyvisited: doctor?.recentlyvisited,
      availablDaysBottomSheetPressed: _handleProviderDate,
      //autoExpandCardandShowTokens: cardExpandedforTokenHistory,
      autoExpandCardandShowTokens: cardExpandedforTokenHistory ||
          (expandedHosuConsultantId == doctor?.hosuconsultant),
      tokenHistoryTokenTypes: tokenHistoryTokenType,
      gendergroupname: doctor?.gendergroupname ?? '',
      agecategory: doctor?.agecategory ?? '',
      currentTokenColor: doctor?.currentTokenColor ?? '',
      currenttokenStatus: doctor?.currentTokenStatus ?? '',
      whichscreen: 'Phone_Booking',
      searchedDoctorCradForAutomaticClosing:
          _searchedDoctorCradForAutomaticClosing,
      hospitalcentrecode: selectedHospitalCode,
    );
  }

  void _performbackaction() {
    if (searchValue.text.isNotEmpty) {
      showLeaveWithoutConsultingDialog.show(
        context: context,
        confirmButtonColor: Colors.white,
        headerBackgroundColor: Colors.red.shade600,
        heading: 'Leave Phone Appointment Screen?',
        message:
            'You have unsaved data in the current screen. Do you want to Leave?',
        cancelButtonText: 'No',
        confirmButtonText: 'Yes',
        headingTextColor: Colors.white,
        cancelbuttoncolor: Colors.red.shade600,
        confirmbuttontextcolor: Colors.grey.shade700,
        cancelButtonTextcolor: Colors.white,
        onConfirm: () {
          cardExpandedforTokenHistory = false;
          Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                  builder: (context) =>
                      BasePage(user: widget.user, section: false)));
        },
      );
    } else {
      cardExpandedforTokenHistory = false;
      Navigator.pushReplacement(
          context,
          MaterialPageRoute(
              builder: (context) =>
                  BasePage(user: widget.user, section: false)));
    }
  }
}
