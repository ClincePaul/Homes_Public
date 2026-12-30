import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:homes/Controllers/BedScreen_Controllers/BedScreen_controller.dart';
import 'package:homes/Global_Widgets/Appbars/CommonAppbar.dart';
import 'package:homes/Global_Widgets/CircularProgressindicators/Square_Shape_Bubble.dart';
import 'package:homes/Global_Widgets/Buttons/floating_action_button/Common_Floatingactionbutton.dart';
import 'package:homes/Global_Widgets/CustomBottomsheet.dart';
import 'package:homes/Global_Widgets/Custom_Footers/Navigation_functions.dart';
import 'package:homes/Global_Widgets/keyboard_Listeners/escape_listener.dart';
import 'package:homes/View/AdvanceOrRefund_Folder/advance_refund_main_screen.dart';
import 'package:homes/View/Bed_Folder/bed_list_view/bed_list_view_main.dart';
import 'package:homes/View/Bed_Folder/bed_widget.dart';
import 'package:homes/View/Bed_Folder/bottom_indicator.dart';
import 'package:homes/constants/footer_codes.dart';
import 'package:homes/Global_Widgets/IP_Billing_States/IP_Bill_State.dart';
import 'package:homes/Global_Widgets/Nodata_image_showing_widget.dart';
import 'package:homes/Global_Widgets/OP_Billing_States/Billing_States.dart';
import 'package:homes/Global_Widgets/Cards/Patient_Card/Patient_BookingCard.dart';
import 'package:homes/Global_Widgets/Scroll_Arrows.dart';
import 'package:homes/Models/BedScreen_Models/BedScreen_Model.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:homes/constants/color_consts.dart';
import 'package:homes/constants/assets_image_constants.dart';
import 'package:homes/theme/base/app_fontsize.dart';
import 'package:homes/View/Bed_Folder/Advance_Bed_Search.dart';
import 'package:homes/View/Bed_Folder/Bed_Screen_helper_Methods.dart';
import 'package:homes/View/Collection_Folder/Collection.dart';
import 'package:homes/View/Due_Folder/Due_Entry.dart';
import 'package:homes/View/IP-Consultation_Folder/ip_consultation_screen.dart';
import 'package:homes/View/IPBilling_Folder/IP_Billing_Screen.dart';
import 'package:homes/View/OP_Billing_Folder/OP_Billing_Screen.dart';
import 'package:provider/provider.dart';

// Color primaryColor = Colors.white;
// Color secondaryColor = Color(0xFF8BC34A);
// Color accentColor = ColorConstants.tileIconColor;
// Color backgroundColor = ColorConstants.appBarColor;

class BedListWidget extends StatefulWidget {
  final BedDataController bedDataController;
  final Function(Bed)? onBedSelected;
  final LoginModel user;
  final String? message;
  final bool? neednavigation;
  final int? preferredtab;
  final bool? admitnow;

  const BedListWidget({
    super.key,
    required this.bedDataController,
    this.onBedSelected,
    required this.user,
    this.message,
    this.neednavigation,
    this.preferredtab,
    this.admitnow,
  });

  @override
  _BedListWidgetState createState() => _BedListWidgetState();
}

