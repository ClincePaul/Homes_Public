import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:homes/Controllers/Booking_Screen_Controllers/Doctors_DetailScreen_Datetype_controller.dart';
import 'package:homes/Controllers/Booking_Screen_Controllers/Doctors_Details_controller.dart';
import 'package:homes/Global_Widgets/Appbars/CommonAppbar.dart';
import 'package:homes/Global_Widgets/Boxshadow_Container.dart';
import 'package:homes/Global_Widgets/Buttons/floating_action_button/Common_Floatingactionbutton.dart';
import 'package:homes/Global_Widgets/Buttons/Custom_Button.dart';
import 'package:homes/Global_Widgets/Custom_TextFields/Custom_Textfield.dart';
import 'package:homes/Global_Widgets/Cards/Doctor_Card/Doctortile.dart';
import 'package:homes/Global_Widgets/Download_Pdf.dart';
import 'package:homes/Global_Widgets/Nodata_image_showing_widget.dart';
import 'package:homes/Global_Widgets/Tab_bar_widget.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Models/Booking_Screen_Models/Doctor_Details_Screen_DateType_Model.dart';
import 'package:homes/Models/Booking_Screen_Models/Doctor_Details_Screen_FormatType_Model.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:homes/View/appointment_folder/Common_methods.dart';
import 'package:homes/View/appointment_folder/TokenList_&_BookedPatients_Screen/DoctorDetails_helper_Methods.dart';
import 'package:homes/constants/assets_image_constants.dart';
import 'package:homes/constants/color_consts.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/theme/base/app_fontsize.dart';
import 'package:provider/provider.dart';
import 'package:syncfusion_flutter_core/theme.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
import 'package:dropdown_button2/dropdown_button2.dart';

class TokenlistandBookedpatients extends StatefulWidget {
  final DoctorTile Doctortile;
  final LoginModel user;
  final bool workingstatus;
  final bool showPhoneTokensInsteadOfAllTokens;

  const TokenlistandBookedpatients({
    super.key,
    required this.Doctortile,
    required this.user,
    required this.workingstatus,
    required this.showPhoneTokensInsteadOfAllTokens,
  });

  @override
  State<TokenlistandBookedpatients> createState() => _DoctorDetailScreenState();
}

