import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:homes/Controllers/Booking_Screen_Controllers/Doctor_List_Controllers.dart';
import 'package:homes/Controllers/Postpone/postpone_calendar_controller.dart';
import 'package:homes/Controllers/Postpone/postpone_save_controller.dart';
import 'package:homes/Controllers/Postpone/postpone_saved_jasprs.dart';
import 'package:homes/Controllers/Postpone/postpone_table_controller.dart';
import 'package:homes/Controllers/Postpone/postpone_tokens_controller.dart';
import 'package:homes/Global_Widgets/Cards/Doctor_Card/Doctortile.dart';
import 'package:homes/Global_Widgets/CustomBottomsheet.dart';
import 'package:homes/Global_Widgets/Custom_TextFields/Advance_Refund_Textfield.dart';
import 'package:homes/Global_Widgets/Date_Pickers/Custom_Datepicker.dart';
import 'package:homes/Global_Widgets/Search_bars/Filter_SearchBar.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Models/Booking_Screen_Models/Doctor_List_Model.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/Models/Postpone/Postpone_Table_Model.dart'
    show PostponeTokenTableModel;
import 'package:homes/Models/Postpone/postponecalendardata.dart';
import 'package:homes/Providers/Starting_Page_Provider.dart';
import 'package:homes/View/appointment_folder/Common_methods.dart';
import 'package:homes/constants/color_consts.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/constants/assets_image_constants.dart';
import 'package:homes/View/Postpone_Folder/Appointment_Postpone/Postpone_Print_Screen.dart';
import 'package:homes/View/Postpone_Folder/Appointment_Postpone/Postpone_Table.dart';
import 'package:homes/View/Postpone_Folder/Appointment_Postpone/postponeCalendar.dart'
    show CustomCalendar;
import 'package:intl/intl.dart';
import 'package:flutter_material_design_icons/flutter_material_design_icons.dart';
import 'package:provider/provider.dart';


class postponsewidget extends StatefulWidget {
  final LoginModel user;
  final bool showpatintinfo;
  final bool showpatienthistory;
  const postponsewidget(
      {super.key,
      required this.user,
      required this.showpatintinfo,
      required this.showpatienthistory});

  @override
  State<postponsewidget> createState() => postponsewidgetState();
}

class postponsewidgetState extends State<postponsewidget> {
  DoctorsList? doctorslist;
  final TextEditingController doctorController = TextEditingController();

  final doctorlistcontroller = DoctorListController();
  final ScrollController _scrollController = ScrollController();
  final GlobalKey<PostponeTokenTableState> tableKey = GlobalKey();
  int hosuconsultant = 0;
  int _focusedYear = DateTime.tryParse(CoreConsts.currentdate)!.year;
  int _focusedMonth = DateTime.tryParse(CoreConsts.currentdate)!.month;
  int sectiondata = 0;
  int finanacialyeardata = 0;
  bool _isUpdatingTokens = false; // prevents duplicate/re-entrant updates

  DateTime? selecteddate;
  DateTime? selectedDateForFetchingTokens;
  DateTime? globalDateForPostponding;
  dynamic selcteddata;

  Postponecalendardata? _calendarData;
  List<PostponeTokenTableModel>? tokens;

  TextEditingController _fulldatechangeController = TextEditingController();

   @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    sectiondata =
        context.watch<startingpageprovider>().selectedsection!.toInt();
    finanacialyeardata =
        context.watch<startingpageprovider>().selectedfinancialyear!.toInt();
  }

