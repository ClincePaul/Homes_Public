import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:homes/Controllers/Booking_Screen_Controllers/Doctors_DetailScreen_Datetype_controller.dart';
import 'package:homes/Controllers/Booking_Screen_Controllers/Doctors_Details_controller.dart';
import 'package:homes/Global_Widgets/CircularProgressindicators/Square_Shape_Bubble.dart';
import 'package:homes/Global_Widgets/CustomBottomsheet.dart'
    show CustomBottomSheet;
import 'package:homes/Global_Widgets/Custom_TextFields/Custom_Textfield.dart';
import 'package:homes/Global_Widgets/OPIP_Common_widgets/OPIP_Common_Footer_Indicator.dart';
import 'package:homes/Global_Widgets/OP_Billing_States/Choice_Chip_State.dart';
import 'package:homes/Models/Booking_Screen_Models/Doctor_Detail_Screen_ClinicalUnit_Model.dart';
import 'package:homes/Models/Booking_Screen_Models/Doctor_Detail_Screen_Consultant_Model.dart';
import 'package:homes/Models/Booking_Screen_Models/Doctor_Detail_Screen_Token_Model.dart';
import 'package:homes/Models/Booking_Screen_Models/Doctor_Detail_Screen_User_Model.dart';
import 'package:homes/Models/Booking_Screen_Models/Doctor_Details_Screen_DateType_Model.dart';
import 'package:homes/Models/Booking_Screen_Models/Doctor_Details_Screen_FormatType_Model.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/View/appointment_folder/Common_methods.dart';
import 'package:homes/View/appointment_folder/TokenList_&_BookedPatients_Screen/DoctorDetails_helper_Methods.dart';
import 'package:homes/theme/base/app_fontsize.dart';
import 'package:homes/utils/input_formaters/digit_only_formater.dart';
import 'package:provider/provider.dart';
import 'package:syncfusion_flutter_core/theme.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

class Summaryscreen extends StatefulWidget {
  final LoginModel user;
  const Summaryscreen({super.key, required this.user});

  @override
  State<Summaryscreen> createState() => postponseSummarywidgetState();
}

class postponseSummarywidgetState extends State<Summaryscreen> {
  final TextEditingController formatController = TextEditingController();
  final TextEditingController dateTypeController = TextEditingController();
  final TextEditingController consultantController = TextEditingController();
  final TextEditingController userController = TextEditingController();
  final TextEditingController tokenTypeController = TextEditingController();
  final TextEditingController clinicalUnitController = TextEditingController();
  final TextEditingController patientIDController = TextEditingController();
  final TextEditingController tokenNoController = TextEditingController();
  TextEditingController searchController = TextEditingController();

  String? _selectedConsultantName;
  String? selectedusername;
  String? selectedtokentype;
  String? selectedclinicalunit;

  bool showdate = false;
  int selectedvalue = 0;
  bool isLoadingformat = true;
  bool isLoading = true;

  DateItem? _selectedDateItem;
  FormatItem? _selectedform;

  List<FormatItem> format = [];
  List<DateItem> Dateitems = [];
  List<String> formatOptions = []; // List to store date type options
  List<int> formatdatavalue = [];
  List<String> dateTypeOptions = []; // List to store date type options