class _DoctorDetailScreenState extends State<TokenlistandBookedpatients>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  Uint8List? tokenListPdf;
  Uint8List? bookedPatientPdf;
  Uint8List? postponereport;

  final TextEditingController _yearController = TextEditingController();
  final TextEditingController _monthController = TextEditingController();

  TextEditingController searchController = TextEditingController();

  String? selectedusername;
  String? selectedtokentype;
  String? selectedclinicalunit;
  String _selectedMonth = 'January';
  String? fromDateStr;
  String? toDateStr;

  List<String> formatOptions = []; // List to store date type options
  List<FormatItem> format = [];
  List<int> formatdatavalue = [];
  List<DateItem> Dateitems = [];
  List<String> dateTypeOptions = []; // List to store date type options
  bool isLoading = true;
  bool showdate = false;
  bool isLoadingformat = true;
  bool dateshow = false;

  late int selectedYear; // Declare here
  int selectedvalue = 0;

  @override
  void initState() {
    super.initState();
  
    _tabController = TabController(length: 2, vsync: this);

    selectedYear = DateTime.tryParse(CoreConsts.currentdate)?.year ??
        DateTime.now().year;
    _fetchDoctorDetails(widget.Doctortile.hosuconsultant.toString());

    _tabController.addListener(() {
      setState(() {});
      if (_tabController.index == 0) {
        _fetchDoctorDetails(widget.Doctortile.hosuconsultant.toString());
      }
    });

    final currentMonthIndex =
        (DateTime.tryParse(CoreConsts.currentdate)?.month ?? 1) - 1;
    _selectedMonth = monthList[currentMonthIndex];

   _yearController.text = (DateTime.tryParse(CoreConsts.currentdate)?.year).toString();

    _fetchDateType();
    _fetchFormateType();
  }

  Future<void> _fetchFormateType() async {
    try {
      // ❌ Wrong: FormateType data = (await Datetype().fetchData()) as FormateType;
      // ✅ Correct:
      FormateType data = await formatetype().fetchData();

      setState(() {
        format = data.data.items;
        formatOptions =
            data.data.items.map((item) => item.displayValue).toList();
        formatdatavalue =
            data.data.items.map((item) => item.dataValue).toList();

        //  formatItems = data.data.items;

        isLoadingformat = false;
      });
    } catch (e) {
      setState(() {
        isLoadingformat = false;
      });
    }
  }

  Future<void> _fetchDateType() async {
    try {
      // Fetch the data from the API
      DataModel data = await Datetype().fetchData();

      // Once the data is fetched, update the state with the options
      setState(() {
        Dateitems = data.data.items;
        dateTypeOptions =
            data.data.items.map((item) => item.displayValue).toList();
        formatdatavalue =
            data.data.items.map((item) => item.dataValue).toList();
        isLoading = false; // Stop loading
      });
    } catch (e) {
      // Handle error if the data fetch fails
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    _yearController.dispose();
    _monthController.dispose();
    searchController.dispose();
    super.dispose();
  }

  Future<void> _fetchDoctorDetails(String consultant) async {
    setState(() {
      isLoading = true; // Show loader
      tokenListPdf = null; // Optional: clear previous data
    });

    final controller = DoctorsDetailsController();
    final int consultantId = int.tryParse(consultant) ?? 0;

    try {
      final result =
          await controller.fetchtokenlistPdfReport(consultantId, context);
      if (!mounted) return;

      setState(() {
        tokenListPdf = result;
      });
    } catch (e) {
      // Optionally handle the error, e.g., show a snackbar
      debugLog('Error fetching token list PDF: $e');
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  Future<void> _onSecondTabSearchPressed(String consultant,
      String _monthController, String _yearController) async {
    final controller = DoctorsDetailsController();
    final int consultantId = int.tryParse(consultant) ?? 0;
    final int? year = int.tryParse(_yearController.trim());
    final String monthText = _monthController.trim().toLowerCase();
    final months = {
      'january': 1,
      'february': 2,
      'march': 3,
      'april': 4,
      'may': 5,
      'june': 6,
      'july': 7,
      'august': 8,
      'september': 9,
      'october': 10,
      'november': 11,
      'december': 12,
    };
    final int? month = months[monthText];
    if (year == null || month == null) {
      // ScaffoldMessenger.of(context).showSnackBar(
      //     const SnackBar(content: Text('Enter valid year and month')));

      if (context.mounted) {
        CoreConsts().showCustomSnackBar(
          leading: FontAwesomeIcons.circleExclamation,
          context: context,
          showCloseIcon: true,
          borderColor: ColorConstants.brightRed,
          message: "missing credentials",
          subMessage: "Year and month fields are required.",
          color: Colors.red,
          duration: 3,
        );
      }

      return;
    }
    bookedPatientPdf = await controller.fetchbiikedpatientReport(
        consultantId, year, month, context);
    if (!mounted) return;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double fontSize = screenWidth < 600 ? 11 : 12;

    return Scaffold(
      backgroundColor: widget.showPhoneTokensInsteadOfAllTokens == true ? const Color.fromARGB(255, 200, 250, 204) : Colors.white,
      appBar: CommonAppbar(
        user: widget.user,
        name: widget.user.data?.userdata.username ?? '',
        dept: widget.user.data?.userdata.department ?? '',
        showActions: true,
        showBackButton: true,
      ),
      body: Column(children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4.0),
          child: AbsorbPointer(
            absorbing: !widget.workingstatus,
            child:  
            DoctorTile(
              ShowTokenhistory: true,
              offtheswipe: false,
              needEndSliding: false,
              fromadvancesearch: false,
              showinvestigationimage: false,
              name: widget.Doctortile.name,
              clinicalUnit: widget.Doctortile.clinicalUnit,
              imageUrl: widget.Doctortile.imageUrl,
              rating: widget.Doctortile.rating,
              opDays: widget.Doctortile.opDays,
              consultationdays: widget.Doctortile.consultationdays,
              patientName: widget.Doctortile.patientName,
              doctor: widget.Doctortile.doctor,
              hosuconsultant: widget.Doctortile.hosuconsultant,
              hopId: widget.Doctortile.hopId,
              date: widget.Doctortile.date,
              user: widget.user,
              isTapable: widget.workingstatus,
              patient: widget.Doctortile.patient,
              experience: widget.Doctortile.experience,
              currenttoken: widget.Doctortile.currenttoken,
              qualification: widget.Doctortile.qualification,
              consultationremarks: widget.Doctortile.consultationremarks,
              displayenglish: widget.Doctortile.displayenglish,
              recentlyvisited: widget.Doctortile.recentlyvisited ?? 0,
              gendergroupname: widget.Doctortile.gendergroupname,
              agecategory: widget.Doctortile.gendergroupname,
              currentTokenColor: widget.Doctortile.currentTokenColor,
              currenttokenStatus: widget.Doctortile.currenttokenStatus,
            ),
          ),
        ),

        const SizedBox(
          height: 5,
        ),
        //TabBarWidget(tabHeight: 50, tabController: _tabController, tabs: _tabs),
        TabBarWidget(
          tabHeight: 43,
          tabController: _tabController,
          tabs: buildTabs(context), // ✅ Use context-aware tabs
        ),

        Expanded(
          child: TabBarView(
            controller: _tabController,
            children: [
              tokenListPdf != null
                  // ? SfPdfViewer.memory(tokenListPdf!)
                  ? customContainerWithNeumorphism(
                      border: Border.all(
                        color: Colors.blueGrey.shade200,
                        width: 1, // or any width you prefer
                      ),
                      height: ResponsiveHeights.height(context),
                      width: 700,
                      child: SfPdfViewerTheme(
                        data: const SfPdfViewerThemeData(
                          backgroundColor:
                              Colors.white, // Set the background color to white
                        ),
                        child: SfPdfViewer.memory(
                          tokenListPdf!,
                        ),
                      ),
                    )
                  : shownodataimageandmessage(
                      context,
                      CommonImages.nomessagefound,
                      100,
                      170,
                      'No token list available yet',
                      false,
                      '',
                      Colors.grey),
              Column(
                key: const ValueKey('1'),
                children: [
                  Padding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 2, vertical: 10),
                    child: Row(
                      children: [
                        const Padding(padding: EdgeInsets.only(left: 5)),
                        Expanded(
                          child: GestureDetector(
                            onTap: () async {
                              final pickedYear =
                                  await showYearPickerCustomSheet(
                                      context, selectedYear);
                              if (pickedYear != null) {
                                setState(() {
                                  selectedYear = pickedYear;
                                  _yearController.text =
                                      selectedYear.toString();
                                });
                              }
                            },
                            child: AbsorbPointer(
                              child: CustomTextField(
                                controller: _yearController,
                                label: 'Year',
                                height: 43,
                                prefixIcon: Icons.calendar_today_outlined,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                       
                        Expanded(
                          child: DropdownButtonFormField2<String>(
                            isExpanded: true,
                            value: _selectedMonth,
                            decoration: InputDecoration(
                              isDense: true,
                              contentPadding: const EdgeInsets.only(
                                top: 1,
                                bottom: 2,
                                left: 3,
                              ), // Adjust content padding
                              labelText: 'Month',

                              prefixIcon: const Padding(
                                // ✅ Remove gap by using Padding for prefixIcon
                                padding: EdgeInsets.only(
                                    right: 0,
                                    left:
                                        0), // No right padding between icon and text
                                child: Icon(
                                  Icons.calendar_month,
                                ),
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(3),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(3),
                                borderSide:
                                    const BorderSide(color: Colors.blue),
                              ),
                            ),
                            items: monthList.map((String month) {
                              return DropdownMenuItem<String>(
                                value: month,
                                child: Align(
                                  alignment: Alignment.centerLeft,
                                  child: Text(
                                    month,
                                    style: TextStyle(
                                      fontSize: fontSize,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              );
                            }).toList(),
                            onChanged: (String? newMonth) {
                              setState(() {
                                _selectedMonth = newMonth!;
                              });
                            },
                            dropdownStyleData: const DropdownStyleData(
                              maxHeight: 280,
                              offset: Offset(0, 0),
                            ),
                            iconStyleData: const IconStyleData(
                              icon:
                                  SizedBox.shrink(), // Hides the dropdown icon
                            ),
                          ),
                        ),
                      
                      
                        const SizedBox(width: 8),
                      ],
                    ),
                  ),
                  Align(
                    alignment: AlignmentGeometry.centerRight,
                    child: Padding(
                      padding: const EdgeInsets.only(right: 10),
                      child: SizedBox(
                        width: 98,
                        child: CustomButton(
                          onPressed: () => _onSecondTabSearchPressed(
                            widget.Doctortile.hosuconsultant.toString(),
                            _selectedMonth,
                            _yearController.text,
                          ),
                          text: 'Search',
                          icon: Icons.send,
                          iconSize: 13,
                          fontSize: fontSize,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(0)),
                          backgroundColor:
                              Provider.of<ColorNotifier>(context, listen: false)
                                  .selectedColor,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                  Expanded(
                    child: bookedPatientPdf != null
                        ? customContainerWithNeumorphism(
                            border: Border.all(
                              color: Colors.blueGrey.shade200,
                              width: 1, // or any width you prefer
                            ),
                            height: ResponsiveHeights.height(context),
                            child: SfPdfViewerTheme(
                                data: const SfPdfViewerThemeData(
                                  backgroundColor: Colors
                                      .white, // Set the background color to white
                                ),
                                child: SfPdfViewer.memory(bookedPatientPdf!)),
                          )
                        : Center(
                            child: SingleChildScrollView(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Center(
                                  child: showemptywidget(
                                      'Find booked patients.',
                                      Icons.group_add,
                                      'Search to view booked patients.'),
                                ),
                              ],
                            ),
                          )),
                  ),
                ],
              ),
            ],
          ),
        ),
      ]),
      floatingActionButton: ((tokenListPdf != null || bookedPatientPdf != null))
          ? commonFloatingActionButton(
              context: context,
              height: 35,
              width: 110,
              herotag: 'download_button',
              buttonname: 'Download',
              icon: Icons.download,
              onPressed: () async {
                if (_tabController.index == 0 && tokenListPdf != null) {
                  await PdfSaver.downloadPdf(
                      tokenListPdf!, "Token_List", context);
                } else if (_tabController.index == 1 &&
                    bookedPatientPdf != null) {
                  await PdfSaver.downloadPdf(
                      bookedPatientPdf!, "Booked_Patients", context);
                }
              },
            )
          : null,
    );
  }
}