class _BedListWidgetState extends State<BedListWidget>
    with SingleTickerProviderStateMixin {
  BedData? _bedData;
  Set<String> _categories = {};
  Set<String> _wards = {};

  String? _selectedCategory;
  String? _selectedWard;
  String _errorMessage = '';
  final String _searchText = '';
  int _latestRequestId = 0;

  bool _isFirstFetch = true;
  bool _isLoading = false;
  bool enableadvancesearch = false;
  bool showblockscreen = false;
  bool showunblockscreen = false;
  bool showPatientInfo = false;
  bool showEntryPass = false;

  late PageController _pageController;
  late ValueNotifier<int> _selectedTabIndexNotifier;
  late TabController _tabController;

  Timer? _debounce;
  Map<String, String> _advancedFilters = {};

  List<Bed> filteredBeds = [];
  final ScrollController categoryScrollController = ScrollController();
  final ScrollController wardScrollController = ScrollController();
  final ScrollController tableScrollController = ScrollController();

  @override
  void initState() {
    super.initState();

    _selectedTabIndexNotifier = ValueNotifier(widget.preferredtab ?? 0);

    // 👇 Set initialIndex to 2 here
    _tabController = TabController(
        length: tabLabels.length,
        vsync: this,
        initialIndex: widget.preferredtab ?? 0)
      ..addListener(_onTabChange);

    _pageController = PageController(
        initialPage: widget.preferredtab ?? 0); // 👈 PageController as well

    if (_isFirstFetch) {
      _fetchData(
          widget.preferredtab ?? 0); // 👈 fetch data for 3rd tab initially
      _isFirstFetch = false;
    }

    final result = updateAvailableRightsCommon(
      ScreenCodes.bedView,
      widget.user,
      patientinfoavailable: showPatientInfo,
      showEntryPass: showEntryPass,
      showBlockScreen: showblockscreen,
      showUnBlockScreen: showunblockscreen,
    );

    setState(() {
      availableRights = result.availableRights;
      showPatientInfo = result.patientinfoavailable ?? false;
      showEntryPass = result.showEntryPass ?? false;
      showblockscreen = result.showBlockScreen ?? false;
      showunblockscreen = result.showUnBlockScreen ?? false;
    });
  }

  //------------------------------------------searcgh function sterts here-----------------------------

  bool applyOperator(String field, String value, String code) {
    final text = field.toLowerCase().trim();
    final search = value.toLowerCase().trim();

    if (search.isEmpty) return true;

    switch (code) {
      case 'E': // Exact
        return text == search;

      case 'M': // middle
        final index = text.indexOf(search);

        return index > 0 && (index + search.length) < text.length;

      case 'ES': // Starts With
        return text.startsWith(search);

      case 'EM': // Ends With
        return text.endsWith(search);

      case 'L': // Like
      default:
        return text.contains(search);
    }
  }

  void _onAdvanceSearchChanged(Map<String, String> filters) {
    _advancedFilters =
        filters; //============> here it contains all searched results

    _applyFilters(); // Trigger filtering
  }

  void _applyFilters() {
    final search = _searchText.toLowerCase().trim();

    final operatorCode = _advancedFilters['filterCode'] ?? 'ES';

    setState(() {
      filteredBeds = _bedData?.data?.data?.where((bed) {
            // ---------------------------
            // MAIN SEARCH (bedNo search)
            // ---------------------------
            final bedNo = bed.bedno?.toLowerCase().trim() ?? '';

            final matchesSearch = search.isEmpty
                ? true
                : applyOperator(bedNo, search, operatorCode);

            // ---------------------------
            // ADVANCED SEARCH
            // ---------------------------
            final matchesAdvanced = _advancedFilters.entries.every((entry) {
              final key = entry.key;
              final value = entry.value.toLowerCase().trim();

              if (value.isEmpty || key == 'filterCode') return true;

              final field = switch (key) {
                'patientNo' => bed.patientno?.toString().toLowerCase(),
                'ward' => bed.wardname?.toLowerCase(),
                'category' => bed.bedcategoryname?.toLowerCase(),
                'bedNo' => bed.bedno?.toLowerCase(),
                'patientName' => bed.patientname?.toLowerCase(),
                'phone' => bed.mobilephoneno?.toLowerCase(),
                'place' => bed.street?.toLowerCase(),
                'doctorName' => bed.doctorname?.toLowerCase(),
                'clinicalUnit' => bed.clinicalunit?.toLowerCase(),
                'houseName' => bed.housename?.toLowerCase(),
                'admitDate' => bed.admitteddate?.toLowerCase(),
                'age' => bed.age?.toString().toLowerCase(),
                _ => '',
              };

              return applyOperator(field ?? '', value, operatorCode);
            });

            // ---------------------------
            // CATEGORY FILTER
            // ---------------------------
            final matchesCategory = _selectedCategory == null ||
                bed.bedcategoryname == _selectedCategory;

            // ---------------------------
            // WARD FILTER
            // ---------------------------
            final matchesWard =
                _selectedWard == null || bed.wardname == _selectedWard;

            return matchesSearch &&
                matchesCategory &&
                matchesWard &&
                matchesAdvanced;
          }).toList() ??
          [];
    });
  }
 
  //----------------------------------------------search function ends here------------------------------

  void _onTabChange() {
    if (_tabController.index != _selectedTabIndexNotifier.value) {
      _selectedTabIndexNotifier.value = _tabController.index;
      _fetchDataDebounced(_tabController.index);
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    _selectedTabIndexNotifier.dispose();
    _pageController.dispose();
    _debounce?.cancel();
    tableScrollController.dispose();

    super.dispose();
  }

  Future<void> _fetchData(int status) async {
    int tabmanipulation;
    if (status == 1) {
      tabmanipulation =
          2; //===================>. use this for changing the tabs
    } else if (status == 2) {
      tabmanipulation = 1;
    } else {
      tabmanipulation = status;
    }

    final int requestId = ++_latestRequestId;

    setState(() {
      _isLoading = true;
      _errorMessage = '';
    });

    try {
      final result = await widget.bedDataController
          .fetchBedData(tabmanipulation.toString(), context);

      if (!mounted || requestId != _latestRequestId) return;

      if (mounted) {
        setState(() {
          _isLoading = false;
          if (result != null) {
            _bedData = result;
            _categories = _bedData!.data?.data
                    ?.map((bed) => bed.bedcategoryname ?? '')
                    .toSet() ??
                {};
            _wards = _bedData!.data?.data
                    ?.map((bed) => bed.wardname ?? '')
                    .toSet() ??
                {};
            filteredBeds = _bedData?.data?.data?.where((bed) {
                  return (_selectedCategory == null ||
                          bed.bedcategoryname == _selectedCategory) &&
                      (_selectedWard == null || bed.wardname == _selectedWard);
                }).toList() ??
                [];
            _updateTabLabelsCount();
          } else {
            _errorMessage = 'Failed to load bed data';
          }
        });
      }
    } catch (e) {
      if (!mounted || requestId != _latestRequestId) return;

      setState(() {
        _isLoading = false;
        _errorMessage = 'An error occurred: $e';
      });
    }
  }

  void _updateTabLabelsCount() {
    final beds = _bedData?.data?.data ?? [];
    tabLabels[0]['count'] = beds.length;
    tabLabels[1]['count'] = beds.where((bed) => bed.bedstatus == 'O').length;
    tabLabels[2]['count'] = beds.where((bed) => bed.bedstatus == 'V').length;
    tabLabels[3]['count'] = beds.where((bed) => bed.bedstatus == 'R').length;
    tabLabels[4]['count'] = beds.where((bed) => bed.bedstatus == 'D').length;
  }

  void _fetchDataDebounced(int status) {
    _debounce?.cancel();
    _debounce =
        Timer(const Duration(milliseconds: 300), () => _fetchData(status));
  }

  void _selectCategory(String category) {
    setState(() =>
        _selectedCategory = _selectedCategory == category ? null : category);
    _applyFilters();
  }

  void _selectWard(String ward) {
    setState(() => _selectedWard = _selectedWard == ward ? null : ward);
    _applyFilters();
  }

  @override
  Widget build(BuildContext context) {
    return EscBackHandler(
      child: Scaffold(
        appBar: CommonAppbar(
          user: widget.user,
          name: widget.user.data?.userdata.username ?? '',
          dept: widget.user.data?.userdata.department ?? '',
          showActions: true,
          showBackButton: true,
          optionCode:ScreenCodes.bedView,
        ),
        body: SafeArea(
          child: RefreshIndicator(
            backgroundColor: Provider.of<ColorNotifier>(context)
                .selectedColor, // Background color of the refresh area
            color: Colors.white,
            onRefresh: () async {
              // Trigger the data refresh by calling _fetchData with the current tab index
              await _fetchData(_tabController.index);
            },
            child: Column(
              children: [
                _buildTabBar(),
                Expanded(
                  child: _isLoading
                      ? const Center(
                          child: CustomProgressIndicator(),
                        )
                      : _errorMessage.isNotEmpty
                          ? Center(
                              child: shownodataimageandmessage(
                                  context,
                                  CommonImages.nomessagefound,
                                  100,
                                  160,
                                  _errorMessage,
                                  false,
                                  '',
                                  Colors.grey),
                            )
                          : _buildTabView(),
                ),
                if (enableadvancesearch == true)
                  Advancebedsearch(
                    goback: (goback) {
                      setState(() {
                        enableadvancesearch = goback;
                      });
                    },
                    onFilterChanged: _onAdvanceSearchChanged,
                  ),
                const SizedBox(
                  height: 12,
                ),
              
              bottomIndicator(context)
              ],
            ),
          ),
        ),
        floatingActionButton: Padding(
                padding:  EdgeInsets.only( bottom: enableadvancesearch ? 120 : 33),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    if(_tabController.index == 0 &&  _bedData != null && _isLoading == false)
                    commonFloatingActionButton(
                      context: context,
                      height: 38,
                      width: 65,
                      herotag: 'List_View',
                      topicon: Icons.hotel,
                      topiconsize: 22,
                      buttonname: 'Bed Search',
                      SizedBoxheight_between_topicon_and_text: 0,
                      buttonTextFontSize: 11,
                      iconsize: 16,
                      buttoncolor: const Color.fromARGB(255, 20, 92, 151),
                      onPressed: () {
                        bedListViewSheet(context ,_bedData);
                      },
                    ),
                  
                  
                  if(!enableadvancesearch)...[
                    const SizedBox(
                      width: 7,
                    ),
                    commonFloatingActionButton(
                      context: context,
                      height: 35,
                      width: 35,
                      herotag: 'Bed_search',
                      topicon: Icons.manage_search,
                      topiconsize: 22,
                      onPressed: () {
                        setState(() {
                          enableadvancesearch = true;
                        });
                      },
                    ),
                  ],
                    const SizedBox(
                      width: 7,
                    ),
                    commonFloatingActionButton(
                      context: context,
                      height: 35,
                      width: 35,
                      herotag: 'Refresh-button',
                      topicon: Icons.refresh,
                      topiconsize: 22,
                      onPressed: () {
                        _fetchData(_tabController.index);
                      },
                    )
                  ],
                ),
              )
            
      ),
    );
  }

  Widget _buildTabBar() {
    return Container(
      color: Colors.white,
      child: SizedBox(
        child: IgnorePointer(
          ignoring: widget.admitnow ?? false,
          child: TabBar(
            tabAlignment: TabAlignment.center,
            isScrollable: true,
            controller: _tabController,
            labelPadding: const EdgeInsets.symmetric(horizontal: 0.1),
            tabs: tabLabels.asMap().entries.map((entry) {
              int idx = entry.key;
              Map<String, dynamic> tab = entry.value;
              return ValueListenableBuilder<int>(
                valueListenable: _selectedTabIndexNotifier,
                builder: (context, selectedIndex, child) {
                  final bool isSelected = selectedIndex == idx;
                  final int count = tab['count'] ?? 0;

                  // ✅ Set width based on count
                  final double tabWidth = count > 9999 ? 150 : 130;
                  return Tab(
                    height: 50,
                    child: Container(
                      width: tabWidth,
                      // do designing here------------------------------------
                      decoration: BoxDecoration(
                        color: isSelected ? Colors.white : Colors.grey.shade200,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const SizedBox(height: 5),
                          tab['Icon'] ?? Icons.bed,
                          const SizedBox(
                            height: 2,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                tab['label'],
                                style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: FontSizes.body(context)),
                              ),
                              const SizedBox(
                                width: 5,
                              ),
                              if (selectedIndex == idx)
                                Flexible(
                                  child: Text(
                                    '${tab['count']}',
                                    style: TextStyle(
                                        overflow: TextOverflow.ellipsis,
                                        color: Colors.black,
                                        fontSize: FontSizes.body(context) - 1,
                                        fontWeight: FontWeight.bold),
                                  ),
                                ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            }).toList(),
            indicatorColor: ColorConstants.tileIconColor,
            labelColor: Colors.black,
            unselectedLabelColor: Colors.blueGrey.shade500,
          ),
        ),
      ),
    );
  }

  Widget _buildTabView() {
    return Column(
      children: [
        const SizedBox(height: 10),
        _buildFilters(),
        Expanded(
            child: buildBedGridView(
                filteredBeds: filteredBeds,
                message: widget.message ?? '',
                onTap: (bed) {
                  widget.onBedSelected?.call(bed);
                  _showBedDetails(bed);
                },
                user: widget.user)),
      ],
    );
  }

  Widget _buildFilters() {
    return Column(
      children: [
        _buildFilterRow('Category', _categories.toList(), _selectedCategory,
            categoryScrollController, _selectCategory),
        _buildFilterRow('Ward', _wards.toList(), _selectedWard,
            wardScrollController, _selectWard),
      ],
    );
  }

  Widget _buildFilterRow(String label, List<String> items, String? selectedItem,
      ScrollController controller, Function(String) onSelect) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 16.0, right: 8.0),
            child: Row(
              children: [
                if (label == 'Category') ...[
                  Icon(
                    Icons.category,
                    size: 20,
                    color: Provider.of<ColorNotifier>(context).selectedColor,
                  ),
                  const SizedBox(
                    width: 2,
                  ),
                ] else ...[
                  Icon(
                    Icons.meeting_room,
                    size: 20,
                    color: Provider.of<ColorNotifier>(context).selectedColor,
                  ),
                  const SizedBox(
                    width: 2,
                  ),
                ],
                Text(
                  label,
                  style: TextStyle(
                      color: ColorConstants.appBarColor,
                      fontWeight: FontWeight.bold,
                      fontSize: FontSizes.body(context)),
                ),
              ],
            ),
          ),
          Expanded(
            child: SizedBox(
              height: 30.0,
              child: Stack(
                children: [
                  ListView.builder(
                    controller: controller,
                    scrollDirection: Axis.horizontal,
                    itemCount: items.length,
                    itemBuilder: (context, index) {
                      final item = items[index];
                      final isSelected = selectedItem == item;
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 2),
                        child: ChoiceChip(
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(0)),
                          label: Text(
                            item,
                            style: TextStyle(
                                fontSize: FontSizes.body(context) - 2),
                          ),
                          selected: isSelected,
                          onSelected: (_) => onSelect(item),
                          selectedColor: Colors.grey[100],
                          backgroundColor:
                              Provider.of<ColorNotifier>(context).selectedColor,
                          labelStyle: TextStyle(
                            color: isSelected ? Colors.black : Colors.white,
                          ),
                        ),
                      );
                    },
                  ),
                  if (!Platform.isAndroid) ...[
                    Positioned(
                      left: -7,
                      bottom: 0,
                      top: 0,
                      child: ScrollArrow(
                        scrollController: controller,
                        isLeft: true,
                        size: 27,
                        arrowColor: Colors.white,
                        backgroundColor:
                            Provider.of<ColorNotifier>(context, listen: false)
                                .selectedColor,
                      ),
                    ),
                    Positioned(
                      right: -7,
                      bottom: 0,
                      top: 0,
                      child: ScrollArrow(
                        scrollController: controller,
                        isLeft: false,
                        size: 27,
                        arrowColor: Colors.white,
                        backgroundColor:
                            Provider.of<ColorNotifier>(context, listen: false)
                                .selectedColor,
                      ),
                    ),
                  ]
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

// Updated _showBedDetails function
  void _showBedDetails(Bed bed) {
    bool isOccupied = false;

    if (bed.bedstatus == 'O' || bed.bedstatus == 'R' || bed.bedstatus == 'D') {
      isOccupied = true;
    } else {
      isOccupied = false;
    }
    final screenHeight = MediaQuery.of(context).size.height;

    // Example: adjust height based on bed status
    final double customHeight =
        (bed.bedstatus == 'O' || bed.bedstatus == 'R' || bed.bedstatus == 'D')
            ? screenHeight * 0.51
            : screenHeight * 0.54;

    CustomBottomSheet.show(
      context: context,
      headerText: 'Bed Details',
      height: customHeight,
      headerIcon: Icons.bed,
      backgroundColor: Colors.grey.shade100,
      builder: (context, scrollController) {
        return SingleChildScrollView(
          controller: scrollController,
          child: Padding(
            padding: const EdgeInsets.only(
              left: 15,
              right: 15,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Divider(
                  thickness: 1,
                  color: Colors.blueGrey.shade200,
                ),

                // Patient Details Section
                if (isOccupied == true) ...[
                  Row(
                    children: [
                      Icon(Icons.hotel,
                          size: 18, color: Colors.blueGrey.shade200),
                      const SizedBox(width: 7),
                      Text(
                        'Patient Information',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: FontSizes.body(context),
                          color: Colors.blueGrey.shade800,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 15),
                  PatientCard(
                    clearDataBeforeNavigatingtoBlock: () {
                      Navigator.pop(context);
                      _fetchData(widget.preferredtab ?? 0);
                    },
                    showendactionpane: (showblockscreen ||
                        showunblockscreen ||
                        (widget.neednavigation ?? false) ||
                        showEntryPass),
                    showblockscreen: showblockscreen,
                    showunblockscreen: showunblockscreen,
                    showPatientBlockScreen:
                        (showblockscreen || showunblockscreen),
                    whichScreen: 'BedView',
                    showBedEntryPass: showEntryPass,
                    goToBookingNotPatientInfo: false,
                    consultationcancellation: false,
                    showleftsideedgecolor: true,
                    enablebookingfrombottomsheet: false,
                    showpatienteditdetails: false,
                    bookdoctorfromanotherscreen: false,
                    showCreditIndicator:
                        false, // change this to show patient history
                    showpatintinfo: showPatientInfo,
                    showstartaction: true,
                    forbedscreensize: false,
                    needelevation: 0.0,
                    borderColor: Colors.blueGrey.shade200,
                    advancesearchslideaction: widget.neednavigation ?? false,
                    showedgecoloronrightside: (showblockscreen ||
                        showunblockscreen ||
                        (widget.neednavigation ?? false) ||
                        showEntryPass),
                    navigatetoscreens: widget.neednavigation ?? false,
                    // for going back to booking or op or ip
                    onslide1: () {
                      if (widget.message == 'Due Entry') {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => DueEntry(
                                      user: widget.user,
                                      availableRights: const [],
                                      patientid: bed.patientno.toString(),
                                    )));
                      } else if (widget.message == 'Due Collection') {
                        // due collection
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => Collection(
                                      user: widget.user,
                                      availableRights: const [],
                                      patientId: bed.patientno.toString(),
                                    )));
                      } else if (widget.message == 'Advance/Refund') {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => AdvanceRefundMainScreen(
                                      user: widget.user,
                                      patientId: bed.patientno.toString(),
                                    )));
                      } else if (widget.message == 'OP Billing') {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ChangeNotifierProvider(
                              create: (_) => BillingState(),
                              child: OPBillingScreen(
                                  user: widget.user,
                                  patientId: bed.patientno.toString()),
                            ),
                          ),
                        );
                      } else if (widget.message == 'IP Billing') {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ChangeNotifierProvider(
                              create: (_) => IPBillingState(),
                              child: IpbillingScreen(
                                  user: widget.user,
                                  patientId: bed.patientno.toString()),
                            ),
                          ),
                        );
                      } else if (widget.message == 'IpConsultation') {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => IpConsultationScreen(
                              user: widget.user,
                              patientID: bed.patientno.toString(),
                              availableRights: const [],
                            ),
                          ),
                        );
                      }
                      // Navigator.pop(context,patientNo);
                    },
                    message: widget.message ?? '',
                    lastvisiteddate: bed.lastvisitdate,
                    image: bed.photourl,
                    user: widget.user,
                    name: bed.patientname,
                    age: bed.age,
                    patientId: bed.patientno.toString(),
                    hopapatint: bed.hopapatient ?? 0,
                    phone: bed.mobilephoneno,
                    dateOfAdmission: bed.admitteddate,
                    houseName: bed.housename,
                    postoffice: bed.postoffice,
                    sex: bed.sex == 'M' ? 'Male' : 'Female',
                    lastvisistconsultantname:
                        bed.lastvisistconsultantname ?? '',
                    concession: bed.concession ?? '',
                    credit: bed.credit ?? '',
                    creditcolor: bed.creditcolor ?? '',
                    concessioncolor: bed.concessioncolor ?? '',
                    admittedstatus: bed.admittedstatus ?? 0,
                    admittedstatuscolor: bed.admittedstatuscolor ?? '',
                    inpatientno: bed.inpatientno ?? 0,
                    mlcstatus: bed.mlcstatus ?? 0,
                    mlcstatuscolor: bed.mlcstatuscolor ?? '',
                    bednumber: bed.bedno ?? '',
                    wardnumber: bed.wardname ?? '',
                    bedCategory: bed.bedcategoryname ?? '',
                    hopapatientblocking: bed.hopapatientBlocking,

                    admittedate: bed.admitteddate,

                    billCategory: bed.billingbedcategoryname,
                    admittedconsultant: bed.doctorname,
                  ),
                ] else ...[
                  if (widget.admitnow == true) ...[
                    const SizedBox(
                      height: 20,
                    ),
                    InkWell(
                      onTap: () {
                        Navigator.pop(context); // Close bottom sheet
                        Navigator.pop(context, bed);
                      },
                      child: Align(
                        alignment: Alignment.center,
                        child: Container(
                          height: 90,
                          width: 200,
                          decoration: BoxDecoration(
                              color: const Color.fromARGB(255, 208, 211, 214),
                              borderRadius: BorderRadius.circular(15)),
                          child: const Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              FaIcon(
                                FontAwesomeIcons.bedPulse,
                                color: Colors.black,
                                size: 22,
                              ),
                              SizedBox(
                                height: 10,
                              ),
                              Text(
                                'Select Bed',
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                        ),
                      ),
                    )
                  ] else ...[
                    Align(
                      alignment: Alignment.center,
                      child: shownodataimageandmessage(
                          context,
                          CommonImages.nomessagefound,
                          80,
                          160,
                          statusfunction(bed.bedstatus ?? ''),
                          false,
                          '',
                          Colors.grey),
                    ),
                  ]
                ],

                const SizedBox(height: 30),

                Row(
                  children: [
                    Icon(Icons.bed, size: 18, color: Colors.blueGrey.shade200),
                    const SizedBox(width: 7),
                    Text(
                      'Bed Information',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: FontSizes.body(context),
                        color: Colors.blueGrey.shade800,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 15),

                // Bed Details Table

                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Table Section
                    SingleChildScrollView(
                      controller: tableScrollController,
                      scrollDirection: Axis.horizontal,
                      child: _buildBorderedTable([
                        [
                          'Bed Number',
                          'Admit Date',
                          'Status',
                          'Ward',
                          'Category',
                          'Block Name'
                        ],
                        [
                          bed.bedno.toString(),
                          formatAdmitDate(bed.admitteddate ?? ''),
                          bed.bedstatus ?? '-',
                          bed.wardname ?? '-',
                          bed.bedcategoryname ?? '-',
                          bed.blockname ?? '_',
                        ],
                      ], highlightStatus: bed.bedstatus),
                    ),

                    // 🔻 Arrow Buttons BELOW the table
                    if (!Platform.isAndroid)
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          ScrollArrow(
                            scrollController: tableScrollController,
                            isLeft: true,
                            size: 27,
                            arrowColor: Colors.white,
                            backgroundColor: Provider.of<ColorNotifier>(context,
                                    listen: false)
                                .selectedColor,
                          ),
                          ScrollArrow(
                            scrollController: tableScrollController,
                            isLeft: false,
                            size: 27,
                            arrowColor: Colors.white,
                            backgroundColor: Provider.of<ColorNotifier>(context,
                                    listen: false)
                                .selectedColor,
                          ),
                        ],
                      ),
                  ],
                )
              ],
            ),
          ),
        );
      },
    );
  }

