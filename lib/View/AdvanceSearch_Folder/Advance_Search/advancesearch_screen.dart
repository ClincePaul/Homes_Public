import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart'; // Import FontAwesome package
import 'package:homes/Controllers/AdvanceSearch_Controllers/Advance_Searche_controllers/AdvanceSearch_Save_Controller.dart';
import 'package:homes/Controllers/Booking_Screen_Controllers/Consultation_Print.dart';
import 'package:homes/Controllers/Registration_Screen_Controllers/Edit_Patientdata_Controller.dart';
import 'package:homes/Global_Widgets/Boxshadow_Container.dart';
import 'package:homes/Global_Widgets/Buttons/Custom_Icon_Button.dart';
import 'package:homes/Global_Widgets/Cards/Admission_Card/admissioncard.dart';
import 'package:homes/Global_Widgets/Cards/AppointmentCard/appointmentCard.dart';
import 'package:homes/Global_Widgets/Cards/investigations_card/investigation_card.dart';
import 'package:homes/Global_Widgets/CircularProgressindicators/Square_Shape_Bubble.dart';
import 'package:homes/Global_Widgets/Common_Print/Common_Print_Screen.dart';
import 'package:homes/Global_Widgets/Cards/Consultation_Card/consultationCard.dart';
import 'package:homes/Global_Widgets/CustomBottomsheet.dart';
import 'package:homes/Global_Widgets/Custom_Footers/Custom_Footer.dart';
import 'package:homes/Global_Widgets/Custom_Footers/Navigation_functions.dart';
import 'package:homes/Global_Widgets/Date_Pickers/Scrolling_DatePicker.dart';
import 'package:homes/Global_Widgets/Cards/Doctor_Card/Doctortile.dart';
import 'package:homes/Global_Widgets/IP_Billing_States/IP_Bill_State.dart';
import 'package:homes/Global_Widgets/Nodata_image_showing_widget.dart';
import 'package:homes/Global_Widgets/OP_Billing_States/Billing_States.dart';
import 'package:homes/Global_Widgets/OP_Billing_States/Choice_Chip_State.dart';
import 'package:homes/Global_Widgets/Cards/Patient_Card/Patient_BookingCard.dart';
import 'package:homes/Global_Widgets/Scroll_Arrows.dart';
import 'package:homes/Global_Widgets/Selection_Containers_insidelist.dart';
import 'package:homes/Global_Widgets/Tab_bar_widget.dart';
import 'package:homes/Models/AdvanceSearch_Models/AdvanceSearch_Model.dart';
import 'package:homes/Models/AdvanceSearch_Models/AdvanceSearch_Result_Model.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/Global_Widgets/Appbars/CommonAppbar.dart';
import 'package:homes/Models/Patient_Card_Model.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:homes/View/AdvanceSearch_Folder/Advance_Search/operators_sheet.dart';
import 'package:homes/View/AdvanceSearch_Folder/Advance_Search/patient_card_section.dart';
import 'package:homes/View/AdvanceSearch_Folder/Advance_Search/search_view_action.dart';
import 'package:homes/View/OP_Billing_Folder/OP_Billing_Screen.dart';
import 'package:homes/View/Phone_Booking_folder/phone_booking_screen.dart';
import 'package:homes/View/appointment_folder/Booking_Screen.dart';
import 'package:homes/View/appointment_folder/Common_methods.dart';
import 'package:homes/constants/assets_image_constants.dart';
import 'package:homes/constants/color_consts.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/constants/footer_codes.dart';
import 'package:homes/theme/base/app_fontsize.dart';
import 'package:homes/View/AdvanceSearch_Folder/Advance_Search/AdvanceSearch_helperClasses.dart'
    as custom;
import 'package:homes/View/AdvanceSearch_Folder/Advance_Search/Operators.dart';
import 'package:homes/View/IP-Consultation_Folder/ip_consultation_screen.dart';
import 'package:homes/View/IPBilling_Folder/IP_Billing_Screen.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class SearchResultsScreen extends StatefulWidget {
  final LoginModel user;
  final List<SearchItem> searchItems;
  final bool opbill;
  final bool ipbill;
  final String search_type;
  final String? image;
  final String? sex;
  final String? passingPoint;
  final int currentType;
  final String? imageUrl;
  final bool? searchonbooking;
  final bool neednavigate;
  bool? showPhoneTokensInsteadOfAllTokens;
  final bool? showPostponeOptionInAppointmentCard;
  final bool? searchFromIpConsultation;

  // Constructor to accept search items passed from MenuIconScreen
  SearchResultsScreen({
    super.key,
    required this.searchItems,
    required this.user,
    required this.search_type,
    required this.currentType,
    this.opbill = false,
    this.ipbill = false,
    required this.neednavigate,
    this.searchonbooking = false,
    this.image,
    this.sex,
    this.imageUrl,
    this.passingPoint,
    this.showPhoneTokensInsteadOfAllTokens,
    this.showPostponeOptionInAppointmentCard,
    this.searchFromIpConsultation,
  });

  @override
  _SearchResultsScreenState createState() => _SearchResultsScreenState();
}