  @override
  void initState() {
    super.initState();
    _fetchDateType();
    _fetchFormateType();
  }

@override
void dispose() {
  formatController.dispose();
  dateTypeController.dispose();
  consultantController.dispose();
  userController.dispose();
  tokenTypeController.dispose();
  clinicalUnitController.dispose();
  patientIDController.dispose();
  tokenNoController.dispose();
  searchController.dispose();

  super.dispose();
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
      if (!mounted) return;
      setState(() {
        isLoadingformat = false;
      });
    }
  }

  Future<void> _fetchDateType() async {
    try {
      // Fetch data from the API
      DataModel data = await Datetype().fetchData();

      // Only update the UI if the widget is still mounted
      if (!mounted) return;

      setState(() {
        Dateitems = data.data.items;
        dateTypeOptions =
            data.data.items.map((item) => item.displayValue).toList();
        formatdatavalue =
            data.data.items.map((item) => item.dataValue).toList();
        isLoading = false;
      });
    } catch (e) {
      // Check again before calling setState
      if (!mounted) return;
      setState(() {
        isLoading = false;
      });
    }
  }


  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double fontSize = screenWidth < 600 ? 11 : 12;

    return SingleChildScrollView(
      scrollDirection: Axis.vertical,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 7, top: 5),
            child: Row(
              children: [
                Text(
                  'Postpone Details',
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: FontSizes.subHeading(context) - 1,
                      color: Colors.blueGrey.shade800),
                ),
                const Spacer(),
                if (showdate == true) ...[
                  Text(
                    'From :$fromDateStr',
                    style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: FontSizes.body(context) - 1,
                        color: Colors.blueGrey.shade800),
                  ),
                  const SizedBox(
                    width: 7,
                  ),
                  Text(
                    'To :$toDateStr',
                    style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: FontSizes.body(context) - 1,
                        color: Colors.blueGrey.shade800),
                  ),
                  const SizedBox(
                    width: 4,
                  )
                ]
              ],
            ),
          ),
          const SizedBox(height: 8),

          ChoiceChipSelector(
            onIndexChanged: (index) {
              setState(() {
                selectedvalue = index;
              });
            },
            onDateSelected: (from, to) {
              setState(() {
                fromDateStr = from;
                toDateStr = to;
                showdate = from != null && to != null;
              });
            },
          ),

          Divider(
            color: Colors.blueGrey.shade200,
          ),

          const SizedBox(height: 8),
          // First Row
          Row(
            children: [
              const Padding(
                  padding: EdgeInsets.only(
                left: 7,
              )),
              Expanded(
                  child: isLoadingformat
                      ? const Center(child: CustomProgressIndicator())
                      : _buildDropdown(context)),
              const SizedBox(
                width: 8,
              ),
              Expanded(
                  child: isLoading
                      ? const Center(child: CustomProgressIndicator())
                      : _buildDropdown2(context)),
              const SizedBox(width: 7),
            ],
          ),

          const SizedBox(height: 14),

          // Second Row
          Row(
            children: [
              const Padding(
                  padding: EdgeInsets.only(
                left: 7,
              )),
              Expanded(
                child: CustomTextField(
                  controller: consultantController,
                  label: 'Consultant', // 👈 shows display value
                  labelfontsize: fontSize.toInt(),
                  height: 39,
                  readOnly: true,
                  onTap: () {
                    Openbottomsheet<Consultants>(
                      context: context,
                      title: 'Consultants',
                      icon: FontAwesomeIcons.userDoctor,
                      future: ConsultantsService().fetchConsultants(),
                      getItems: (Consultants data) => data.data.items,
                      getDisplayValue: (item) =>
                          item.displayValue?.toString() ??
                          '', // Ensure it's a string
                      getDatavalue: (item) =>
                          item.dataValue?.toString() ??
                          '', // Ensure it's a string
                      onItemTap: (item) {
                        // Save real value (as string)
                        consultantController.text =
                            item.displayValue?.toString() ??
                                ''; // Convert to string

                        setState(() {
                          _selectedConsultantName =
                              item.dataValue?.toString() ??
                                  ''; // Convert to string

                          // Show label
                        });
                      },
                    );
                  },
                  prefixIcon: FontAwesomeIcons.userDoctor,
                  iconsize: 18,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: CustomTextField(
                  controller: userController,
                  label: 'User',
                  labelfontsize: fontSize.toInt(),
                  height: 38,
                  readOnly: true,
                  onTap: () {
                    Openbottomsheet<Users>(
                      context: context,
                      title: 'Users',
                      icon: Icons.person_add,
                      future: UsersService().fetchUsers(),
                      getItems: (Users data) => data.data.items,
                      getDisplayValue: (item) =>
                          item.displayValue?.toString() ?? '',
                      getDatavalue: (item) => item.dataValue?.toString() ?? '',
                      onItemTap: (item) {
                        // userController.text = item.displayValue;
                        userController.text = item.displayValue?.toString() ??
                            ''; // ✅ Save real value

                        setState(() {
                          selectedusername = item.dataValue?.toString() ?? '';

                          // ✅ Show label
                        });
                      },
                    );
                  },
                  prefixIcon: Icons.person_add,
                  iconsize: 18,
                ),
              ),
              const SizedBox(width: 8),
            ],
          ),

          const SizedBox(height: 14),

          // Third Row

          Row(
            children: [
              const Padding(
                  padding: EdgeInsets.only(
                left: 7,
              )),
              Expanded(
                child: CustomTextField(
                  controller: tokenTypeController,
                  label: 'Token Type', // Static label
                  labelfontsize: fontSize.toInt(),
                  height: 38,
                  readOnly: true,
                  onTap: () {
                    Openbottomsheet<Token>(
                      context: context,
                      title: 'Token Types',
                      icon: Icons.generating_tokens, // Appropriate icon
                      future: DoctorDetailTokenService().fetchTokendetails(),
                      getItems: (Token data) => data.data.items,
                      getDisplayValue: (item) =>
                          item.displayValue?.toString() ?? '',
                      getDatavalue: (item) => item.dataValue?.toString() ?? '',
                      onItemTap: (item) {
                        // Store the displayValue in the controller (for showing)
                        tokenTypeController.text =
                            item.displayValue?.toString() ?? '';

                        // Store the dataValue in selectedtokentype (for backend)
                        setState(() {
                          selectedtokentype = item.dataValue?.toString() ?? '';
                        });
                      },
                    );
                  },
                  prefixIcon: Icons.generating_tokens, // Optional prefix icon
                  iconsize: 18,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: CustomTextField(
                  controller: clinicalUnitController,
                  label:
                      'Clinical Unit', // Fixed label from 'User' to 'Token Type'
                  labelfontsize: fontSize.toInt(),
                  height: 38,
                  readOnly: true,
                  onTap: () {
                    Openbottomsheet<Clinicalunits>(
                      // Use the correct type here
                      context: context,
                      title: 'Clinical Units',
                      icon: Icons
                          .medical_services, // More appropriate icon for clinical unit
                      future: ClinicalunitService()
                          .fetchClinicalunits(), // Correct service call
                      getItems: (Clinicalunits data) =>
                          data.data.items, // Correct data extraction
                      getDisplayValue: (item) =>
                          item.displayValue?.toString() ??
                          '', // Correct display value
                      getDatavalue: (item) => item.dataValue?.toString() ?? '',
                      onItemTap: (item) {
                        // clinicalUnitController.text = item
                        //     .displayValue; // Set selected value in the controller

                        clinicalUnitController.text =
                            item.displayValue?.toString() ?? '';

                        // Store the dataValue in selectedtokentype (for backend)
                        setState(() {
                          selectedclinicalunit =
                              item.dataValue?.toString() ?? '';
                        });
                      },
                    );
                  },
                  prefixIcon: FontAwesomeIcons.ticket, // Optional
                  iconsize: 18,
                ),
              ),
              const SizedBox(
                width: 8,
              )
            ],
          ),
          const SizedBox(height: 14),

          Row(
            children: [
              const Padding(
                padding: EdgeInsets.only(left: 7),
              ),
              Expanded(
                  child: CustomTextField(
                      controller: patientIDController,
                      label: 'Patient ID',
                      height: 38,
                      prefixIcon: Icons.assignment_ind,
                      labelfontsize: fontSize.toInt(),
                      inputFormatters: [
                      OnlyDigitsFormatter(),
                  ])),
              const SizedBox(width: 8),
              Expanded(
                  child: CustomTextField(
                controller: tokenNoController,
                label: 'Token No',
                height: 38,
                prefixIcon: Icons.edit_square,
                labelfontsize: fontSize.toInt(),
                inputFormatters: [
                  OnlyDigitsFormatter(),
                ],
              )),
              const SizedBox(width: 7),
            ],
          ),

         
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildDropdown(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;

    // Set the font size based on the screen width
    double fontSize = screenWidth < 600 ? 11 : 12;
    return DropdownButtonFormField2<FormatItem>(
      isExpanded: true,
      value: _selectedform,
      decoration: InputDecoration(
        isDense: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.only(
          top: 1,
          bottom: 2,
          left: 3,
        ),
        labelText: 'Format',
        labelStyle: TextStyle(
          fontWeight: FontWeight.bold,
          color: Colors.blueGrey.shade700,
          fontSize: fontSize,
        ),
        prefixIcon: Padding(
          padding: const EdgeInsets.only(left: 4),
          child: Icon(
            Icons.description,
            size: 20,
            color: Provider.of<ColorNotifier>(context).selectedColor,
          ),
        ),
        prefixIconConstraints: const BoxConstraints(
          minWidth: 20,
          minHeight: 38,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(3),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(3),
          borderSide: const BorderSide(color: Colors.blue),
        ),
      ),
      items: format.map((FormatItem item) {
        return DropdownMenuItem<FormatItem>(
          value: item,
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text(
              item.displayValue,
              style: TextStyle(
                fontSize: fontSize,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        );
      }).toList(),
      onChanged: (FormatItem? newValue) {
        if (newValue != null) {
          setState(() {
            _selectedform = newValue;
            formatController.text = newValue.dataValue.toString();
          });
        }
      },
      dropdownStyleData: const DropdownStyleData(
        maxHeight: 280,
        offset: Offset(0, 0),
      ),
      iconStyleData: const IconStyleData(
        icon: SizedBox.shrink(),
      ),
    );
  }

  Widget _buildDropdown2(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;

    // Set the font size based on the screen width
    double fontSize = screenWidth < 600 ? 11 : 12;
    return DropdownButtonFormField2<DateItem>(
      isExpanded: true,
      value: _selectedDateItem,
      decoration: InputDecoration(
        isDense: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.only(
          top: 1,
          bottom: 2,
          left: 3,
        ),
        labelText: 'Date Type',
        labelStyle: TextStyle(
          fontWeight: FontWeight.bold,
          color: Colors.blueGrey.shade700,
          fontSize: fontSize,
        ),
        prefixIcon: Padding(
          padding: const EdgeInsets.only(left: 4),
          child: Icon(
            Icons.description,
            size: 20,
            color: Provider.of<ColorNotifier>(context).selectedColor,
          ),
        ),
        prefixIconConstraints: const BoxConstraints(
          minWidth: 20,
          minHeight: 38,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(3),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(3),
          borderSide: const BorderSide(color: Colors.blue),
        ),
      ),
      items: Dateitems.map((DateItem item) {
        return DropdownMenuItem<DateItem>(
          value: item,
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text(
              item.displayValue,
              style: TextStyle(
                fontSize: fontSize,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        );
      }).toList(),
      onChanged: (DateItem? newValue) {
        if (newValue != null) {
          setState(() {
            _selectedDateItem = newValue;
            dateTypeController.text = newValue.dataValue.toString();
          });
        }
      },
      dropdownStyleData: const DropdownStyleData(
        maxHeight: 280,
        offset: Offset(0, 0),
      ),
      iconStyleData: const IconStyleData(
        icon: SizedBox.shrink(),
      ),
    );
  }


  void saveSummaryData() async {
    final selectedChoiceChip =
        Provider.of<ChoiceChipProvider>(context, listen: false).choices[
            Provider.of<ChoiceChipProvider>(context, listen: false)
                .selectedIndex];

    final formatetype = int.tryParse(formatController.text) ?? 0;
    final Datetype = dateTypeController.text;

    final patientid = int.tryParse(patientIDController.text) ?? 0;
    final tokenno = int.tryParse(tokenNoController.text) ?? 0;

    final consultant = int.tryParse(_selectedConsultantName.toString()) ?? 0;

    final Users = int.tryParse(selectedusername.toString()) ?? 0;
    final tokentype = selectedtokentype.toString();
    final Clinicalunit = int.tryParse(selectedclinicalunit.toString()) ?? 0;

    // Fetch report data
    final reportData = await fetchpostponedetailsreport(
      context,
      selectedChoiceChip,
      formatetype,
      Datetype,
      patientid,
      tokenno,
      consultant,
      Users,
      tokentype,
      Clinicalunit,
      startdate: fromDateStr,
      enddate: toDateStr,
    );

    if (reportData != null) {
      CustomBottomSheet.show(
        backgroundColor: Colors.white,
        context: context,
        headerIcon: Icons.picture_as_pdf,
        headerText: "Postpone Details",
        builder: (BuildContext context, ScrollController) {
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: Stack(
              children: [
                // Content of the bottom sheet
                SizedBox(
                  child: SfPdfViewerTheme(
                    data: const SfPdfViewerThemeData(
                      backgroundColor:
                          Colors.white, // Set the background color to white
                    ),
                    child: SfPdfViewer.memory(
                      reportData,
                      canShowScrollHead: true,
                      canShowScrollStatus: true,
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      );
    } else {
      if (context.mounted) {
        coreconst(context, 'Failed to load report.',
            'Please fill in all details and try again.');
      }
    }
  }

}