// Updated _buildBorderedTable widget with dynamic columnWidths and better formatting
  Widget _buildBorderedTable(List<List<String>> dataRows,
      {String? highlightStatus}) {
    int columnCount = dataRows.isNotEmpty ? dataRows[0].length : 0;

    return Table(
      defaultVerticalAlignment: TableCellVerticalAlignment.middle,
      border: TableBorder.all(
        color: Colors.blueGrey.shade200,
        width: 1,
      ),
      // Dynamically assign IntrinsicColumnWidth to each column
      columnWidths: {
        for (var item in List.generate(columnCount, (index) => index))
          item: const IntrinsicColumnWidth()
      },
      children: List.generate(dataRows.length, (rowIndex) {
        final isHeader = rowIndex == 0;

        return TableRow(
          decoration: BoxDecoration(
            color: isHeader ? Colors.grey.shade50 : Colors.white,
          ),
          children: List.generate(columnCount, (colIndex) {
            final value = dataRows[rowIndex][colIndex];
            final isStatusColumn =
                highlightStatus != null && colIndex == 3 && !isHeader;

            return Padding(
              padding: isHeader
                  ? const EdgeInsets.symmetric(vertical: 3, horizontal: 12)
                  : const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
              child: Text(
                value,
                textAlign: TextAlign.center,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontWeight: isHeader ? FontWeight.w500 : FontWeight.bold,
                  fontSize: isHeader
                      ? FontSizes.body(context)
                      : FontSizes.subHeading(context) - 1,
                  color: isHeader
                      ? Colors.blueGrey.shade700
                      : isStatusColumn
                          ? getStatusColor(value)
                          : Colors.black87,
                ),
              ),
            );
          }),
        );
      }),
    );
  }
}