class _SearchResultsScreenState extends State<SearchResultsScreen>
    with TickerProviderStateMixin {
  late List<TextEditingController> _betweenDateController =
      List.generate(widget.searchItems.length, (_) => TextEditingController());
  late List<TextEditingController> _dateController =
      List.generate(widget.searchItems.length, (_) => TextEditingController());
  late List<TextEditingController> _lastDataController =
      List.generate(widget.searchItems.length, (_) => TextEditingController());
  late List<TextEditingController> _firstDataController =
      List.generate(widget.searchItems.length, (_) => TextEditingController());
  final PatientController _patientController = PatientController();
  final TextEditingController filtersearchcontroller = TextEditingController();
  TextEditingController searchValue = TextEditingController();

  ScrollController scrollController = ScrollController();

  late List<FocusNode> _focusNodes;
  late List<bool> _isFocused;
  late List<String> _selectedOperators;
  late List<IconData?> _selectedIcons;
  late List<bool> _isDropdownVisible;
  late List<SearchItem> _searchItems = [];
  late TabController tabcontrol;
  late Future<List<SearchCardModel>> searchResults;
  List<Map<String, dynamic>> filteredconsultedDetails = [];
  List<Map<String, dynamic>> filteredadmittedDetails = [];
  List<Map<String, dynamic>> filteredbookingDetails = [];
  List<realavailableoptiondetails> availableRights = [];
  List<String> filteredDepartments = [];
  List<int> _searchItemOrder = []; // Tracks the order of search items
  List<bool> _hasBeenUsed = [];

  bool isSearchPressed = false;
  bool operatorchoosed = false;
  bool showpatientinfo = false;
  bool showpatienthistory = false;
  bool enablebooking = false;
  bool enableeditdetail = false;
  bool closebottomtextcontainers = false;
  bool enablesearchaction = false;
  bool showcustom = false;
  bool dateshow = false;
  bool showblockscreen = false;
  bool showunblockscreen = false;

  List<SearchItem> patientSearchResults = [];
  Future<PatientSearchModel>? futureData;
  String messages = '';
  String buttonText1 = '';
  String? fromDateStr;
  String? toDateStr;
  String? _loadingCardId;
  int? selectedRowIndex;
  int patientcardslength = 0;

  PatientCardModel? _selectedPatient;

  @override
  void initState() {
    super.initState();

    final itemCount = widget.searchItems.length;

    // --- Precompute lists efficiently ---
    _searchItemOrder = List.generate(itemCount, (i) => i);
    _hasBeenUsed = List.filled(itemCount, false);
    _isFocused = List.filled(itemCount, false);
    _selectedOperators = List.filled(itemCount, 'Like');
    _selectedIcons = List<IconData?>.filled(itemCount, null);
    _isDropdownVisible = List.filled(itemCount, false);

    _focusNodes = List.generate(itemCount, (_) => FocusNode());
    _firstDataController =
        List.generate(itemCount, (_) => TextEditingController());
    _dateController = List.generate(itemCount, (_) => TextEditingController());
    _lastDataController =
        List.generate(itemCount, (_) => TextEditingController());
    _betweenDateController =
        List.generate(itemCount, (_) => TextEditingController());

    // --- Attach listeners efficiently ---
    for (int i = 0; i < itemCount; i++) {
      _focusNodes[i].addListener(() {
        // Only call setState if focus value actually changes
        final hasFocus = _focusNodes[i].hasFocus;
        if (_isFocused[i] != hasFocus) {
          setState(() {
            _isFocused[i] = hasFocus;
          });
        }
      });
    }

    tabcontrol = TabController(length: 3, vsync: this);

    // --- Fetch rights and update state in one batch ---
    final result = updateAvailableRightsCommon(
        ScreenCodes.advanceSearch, widget.user,
        bookingscreenavailable: enablebooking,
        patientinfoavailable: showpatientinfo,
        showedit_details_in_patientcard: enableeditdetail,
        Advancesearchsearchtype: widget.currentType,
        enablesearchaction: enablesearchaction,
        patienthistoryavailable: showpatienthistory,
        showBlockScreen: showblockscreen,
        showUnBlockScreen: showunblockscreen);
    availableRights = result.availableRights;
    showpatientinfo = result.patientinfoavailable ?? false;
    enablesearchaction = result.enablesearchaction ?? false;
    showpatienthistory = result.patienthistoryavailable ?? false;
    enablebooking = result.bookingscreenavailable ?? false;
    enableeditdetail = result.showedit_details_in_patientcard ?? false;
    showblockscreen = result.showBlockScreen ?? false;
    showunblockscreen = result.showUnBlockScreen ?? false;

    // --- Simplified message assignment ---
    if (widget.searchonbooking == true) {
      messages = 'Consultation';
    } else if (widget.opbill == true) {
      messages = 'OP Billing';
    } else if (widget.ipbill == true) {
      messages = 'IP Billing';
    } else if (widget.showPhoneTokensInsteadOfAllTokens == true) {
      messages = 'Phone \n Appointment';
    } else if (widget.searchFromIpConsultation == true) {
      messages = 'IP \n Consultation';
    }
  }

  void _reorderSearchItems(int usedIndex) {
    setState(() {
      // Mark this item as used
      _hasBeenUsed[usedIndex] = true;

      // Find the current position of this item in the ordered list
      int currentOrderIndex = _searchItemOrder.indexOf(usedIndex);

      // Remove the item from its current position
      _searchItemOrder.removeAt(currentOrderIndex);

      // Find the position to insert - after other used items but before unused ones
      int insertIndex = 0;
      for (int i = 0; i < _searchItemOrder.length; i++) {
        if (_hasBeenUsed[_searchItemOrder[i]]) {
          insertIndex = i + 1;
        } else {
          break;
        }
      }

      // Insert the item at the calculated position
      _searchItemOrder.insert(insertIndex, usedIndex);
    });
  }

  List<SearchItem> get orderedSearchItems {
    return _searchItemOrder.map((index) => widget.searchItems[index]).toList();
  }

  int getOriginalIndex(int orderedIndex) {
    return _searchItemOrder[orderedIndex];
  }

//passing search keys for saving the datas-------------------------------------------------------------
  final searchTypeKeys = {
    "doctor search": 8,
    "patient search": 1,
    "medicine search": 3,
    "investigation search": 5,
  };

  @override
  void dispose() {
    for (var node in _focusNodes) {
      node.dispose();
    }
    for (var controller in _betweenDateController) {
      controller.dispose();
    }
    for (var controller in _dateController) {
      controller.dispose();
    }
    for (var controller in _lastDataController) {
      controller.dispose();
    }
    for (var controller in _firstDataController) {
      controller.dispose();
    }
    filtersearchcontroller.dispose();
    searchValue.dispose();
    scrollController.dispose();
    tabcontrol.dispose();
    super.dispose();
  }

  void clearAll(bool halfClearForBlocking) {
    if (halfClearForBlocking == true) {
      setState(() {
        patientcardslength = 0;
        _searchItemOrder =
            List.generate(widget.searchItems.length, (index) => index);
        _hasBeenUsed =
            List.generate(widget.searchItems.length, (index) => false);
        searchResults = Future.value([]);
        isSearchPressed = false; // Add this to hide search results
        closebottomtextcontainers = false; // Reset this as well
      });
    } else {
      patientcardslength = 0;

      for (var controller in _firstDataController) {
        controller.clear();
      }
      for (var controller in _dateController) {
        controller.clear();
      }
      for (var controller in _lastDataController) {
        controller.clear();
      }
      for (var controller in _betweenDateController) {
        controller.clear();
      }
      // Reset dropdown visibility
      for (int i = 0; i < _isDropdownVisible.length; i++) {
        _isDropdownVisible[i] = false;
      }
      // Reset selected operators
      for (int i = 0; i < _selectedOperators.length; i++) {
        _selectedOperators[i] = 'Like';
      }
      for (int i = 0; i < _selectedIcons.length; i++) {
        _selectedIcons[i] = null;
      }
      // Reset focus state
      for (int i = 0; i < _isFocused.length; i++) {
        _isFocused[i] = false;
      }
      // Reset the focus nodes
      for (var node in _focusNodes) {
        node.unfocus();
      }
      _searchItemOrder =
          List.generate(widget.searchItems.length, (index) => index);
      _hasBeenUsed = List.generate(widget.searchItems.length, (index) => false);

      setState(() {
        _searchItemOrder =
            List.generate(widget.searchItems.length, (index) => index);
        _hasBeenUsed =
            List.generate(widget.searchItems.length, (index) => false);
        searchResults = Future.value([]);
        isSearchPressed = false; // Add this to hide search results
        closebottomtextcontainers = false; // Reset this as well
      });
    }
  }

  void _handleFieldClear(int originalIndex) {
    setState(() {
      // If all controllers for this index are empty, mark as unused
      bool hasData =
          _firstDataController[originalIndex].text.trim().isNotEmpty ||
              _dateController[originalIndex].text.trim().isNotEmpty ||
              _lastDataController[originalIndex].text.trim().isNotEmpty ||
              _betweenDateController[originalIndex].text.trim().isNotEmpty;

      if (!hasData) {
        _hasBeenUsed[originalIndex] = false;

        // Rebuild the order by moving unused items to the end
        List<int> newOrder = [];
        List<int> usedItems = [];
        List<int> unusedItems = [];

        for (int i = 0; i < _searchItemOrder.length; i++) {
          if (_hasBeenUsed[_searchItemOrder[i]]) {
            usedItems.add(_searchItemOrder[i]);
          } else {
            unusedItems.add(_searchItemOrder[i]);
          }
        }

        newOrder.addAll(usedItems);
        newOrder.addAll(unusedItems);
        _searchItemOrder = newOrder;
      }
    });
  }

  void _loadAndOpenPdf(int hosuregistrationnumber) async {
    try {
      Uint8List pdfData = await fetchconsultationbillPdf(
        hosuregistrationnumber, // Your hocoregistartion ID
        context,
      );

      if (context.mounted) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => InpatientAdvanceReceiptPrintScreen(
              pdfData: pdfData,
              user: widget.user,
              location: 'consultation', // or 'Advance', 'Refund', etc.
              printAutomaticallyFromInitState: false,
            ),
          ),
        );
      }
    } catch (e) {
      //
    }
  }

  @override
  Widget build(BuildContext context) {
    final summaryWidgets = custom.generateSearchSummary(
      searchItems: widget.searchItems,
      firstDataController: _firstDataController,
      lastDataController: _lastDataController,
      betweenDateController: _betweenDateController,
      dateController: _dateController,
      selectedOperators: _selectedOperators,
    );

    double screenWidth = MediaQuery.of(context).size.width;
    bool isSmallScreen = screenWidth < 700;

    return Scaffold(
      appBar: CommonAppbar(
        user: widget.user,
        name: widget.user.data?.userdata.username ?? '',
        dept: widget.user.data?.userdata.department ?? '',
        showActions: true,
        showbaseButton: true,
        optionCode: ScreenCodes.advanceSearch,
        baseFunction: () {
          setState(() {
            patientcardslength = 0;
          });
          Navigator.pop(context);
        },
      ),
      body: Padding(
        padding: const EdgeInsets.all(5.0),
        child: Column(
          children: [
            _buildSearchItems(context),
            const SizedBox(height: 4),

            // 🔹 Summary Widgets: show immediately even when typing
            if (summaryWidgets.isNotEmpty && closebottomtextcontainers != true)
              SizedBox(
                height: 22,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 5),
                  children: summaryWidgets,
                ),
              ),

            if (isSearchPressed) ...[
              Expanded(
                child: FutureBuilder<List<SearchCardModel>>(
                  future: searchResults,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(child: CustomProgressIndicator());
                    } else if (snapshot.hasError) {
                      return Center(child: Text('Error: ${snapshot.error}'));
                    } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                      return Center(
                        child: shownodataimageandmessage(
                          context,
                          CommonImages.nomessagefound,
                          120,
                          170,
                          'No data found !!',
                          false,
                          '',
                          Colors.grey,
                        ),
                      );
                    } else {
                      final searchCards = snapshot.data!;

                      return Column(
                        children: [
                          // Header showing total length
                          Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 2, vertical: 3),
                            child: Row(
                              children: [
                                const Text(
                                  'Search Results :',
                                  style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  '${searchCards.length}',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          Expanded(
                            child: ListView.builder(
                              padding: const EdgeInsets.only(bottom: 10),
                              itemCount: searchCards.length,
                              itemBuilder: (context, index) {
                                final item = searchCards[index];
                                return Container(
                                    margin: const EdgeInsets.symmetric(
                                        vertical: 4, horizontal: 2),
                                    child: patientCrad(
                                        isSmallScreen: isSmallScreen,
                                        item: item,
                                        screenWidth: screenWidth,
                                        slidePatientDetailsInBottomsheet:
                                            true));
                              },
                            ),
                          ),
                        ],
                      );
                    }
                  },
                ),
              ),
            ] else
              // Default empty view
              Expanded(
                child: Center(
                  child: showemptywidget(
                    widget.search_type,
                    FontAwesomeIcons.userTie,
                    'Feel free to utilize all the searches.',
                  ),
                ),
              ),
          ],
        ),
      ),
      bottomNavigationBar: CustomFooter(
        currentType: "${ScreenCodes.advanceSearch}",
        availableRights: availableRights,
        availableOptions: const [],
        user: widget.user,
        showRights: true,
        onAvailableRightSelected: _handleAvailableRightAction,
      ),
    );
  }

  void _handleAvailableRightAction(
      String selectedRight, String rightstype, BuildContext context) {
    // Based on the rightstype, perform actions
    switch (rightstype) {
      case "3":
        _performSaveAction();
        closebottomtextcontainers = true;
        break;
      case "4":
        clearAll(false);

        break;
      case "9":
        showGridViewDialog(
          betweenDateController: _betweenDateController,
          context: context,
          dateController: _dateController,
          firstDataController: _firstDataController,
          lastDataController: _lastDataController,
          searchItems: widget.searchItems,
          selectedOperators: _selectedOperators,
        );
        break;

      default:
        break;
    }
  }

  _performSaveAction() async {
    isSearchPressed = true;
    // Disable the button to prevent multiple presses
    for (int i = 0; i < widget.searchItems.length; i++) {
      bool hasData = _firstDataController[i].text.trim().isNotEmpty ||
          _dateController[i].text.trim().isNotEmpty ||
          _lastDataController[i].text.trim().isNotEmpty ||
          _betweenDateController[i].text.trim().isNotEmpty;

      if (hasData && !_hasBeenUsed[i]) {
        _reorderSearchItems(i);
      }
    }
    // Ensure all necessary lists are initialized
    if (_firstDataController.isEmpty ||
        _dateController.isEmpty ||
        _lastDataController.isEmpty ||
        _betweenDateController.isEmpty ||
        _selectedOperators.isEmpty ||
        _searchItems.isNotEmpty) {
      if (context.mounted) {
        CoreConsts().showCustomSnackBar(
          leading: FontAwesomeIcons.circleExclamation,
          context: context,
          message: 'warning',
          subMessage: "Please ensure all lists are initialized properly.",
          color: ColorConstants.ratingYellow,
        );
      }
      return; // Exit early
    }

    Future<List<SearchCardModel>> fetchSearchResults() async {
      try {
        final response = await SearchedController(
                betweenDateController: _betweenDateController,
                dateController: _dateController,
                searchKey:
                    searchTypeKeys[widget.search_type.toLowerCase()] ?? 0,
                firstDataController: _firstDataController,
                lastDataController: _lastDataController,
                searchItems: widget.searchItems,
                selectedOperators: _selectedOperators)
            .saveDataToServer(
                context); //changed here-------------------------------------------------------------------------------

        return response;
      } catch (e) {
        return []; // Return empty list if there is an error
      }
    }

    searchResults = fetchSearchResults();

    try {
      // Create an instance of SearchedController using the current lists
      final searchedController = SearchedController(
        firstDataController: _firstDataController,
        dateController: _dateController,
        lastDataController: _lastDataController,
        betweenDateController: _betweenDateController,
        selectedOperators: _selectedOperators,
        searchKey: searchTypeKeys[widget.search_type.toLowerCase()] ?? 0,
        searchItems:
            widget.searchItems, // Ensure _searchItems is properly initialized
      );
    } catch (error) {
      if (context.mounted) {
        CoreConsts().showCustomSnackBar(
          leading: FontAwesomeIcons.faceSadTear,
          context: context,
          message: 'Sorry',
          subMessage: "Error saving data.",
          color: ColorConstants.errorColor,
        );
      }
    } finally {}
  }

  Future<void> _searchPatients(String searchValue) async {
    try {
      List<PatientCardModel> patients = await _patientController.fetchPatients(
          searchValue: searchValue, context: context);

      if (!mounted) {
        return;
      }
      if (patients.isNotEmpty) {
        setState(() {
          _selectedPatient = patients.first;
        });
      } else {
        _resetState();
      }
    } catch (error) {
      if (mounted) _resetState();
    }
  }

  void _resetState() {
    setState(() {
      _selectedPatient = null;
    });
  }

  void _applyPredefinedFilter(
    String choice,
    List<dynamic> consultationDetails,
    List<dynamic> admissiondetails,
    List<dynamic> bookingdetails,
  ) {
    final now = DateTime.tryParse(CoreConsts.currentdate) ?? DateTime.now();
    late DateTime from;
    DateTime to = now;

    // Ensure lists are non-null
    consultationDetails = consultationDetails;
    admissiondetails = admissiondetails;
    bookingdetails = bookingdetails;

    switch (choice) {
      case 'Today':
        from = now;
        break;
      case 'Yesterday':
        from = now.subtract(const Duration(days: 1));
        to = from;
        break;
      case 'Last Week':
        from = now.subtract(const Duration(days: 7));
        break;
      case 'Last Month':
        from = DateTime(now.year, now.month - 1, now.day);
        break;
      default:
        filteredconsultedDetails =
            List<Map<String, dynamic>>.from(consultationDetails);
        filteredadmittedDetails =
            List<Map<String, dynamic>>.from(admissiondetails);
        filteredbookingDetails =
            List<Map<String, dynamic>>.from(bookingdetails);
        return;
    }

    fromDateStr = DateFormat('yyyy-MM-dd').format(from);
    toDateStr = DateFormat('yyyy-MM-dd').format(to);

    _filterDetailsByDate(
      consultationDetails,
      admissiondetails,
      bookingdetails,
      false,
    );
  }

  void _filterDetailsByDate(
    List<dynamic> consultationDetails,
    List<dynamic> admissiondetails,
    List<dynamic> bookingdetails,
    bool showcustom,
  ) {
    if (fromDateStr == null ||
        toDateStr == null ||
        fromDateStr!.isEmpty ||
        toDateStr!.isEmpty) return;

    late DateTime from;
    late DateTime to;

    if (showcustom) {
      final inputFormat = DateFormat('dd/MM/yyyy');
      from = inputFormat.parse(fromDateStr!);
      to = inputFormat.parse(toDateStr!);
    } else {
      from = DateTime.parse(fromDateStr!);
      to = DateTime.parse(toDateStr!);
    }

    filteredconsultedDetails = consultationDetails
        .where((item) {
          final dateStr = item['consultationdate']?.toString();
          if (dateStr == null || dateStr.isEmpty) return false;
          final itemDate = DateTime.tryParse(dateStr) ?? DateTime(2000);
          return itemDate.isAfter(from.subtract(const Duration(days: 1))) &&
              itemDate.isBefore(to.add(const Duration(days: 1)));
        })
        .map((e) => e as Map<String, dynamic>) // cast back to Map
        .toList();

    filteredadmittedDetails = admissiondetails
        .where((item) {
          final dateStr = item['admitteddate']?.toString();
          if (dateStr == null || dateStr.isEmpty) return false;
          final itemDate = DateTime.tryParse(dateStr) ?? DateTime(2000);
          return itemDate.isAfter(from.subtract(const Duration(days: 1))) &&
              itemDate.isBefore(to.add(const Duration(days: 1)));
        })
        .map((e) => e as Map<String, dynamic>)
        .toList();

    filteredbookingDetails = bookingdetails
        .where((item) {
          final dateStr = item['appointmentdate']?.toString();
          if (dateStr == null || dateStr.isEmpty) return false;
          final itemDate = DateTime.tryParse(dateStr) ?? DateTime(2000);
          return itemDate.isAfter(from.subtract(const Duration(days: 1))) &&
              itemDate.isBefore(to.add(const Duration(days: 1)));
        })
        .map((e) => e as Map<String, dynamic>)
        .toList();
  }

  String _formatDate(String? dateStr) {
    if (dateStr == null || dateStr.isEmpty) return '';
    try {
      DateTime parsedDate = DateTime.parse(dateStr);
      // Format date + time in 12-hour format with AM/PM
      return DateFormat('dd/MM/yyyy h:mm a').format(parsedDate);
    } catch (e) {
      return dateStr; // fallback if parsing fails
    }
  }

  Widget patientCrad({
    required bool isSmallScreen,
    required SearchCardModel item,
    required double screenWidth,
    required bool slidePatientDetailsInBottomsheet,
    bool? nofunction = false,
  }) {
    return buildPatientCard(
      context: context,
      enableeditdetail: enableeditdetail,
      isSmallScreen: isSmallScreen,
      item: item,
      messages: messages,
      neednavigate: widget.neednavigate,
      screenWidth: screenWidth,
      searchType: widget.search_type,
      showblockscreen: showblockscreen,
      showpatienthistory: showpatienthistory,
      showpatientinfo: showpatientinfo,
      showunblockscreen: showunblockscreen,
      slide_patient_details_in_bottomsheet: slidePatientDetailsInBottomsheet,
      user: widget.user,
      ipbill: widget.ipbill,
      opbill: widget.opbill,
      searchonbooking: widget.searchonbooking ?? false,
      showPhoneTokensInsteadOfAllTokens:
          widget.showPhoneTokensInsteadOfAllTokens ?? false,
      searchFromIpConsultation: widget.searchFromIpConsultation ?? false,
      loadingCardId: _loadingCardId ?? '',
      nofunction: nofunction,
      clearDataBeforeNavigatingtoBlock: () {
        clearAll(true);
      },
      onSlideTwo: () {
        setState(() {
          _loadingCardId = item.id; // track which card is loading
        });

        _searchPatients(item.id).then((_) {
          if (!mounted) return;
          setState(() {
            _loadingCardId = null; // track which card is loading
          });
          final choiceChipProvider =
              Provider.of<ChoiceChipProvider>(context, listen: false);
          choiceChipProvider.selectIndex(4);

          _applyPredefinedFilter(
            "All Time",
            (_selectedPatient?.consultationdetails ?? []).cast<dynamic>(),
            (_selectedPatient?.admissiondetails ?? []).cast<dynamic>(),
            (_selectedPatient?.bookingdetails ?? []).cast<dynamic>(),
          );

          CustomBottomSheet.show(
            context: context,
            headerText: 'Patient History',
            headerIcon: Icons.bar_chart,
            backgroundColor: Colors.white,
            builder: (context, ScrollController) => SizedBox(
              child:
                  _buildBottomSheet(context, item, isSmallScreen, screenWidth, slidePatientDetailsInBottomsheet ),
            ),
          );
        });
      },
    );
  }

  Widget _buildBottomSheet(
      BuildContext context, item, isSmallScreen, screenWidth , bool slidePatientDtailsInBottomSheet) {
    var consultationDetails = _selectedPatient?.consultationdetails;
    var admissiondetails = _selectedPatient?.admissiondetails;
    var bookingdetails = _selectedPatient?.bookingdetails;

    final Map<String, String?> expandedMap = {
      for (var e in item.expandedContent) e.expandLabel: e.expandData
    };

    final PatientDetails = PatientCard(
      showendactionpane: (enableeditdetail == true ||
              widget.neednavigate == true ||
              showblockscreen ||
              showunblockscreen)
          ? true
          : false,
      showblockscreen: showblockscreen,
      showunblockscreen: showunblockscreen,
      showPatientBlockScreen: false,
      whichScreen: 'Advance_Search',
      goToBookingNotPatientInfo: false,
      consultationcancellation: false,
      enablebookingfrombottomsheet: false,
      showleftsideedgecolor: true,
      showstartaction: true,
      forbedscreensize: false,
      showCreditIndicator: (slidePatientDtailsInBottomSheet == true &&
              showpatienthistory == true)
          ? true
          : false, // check if booking didnt work
      bookdoctorfromanotherscreen:slidePatientDtailsInBottomSheet, // check if booking didnt work
      showpatintinfo: showpatientinfo,
      needelevation: 0.0,
      borderColor: Colors.blueGrey.shade200,
      advancesearchslideaction:
          ((enableeditdetail == true) || widget.neednavigate == true)
              ? true
              : false,
      showpatienteditdetails: enableeditdetail,
      showedgecoloronrightside: true,
      message: messages,
      user: widget.user,
      name: expandedMap['patientname'],
      patientId: expandedMap['patientno'],
      image: item.imageUrl,
      houseName: expandedMap['House Name'],
      sex: item.description == 'M' ? 'Male' : 'Female',
      postoffice: expandedMap['Postoffice'],
      age: expandedMap['age'],
      phone: expandedMap['Mobile No'],
      lastvisiteddate: expandedMap['Lastvisitdate'],
      hopapatint: int.tryParse(expandedMap['hopapatient'] ?? '0') ?? 0,
      lastvisistconsultantname: expandedMap['lastvisistconsultantname'],
      concession: expandedMap['concession'],
      credit: expandedMap['credit'],
      creditcolor: expandedMap['creditcolor'],
      concessioncolor: expandedMap['concessioncolor'],
      admittedstatus: int.tryParse(expandedMap['admittedstatus'] ?? ''),
      admittedstatuscolor: expandedMap['admittedstatuscolor'],
      inpatientno: int.tryParse(expandedMap['inpatientno'] ?? ''),
      mlcstatus: int.tryParse(expandedMap['mlcstatus'] ?? ''),
      mlcstatuscolor: expandedMap['mlcstatuscolor'],
      bednumber: expandedMap['bednumber'],
      wardnumber: expandedMap['wardnumber'],
      admittedate: expandedMap['admittedate'],
      admittedconsultant: expandedMap['admittedconsultant'],
    );

    final patientId = expandedMap["patientno"] ?? "";
    tabcontrol = TabController(length: 3, vsync: this);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: patientCrad(
              isSmallScreen: isSmallScreen,
              item: item,
              screenWidth: screenWidth,
              slidePatientDetailsInBottomsheet: false,
              nofunction: true,
            )),
        const SizedBox(
          height: 3,
        ),
        TabBarWidget(
          tabHeight: 35,
          tabs: const [
            // Consultant Tab with Icon and Text
            Tab(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  FaIcon(
                    FontAwesomeIcons.userDoctor,
                    size: 18,
                  ), // Icon for Consultant Tab

                  Text('Consultation',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 10,
                      )),
                ],
              ),
            ),

            // Clinical Department Tab with Icon and Text
            Tab(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  FaIcon(
                    FontAwesomeIcons.bedPulse,
                    size: 18,
                  ), // Icon for Clinical Department Tab

                  Text('Admission',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 10,
                      )),
                ],
              ),
            ),

            Tab(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.calendar_month,
                    size: 18,
                  ), // Icon for Consultant Tab

                  Text(
                    'Appointments',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 10,
                    ),
                  ),
                ],
              ),
            ),
            // Additional Tabs can be added here
          ],
          tabController: tabcontrol,
        ),
        Expanded(
            child: TabBarView(
          controller: tabcontrol,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 2, bottom: 2),
              child: Padding(
                padding: const EdgeInsets.only(top: 4, bottom: 4),
                child: StatefulBuilder(
                  builder: (context, setModalState) {
                    final List<Map<String, dynamic>> displayConsultationList =
                        filteredconsultedDetails;

                    return customContainerWithNeumorphism(
                      width: MediaQuery.sizeOf(context).width * 0.95,
                      padding: const EdgeInsets.only(left: 3, right: 3, top: 2),
                      borderRadius: 0,
                      border: Border.all(
                        color: Colors.blueGrey.shade200,
                        width: 1,
                      ),
                      color: Colors.white,
                      lightShadowColor: Colors.black.withOpacity(0),
                      darkShadowColor: Colors.white.withOpacity(0),
                      blurRadius: 15,
                      spreadRadius: 2,
                      offsetX: 0,
                      offsetY: 0,
                      child: Column(
                        children: [
                          // ------------------ CHOICE CHIPS ------------------
                          custom.buildChoiceChipFilter(
                            context: context,
                            setDateShow: (value) {
                              setModalState(() {
                                dateshow = value;
                              });
                            },
                            setDateRange: (from, to) {
                              setModalState(() {
                                fromDateStr = from;
                                toDateStr = to;
                              });
                            },
                            setModalState: setModalState,
                            filterDetailsByDate: _filterDetailsByDate,
                            applyPredefinedFilter: _applyPredefinedFilter,
                            consultationDetails: consultationDetails ?? [],
                            admissiondetails: admissiondetails ?? [],
                            bookingdetails: bookingdetails ?? [],
                          ),

                          const SizedBox(height: 4),

                          // ------------------ CONSULTATION DETAILS LIST ------------------
                          Expanded(
                            child: displayConsultationList.isEmpty
                                ? Center(
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        const SizedBox(height: 30),
                                        Image.asset(
                                          CommonImages.nomessagefound,
                                          height: 120,
                                          width: 180,
                                        ),
                                        const Text(
                                          'No consultation details available',
                                          style: TextStyle(
                                            fontSize: 13,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.grey,
                                          ),
                                        ),
                                      ],
                                    ),
                                  )
                                : ListView.builder(
                                    padding: EdgeInsets.zero,
                                    itemCount: displayConsultationList.length,
                                    itemBuilder: (context, index) {
                                      final detail =
                                          displayConsultationList[index];

                                      return ConsultationCard(
                                        recNo: detail['Rec#No'].toString(),
                                        refNo: detail['Ref# No'].toString(),
                                        consultant: detail['doctorname'],
                                        clinicalUnit: detail['clinicalunit'],
                                        consultationDate: _formatDate(
                                            detail['consultationdate']),
                                        renewalDate:
                                            _formatDate(detail['renewaldate']),
                                        renewalDays: detail['renewaldays'],
                                        nature: detail['nature'],
                                        doctorImageUrl: "",
                                        cancelStatus: detail['cancelstatus'],
                                        hosuhospitalname:
                                            detail['hosuhospitalname']
                                                    ?.toString() ??
                                                '',
                                        onPrintpressd: () {
                                          int hosuregistrationnumber =
                                              detail['hocoregistration'];
                                          _loadAndOpenPdf(
                                              hosuregistrationnumber);
                                        },
                                        showCancelButton: false,
                                        onCancelPressd: () {},
                                        oncardTap: () {
                                          handleCardTapping(
                                              detail, patientId, enablebooking);
                                        },
                                      );
                                    },
                                  ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 2, bottom: 2, left: 2),
              child: StatefulBuilder(
                builder: (context, setModalState) {
                  final List<Map<String, dynamic>> displayAdmissionList =
                      filteredadmittedDetails;

                  return customContainerWithNeumorphism(
                    width: MediaQuery.sizeOf(context).width * 0.95,
                    padding: const EdgeInsets.only(left: 3, right: 3, top: 2),
                    borderRadius: 0,
                    border: Border.all(
                      color: Colors.blueGrey.shade200,
                      width: 1,
                    ),
                    color: Colors.white,
                    lightShadowColor: Colors.black.withOpacity(0),
                    darkShadowColor: Colors.white.withOpacity(0),
                    blurRadius: 15,
                    spreadRadius: 2,
                    offsetX: 0,
                    offsetY: 0,
                    child: Column(
                      children: [
                        // ------------------- CHOICE CHIP FILTER -------------------
                        custom.buildChoiceChipFilter(
                          context: context,
                          setDateShow: (value) {
                            setModalState(() {
                              dateshow = value;
                            });
                          },
                          setDateRange: (from, to) {
                            setModalState(() {
                              fromDateStr = from;
                              toDateStr = to;
                            });
                          },
                          setModalState: setModalState,
                          filterDetailsByDate: _filterDetailsByDate,
                          applyPredefinedFilter: _applyPredefinedFilter,
                          consultationDetails: consultationDetails ?? [],
                          admissiondetails: admissiondetails ?? [],
                          bookingdetails: bookingdetails ?? [],
                        ),

                        const SizedBox(height: 4),

                        // ------------------- ADMISSION LIST -------------------
                        Expanded(
                          child: displayAdmissionList.isEmpty
                              ? Center(
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      const SizedBox(height: 30),
                                      Image.asset(
                                        CommonImages.nomessagefound,
                                        height: 120,
                                        width: 180,
                                      ),
                                      const Text(
                                        'No Admission details available',
                                        style: TextStyle(
                                          fontSize: 13,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.grey,
                                        ),
                                      ),
                                    ],
                                  ),
                                )
                              : ListView.builder(
                                  itemCount: displayAdmissionList.length,
                                  addAutomaticKeepAlives: true,
                                  itemBuilder: (context, index) {
                                    final detail = displayAdmissionList[index];

                                    return AdmissionCard(
                                      refNo:
                                          detail['Ref# No']?.toString() ?? '',
                                      ipNumber:
                                          detail['inpatientno']?.toString() ??
                                              '',
                                      admittedate:
                                          _formatDate(detail['admitteddate']),
                                      consultant:
                                          detail['doctorname']?.toString() ??
                                              '',
                                      bednumber:
                                          detail['bedno']?.toString() ?? '',
                                      ward:
                                          detail['wardname']?.toString() ?? '',
                                      clinicalUnit:
                                          detail['clinicalunit']?.toString() ??
                                              '',
                                      hosuhospitalname:
                                          detail['hosuhospitalname']
                                                  ?.toString() ??
                                              '',
                                      entryUserID:
                                          detail['userid']?.toString() ?? '',
                                      oncardTap: () {
                                        handleCardTapping(
                                            detail, patientId, enablebooking);
                                      },
                                      dischargeDate:
                                          _formatDate(detail['dischargedate']),
                                      admitteddays: detail['admitteddays'],
                                    );
                                  },
                                ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 2, bottom: 2, left: 2),
              child: Padding(
                padding: const EdgeInsets.only(top: 4, bottom: 4),
                child: StatefulBuilder(
                  builder: (context, setModalState) {
                    final List<Map<String, dynamic>> displayBookingList =
                        filteredbookingDetails;

                    return customContainerWithNeumorphism(
                      width: MediaQuery.sizeOf(context).width * 0.95,
                      padding: const EdgeInsets.only(left: 3, right: 3, top: 2),
                      borderRadius: 0,
                      border: Border.all(
                        color: Colors.blueGrey.shade200,
                        width: 1,
                      ),
                      color: Colors.white,
                      lightShadowColor: Colors.black.withOpacity(0),
                      darkShadowColor: Colors.white.withOpacity(0),
                      blurRadius: 15,
                      spreadRadius: 2,
                      offsetX: 0,
                      offsetY: 0,
                      child: Column(
                        children: [
                          // ------------------ CHOICE CHIPS ------------------
                          custom.buildChoiceChipFilter(
                            context: context,
                            setDateShow: (value) {
                              setModalState(() {
                                dateshow = value;
                              });
                            },
                            setDateRange: (from, to) {
                              setModalState(() {
                                fromDateStr = from;
                                toDateStr = to;
                              });
                            },
                            setModalState: setModalState,
                            filterDetailsByDate: _filterDetailsByDate,
                            applyPredefinedFilter: _applyPredefinedFilter,
                            consultationDetails: consultationDetails ?? [],
                            admissiondetails: admissiondetails ?? [],
                            bookingdetails: bookingdetails ?? [],
                          ),

                          const SizedBox(height: 8),

                          // ------------------ BOOKING LIST ------------------
                          Expanded(
                            child: displayBookingList.isEmpty
                                ? Center(
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        const SizedBox(height: 30),
                                        Image.asset(
                                          CommonImages.nomessagefound,
                                          height: 120,
                                          width: 180,
                                        ),
                                        const Text(
                                          'No Appointment details available',
                                          style: TextStyle(
                                            fontSize: 13,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.grey,
                                          ),
                                        ),
                                      ],
                                    ),
                                  )
                                : ListView.builder(
                                    padding: EdgeInsets.zero,
                                    itemCount: displayBookingList.length,
                                    cacheExtent:
                                        2000, // pre-build 2000 pixels for smooth scroll
                                    itemBuilder: (context, index) {
                                      final detail = displayBookingList[index];
                                      return Appointmentcard(
                                        showPostponeOption: widget
                                                .showPostponeOptionInAppointmentCard ??
                                            false,
                                        postponeabilitystatus:
                                            detail['postponeabilitystatus'] ??
                                                0,
                                        onlineCancelStatus:detail['onlinecancelstatus'],
                                        screenName: 'Advance_Sarch',
                                        bookingType: detail['bookingtype'],
                                        bookingTypeColor:
                                            detail['bookingtypecolour'],
                                        bookingTypename:
                                            detail['bookingtypename'],
                                        patient: PatientDetails,
                                        hosuconsultant: detail['hosudoctor'],
                                        user: widget.user,
                                        appointmentdate: _formatDate(
                                            detail['appointmentdate']),
                                        appointmentusername:
                                            detail['appointmentusername']
                                                .toString(),
                                        clinicalUnit:
                                            detail['clinicalunit'].toString(),
                                        consultant:
                                            detail['doctorname'].toString(),
                                        hosuhospitalname:
                                            detail['hosuhospitalname']
                                                    ?.toString() ??
                                                '',
                                        doctorImageUrl: '',
                                        entryUserID:
                                            detail['UserID'].toString(),
                                        recNo: detail['ReceipNo'].toString(),
                                        receiptdate:
                                            _formatDate(detail['receiptdate']),
                                        oncardTap: () {
                                          handleCardTapping(
                                              detail, patientId, enablebooking);
                                        },
                                      );
                                    },
                                  ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ))
      ],
    );
  }

  void handleCardTapping(
      Map<String, dynamic> detail, String patientId, bool enableBooking) {
    final doctorName = (detail['doctorname']?.toString() ?? '').trim();

    if (patientId.isNotEmpty && enableBooking == true) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => PatientBookingScreen(
            user: widget.user,
            availableRights: availableRights,
            patientNo: patientId,
            doctorName: doctorName,
          ),
        ),
      );
    }
  }

//---------------------------------------------------
  Widget _buildSearchItems(BuildContext context) {
    final ScrollController _scrollController = ScrollController();
    final Color selectedColor =
        Provider.of<ColorNotifier>(context, listen: false).selectedColor;
    return Stack(
      children: [
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          controller: _scrollController,
          child: Row(
            children: orderedSearchItems.asMap().entries.map((entry) {
              // int index = entry.key;

              int orderedIndex = entry.key;
              int originalIndex = getOriginalIndex(orderedIndex);
              SearchItem searchItem = entry.value;

              bool hasContent = _firstDataController[originalIndex]
                      .text
                      .trim()
                      .isNotEmpty ||
                  _dateController[originalIndex].text.trim().isNotEmpty ||
                  _lastDataController[originalIndex].text.trim().isNotEmpty ||
                  _betweenDateController[originalIndex].text.trim().isNotEmpty;

              return Container(
                margin: const EdgeInsets.all(3.5),
                decoration: BoxDecoration(
                  border: Border.all(
                    color: _hasBeenUsed[originalIndex] || hasContent
                        ? Colors.blue
                        : Colors.white,
                    width: _hasBeenUsed[originalIndex] || hasContent ? 2 : 1,
                  ),
                  borderRadius: BorderRadius.circular(4),
                ),
                padding: const EdgeInsets.all(4),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    GestureDetector(
                      onTap: () {
                        FocusScope.of(context)
                            .requestFocus(_focusNodes[originalIndex]);
                      },
                      child: Padding(
                        padding: EdgeInsets.only(
                            top: _isFocused[originalIndex] ? 0 : 0),
                        child: customContainerWithNeumorphism(
                          offsetX:
                              _hasBeenUsed[originalIndex] || hasContent ? 0 : 4,
                          offsetY:
                              _hasBeenUsed[originalIndex] || hasContent ? 0 : 4,
                          blurRadius:
                              _hasBeenUsed[originalIndex] || hasContent ? 0 : 4,
                          border: Border.all(
                            color: Colors.blueGrey.shade100,
                            width: hasContent ? 1.5 : 1,
                          ),
                          borderRadius: 0,
                          width: 120,
                          height: 50,
                          color: _hasBeenUsed[originalIndex] || hasContent
                              ? Colors.grey
                                  .shade100 // White background when used or has content
                              : Colors.white,
                          child: Stack(
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(2),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    custom.getFontAwesomeIcon(
                                        searchItem.searchicon, context),
                                    const SizedBox(height: 4),
                                    Align(
                                      alignment: Alignment.center,
                                      child: Text(
                                        searchItem.searchlabel,
                                        overflow: TextOverflow.ellipsis,
                                        maxLines: 1,
                                        style: TextStyle(
                                          color: Colors.blueGrey.shade800,
                                          fontWeight: FontWeight.w500,
                                          fontSize: FontSizes.body(context) - 1,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              // Show icon only if _selectedIcons[index] is NOT null

                              if (_selectedIcons[originalIndex] != null)
                                Positioned(
                                  top: 0,
                                  right: 0,
                                  child: Container(
                                    height: 20,
                                    width: 20,
                                    decoration: BoxDecoration(
                                      color: selectedColor,
                                      borderRadius: BorderRadius.circular(2),
                                    ),
                                    child: Icon(
                                      _selectedIcons[originalIndex],
                                      color: Colors.white,
                                      size: FontSizes.body(context),
                                    ),
                                  ),
                                ),
                              if (_hasBeenUsed[originalIndex] &&
                                  _selectedIcons[originalIndex] != null)
                                Positioned(
                                  top: -2,
                                  right: -1,
                                  child: Container(
                                    height: 20,
                                    width: 20,
                                    decoration: BoxDecoration(
                                      color: selectedColor,
                                      borderRadius: BorderRadius.circular(2),
                                    ),
                                    child: Icon(
                                      _selectedIcons[originalIndex],
                                      color: Colors.white,
                                      size: FontSizes.body(context) - 2,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),
                    ),

                    if (searchItem.searchtype != 'select')
                      InkWell(
                        onTap: () {
                          showDropdownMenu(
                            context: context,
                            onOperatorSelected: (item) {
                              setState(() {
                                _selectedOperators[originalIndex] =
                                    item['label'];
                                _selectedIcons[originalIndex] = item['icon'];
                                operatorchoosed = true;
                              });
                            },
                            searchType: searchItem.searchtype,
                          );
                        },
                        child: Padding(
                          padding: const EdgeInsets.only(top: 4.0),
                          child: Container(
                            width: 120,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 2),
                            decoration: BoxDecoration(
                              color: _hasBeenUsed[originalIndex] || hasContent
                                  ? Colors.grey.shade100
                                  : Colors.white,
                              borderRadius: BorderRadius.circular(2),
                              border: Border.all(
                                color: _hasBeenUsed[originalIndex] || hasContent
                                    ? selectedColor.withOpacity(0.3)
                                    : Colors.blueGrey.shade100,
                                width: 0.5,
                              ),
                            ),
                            child: Text(
                              _selectedOperators[originalIndex].isEmpty
                                  ? 'Like'
                                  : _selectedOperators[originalIndex],
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: selectedColor,
                                fontWeight: FontWeight.w600,
                                fontSize: FontSizes.body(context) - 2,
                              ),
                            ),
                          ),
                        ),
                      ),

// NEW: Add this gender box RIGHT HERE - after the operators box
                    if (searchItem.searchtype == 'select')
                      Padding(
                        padding: const EdgeInsets.only(top: 4.0),
                        child: Container(
                          width: 120,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            color: _hasBeenUsed[originalIndex] || hasContent
                                ? Colors.grey.shade50
                                : Colors.white,
                            borderRadius: BorderRadius.circular(2),
                            border: Border.all(
                              color: _hasBeenUsed[originalIndex] || hasContent
                                  ? selectedColor.withOpacity(0.3)
                                  : Colors.blueGrey.shade100,
                              width: 0.5,
                            ),
                          ),
                          child: Text(
                            _firstDataController[originalIndex].text.isEmpty
                                ? 'Exact'
                                : 'Exact',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: selectedColor,
                              fontWeight: FontWeight.w600,
                              fontSize: FontSizes.body(context) - 2,
                            ),
                          ),
                        ),
                      ),

                    Padding(
                      padding: const EdgeInsets.only(top: 8.0),
                      child: Padding(
                        padding: EdgeInsets.only(
                            top: _isFocused[originalIndex] ? 0 : 0),
                        child: customContainerWithNeumorphism(
                          border: Border.all(
                            color: Colors.blueGrey.shade100,
                            width: 1, // or any width you prefer
                          ),
                          width: 120,
                          height: 43,
                          borderRadius: 0,
                          offsetX:
                              _hasBeenUsed[originalIndex] || hasContent ? 0 : 4,
                          offsetY:
                              _hasBeenUsed[originalIndex] || hasContent ? 0 : 4,
                          blurRadius:
                              _hasBeenUsed[originalIndex] || hasContent ? 0 : 4,
                          // color: Colors
                          //     .white, // Rounded corners for the neumorphic effect
                          color: _hasBeenUsed[originalIndex] || hasContent
                              ? Colors.grey.shade50
                              : Colors.white,
                          child: TextField(
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: FontSizes.body(context) - 1),
                            focusNode: _focusNodes[originalIndex],
                            controller: searchItem.searchtype != 'date'
                                ? _firstDataController[originalIndex]
                                : searchItem.searchtype == 'date'
                                    ? _dateController[originalIndex]
                                    : null,
                            decoration: InputDecoration(
                                hintText: searchItem.searchlabel,
                                hintStyle: TextStyle(
                                  fontSize: FontSizes.body(context),
                                  fontWeight: FontWeight.bold,
                                ),
                                border: InputBorder.none,
                                contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 8, vertical: 12),
                                suffixIcon: searchItem.searchtype == 'select'
                                    ? CustomIconButton(
                                        onTap: () {
                                          setState(() {
                                            closebottomtextcontainers = false;
                                            _isDropdownVisible[originalIndex] =
                                                !_isDropdownVisible[
                                                    originalIndex];
                                          });
                                        },
                                        icon: FontAwesomeIcons.caretDown,
                                        iconColor: selectedColor,
                                      )
                                    : searchItem.searchtype == 'date'
                                        ? Row(
                                            mainAxisAlignment: MainAxisAlignment
                                                .end, // Align icons to the right
                                            mainAxisSize: MainAxisSize
                                                .min, // Ensure the row takes up minimal space
                                            children: [
                                              GestureDetector(
                                                onTap: () async {
                                                  final coreDate = DateTime
                                                          .tryParse(CoreConsts
                                                              .currentdate) ??
                                                      DateTime.now();

                                                  final selectedDate =
                                                      await CustomDatePicker
                                                          .show(
                                                    context,
                                                    initialDate: coreDate,
                                                    firstDate: DateTime(
                                                        coreDate.year - 200,
                                                        coreDate.month,
                                                        coreDate.day),
                                                    lastDate: DateTime(
                                                        coreDate.year + 1,
                                                        coreDate.month,
                                                        coreDate.day),
                                                  );

                                                  if (selectedDate != null) {
                                                    setState(() {
                                                      closebottomtextcontainers =
                                                          false;

                                                      String formattedDate =
                                                          '${selectedDate.day.toString().padLeft(2, '0')}/'
                                                          '${selectedDate.month.toString().padLeft(2, '0')}/'
                                                          '${selectedDate.year}';
                                                      _dateController[
                                                              originalIndex]
                                                          .text = formattedDate;

                                                      if (_selectedOperators[
                                                              originalIndex] !=
                                                          'Between') {
                                                        // Normal case - reorder immediately
                                                        _reorderSearchItems(
                                                            originalIndex);
                                                      } else {
                                                        // Between case - only reorder when both dates are filled
                                                        if (_betweenDateController[
                                                                originalIndex]
                                                            .text
                                                            .isNotEmpty) {
                                                          _reorderSearchItems(
                                                              originalIndex);
                                                        }
                                                      }
                                                    });
                                                  }
                                                },
                                                child: Icon(
                                                  Icons.calendar_today,
                                                  color: Provider.of<
                                                              ColorNotifier>(
                                                          context)
                                                      .selectedColor,
                                                  size: 17,
                                                ),
                                              ),
                                              const SizedBox(
                                                width: 5,
                                              ),
                                              GestureDetector(
                                                onTap: () {
                                                  showDropdownMenu(
                                                    context: context,
                                                    onOperatorSelected: (item) {
                                                      setState(() {
                                                        _selectedOperators[
                                                                originalIndex] =
                                                            item['label'];
                                                        _selectedIcons[
                                                                originalIndex] =
                                                            item['icon'];
                                                        operatorchoosed = true;
                                                      });
                                                    },
                                                    searchType:
                                                        searchItem.searchtype,
                                                  );
                                                },
                                                child: Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                          right: 3),
                                                  child: FaIcon(
                                                    FontAwesomeIcons.caretDown,
                                                    color: Provider.of<
                                                                ColorNotifier>(
                                                            context)
                                                        .selectedColor,
                                                  ),
                                                ),
                                              )
                                            ],
                                          )
                                        : CustomIconButton(
                                            onTap: () {
                                              showDropdownMenu(
                                                context: context,
                                                onOperatorSelected: (item) {
                                                  setState(() {
                                                    _selectedOperators[
                                                            originalIndex] =
                                                        item['label'];
                                                    _selectedIcons[
                                                            originalIndex] =
                                                        item['icon'];
                                                    operatorchoosed = true;
                                                  });
                                                },
                                                searchType:
                                                    searchItem.searchtype,
                                              );
                                            },
                                            icon: FontAwesomeIcons.caretDown,
                                            iconColor: selectedColor,
                                          )),

                            inputFormatters: [
                              if (searchItem.searchtype == 'number' ||
                                  searchItem.searchtype == 'mobile')
                                FilteringTextInputFormatter
                                    .digitsOnly // Only digits allowed for number or mobile
                              else if (searchItem.searchtype == 'text' &&
                                  searchItem.searchlabel == 'Patient ID')
                                FilteringTextInputFormatter
                                    .digitsOnly // Only digits allowed for text and 'patient ID'
                              else if (searchItem.searchtype == 'date')
                                custom
                                    .DateInputFormatter() // Custom date formatter for DD/MM/YYYY format
                              else
                                // UpperCaseTextInputFormatter(), // Enforce uppercase input for other text types
                                custom.SafeUpperCaseTextFormatter(),
                            ],
                            readOnly: searchItem.searchtype ==
                                'select', // Make it readonly when the type is 'select'

                            onSubmitted: (value) async {
                              if (enablesearchaction == true) {
                                _performSaveAction();
                                closebottomtextcontainers = true;
                              }
                            },
                            onChanged: (value) {
                              setState(() {
                                closebottomtextcontainers = false;
                                if (value.isEmpty) {
                                  _handleFieldClear(originalIndex);
                                }

                                // Reorder items when user starts typing
                              });
                            },
                          ),
                        ),
                      ),
                    ),

                    // Male and female select dropdown

                    if (searchItem.searchtype == 'select' &&
                        _isDropdownVisible[originalIndex])
                      Padding(
                        padding: const EdgeInsets.only(top: 8.0),
                        child: Material(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(2),
                          elevation: 2,
                          child: SizedBox(
                            width: 125,
                            child: Column(
                              children: getDropdownItemss(searchItem.searchtype)
                                  .map((item) => ListTile(
                                        title: Text(item),
                                        onTap: () {
                                          setState(() {
                                            _firstDataController[originalIndex]
                                                .text = item;
                                            _selectedOperators[originalIndex] =
                                                'Like';
                                            _isDropdownVisible[originalIndex] =
                                                false;
                                            _reorderSearchItems(originalIndex);
                                          });
                                        },
                                      ))
                                  .toList(),
                            ),
                          ),
                        ),
                      ),

                    // Handle "Between" for the second search bar
                    if (_selectedOperators[originalIndex] == 'Between' &&
                        searchItem.searchtype != 'date')
                      Padding(
                        padding: const EdgeInsets.only(top: 10.0),
                        child: customContainerWithNeumorphism(
                          offsetX:
                              _hasBeenUsed[originalIndex] || hasContent ? 0 : 4,
                          offsetY:
                              _hasBeenUsed[originalIndex] || hasContent ? 0 : 4,
                          blurRadius:
                              _hasBeenUsed[originalIndex] || hasContent ? 0 : 4,
                          border: Border.all(
                            color: Colors.blueGrey.shade100,
                            width: 1, // or any width you prefer
                          ),
                          width: 120,
                          height: 43,
                          borderRadius: 0,
                          color: _hasBeenUsed[originalIndex] || hasContent
                              ? Colors.grey.shade100
                              : Colors
                                  .white, // Rounded corners for the neumorphic effect

                          child: TextField(
                            controller: _lastDataController[originalIndex],

                            decoration: InputDecoration(
                              hintText: 'Enter Data',
                              hintStyle: TextStyle(
                                  fontWeight: FontWeight.w500,
                                  fontSize: FontSizes.body(context) - 1),
                              contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 12),
                              border: InputBorder.none,
                            ),
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: FontSizes.body(context) - 1,
                                color: Colors.black),
                            onChanged: (value) {
                              setState(() {
                                closebottomtextcontainers = false;
                                _firstDataController[originalIndex];
                              });
                            },

                            onSubmitted: (value) async {
                              if (enablesearchaction == true) {
                                _performSaveAction();
                                closebottomtextcontainers = true;
                              }
                            },
                            inputFormatters: searchItem.searchtype == 'number'
                                ? [
                                    FilteringTextInputFormatter.digitsOnly
                                  ] // Only digits allowed
                                : [], // Allow any input if it's not a number
                          ),
                        ),
                      ),

                    // Handle "Between" for date fields
                    if (searchItem.searchtype == 'date' &&
                        _selectedOperators[originalIndex] == 'Between')
                      Padding(
                        padding: const EdgeInsets.only(top: 10.0),
                        child: customContainerWithNeumorphism(
                          border: Border.all(
                            color: Colors.blueGrey.shade100,
                            width: 1, // or any width you prefer
                          ),
                          offsetX:
                              _hasBeenUsed[originalIndex] || hasContent ? 0 : 4,
                          offsetY:
                              _hasBeenUsed[originalIndex] || hasContent ? 0 : 4,
                          blurRadius:
                              _hasBeenUsed[originalIndex] || hasContent ? 0 : 4,
                          width: 120,
                          height: 43,
                          borderRadius: 0,
                          color: _hasBeenUsed[originalIndex] || hasContent
                              ? Colors.grey.shade100
                              : Colors.white,
                          child: GestureDetector(
                            onTap: () async {
                              final coreDate =
                                  DateTime.tryParse(CoreConsts.currentdate) ??
                                      DateTime.now();

                              final selectedDate = await CustomDatePicker.show(
                                context,
                                initialDate: coreDate,
                                firstDate: DateTime(coreDate.year - 200,
                                    coreDate.month, coreDate.day),
                                lastDate: DateTime(coreDate.year + 1,
                                    coreDate.month, coreDate.day),
                              );

                              if (selectedDate != null) {
                                setState(() {
                                  String formattedDate =
                                      '${selectedDate.day.toString().padLeft(2, '0')}/'
                                      '${selectedDate.month.toString().padLeft(2, '0')}/'
                                      '${selectedDate.year}';
                                  _betweenDateController[originalIndex].text =
                                      formattedDate;
                                  // "${selectedDate.toLocal()}".split(' ')[0];
                                });
                              }
                            },
                            child: TextField(
                              style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: FontSizes.body(context) + 1,
                                  color: Colors.blueGrey.shade800),
                              controller: _betweenDateController[originalIndex],
                              readOnly: true,
                              // Keeps the field uneditable by the user

                              onSubmitted: (value) async {
                                if (enablesearchaction == true) {
                                  _performSaveAction();
                                  closebottomtextcontainers = true;
                                }
                              },
                              enabled: false,
                              decoration: InputDecoration(
                                  hintText: 'To Date',
                                  contentPadding: const EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 10),
                                  suffixIcon: CustomIconButton(
                                    onTap: () async {
                                      final DateTime currentDate =
                                          DateTime.tryParse(
                                                  CoreConsts.currentdate) ??
                                              DateTime(2000, 1, 1);

                                      final DateTime? selectedDate =
                                          await showDatePicker(
                                        context: context,
                                        initialDate: currentDate,
                                        firstDate: DateTime(
                                            currentDate.year - 200,
                                            currentDate.month,
                                            currentDate.day),
                                        lastDate: currentDate,
                                      );
                                      if (selectedDate != null) {
                                        setState(() {
                                          closebottomtextcontainers = false;
                                          // _betweenDateController[index].text =
                                          //     "${selectedDate.toLocal()}"
                                          //         .split(' ')[0];

                                          String formattedDate =
                                              '${selectedDate.day.toString().padLeft(2, '0')}/'
                                              '${selectedDate.month.toString().padLeft(2, '0')}/'
                                              '${selectedDate.year}';
                                          _betweenDateController[originalIndex]
                                              .text = formattedDate;
                                          if (_dateController[originalIndex]
                                              .text
                                              .isNotEmpty) {
                                            _reorderSearchItems(originalIndex);
                                          }
                                        });
                                      }
                                    },
                                    icon: Icons.calendar_today,
                                    iconColor: selectedColor,
                                    iconSize: 18,
                                  )),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              );
            }).toList(),
          ),
        ),
        Positioned(
          left: 0,
          top: 60,
          child: custom.isDesktopPlatform()
              ? ScrollArrow(
                  backgroundColor: selectedColor,
                  size: 27,
                  scrollController: _scrollController,
                  isLeft: true,
                )
              : const SizedBox.shrink(),
        ),
        Positioned(
          right: 0,
          top: 60,
          child: custom.isDesktopPlatform()
              ? ScrollArrow(
                  backgroundColor: selectedColor,
                  size: 27,
                  scrollController: _scrollController,
                  isLeft: false,
                )
              : const SizedBox.shrink(),
        ),
      ],
    );
  }
}