@override
void dispose() {
  doctorController.dispose();
  _fulldatechangeController.dispose();
  _scrollController.dispose();
  super.dispose();
}

  Future<void> _fetchCalendarData(
      int hosuconsultant, int year, int month) async {
    try {
      final data = await PostponeCalendar()
          .fetchCalendarData(context, hosuconsultant, year, month);
      setState(() {
        _calendarData = data;
      });
    } catch (e) {
      //
    }
  }

  Future<void> fetchAndPrintPostponeTokens(
      int hosuconsultant,
      String selecteDdate,
      String tokenType,
      String selectedDateForFetchingTokens) async {
    try {
      tokens = await ApiService.fetchPostponeData(context, hosuconsultant,
          selecteDdate, tokenType, selectedDateForFetchingTokens,sectiondata,);
      setState(() {});
      if (tokens != null && tokens!.isNotEmpty) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          _scrollController.animateTo(
            _scrollController.position.maxScrollExtent,
            duration: const Duration(milliseconds: 500),
            curve: Curves.easeOut,
          );
        });
      }
    } catch (e) {
      //
    }
  }

  Future<void> fetchPostponeTokens(
      int hosuconsultant,
      String selectedDate,
      String selectedDateForFetchingTokens,
      String tokenType,
      String tokencolor,
      int index,
      bool showdialogue,
      int endCode) async {
    try {
      final fetchedTokens =
          await PostpondingTokensController.fetchPostpondingTokens(
              context,
              hosuconsultant,
              selectedDate,
              selectedDateForFetchingTokens,
              tokenType,
              endCode,
              sectiondata,
              );

      if (fetchedTokens != null && fetchedTokens.isNotEmpty) {
        tableKey.currentState?.updateFetchedTokens(
            fetchedTokens, tokencolor, index, showdialogue);
      } else {
        tableKey.currentState
            ?.updateFetchedTokens([], tokencolor, index, showdialogue);
        if (context.mounted) {
          CoreConsts().showCustomSnackBar(
            leading: MdiIcons.cardMultiple,
            context: context,
            showCloseIcon: true,
            borderColor: ColorConstants.brightRed,
            message: 'No Tokens',
            subMessage: "No tokens found for the selected date.",
            color: Colors.red,
            duration: 3,
          );
        }
      }
    } catch (e) {
      debugLog('Error fetching data: $e');
    }
  }

  void removePreviousDatas() {
    selecteddate = null;
    selectedDateForFetchingTokens = null;
    selcteddata = null; // reset selected data
    tokens = null;
  }

  void _onDateChanged(DateTime date) {
    setState(() {
      // Add one day to the selected date
      DateTime dayAfterSelectedDate = date.add(const Duration(days: 1));

      // Format date as dd/MM/yyyy
      String nextDateString =
          DateFormat('dd/MM/yyyy').format(dayAfterSelectedDate);

      // Update the TextField controller
      _fulldatechangeController.text = nextDateString;
    });
  }

  Future<void> _loadDoctorList() async {
    final result = await doctorlistcontroller.doctorCards();
    if (result != null && result.data.allDoctorList.isNotEmpty) {
      setState(() {
        doctorslist = result;
      });
    } else {}
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      controller: _scrollController,
      scrollDirection: Axis.vertical,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(right: 10, top: 5),
            child: SizedBox(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  RefNumberTextField(
                    onChanged: (_) {
                      if (doctorController.text.isEmpty) {
                        setState(() {
                          doctorController.text = '';

                          removePreviousDatas();

                          _fulldatechangeController.text = '';
                        });
                      }
                    },
                    height: 33,
                    isEditable: true,
                    enableTap: true,
                    prefixIcon: FontAwesomeIcons.userDoctor,
                    size: 16,
                    controller: doctorController,
                    inputFormatters: [
                      FilteringTextInputFormatter.deny(RegExp(r'.*')),
                    ],
                    onTap: () async {
                      await _loadDoctorList();
                      if (doctorslist != null) {
                        _Opendoctorsbottomsheet(doctorslist!);
                      } else {}
                    },
                    hintText: 'Choose Consultant', // Pass custom hint text
                    hintStyle: const TextStyle(fontSize: 11),
                    textStyle: const TextStyle(
                        fontSize: 12, fontWeight: FontWeight.bold),
                    labelText: 'Consultant:',
                    labelStyle: TextStyle(
                      fontWeight: FontWeight.bold, // Customize weight
                      fontSize: 10, // Customize font size
                      color: Colors.blueGrey[800], // Customize color
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (doctorController.text.isNotEmpty) ...[
            CustomCalendar(
              calendarData: _calendarData,
              focusedYear: _focusedYear, // Pass parent-controlled year
              focusedMonth: _focusedMonth, // Pass parent-controlled month
              fetchCalendarData: () {
                // For initial load (when doctor is selected)
                _fetchCalendarData(hosuconsultant, _focusedYear, _focusedMonth);
              },
              onMonthChanged: (year, month) {
                // Update parent state and fetch new month data
                setState(() {
                  _focusedYear = year;
                  _focusedMonth = month;
                  removePreviousDatas();
                });

                _fetchCalendarData(hosuconsultant, year, month);
              },
              onDaySelected: (date, dayData) {
                setState(() {
                  selecteddate = date;
                  selectedDateForFetchingTokens =
                      date; //this is for fetching pending tokens from the table
                  selcteddata = dayData;
                  tokens = null;
                });
              },
            ),
           
            if (selcteddata != null && selecteddate != null) ...[
              const SizedBox(height: 6),
              SizedBox(
                height: 60, // fixed height for row
                child: Row(
                  crossAxisAlignment:
                      CrossAxisAlignment.center, // vertically center items
                  children: [
                    // Scrollable container list
                    Expanded(
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: selcteddata!.data!.map<Widget>((d) {
                            final color = Color(
                                int.parse(d.color!.replaceFirst('#', '0xff')));

                            return InkWell(
                              onTap: (d.key == 'TOTAL')
                                  ? () {}
                                  : () {
                                      _onDateChanged(selecteddate!);

                                      tableKey.currentState?.clearAll();
                                      fetchAndPrintPostponeTokens(
                                          hosuconsultant,
                                          selecteddate.toString(),
                                          d.bookingtype,
                                          '');
                                    },
                              child: Container(
                                // Added height constraint
                                constraints: const BoxConstraints(
                                  minHeight: 30, // minimum height
                                  maxHeight:
                                      45, // maximum height to prevent huge size
                                ),
                                margin:
                                    const EdgeInsets.symmetric(horizontal: 3),
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 4, vertical: 2),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  border: Border.all(width: 1, color: color),
                                  borderRadius: BorderRadius.circular(3),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment: CrossAxisAlignment
                                      .start, // center vertically
                                  children: [
                                    Icon(MdiIcons.cardMultiple,
                                        color: color, size: 14),
                                    const SizedBox(width: 4),
                                    Column(
                                      mainAxisSize: MainAxisSize.min,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          '${d.value}',
                                          style: TextStyle(
                                            color: color,
                                            fontWeight: FontWeight.w700,
                                            fontSize:
                                                14, // reduce font size a bit
                                          ),
                                        ),
                                        SizedBox(
                                          width: 54,
                                          child: Text(
                                            '${d.key ?? ''}',
                                            style: TextStyle(
                                              color: color,
                                              fontWeight: FontWeight.bold,
                                              fontSize: 9, // reduce font size
                                            ),
                                            overflow: TextOverflow.ellipsis,
                                            maxLines: 1,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                      ),
                    ),

                    // RefNumberTextField fixed at center right
                    if (tokens != null && tokens!.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(right: 4),
                        child: Align(
                          alignment: AlignmentGeometry.bottomRight,
                          child: SizedBox(
                            width: 150,
                            child: Row(
                              children: [
                                RefNumberTextField(
                                  height: 33,
                                  isEditable: true,
                                  enableTap: true,
                                  prefixIcon: FontAwesomeIcons.calendarDays,
                                  size: 16,
                                  controller: _fulldatechangeController,
                                  inputFormatters: [
                                    TextInputFormatter.withFunction(
                                        (oldValue, newValue) {
                                      // If the new value is shorter than the old value, block it (prevents backspace/delete)
                                      if (newValue.text.length <
                                          oldValue.text.length) {
                                        return oldValue; // ignore deletion
                                      }
                                      return newValue; // allow addition
                                    }),
                                  ],

                                  onTap: () async {
                                    final currentDate =
                                        DateTime.parse(CoreConsts.currentdate);

                                    final today = DateTime(currentDate.year,
                                        currentDate.month, currentDate.day);
                                    final tomorrow =
                                        today.add(const Duration(days: 1));

                                    final lastDate = DateTime(
                                        currentDate.year + 200,
                                        currentDate.month,
                                        currentDate.day);

                                    final picked = await showCustomDatePicker(
                                      context,
                                      initialDate: tomorrow,
                                      firstDate: today,
                                      lastDate: lastDate,
                                    );

                                    if (picked != null) {
                                      // Format the selected date
                                      final formattedDate =
                                          DateFormat('dd/MM/yyyy')
                                              .format(picked);

                                      setState(() {
                                        globalDateForPostponding = DateTime(
                                            picked.year,
                                            picked.month,
                                            picked.day);
                                        _fulldatechangeController.text =
                                            formattedDate;
                                      });

                                      // Prevent duplicate API calls
                                      if (_isUpdatingTokens) {
                                       
                                        return;
                                      }

                                      _isUpdatingTokens = true;

                                      try {
                                        if (tokens != null &&
                                            tokens!.isNotEmpty) {
                                         

                                          // Use the first token type (you can adjust logic if needed)
                                          final tokenType =
                                              tokens![0].bookingTypes;

                                          // Single API call
                                          await fetchAndPrintPostponeTokens(
                                            hosuconsultant,
                                            picked.toString(),
                                            tokenType,
                                            selectedDateForFetchingTokens
                                                .toString(),
                                          );

                                          // Force rebuild table
                                          setState(() {});
                                        } 
                                      } catch (e) {
                                        debugLog(
                                            "❌ Error fetching tokens: $e");
                                      } finally {
                                        _isUpdatingTokens = false;
                                      }
                                    }
                                  },

                                  hintText:
                                      'Choose Date', // Pass custom hint text
                                  hintStyle: const TextStyle(fontSize: 11),
                                  textStyle: const TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black),
                                  labelText: 'Postponed Date:',
                                  labelStyle: const TextStyle(
                                    fontWeight:
                                        FontWeight.w500, // Customize weight
                                    fontSize: 9, // Customize font size
                                    color: Colors.black, // Customize color
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          
          
            if (tokens != null && tokens!.isNotEmpty) ...[
              PostponeTokenTable(
                showpatienthistory: widget.showpatienthistory,
                showpatientinfo: widget.showpatintinfo,
                key: tableKey,
                tokens: tokens!,
                user: widget.user,
                globalPostponedDate: globalDateForPostponding,
                onButtonPressed: (token) {},
                onDateSelected: (selectedDate, index, tokentype, tokencolor,
                    showdialogue) async {
                  await fetchPostponeTokens(
                      hosuconsultant,
                      selectedDate.toString(),
                      selectedDateForFetchingTokens.toString(),
                      tokentype,
                      tokencolor,
                      index,
                      showdialogue,
                      1);
                },
              ),
            ],
            const SizedBox(height: 20),
          ] else ...[
            SizedBox(
              height: MediaQuery.of(context).size.height * 0.6,
              child: Center(
                child: showemptywidget(
                  'Choose a Consultant.',
                  FontAwesomeIcons.userDoctor,
                  'Kindly choose a consultant to begin.',
                ),
              ),
            ),
          ]
        ],
      ),
    );
  }

  void _Opendoctorsbottomsheet(DoctorsList doctorslist) {
    final FocusNode _filterdoctorsfocusnode = FocusNode();
    final TextEditingController searchController = TextEditingController();
    String searchQuery = '';

    CustomBottomSheet.show(
      backgroundColor: Colors.white,
      context: context,
      headerIcon: FontAwesomeIcons.userDoctor,
      headerText: 'Consultant List',
      builder: (BuildContext context, ScrollController scrollController) {
        // Auto-focus search field
        Future.microtask(() {
          if (mounted)
            FocusScope.of(context).requestFocus(_filterdoctorsfocusnode);
        });

        return StatefulBuilder(
          builder: (context, setModalState) {
            final String query = searchQuery.toLowerCase().trim();
            final List<Doctor> allDoctors = doctorslist.data.allDoctorList;

            final List<Doctor> filteredDoctors = allDoctors.where((doctor) {
              final name = doctor.username.toLowerCase();
              final hosuconsultant = doctor.hosuconsultant.toString();
              return name.contains(query) || hosuconsultant == query;
            }).toList();

            return Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewInsets.bottom,
                left: 6,
                right: 6,
                top: 0,
              ),
              child: Column(
                children: [
                  // Search bar
                  SearchBarWidget(
                    width: double.infinity,
                    hintText: "Search doctor...",
                    onTapOutside: (_) => FocusScope.of(context).unfocus(),
                    popUpMenu: () => null,
                    needPopUp: false,
                    needOnChanged: true,
                    needController: false,
                    externalfocusnode: _filterdoctorsfocusnode,
                    externalController: searchController,
                    onChanged: (value) {
                      setModalState(() {
                        searchQuery = value; // update search query
                      });
                    },
                  ),
                  const SizedBox(height: 8),

                  // Doctor list
                  Expanded(
                    child: filteredDoctors.isEmpty
                        ? Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Image.asset(
                                CommonImages.nomessagefound,
                                height: 100,
                                width: 180,
                              ),
                              const Text(
                                'No Results Found !!',
                                style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.grey),
                              ),
                            ],
                          )
                        : ListView.builder(
                            controller: scrollController,
                            itemCount: filteredDoctors.length,
                            itemBuilder: (context, index) {
                              final doctor = filteredDoctors[index];

                              return GestureDetector(
                                  onTap: () {
                                    Navigator.pop(context);

                                    // Only clear data if doctor actually changed
                                    if (doctorController.text !=
                                        doctor.username) {
                                      setState(() {
                                        doctorController.text = doctor.username;
                                        selecteddate = null;
                                        selcteddata = null;
                                        tokens = null;

                                        hosuconsultant = doctor.hosuconsultant;
                                        _fetchCalendarData(hosuconsultant,
                                            _focusedYear, _focusedMonth);
                                      });
                                    }
                                  },
                                  child: DoctorTile(
                                    ShowTokenhistory: false,
                                    needEndSliding: false,
                                    fromadvancesearch: false,
                                    showinvestigationimage: false,
                                    experience: doctor.experience ?? '',
                                    displayenglish:
                                        doctor.displayenglish,
                                    consultationremarks:
                                        doctor.consultationremarks,
                                    hosuconsultant: doctor.hosuconsultant,
                                    name: doctor.username,
                                    clinicalUnit: doctor.clinicalunit,
                                    currenttoken: doctor.currenttoken,
                                    qualification: doctor.qualification,
                                    recentlyvisited: doctor.recentlyvisited,
                                    gendergroupname: doctor.gendergroupname ?? '',
                                    agecategory: doctor.agecategory ?? '',
                                    user: widget.user,
                                    opDays: doctor.opdays
                                        .map((d) => d.day)
                                        .toList(),
                                    consultationdays: doctor.consultationdays
                                        .map((d) => d.day)
                                        .toList(),

                                    rating: doctor.reviewstar
                                            .toDouble()
                                            .toString(),
                                    imageUrl: doctor.imageurl,
                                    patientName: '',
                                    // doctor: doctor,
                                    leavemessage: doctor.leavemessage ?? '',
                                    leavestatus: doctor.leavestatus ?? false,
                                    formerpatient: false,
                                    offtheswipe: true,
                                    currentTokenColor: doctor.currentTokenColor ?? '',
                                    currenttokenStatus: doctor.currentTokenStatus ?? '',
                                  ));
                            },
                          ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  void savePostponeData() async {
    if (tableKey.currentState == null) {
      if (context.mounted) {
        CoreConsts().showCustomSnackBar(
          context: context,
          showCloseIcon: true,
          borderColor: ColorConstants.brightOrange2,
          message: "Table Not Ready",
          subMessage: "Click on the token to display the table.",
          color: Colors.orange.shade600,
          duration: 3,
        );
      }
      return;
    }

    final postponeData = tableKey.currentState!.getPostponeData();

    if (postponeData.isEmpty) {
      if (context.mounted) {
        CoreConsts().showCustomSnackBar(
          context: context,
          showCloseIcon: true,
          borderColor: ColorConstants.brightOrange2,
          message: "No Rows Enabled",
          subMessage:
              "Please enable at least one postponed token row before saving.",
          color: Colors.orange.shade600,
          duration: 3,
        );
      }
      return;
    }

    // ---------- CALL CONTROLLER ----------
    final controller = PostponeSaveController();

    final response = await controller.postponeSaving(
        context: context,
        hosuconsultant: hosuconsultant,
        suuser: widget.user.data?.userdata.suuser ?? 0,
        postponeData: postponeData);


    // ---------- HANDLE API RESPONSE ----------

    if (response != null) {
      final String? jasperLink1 =
          response["response"]?["receipt1"]?[0]?["filelink"];
      final String? jasperLink2 =
          response["response"]?["receipt2"]?[0]?["filelink2"];

      Uint8List? pdfData1;
      Uint8List? pdfData2;

      // ------- Fetch PDF 1 --------
      if (jasperLink1 != null && jasperLink1.isNotEmpty) {
        pdfData1 = await fetchPostponeReceipts(context, jasperLink1);
      }

      // ------- Fetch PDF 2 --------
      if (jasperLink2 != null && jasperLink2.isNotEmpty) {
        pdfData2 = await fetchPostponeReceipts(context, jasperLink2);
      }

      if ((pdfData1 != null && pdfData1.isNotEmpty) ||
          (pdfData2 != null && pdfData2.isNotEmpty)) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => PostponePrintScreen(
              user: widget.user,
              jasper1: pdfData1,
              jasper2: pdfData2,
              iamFromIndPostponeScreen: false,
            ),
          ),
        );
      } 

      // SUCCESS SNACKBAR
      if (context.mounted) {
        CoreConsts().showCustomSnackBar(
          context: context,
          showCloseIcon: true,
          borderColor: Colors.green,
          message: "Successfully Saved",
          subMessage: "Postponed tokens saved successfully.",
          color: Colors.green.shade600,
          duration: 3,
        );
      }

      // Refresh UI only after success
      setState(() {
        selcteddata = null;
        tokens = null;
        selecteddate = null;
        selectedDateForFetchingTokens = null;
      });

      // _fetchCalendarData(hosuconsultant, _focusedYear, _focusedMonth);
    } else {
      // FAILURE → controller already shows snackbar
      setState(() {
        selcteddata = null;
        tokens = null;
        selecteddate = null;
        selectedDateForFetchingTokens = null;
      });
    }
  }

}
