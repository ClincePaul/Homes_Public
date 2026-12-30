// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:font_awesome_flutter/font_awesome_flutter.dart';
// import 'package:homes/Controllers/Admission_Controllers/Admission_Pref_catg.dart';
// import 'package:homes/Controllers/Admission_Controllers/Admission_Save_Controller.dart';
// import 'package:homes/Controllers/BedScreen_Controllers/BedScreen_controller.dart';
// import 'package:homes/Controllers/OP_Billing_Controllers/PatientBill_Search_Controller.dart';
// import 'package:homes/Global_Widgets/Appbars/CommonAppbar.dart';
// import 'package:homes/Global_Widgets/Buttons/Custom_Icon_Button.dart';
// import 'package:homes/Global_Widgets/CircularProgressindicators/Square_Shape_Bubble.dart';
// import 'package:homes/Global_Widgets/CustomBottomsheet.dart';
// import 'package:homes/Global_Widgets/Custom_Footers/Custom_Footer.dart';
// import 'package:homes/Global_Widgets/Custom_Footers/Navigation_functions.dart';
// import 'package:homes/Global_Widgets/Custom_TextFields/Advance_Refund_Textfield.dart';
// import 'package:homes/Global_Widgets/Dialogue_Boxes/error_dialogue_boxes_helper_method.dart';
// import 'package:homes/Global_Widgets/Emptywidget.dart';
// import 'package:homes/Global_Widgets/Nodata_image_showing_widget.dart';
// import 'package:homes/Global_Widgets/Patient_Cards/Patient_BookingCard.dart';
// import 'package:homes/Global_Widgets/Qr-Code_Scanner.dart';
// import 'package:homes/Global_Widgets/Screen_header.dart';
// import 'package:homes/Global_Widgets/Search_bars/Filter_SearchBar.dart';
// import 'package:homes/Global_Widgets/Search_bars/Searchbar_with_button.dart';
// import 'package:homes/Global_Widgets/Selection_Containers_insidelist.dart';
// import 'package:homes/Models/BedScreen_Models/BedScreen_Model.dart';
// import 'package:homes/Models/Login_Screen_Model.dart';
// import 'package:homes/Models/OP_BillScreen_Models/Patient_Bill_Card_Model.dart';
// import 'package:homes/constants/color_consts.dart';
// import 'package:homes/Global_Widgets/notifications/core_consts.dart';
// import 'package:homes/Services/Common_images.dart';
// import 'package:homes/Services/Fontsize.dart';
// import 'package:homes/View/AdvanceSearch_Screen_Files/AdvanceSearch_helperClasses.dart'
//     as custom;
// import 'package:homes/View/Base_Page.dart';
// import 'package:homes/View/Bed_Screen_Files/Bed_Screen.dart';
// import 'package:homes/View/Registration_Screen_Files/Registration_Screen.dart';
// import 'package:flutter_material_design_icons/flutter_material_design_icons.dart';

// class AdmissionScreen extends StatefulWidget {
//   final LoginModel user;

//   const AdmissionScreen({super.key, required this.user});

//   @override
//   State<AdmissionScreen> createState() => _AdmissionScreenState();
// }

// class _AdmissionScreenState extends State<AdmissionScreen> {
//   final TextEditingController _patientIdController = TextEditingController();
//   final PatientInfoBillingController _patientdatafetchcontroller =
//       PatientInfoBillingController();
//   final TextEditingController prefCatgcontroller = TextEditingController();
//   final TextEditingController BedNocontroller = TextEditingController();
//   final TextEditingController WardController = TextEditingController();
//   final TextEditingController Sectioncontroller = TextEditingController();
//   final TextEditingController Blockcontroller = TextEditingController();
//   final TextEditingController Bedcatgcontroller = TextEditingController();
//   final TextEditingController Billcatgcontroller = TextEditingController();
//   final TextEditingController Nomineenamecontroller = TextEditingController();
//   final TextEditingController Nomineerelationcontroller =
//       TextEditingController();
//   final TextEditingController NomineeaddressController =
//       TextEditingController();
//   final TextEditingController Nomineephonecontroller = TextEditingController();
//   final TextEditingController Paymentcontroller = TextEditingController();
//   final TextEditingController DueCeilingExeedingController =
//       TextEditingController();
//   final TextEditingController ConcessionController = TextEditingController();
//   final TextEditingController RemarksController = TextEditingController();
//   final TextEditingController PrefCatgsearchcontroller =
//       TextEditingController();

//   final AdmissionPrefCatg PrefCatgs = AdmissionPrefCatg();
//   Map<String, dynamic>? PrefCatgsdatas;

//   final AdmisssionSaveController admissionsavecontroller =
//       AdmisssionSaveController();

//   final FocusNode _patientsearchfocusnod = FocusNode();
//   final FocusNode _prefCatgFocusnode = FocusNode();
//   final FocusNode _NomineenameFocusnode = FocusNode();
//   final FocusNode _NomineerelationFocusNode = FocusNode();
//   final FocusNode _NomineeaddressFocusNode = FocusNode();
//   final FocusNode _NomineephoneFocusNode = FocusNode();

//   List<PatientBillingCardModel>? _searchPatientData;
//   List<realavailableoptiondetails> availableRights = [];

//   int datavaluofPrefCatg = 0;

//   bool showpatienthistory = false;
//   bool showpatientdetails = false;
//   bool enablebedview = false;
//   bool bookingscreenavailable = false;
//   bool showconsultationcancellation = false;
//   bool showeditdetails = false;

//   void initState() {
//     super.initState();

//     //_loadPrefCatg();

//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       _patientsearchfocusnod.requestFocus();
//     });

//     final result = updateAvailableRightsCommon(
//       51140,
//       widget.user,
//       bedscreenavailable: enablebedview,
//       patienthistoryavailable: showpatienthistory,
//       patientinfoavailable: showpatientdetails,
//       bookingscreenavailable: bookingscreenavailable,
//       showconsultationcancellation: showconsultationcancellation,
//       showedit_details_in_patientcard: showeditdetails,
//     );
//     setState(() {
//       availableRights = result.availableRights;
//       enablebedview = result.bedscreenavailable ?? false;
//       showpatienthistory = result.patienthistoryavailable ?? false;
//       showpatientdetails = result.patientinfoavailable ?? false;
//       bookingscreenavailable = result.bookingscreenavailable ?? false;
//       showconsultationcancellation =
//           result.showconsultationcancellation ?? false;
//       showeditdetails = result.showedit_details_in_patientcard ?? false;
//     });
//   }

//   @override
//   void dispose() {
//     _NomineenameFocusnode.dispose();
//     _NomineerelationFocusNode.dispose();
//     _NomineeaddressFocusNode.dispose();
//     _NomineephoneFocusNode.dispose();
//     _prefCatgFocusnode.dispose();

//     super.dispose();
//   }

//   Future<void> _searchPatient() async {
//     String patientIdStr = _patientIdController.text.trim();
//     int patientId = int.tryParse(patientIdStr) ?? 0;

//     if (patientIdStr.isEmpty) {
//       setState(() {});
//       return;
//     }

//     try {
//       final data = await _patientdatafetchcontroller.fetchPatientInfo(
//           patientId, context);
//       if (data.isNotEmpty) {
//         setState(() {
//           _searchPatientData = data;
//         });
//         Future.delayed(const Duration(milliseconds: 500), () {
//           showPrefCatgsCustomSheet(context);
//         });
//       } else {
//         if (context.mounted) {
//           CoreConsts().showCustomSnackBar(
//             leading: FontAwesomeIcons.bedPulse,
//             context: context,
//             showCloseIcon: true,
//             borderColor: ColorConstants.brightOrange2,
//             message: "Patient Not Found !!",
//             subMessage: "Try searching for a new ID or register.",
//             color: Colors.deepOrange,
//             duration: 3,
//           );
//         }
//       }
//     } catch (e) {
//       throw Exception('Error occured while fetching patient data');
//     }
//   }

//   void showPrefCatgsCustomSheet(BuildContext context) {
//     final TextEditingController searchController = TextEditingController();
//     List<dynamic> fullList = [];
//     List<dynamic> filteredList = [];

//     CustomBottomSheet.show(
//       context: context,
//       headerText: 'Select Pref.Catg',
//       headerIcon: Icons.category,
//       builder: (context, scrollController) {
//         return FutureBuilder(
//           future: PrefCatgs.fetchPrefCatg(),
//           builder: (context, snapshot) {
//             if (snapshot.connectionState == ConnectionState.waiting) {
//               return Center(child: CustomProgressIndicator());
//             }
//             if (snapshot.hasError) {
//               return Center(child: Text('Error: ${snapshot.error}'));
//             }
//             if (!snapshot.hasData) {
//               return const Center(child: Text('No data found'));
//             }

//             // Initialize lists only once
//             if (fullList.isEmpty) {
//               fullList = (snapshot.data?['data']?['bedcategory'] ?? [])
//                   as List<dynamic>;
//               filteredList = List.from(fullList);
//             }

//             return StatefulBuilder(
//               builder: (context, setModalState) {
//                 void filterData(String query) {
//                   final input = query.toLowerCase();
//                   setModalState(() {
//                     filteredList = fullList.where((item) {
//                       final displayValue =
//                           (item['displayvalue'] ?? '').toString().toLowerCase();
//                       final dataValue =
//                           (item['datavalue'] ?? '').toString().toLowerCase();
//                       final isNumeric = int.tryParse(input) != null;

//                       if (isNumeric) {
//                         return dataValue == input;
//                       } else {
//                         return displayValue.contains(input);
//                       }
//                     }).toList();
//                   });
//                 }

//                 return Padding(
//                   padding: EdgeInsets.only(
//                     bottom: MediaQuery.of(context).viewInsets.bottom,
//                     left: 5,
//                     right: 5,
//                     top: 1,
//                   ),
//                   child: Column(
//                     children: [
//                       Divider(
//                         thickness: 1,
//                         color: Colors.blueGrey.shade200,
//                       ),

//                       // Search bar
//                       SearchBarWidget(
//                         hintText: 'Search category...',
//                         externalController: searchController,
//                         needPopUp: false,
//                         popUpMenu: () async => null,
//                         onChanged: filterData,
//                       ),

//                       const SizedBox(height: 4),

//                       // List of filtered items
//                       if (filteredList.length != 0)
//                         Expanded(
//                           child: ListView.builder(
//                             controller: scrollController,
//                             itemCount: filteredList.length,
//                             itemBuilder: (context, index) {
//                               final item = filteredList[index];
//                               final displayValue = item['displayvalue'] ?? '';
//                               final dataValue = item['datavalue'] ?? 0;

//                               return GestureDetector(
//                                 onTap: () {
//                                   prefCatgcontroller.text = displayValue;
//                                   datavaluofPrefCatg = dataValue;

//                                   Navigator.of(context)
//                                       .pop(); // Return selected value
//                                 },
//                                 child: selectioncontainer(
//                                   context,
//                                   displayValue,
//                                   FontAwesomeIcons.bed,
//                                 ),
//                               );
//                             },
//                           ),
//                         ),
//                       if (filteredList.length == 0)
//                         Expanded(
//                             child: Center(
//                           child: shownodataimageandmessage(
//                               context,
//                               CommonImages.nomessagefound,
//                               120,
//                               170,
//                               'NO Data Available',
//                               false,
//                               '',
//                               Colors.grey),
//                         ))
//                     ],
//                   ),
//                 );
//               },
//             );
//           },
//         );
//       },
//     );
//   }

//   void clearAllControllers() {
//     prefCatgcontroller.clear();
//     BedNocontroller.clear();
//     WardController.clear();
//     Sectioncontroller.clear();
//     Blockcontroller.clear();
//     Bedcatgcontroller.clear();
//     Billcatgcontroller.clear();
//     Nomineenamecontroller.clear();
//     Nomineerelationcontroller.clear();
//     NomineeaddressController.clear();
//     Nomineephonecontroller.clear();
//     Paymentcontroller.clear();
//     DueCeilingExeedingController.clear();
//     ConcessionController.clear();
//     RemarksController.clear();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: CommonAppbar(
//         user: widget.user,
//         name: widget.user.data?.userdata.username ?? '',
//         dept: widget.user.data?.userdata.username ?? '',
//         showActions: true,
//         showbaseButton: true,
//         baseFunction: () {
//           _performbackaction();
//         },
//       ),
//       body: WillPopScope(
//         onWillPop: () async {
//           _performbackaction();
//           return false;
//         },
//         child: Column(
//           children: [
//             ScreenHeader(
//               screenname: 'ADMISSION',
//               icon: MdiIcons.filePlus,
//             ),
//             Padding(
//               padding:
//                   const EdgeInsets.only(top: 2, bottom: 6, left: 8, right: 8),
//               child: Row(
//                 children: [
//                   SearchBarWithButton(
//                     focusNode: _patientsearchfocusnod,
//                     searchValue:
//                         _patientIdController, // The same controller you were using before
//                     onPressed: () {
//                       _searchPatient();
//                     },
//                     onSubmitted: (value) {
//                       _searchPatient();
//                     },
//                     onCancelPressed: () {
//                       setState(() {
//                         // Optional: Clear the input text field
//                         _searchPatientData = null;
//                         clearAllControllers();
//                       });
//                     },
//                     hintText:
//                         'Patient ID...', // You can specify the hint text here
//                     inputFormatters: [
//                       FilteringTextInputFormatter
//                           .digitsOnly, // Allow only numbers
//                     ],
//                   ),
//                   const Spacer(),
//                   CustomIconButton(
//                     onTap: () {
//                       scanBarcode(context, _patientIdController);
//                     },
//                     icon: Icons.qr_code_scanner,
//                     iconSize: 27,
//                   )
//                 ],
//               ),
//             ),
//             if (_searchPatientData == null)
//               const Expanded(
//                 child: Center(
//                   child: EmptyWidget(
//                     message: 'Search for an Patient to start',
//                     messageTextColor: Colors.grey,
//                     color: Color.fromARGB(255, 82, 94, 119),
//                     main: "Enter Patient ID",
//                     mainTextColor: Color.fromARGB(255, 82, 94, 119),
//                     icon: FontAwesomeIcons.userTie,
//                   ),
//                 ),
//               ),
//             if (_searchPatientData != null) ...[
//               Padding(
//                 padding: const EdgeInsets.only(left: 8, right: 8),
//                 child: PatientCard(
//                   bookdoctorfromanotherscreen: true,
//                   forbedscreensize: false,
//                   showBillingIndicator: false, //showing prvious billing
//                   showedgecoloronrightside:
//                       showeditdetails != false ? true : false,
//                   consultationcancellation: showconsultationcancellation,
//                   showleftsideedgecolor: (showpatienthistory == true ||
//                       showpatientdetails == true),
//                   showstartaction: (showpatienthistory == true ||
//                       showpatientdetails == true),
//                   enablebookingfrombottomsheet: bookingscreenavailable,
//                   showCreditIndicator: showpatienthistory,
//                   showpatintinfo: showpatientdetails,
//                   admissionData: _searchPatientData![0].admissiondetails,
//                   jsonData: _searchPatientData![0].consultationdetails,
//                   bookingData: _searchPatientData![0].bookingdetails,
//                   showpatienteditdetails: showeditdetails,
//                   image: _searchPatientData![0].image,
//                   user: widget.user,
//                   showrighticon: false,
//                   patientbill: _searchPatientData![0],
//                   name: _searchPatientData![0].patientName ?? '',
//                   age: _searchPatientData![0].fullage,
//                   discardstatus: _searchPatientData![0].discardmessage ?? '',
//                   // sex: _searchPatientData![0].sex ?? 'Not Provided',
//                   sex: _searchPatientData![0].sex?.toLowerCase() == 'm'
//                       ? 'Male'
//                       : _searchPatientData![0].sex?.toLowerCase() == 'f'
//                           ? 'Female'
//                           : '',

//                   phone: _searchPatientData![0].mobileNo,
//                   patientId: _searchPatientData![0].patientNo.toString(),
//                   hopapatint: _searchPatientData![0].hoPaPatient ?? 0,
//                   houseName: _searchPatientData![0].houseName ?? '',
//                   userId: _searchPatientData![0].patientNo ?? 0,
//                   postoffice: _searchPatientData![0].postoffice ?? '',
//                   lastvisiteddate: _searchPatientData![0].lastvisitdate,

//                   lastvisistconsultantname:
//                       _searchPatientData![0].lastvisistconsultantname ?? '',
//                   concession: _searchPatientData![0].concession ?? '',
//                   credit: _searchPatientData![0].credit ?? '',
//                   creditcolor: _searchPatientData![0].creditcolor ?? '',
//                   concessioncolor: _searchPatientData![0].concessioncolor ?? '',
//                   admittedstatus: _searchPatientData![0].admittedstatus ?? 0,
//                   admittedstatuscolor:
//                       _searchPatientData![0].admittedstatuscolor ?? '',
//                   inpatientno: _searchPatientData![0].inpatientno ?? 0,
//                   mlcstatus: _searchPatientData![0].mlcstatus ?? 0,
//                   mlcstatuscolor: _searchPatientData![0].mlcstatuscolor ?? '',
//                   bednumber: _searchPatientData![0].bednumber ?? '',
//                   wardnumber: _searchPatientData![0].wardnumber ?? '',
//                   admittedate: _searchPatientData![0].admittedate,
//                   admittedconsultant: _searchPatientData![0].admittedconsultant,

//                   // image: _selectedPatient?.imageUrl,
//                 ),
//               ),
//               const SizedBox(height: 12),

//               Expanded(
//                 child: SingleChildScrollView(
//                   child: Padding(
//                     padding: const EdgeInsets.all(10),
//                     child: Container(
//                       decoration: BoxDecoration(
//                           border: Border.all(
//                               width: 1, color: Colors.blueGrey.shade200)),
//                       child: Column(
//                         mainAxisAlignment: MainAxisAlignment.start,
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Padding(
//                             padding: const EdgeInsets.only(left: 10, top: 8),
//                             child: Text(
//                               'Bed Details',
//                               style: TextStyle(
//                                   fontSize: FontSizes.subHeading(context) - 2,
//                                   fontWeight: FontWeight.bold,
//                                   color: const Color.fromARGB(255, 0, 33, 117)),
//                             ),
//                           ),
//                           const SizedBox(height: 10),
//                           Padding(
//                             padding: const EdgeInsets.only(
//                               right: 10,
//                             ),
//                             child: SizedBox(
//                               child: Row(
//                                 mainAxisAlignment:
//                                     MainAxisAlignment.spaceBetween,
//                                 children: [
//                                   RefNumberTextField(
//                                     isEditable: true,
//                                     enableTap: true,
//                                     focusNode: _prefCatgFocusnode,
//                                     onTap: () {
//                                       showPrefCatgsCustomSheet(context);
//                                     },
//                                     controller: prefCatgcontroller,
//                                     hintText:
//                                         'Pref.Catg', // Pass custom hint text
//                                     hintStyle: TextStyle(
//                                         fontWeight: FontWeight.w400,
//                                         fontSize: 11,
//                                         color: Colors.grey.shade600),
//                                     labelText: 'Pref.Catg : ',
//                                     requiredMark: true,
//                                     isEmptyBorder: true,
//                                     inputFormatters: [
//                                       FilteringTextInputFormatter.deny(
//                                           RegExp(r'.*')),
//                                     ],
//                                     labelStyle: TextStyle(
//                                       fontWeight:
//                                           FontWeight.w500, // Customize weight
//                                       fontSize: 12, // Customize font size
//                                       color: Colors
//                                           .blueGrey[600], // Customize color
//                                     ),
//                                     textStyle: const TextStyle(
//                                       fontSize:
//                                           12, // Customize text font size inside the TextField
//                                       color: Colors.black,
//                                       fontWeight: FontWeight
//                                           .bold, // Customize text weight
//                                     ),
//                                   ),
//                                   RefNumberTextField(
//                                     isEditable: true,
//                                     enableTap: true,
//                                     requiredMark: true,
//                                     isEmptyBorder: true,
//                                     //this inputformators is for blocking users to enter any data
//                                     inputFormatters: [
//                                       FilteringTextInputFormatter.deny(
//                                           RegExp(r'.*')),
//                                     ],
//                                     onTap: () async {
//                                       if (enablebedview == true) {
//                                         final selectedBed =
//                                             await Navigator.push(
//                                           context,
//                                           MaterialPageRoute(
//                                               builder: (_) => BedListWidget(
//                                                     user: widget.user,
//                                                     bedDataController:
//                                                         BedDataController(),
//                                                     neednavigation: false,
//                                                     message: '',
//                                                     Preferredtab: 2,
//                                                     admitnow: true,
//                                                   )),
//                                         );

//                                         if (selectedBed != null &&
//                                             selectedBed is Bed) {
//                                           setState(() {
//                                             final bed = selectedBed;
//                                             BedNocontroller.text =
//                                                 bed.bedno ?? '';
//                                             WardController.text =
//                                                 bed.wardname ?? '';
//                                             Blockcontroller.text =
//                                                 bed.blockname ?? '';
//                                             Bedcatgcontroller.text =
//                                                 bed.bedcategoryname ?? '';
//                                             Sectioncontroller.text =
//                                                 bed.sectionname ?? '';
//                                             Billcatgcontroller.text =
//                                                 bed.billingbedcategoryname ??
//                                                     '';
//                                             DueCeilingExeedingController.text =
//                                                 '${bed.dueceiling}/${bed.dueexeedinglimit}';
//                                           });
//                                           FocusScope.of(context).requestFocus(
//                                               _NomineenameFocusnode);
//                                         }
//                                       } else {
//                                         if (context.mounted) {
//                                           CoreConsts().showCustomSnackBar(
//                                             leading: FontAwesomeIcons.bedPulse,
//                                             context: context,
//                                             showCloseIcon: true,
//                                             borderColor: Colors.orange.shade700,
//                                             message: "Bed Screen Unavailable",
//                                             subMessage:
//                                                 "Bed Screen is not available for this User",
//                                             color: Colors.orange.shade700,
//                                             duration: 3,
//                                           );
//                                         }
//                                       }
//                                     },
//                                     controller: BedNocontroller,
//                                     hintText: 'Bed No', // Pass custom hint text
//                                     hintStyle: TextStyle(
//                                         fontWeight: FontWeight.w400,
//                                         fontSize: 11,
//                                         color: Colors.grey.shade600),
//                                     labelText: 'Bed No : ',
//                                     labelStyle: TextStyle(
//                                       fontWeight:
//                                           FontWeight.w500, // Customize weight
//                                       fontSize: 12, // Customize font size
//                                       color: Colors
//                                           .blueGrey[600], // Customize color
//                                     ),
//                                     textStyle: const TextStyle(
//                                       fontSize:
//                                           12, // Customize text font size inside the TextField
//                                       color: Colors.black,
//                                       fontWeight: FontWeight
//                                           .bold, // Customize text weight
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ),
//                           const SizedBox(
//                             height: 12,
//                           ),
//                           Padding(
//                             padding: const EdgeInsets.only(
//                               right: 10,
//                             ),
//                             child: SizedBox(
//                               child: Row(
//                                 mainAxisAlignment:
//                                     MainAxisAlignment.spaceBetween,
//                                 children: [
//                                   RefNumberTextField(
//                                     isEditable: false,
//                                     controller: WardController,
//                                     hintText: 'Ward', // Pass custom hint text
//                                     hintStyle: TextStyle(
//                                         fontWeight: FontWeight.w400,
//                                         fontSize: 11,
//                                         color: Colors.grey.shade600),
//                                     labelText: 'Ward : ',
//                                     labelStyle: TextStyle(
//                                       fontWeight:
//                                           FontWeight.w500, // Customize weight
//                                       fontSize: 12, // Customize font size
//                                       color: Colors.blueGrey[600],
//                                       // Customize color
//                                     ),
//                                     textStyle: const TextStyle(
//                                       fontSize:
//                                           12, // Customize text font size inside the TextField
//                                       color: Colors.black,
//                                       fontWeight: FontWeight
//                                           .bold, // Customize text weight
//                                     ),
//                                   ),
//                                   RefNumberTextField(
//                                     isEditable: false,
//                                     controller: Sectioncontroller,
//                                     hintText:
//                                         'Section', // Pass custom hint text
//                                     hintStyle: TextStyle(
//                                         fontWeight: FontWeight.w400,
//                                         fontSize: 11,
//                                         color: Colors.grey.shade600),
//                                     labelText: 'Section : ',
//                                     labelStyle: TextStyle(
//                                       fontWeight:
//                                           FontWeight.w500, // Customize weight
//                                       fontSize: 12, // Customize font size
//                                       color: Colors
//                                           .blueGrey[600], // Customize color
//                                     ),
//                                     textStyle: const TextStyle(
//                                       fontSize:
//                                           12, // Customize text font size inside the TextField
//                                       color: Colors.black,
//                                       fontWeight: FontWeight
//                                           .bold, // Customize text weight
//                                     ),
//                                   ),
//                                   RefNumberTextField(
//                                     isEditable: false,
//                                     controller: Blockcontroller,
//                                     hintText: 'Block', // Pass custom hint text
//                                     hintStyle: TextStyle(
//                                         fontWeight: FontWeight.w400,
//                                         fontSize: 11,
//                                         color: Colors.grey.shade600),
//                                     labelText: 'Block : ',
//                                     labelStyle: TextStyle(
//                                       fontWeight:
//                                           FontWeight.w500, // Customize weight
//                                       fontSize: 12, // Customize font size
//                                       color: Colors
//                                           .blueGrey[600], // Customize color
//                                     ),
//                                     textStyle: const TextStyle(
//                                       fontSize:
//                                           12, // Customize text font size inside the TextField
//                                       color: Colors.black,
//                                       fontWeight: FontWeight
//                                           .bold, // Customize text weight
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ),
//                           const SizedBox(
//                             height: 12,
//                           ),
//                           Padding(
//                             padding: const EdgeInsets.only(
//                               right: 10,
//                             ),
//                             child: SizedBox(
//                               child: Row(
//                                 mainAxisAlignment:
//                                     MainAxisAlignment.spaceBetween,
//                                 children: [
//                                   RefNumberTextField(
//                                     isEditable: false,
//                                     controller: Bedcatgcontroller,
//                                     hintText:
//                                         'Bed Catg', // Pass custom hint text
//                                     hintStyle: TextStyle(
//                                         fontWeight: FontWeight.w400,
//                                         fontSize: 11,
//                                         color: Colors.grey.shade600),
//                                     labelText: 'Bed Catg : ',
//                                     labelStyle: TextStyle(
//                                       fontWeight:
//                                           FontWeight.w500, // Customize weight
//                                       fontSize: 12, // Customize font size
//                                       color: Colors.blueGrey[600],
//                                       // Customize color
//                                     ),
//                                     textStyle: const TextStyle(
//                                       fontSize:
//                                           12, // Customize text font size inside the TextField
//                                       color: Colors.black,
//                                       fontWeight: FontWeight
//                                           .bold, // Customize text weight
//                                     ),
//                                   ),
//                                   RefNumberTextField(
//                                     isEditable: false,
//                                     controller: Billcatgcontroller,
//                                     hintText:
//                                         'Bill Catg', // Pass custom hint text
//                                     hintStyle: TextStyle(
//                                         fontWeight: FontWeight.w400,
//                                         fontSize: 11,
//                                         color: Colors.grey.shade600),
//                                     labelText: 'Bill Catg : ',
//                                     labelStyle: TextStyle(
//                                       fontWeight:
//                                           FontWeight.w500, // Customize weight
//                                       fontSize: 12, // Customize font size
//                                       color: Colors
//                                           .blueGrey[600], // Customize color
//                                     ),
//                                     textStyle: const TextStyle(
//                                       fontSize:
//                                           12, // Customize text font size inside the TextField
//                                       color: Colors.black,
//                                       fontWeight: FontWeight
//                                           .bold, // Customize text weight
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ),
//                           const SizedBox(
//                             height: 8,
//                           ),
//                           const Divider(thickness: 1, color: Colors.black38),
//                           const Divider(
//                             thickness: 1,
//                             color: Colors.black38,
//                           ),
//                           Padding(
//                             padding: const EdgeInsets.only(left: 10, top: 4),
//                             child: Text(
//                               'Nominee Details',
//                               style: TextStyle(
//                                   fontSize: FontSizes.subHeading(context) - 2,
//                                   fontWeight: FontWeight.bold,
//                                   color: const Color.fromARGB(255, 0, 33, 117)),
//                             ),
//                           ),
//                           const SizedBox(height: 10),
//                           Padding(
//                             padding: const EdgeInsets.only(
//                               right: 10,
//                             ),
//                             child: SizedBox(
//                               child: Row(
//                                 mainAxisAlignment:
//                                     MainAxisAlignment.spaceBetween,
//                                 children: [
//                                   RefNumberTextField(
//                                     focusNode: _NomineenameFocusnode,
//                                     isEditable: true,
//                                     controller: Nomineenamecontroller,
//                                     hintText: 'Name', // Pass custom hint text
//                                     hintStyle: TextStyle(
//                                         fontWeight: FontWeight.w400,
//                                         fontSize: 11,
//                                         color: Colors.grey.shade600),

//                                     labelText: 'Name : ',
//                                     onsubmitted: (_) {
//                                       FocusScope.of(context).requestFocus(
//                                           _NomineerelationFocusNode);
//                                     },
//                                     inputFormatters: [
//                                       FilteringTextInputFormatter.allow(RegExp(
//                                           r'[a-zA-Z .]')), // Allow letters, spaces, and dot
//                                       custom.SafeUpperCaseTextFormatter(),
//                                     ],
//                                     labelStyle: TextStyle(
//                                       fontWeight:
//                                           FontWeight.w500, // Customize weight
//                                       fontSize: 12, // Customize font size
//                                       color: Colors
//                                           .blueGrey[600], // Customize color
//                                     ),
//                                     textStyle: const TextStyle(
//                                       fontSize:
//                                           12, // Customize text font size inside the TextField
//                                       color: Colors.black,
//                                       fontWeight: FontWeight
//                                           .bold, // Customize text weight
//                                     ),
//                                   ),
//                                   RefNumberTextField(
//                                     focusNode: _NomineerelationFocusNode,
//                                     isEditable: true,
//                                     controller: Nomineerelationcontroller,
//                                     hintText:
//                                         'Relation', // Pass custom hint text

//                                     hintStyle: TextStyle(
//                                         fontWeight: FontWeight.w400,
//                                         fontSize: 11,
//                                         color: Colors.grey.shade600),
//                                     labelText: 'Relation : ',
//                                     labelStyle: TextStyle(
//                                       fontWeight:
//                                           FontWeight.w500, // Customize weight
//                                       fontSize: 12, // Customize font size
//                                       color: Colors
//                                           .blueGrey[600], // Customize color
//                                     ),
//                                     onsubmitted: (_) {
//                                       FocusScope.of(context).requestFocus(
//                                           _NomineeaddressFocusNode);
//                                     },
//                                     inputFormatters: [
//                                       custom.SafeUpperCaseTextFormatter(),
//                                     ],
//                                     textStyle: const TextStyle(
//                                       fontSize:
//                                           12, // Customize text font size inside the TextField
//                                       color: Colors.black,
//                                       fontWeight: FontWeight
//                                           .bold, // Customize text weight
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ),
//                           const SizedBox(
//                             height: 12,
//                           ),
//                           Padding(
//                             padding: const EdgeInsets.only(
//                               right: 10,
//                             ),
//                             child: SizedBox(
//                               child: Row(
//                                 mainAxisAlignment:
//                                     MainAxisAlignment.spaceBetween,
//                                 children: [
//                                   RefNumberTextField(
//                                     focusNode: _NomineeaddressFocusNode,
//                                     isEditable: true,
//                                     controller: NomineeaddressController,
//                                     hintText:
//                                         'Address', // Pass custom hint text
//                                     hintStyle: TextStyle(
//                                         fontWeight: FontWeight.w400,
//                                         fontSize: 11,
//                                         color: Colors.grey.shade600),
//                                     labelText: 'Address : ',
//                                     labelStyle: TextStyle(
//                                       fontWeight:
//                                           FontWeight.w500, // Customize weight
//                                       fontSize: 12, // Customize font size
//                                       color: Colors.blueGrey[600],
//                                       // Customize color
//                                     ),
//                                     textStyle: const TextStyle(
//                                       fontSize:
//                                           12, // Customize text font size inside the TextField
//                                       color: Colors.black,
//                                       fontWeight: FontWeight
//                                           .bold, // Customize text weight
//                                     ),
//                                     onsubmitted: (_) {
//                                       FocusScope.of(context)
//                                           .requestFocus(_NomineephoneFocusNode);
//                                     },
//                                     inputFormatters: [
//                                       custom.SafeUpperCaseTextFormatter(),
//                                     ],
//                                   ),
//                                   RefNumberTextField(
//                                     focusNode: _NomineephoneFocusNode,
//                                     isEditable: true,
//                                     controller: Nomineephonecontroller,
//                                     hintText: 'Phone', // Pass custom hint text
//                                     hintStyle: TextStyle(
//                                         fontWeight: FontWeight.w400,
//                                         fontSize: 11,
//                                         color: Colors.grey.shade600),
//                                     labelText: 'Phone : ',
//                                     labelStyle: TextStyle(
//                                       fontWeight:
//                                           FontWeight.w500, // Customize weight
//                                       fontSize: 12, // Customize font size
//                                       color: Colors
//                                           .blueGrey[600], // Customize color
//                                     ),

//                                     textStyle: const TextStyle(
//                                       fontSize:
//                                           12, // Customize text font size inside the TextField
//                                       color: Colors.black,
//                                       fontWeight: FontWeight
//                                           .bold, // Customize text weight
//                                     ),
//                                     inputFormatters: [
//                                       FilteringTextInputFormatter.allow(
//                                           RegExp(r'[0-9]')),
//                                       LengthLimitingTextInputFormatter(10),
//                                       custom.SafeUpperCaseTextFormatter(),
//                                     ],
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ),
//                           const SizedBox(
//                             height: 8,
//                           ),
//                           const Divider(thickness: 1, color: Colors.black38),
//                           const Divider(
//                             thickness: 1,
//                             color: Colors.black38,
//                           ),
//                           Padding(
//                             padding: const EdgeInsets.only(left: 10, top: 4),
//                             child: Text(
//                               'Payment Details',
//                               style: TextStyle(
//                                   fontSize: FontSizes.subHeading(context) - 2,
//                                   fontWeight: FontWeight.bold,
//                                   color: const Color.fromARGB(255, 0, 33, 117)),
//                             ),
//                           ),
//                           const SizedBox(height: 10),
//                           Padding(
//                             padding: const EdgeInsets.only(
//                               right: 10,
//                             ),
//                             child: SizedBox(
//                               child: Row(
//                                 mainAxisAlignment:
//                                     MainAxisAlignment.spaceBetween,
//                                 children: [
//                                   RefNumberTextField(
//                                     isEditable: true,
//                                     controller: Paymentcontroller,
//                                     hintText:
//                                         'Payment', // Pass custom hint text
//                                     labelText: 'Payment : ',
//                                     hintStyle: TextStyle(
//                                         fontWeight: FontWeight.w400,
//                                         fontSize: 11,
//                                         color: Colors.grey.shade600),
//                                     labelStyle: TextStyle(
//                                       fontWeight:
//                                           FontWeight.w500, // Customize weight
//                                       fontSize: 12, // Customize font size
//                                       color: Colors
//                                           .blueGrey[600], // Customize color
//                                     ),
//                                     textStyle: const TextStyle(
//                                       fontSize:
//                                           12, // Customize text font size inside the TextField
//                                       color: Colors.black,
//                                       fontWeight: FontWeight
//                                           .bold, // Customize text weight
//                                     ),
//                                   ),
//                                   RefNumberTextField(
//                                     isEditable: false,
//                                     isEmptyBorder: true,
//                                     controller: DueCeilingExeedingController,
//                                     labelText:
//                                         'Due Ceiling/Exeeding Details : ',
//                                     labelStyle: TextStyle(
//                                       fontWeight:
//                                           FontWeight.w500, // Customize weight
//                                       fontSize: 10, // Customize font size
//                                       color: Colors
//                                           .blueGrey[600], // Customize color
//                                     ),
//                                     textStyle: const TextStyle(
//                                       fontSize:
//                                           13, // Customize text font size inside the TextField
//                                       color: Colors.red,
//                                       fontWeight: FontWeight
//                                           .bold, // Customize text weight
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ),
//                           const SizedBox(height: 10),
//                           Padding(
//                             padding: const EdgeInsets.only(
//                               right: 10,
//                             ),
//                             child: SizedBox(
//                               child: Row(
//                                 mainAxisAlignment:
//                                     MainAxisAlignment.spaceBetween,
//                                 children: [
//                                   RefNumberTextField(
//                                     isEditable: false,
//                                     controller: ConcessionController,
//                                     hintText: 'Conc.', // Pass custom hint text
//                                     labelText: 'Conc. : ',
//                                     hintStyle: TextStyle(
//                                         fontWeight: FontWeight.w400,
//                                         fontSize: 11,
//                                         color: Colors.grey.shade600),
//                                     labelStyle: TextStyle(
//                                       fontWeight:
//                                           FontWeight.w500, // Customize weight
//                                       fontSize: 12, // Customize font size
//                                       color: Colors
//                                           .blueGrey[600], // Customize color
//                                     ),
//                                     textStyle: TextStyle(
//                                       fontSize:
//                                           12, // Customize text font size inside the TextField
//                                       color: Colors.blueGrey[700],
//                                       fontWeight: FontWeight
//                                           .bold, // Customize text weight
//                                     ),
//                                   ),
//                                   RefNumberTextField(
//                                     isEditable: true,
//                                     controller: RemarksController,
//                                     hintText: 'Remarks',
//                                     labelText: 'Remarks : ',
//                                     labelStyle: TextStyle(
//                                       fontWeight:
//                                           FontWeight.w500, // Customize weight
//                                       fontSize: 10, // Customize font size
//                                       color: Colors
//                                           .blueGrey[600], // Customize color
//                                     ),
//                                     textStyle: const TextStyle(
//                                       fontSize:
//                                           12, // Customize text font size inside the TextField
//                                       color: Colors.black,
//                                       fontWeight: FontWeight
//                                           .bold, // Customize text weight
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ),
//                           const SizedBox(
//                             height: 15,
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ),
//               )

//             ]
//           ],
//         ),
//       ),
//       bottomNavigationBar: CustomFooter(
//         currentType: "51140",
//         availableRights: availableRights,
//         availableOptions: [], // No options are passed here
//         user: widget.user,
//         // currentindex: _currentIndex,
//         showRights: true, // Display the available rights in footer

//         onAvailableRightSelected: _handleAvailableRightAction,
//       ),
//     );
//   }

//   void _handleAvailableRightAction(
//       String selectedRight, String rightstype, BuildContext context) {
//     // Based on the rightstype, perform actions
//     switch (rightstype) {
//       case "1":
//         _performSaveAction(context);
//         break;
//       case "3":
//         // showpatientsearch(
//         //     context: context,
//         //     user: widget.user,
//         //     neednavigation: neednavigation,
//         //     searchfromopbillingscreen: false,
//         //     searchfromipbillingscreeen: false,
//         //     searchfrombookingscreen: true);
//         break;

//       default:
//         break;
//     }
//   }

//   void _performSaveAction(BuildContext context) async {
//     final response = await admissionsavecontroller.submitAdmissionData(
//         context: context,
//         prfcatg: prefCatgcontroller.text,
//         bedNo: BedNocontroller.text,
//         entryUserId: widget.user.data?.userdata?.suuser ?? 0,
//         ward: WardController.text,
//         section: Sectioncontroller.text,
//         block: Blockcontroller.text,
//         bedCategory: Bedcatgcontroller.text,
//         billingCategory: Billcatgcontroller.text,
//         nomineeName: Nomineenamecontroller.text,
//         nomineeRelation: Nomineerelationcontroller.text,
//         nomineeAddress: NomineeaddressController.text,
//         nomineePhone: Nomineephonecontroller.text,
//         payment: Paymentcontroller.text,
//         dueCeilingExceeding: DueCeilingExeedingController.text,
//         concession: ConcessionController.text,
//         remarks: RemarksController.text);

//     if (response != null) {
//       // ✅ Admission save was successful
//       // You can show a success dialog, snack bar, or navigate to another screen
//       CoreConsts().showCustomSnackBar(
//         context: context,
//         leading: Icons.check_circle_outline,
//         showCloseIcon: true,
//         borderColor: Colors.green,
//         message: "Admission Saved",
//         subMessage: "Admission saved successfully with code: $response",
//         color: Colors.green,
//         duration: 3,
//       );
//     } else {
//       // ⚠️ Admission save failed
//       CoreConsts().showCustomSnackBar(
//         context: context,
//         leading: Icons.error_outline,
//         showCloseIcon: true,
//         borderColor: Colors.red,
//         message: "Save Failed",
//         subMessage: "Unable to save admission data. Please try again.",
//         color: Colors.red,
//         duration: 3,
//       );
//     }
//   }

//   void _performbackaction() {
//     if (_patientIdController.text.isNotEmpty) {
//       showLeaveWithoutConsultingDialog.show(
//         context: context,
//         confirmButtonColor: Colors.white,
//         headerBackgroundColor: Colors.red.shade600,
//         heading: 'Leave Admission Screen?',
//         message:
//             'You have unsaved data in the current screen. Do you want to Leave?',
//         cancelButtonText: 'No',
//         confirmButtonText: 'Yes',
//         headingTextColor: Colors.white,
//         cancelbuttoncolor: Colors.red.shade600,
//         confirmbuttontextcolor: Colors.grey.shade700,
//         cancelButtonTextcolor: Colors.white,
//         onConfirm: () {
//           Navigator.pushReplacement(
//               context,
//               MaterialPageRoute(
//                   builder: (context) =>
//                       BasePage(user: widget.user, section: false)));
//         },
//       );
//     } else {
//       Navigator.pushReplacement(
//           context,
//           MaterialPageRoute(
//               builder: (context) =>
//                   BasePage(user: widget.user, section: false)));
//     }
//   }

// }

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:homes/Controllers/Admission_Controllers/Admission_Pref_catg.dart';
import 'package:homes/Controllers/Admission_Controllers/Admission_Save_Controller.dart';
import 'package:homes/Controllers/BedScreen_Controllers/BedScreen_controller.dart';
import 'package:homes/Controllers/OP_Billing_Controllers/PatientBill_Search_Controller.dart';
import 'package:homes/Global_Widgets/Buttons/Custom_Icon_Button.dart';
import 'package:homes/Global_Widgets/CircularProgressindicators/Square_Shape_Bubble.dart';
import 'package:homes/Global_Widgets/CustomBottomsheet.dart';
import 'package:homes/Global_Widgets/Custom_Footers/Navigation_functions.dart';
import 'package:homes/Global_Widgets/Custom_TextFields/Advance_Refund_Textfield.dart';
import 'package:homes/Global_Widgets/Emptywidget.dart';
import 'package:homes/Global_Widgets/Nodata_image_showing_widget.dart';
import 'package:homes/Global_Widgets/Cards/Patient_Card/Patient_BookingCard.dart';
import 'package:homes/Global_Widgets/Qr-Code_Scanner.dart';
import 'package:homes/Global_Widgets/Search_bars/Filter_SearchBar.dart';
import 'package:homes/Global_Widgets/Search_bars/Searchbar_with_button.dart';
import 'package:homes/Global_Widgets/Selection_Containers_insidelist.dart';
import 'package:homes/Models/BedScreen_Models/BedScreen_Model.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/Models/OP_BillScreen_Models/Patient_Bill_Card_Model.dart';
import 'package:homes/constants/color_consts.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/constants/footer_codes.dart';
import 'package:homes/constants/assets_image_constants.dart';
import 'package:homes/theme/base/app_fontsize.dart';
import 'package:homes/View/AdvanceSearch_Folder/Advance_Search/AdvanceSearch_helperClasses.dart'
    as custom;
import 'package:homes/View/Bed_Folder/Bed_Screen.dart';
import 'package:homes/utils/input_formaters/digit_only_formater.dart';
class AdmissionScreen extends StatefulWidget {
  final LoginModel user;
  final VoidCallback goback;

  const AdmissionScreen({super.key, required this.user, required this.goback});

  @override
  State<AdmissionScreen> createState() => _AdmissionScreenState();
}

class _AdmissionScreenState extends State<AdmissionScreen> {
  final TextEditingController _patientIdController = TextEditingController();
  final PatientInfoBillingController _patientdatafetchcontroller =
      PatientInfoBillingController();
  final TextEditingController prefCatgcontroller = TextEditingController();
  final TextEditingController bedNocontroller = TextEditingController();
  final TextEditingController wardController = TextEditingController();
  final TextEditingController sectioncontroller = TextEditingController();
  final TextEditingController blockcontroller = TextEditingController();
  final TextEditingController bedcatgcontroller = TextEditingController();
  final TextEditingController billcatgcontroller = TextEditingController();
  final TextEditingController nomineenamecontroller = TextEditingController();
  final TextEditingController nomineerelationcontroller =
      TextEditingController();
  final TextEditingController nomineeaddressController =
      TextEditingController();
  final TextEditingController nomineephonecontroller = TextEditingController();
  final TextEditingController paymentcontroller = TextEditingController();
  final TextEditingController dueCeilingExeedingController =
      TextEditingController();
  final TextEditingController concessionController = TextEditingController();
  final TextEditingController remarksController = TextEditingController();
  final TextEditingController prefCatgsearchcontroller =
      TextEditingController();

  final AdmissionPrefCatg prefCatgs = AdmissionPrefCatg();
  Map<String, dynamic>? prefCatgsdatas;

  final AdmisssionSaveController admissionsavecontroller =
      AdmisssionSaveController();

  final FocusNode _patientsearchfocusnod = FocusNode();
  final FocusNode _prefCatgFocusnode = FocusNode();
  final FocusNode _nomineenameFocusnode = FocusNode();
  final FocusNode _nomineerelationFocusNode = FocusNode();
  final FocusNode _nomineeaddressFocusNode = FocusNode();
  final FocusNode _nomineephoneFocusNode = FocusNode();

  List<PatientBillingCardModel>? _searchPatientData;
  List<realavailableoptiondetails> availableRights = [];

  int datavaluofPrefCatg = 0;

  bool showpatienthistory = false;
  bool showpatientdetails = false;
  bool enablebedview = false;
  bool bookingscreenavailable = false;
  bool showconsultationcancellation = false;
  bool showeditdetails = false;
  bool showblockscreen = false;
  bool showunblockscreen = false;

  void initState() {
    super.initState();

    //_loadPrefCatg();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _patientsearchfocusnod.requestFocus();
    });

    final result = updateAvailableRightsCommon(
      ScreenCodes.admission,
      widget.user,
      bedscreenavailable: enablebedview,
      patienthistoryavailable: showpatienthistory,
      patientinfoavailable: showpatientdetails,
      bookingscreenavailable: bookingscreenavailable,
      showconsultationcancellation: showconsultationcancellation,
      showedit_details_in_patientcard: showeditdetails,
      showBlockScreen: showblockscreen,
      showUnBlockScreen: showunblockscreen,
    );
    setState(() {
      availableRights = result.availableRights;
      enablebedview = result.bedscreenavailable ?? false;
      showpatienthistory = result.patienthistoryavailable ?? false;
      showpatientdetails = result.patientinfoavailable ?? false;
      bookingscreenavailable = result.bookingscreenavailable ?? false;
      showconsultationcancellation =
          result.showconsultationcancellation ?? false;
      showeditdetails = result.showedit_details_in_patientcard ?? false;
      showblockscreen = result.showBlockScreen ?? false;
      showunblockscreen = result.showUnBlockScreen ?? false;
    });
  }

  @override
  void dispose() {
    _nomineenameFocusnode.dispose();
    _nomineerelationFocusNode.dispose();
    _nomineeaddressFocusNode.dispose();
    _nomineephoneFocusNode.dispose();
    _prefCatgFocusnode.dispose();

    super.dispose();
  }

  Future<void> _searchPatient() async {
    String patientIdStr = _patientIdController.text.trim();
    int patientId = int.tryParse(patientIdStr) ?? 0;

    if (patientIdStr.isEmpty) {
      setState(() {});
      return;
    }

    try {
      final data = await _patientdatafetchcontroller.fetchPatientInfo(
          patientId, context);
      if (data.isNotEmpty) {
        setState(() {
          _searchPatientData = data;
        });
        Future.delayed(const Duration(milliseconds: 500), () {
          showPrefCatgsCustomSheet(context);
        });
      } else {
        if (context.mounted) {
          CoreConsts().showCustomSnackBar(
            leading: FontAwesomeIcons.bedPulse,
            context: context,
            showCloseIcon: true,
            borderColor: ColorConstants.brightOrange2,
            message: "Patient Not Found !!",
            subMessage: "Try searching for a new ID or register.",
            color: Colors.deepOrange,
            duration: 3,
          );
        }
      }
    } catch (e) {
      throw Exception('Error occured while fetching patient data');
    }
  }

  void showPrefCatgsCustomSheet(BuildContext context) {
    final TextEditingController searchController = TextEditingController();
    List<dynamic> fullList = [];
    List<dynamic> filteredList = [];

    CustomBottomSheet.show(
      context: context,
      headerText: 'Select Pref.Catg',
      headerIcon: Icons.category,
      builder: (context, scrollController) {
        return FutureBuilder(
          future: prefCatgs.fetchPrefCatg(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CustomProgressIndicator());
            }
            if (snapshot.hasError) {
              return Center(child: Text('Error: ${snapshot.error}'));
            }
            if (!snapshot.hasData) {
              return const Center(child: Text('No data found'));
            }

            // Initialize lists only once
            if (fullList.isEmpty) {
              fullList = (snapshot.data?['data']?['bedcategory'] ?? [])
                  as List<dynamic>;
              filteredList = List.from(fullList);
            }

            return StatefulBuilder(
              builder: (context, setModalState) {
                void filterData(String query) {
                  final input = query.toLowerCase();
                  setModalState(() {
                    filteredList = fullList.where((item) {
                      final displayValue =
                          (item['displayvalue'] ?? '').toString().toLowerCase();
                      final dataValue =
                          (item['datavalue'] ?? '').toString().toLowerCase();
                      final isNumeric = int.tryParse(input) != null;

                      if (isNumeric) {
                        return dataValue == input;
                      } else {
                        return displayValue.contains(input);
                      }
                    }).toList();
                  });
                }

                return Padding(
                  padding: EdgeInsets.only(
                    bottom: MediaQuery.of(context).viewInsets.bottom,
                    left: 5,
                    right: 5,
                    top: 1,
                  ),
                  child: Column(
                    children: [
                      Divider(
                        thickness: 1,
                        color: Colors.blueGrey.shade200,
                      ),

                      // Search bar
                      SearchBarWidget(
                        hintText: 'Search category...',
                        externalController: searchController,
                        needPopUp: false,
                        popUpMenu: () async => null,
                        onChanged: filterData,
                      ),

                      const SizedBox(height: 4),

                      // List of filtered items
                      if (filteredList.length != 0)
                        Expanded(
                          child: ListView.builder(
                            controller: scrollController,
                            itemCount: filteredList.length,
                            itemBuilder: (context, index) {
                              final item = filteredList[index];
                              final displayValue = item['displayvalue'] ?? '';
                              final dataValue = item['datavalue'] ?? 0;

                              return GestureDetector(
                                onTap: () {
                                  prefCatgcontroller.text = displayValue;
                                  datavaluofPrefCatg = dataValue;

                                  Navigator.of(context)
                                      .pop(); // Return selected value
                                },
                                child: selectioncontainer(
                                  context,
                                  displayValue,
                                  FontAwesomeIcons.bed,
                                  null,
                                   null,null
                                ),
                              );
                            },
                          ),
                        ),
                      if (filteredList.length == 0)
                        Expanded(
                            child: Center(
                          child: shownodataimageandmessage(
                              context,
                              CommonImages.nomessagefound,
                              120,
                              170,
                              'NO Data Available',
                              false,
                              '',
                              Colors.grey),
                        ))
                    ],
                  ),
                );
              },
            );
          },
        );
      },
    );
  }

  void clearAllControllers() {
    prefCatgcontroller.clear();
    bedNocontroller.clear();
    wardController.clear();
    sectioncontroller.clear();
    blockcontroller.clear();
    bedcatgcontroller.clear();
    billcatgcontroller.clear();
    nomineenamecontroller.clear();
    nomineerelationcontroller.clear();
    nomineeaddressController.clear();
    nomineephonecontroller.clear();
    paymentcontroller.clear();
    dueCeilingExeedingController.clear();
    concessionController.clear();
    remarksController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: MediaQuery.of(context).size.height + 155,
      width: MediaQuery.of(context).size.width,
      child: Column(
        children: [
          Padding(
            padding:
                const EdgeInsets.only(top: 8, bottom: 6, left: 3, right: 8),
            child: Row(
              children: [
                SearchBarWithButton(
                  focusNode: _patientsearchfocusnod,
                  searchValue:
                      _patientIdController, // The same controller you were using before
                  onPressed: () {
                    _searchPatient();
                  },
                  onSubmitted: (value) {
                    _searchPatient();
                  },
                  onCancelPressed: () {
                    setState(() {
                      // Optional: Clear the input text field
                      _searchPatientData = null;
                      clearAllControllers();
                    });
                  },
                  hintText:
                      'Patient ID...', // You can specify the hint text here
                  inputFormatters: [
                    OnlyDigitsFormatter()
                  ],
                ),
                const Spacer(),
                CustomIconButton(
                  onTap: () {
                    scanBarcode(context, _patientIdController);
                  },
                  icon: Icons.qr_code_scanner,
                  iconSize: 26,
                  buttonSize: 34,
                ),
                CustomIconButton(
                  onTap: () {
                    widget.goback();
                  },
                  icon: Icons.reply,
                  iconSize: 26,
                  buttonSize: 34,
                )
              ],
            ),
          ),
          if (_searchPatientData == null)
            const SizedBox(
              height: 200,
              child: EmptyWidget(
                message: 'Search for an Patient to start',
                messageTextColor: Colors.grey,
                color: Color.fromARGB(255, 82, 94, 119),
                main: "Enter Patient ID",
                mainTextColor: Color.fromARGB(255, 82, 94, 119),
                icon: FontAwesomeIcons.userTie,
              ),
            ),
          if (_searchPatientData != null) ...[
            Padding(
              padding: const EdgeInsets.only(left: 8, right: 8),
              child: PatientCard(
                showendactionpane: (showblockscreen || showunblockscreen || showeditdetails),
                showblockscreen: showblockscreen,
                showunblockscreen: showunblockscreen,
                showPatientBlockScreen: (showblockscreen || showunblockscreen),
                whichScreen: 'Admission',
                goToBookingNotPatientInfo: false,
                bookdoctorfromanotherscreen: true,
                forbedscreensize: false,
                showBillingIndicator: false, //showing prvious billing
            
                consultationcancellation: showconsultationcancellation,
                showleftsideedgecolor:true,

                showstartaction:true,

                enablebookingfrombottomsheet: bookingscreenavailable,
                showCreditIndicator: showpatienthistory,
                showpatintinfo: showpatientdetails,
                admissionData: _searchPatientData![0].admissiondetails,
                jsonData: _searchPatientData![0].consultationdetails,
                bookingData: _searchPatientData![0].bookingdetails,
                showpatienteditdetails: showeditdetails,
                image: _searchPatientData![0].image,
                user: widget.user,
                showrighticon: false,
                patientbill: _searchPatientData![0],
                name: _searchPatientData![0].patientName ?? '',
                age: _searchPatientData![0].fullage,
                discardstatus: _searchPatientData![0].discardmessage ?? '',
                // sex: _searchPatientData![0].sex ?? 'Not Provided',
                sex: _searchPatientData![0].sex?.toLowerCase() == 'm'
                    ? 'Male'
                    : _searchPatientData![0].sex?.toLowerCase() == 'f'
                        ? 'Female'
                        : '',

                phone: _searchPatientData![0].mobileNo,
                patientId: _searchPatientData![0].patientNo.toString(),
                hopapatint: _searchPatientData![0].hoPaPatient ?? 0,
                houseName: _searchPatientData![0].houseName ?? '',
                userId: _searchPatientData![0].patientNo ?? 0,
                postoffice: _searchPatientData![0].postoffice ?? '',
                lastvisiteddate: _searchPatientData![0].lastvisitdate,

                lastvisistconsultantname:
                    _searchPatientData![0].lastvisistconsultantname ?? '',
                concession: _searchPatientData![0].concession ?? '',
                credit: _searchPatientData![0].credit ?? '',
                creditcolor: _searchPatientData![0].creditcolor ?? '',
                concessioncolor: _searchPatientData![0].concessioncolor ?? '',
                admittedstatus: _searchPatientData![0].admittedstatus ?? 0,
                admittedstatuscolor:
                    _searchPatientData![0].admittedstatuscolor ?? '',
                inpatientno: _searchPatientData![0].inpatientno ?? 0,
                mlcstatus: _searchPatientData![0].mlcstatus ?? 0,
                mlcstatuscolor: _searchPatientData![0].mlcstatuscolor ?? '',
                bednumber: _searchPatientData![0].bednumber ?? '',
                wardnumber: _searchPatientData![0].wardnumber ?? '',
                admittedate: _searchPatientData![0].admittedate,
                admittedconsultant: _searchPatientData![0].admittedconsultant,

                // image: _selectedPatient?.imageUrl,
              ),
            ),
            const SizedBox(height: 6),
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Container(
                    decoration: BoxDecoration(
                        border: Border.all(
                            width: 1, color: Colors.blueGrey.shade200)),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 10, top: 8),
                          child: Text(
                            'Bed Details',
                            style: TextStyle(
                                fontSize: FontSizes.subHeading(context) - 2,
                                fontWeight: FontWeight.bold,
                                color: const Color.fromARGB(255, 0, 33, 117)),
                          ),
                        ),
                        const SizedBox(height: 10),
                        Padding(
                          padding: const EdgeInsets.only(
                            right: 10,
                          ),
                          child: SizedBox(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                RefNumberTextField(
                                  isEditable: true,
                                  enableTap: true,
                                  focusNode: _prefCatgFocusnode,
                                  onTap: () {
                                    showPrefCatgsCustomSheet(context);
                                  },
                                  controller: prefCatgcontroller,
                                  hintText:
                                      'Pref.Catg', // Pass custom hint text
                                  hintStyle: TextStyle(
                                      fontWeight: FontWeight.w400,
                                      fontSize: 11,
                                      color: Colors.grey.shade600),
                                  labelText: 'Pref.Catg : ',
                                  requiredMark: true,
                                  isEmptyBorder: true,
                                  inputFormatters: [
                                    FilteringTextInputFormatter.deny(
                                        RegExp(r'.*')),
                                  ],
                                  labelStyle: TextStyle(
                                    fontWeight:
                                        FontWeight.w500, // Customize weight
                                    fontSize: 12, // Customize font size
                                    color:
                                        Colors.blueGrey[600], // Customize color
                                  ),
                                  textStyle: const TextStyle(
                                    fontSize:
                                        12, // Customize text font size inside the TextField
                                    color: Colors.black,
                                    fontWeight: FontWeight
                                        .bold, // Customize text weight
                                  ),
                                ),
                                RefNumberTextField(
                                  isEditable: true,
                                  enableTap: true,
                                  requiredMark: true,
                                  isEmptyBorder: true,
                                  //this inputformators is for blocking users to enter any data
                                  inputFormatters: [
                                    FilteringTextInputFormatter.deny(
                                        RegExp(r'.*')),
                                  ],
                                  onTap: () async {
                                    if (enablebedview == true) {
                                      final selectedBed = await Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (_) => BedListWidget(
                                                  user: widget.user,
                                                  bedDataController:
                                                      BedDataController(),
                                                  neednavigation: false,
                                                  message: '',
                                                  preferredtab: 2,
                                                  admitnow: true,
                                                )),
                                      );

                                      if (selectedBed != null &&
                                          selectedBed is Bed) {
                                        setState(() {
                                          final bed = selectedBed;
                                          bedNocontroller.text =
                                              bed.bedno ?? '';
                                          wardController.text =
                                              bed.wardname ?? '';
                                          blockcontroller.text =
                                              bed.blockname ?? '';
                                          bedcatgcontroller.text =
                                              bed.bedcategoryname ?? '';
                                          sectioncontroller.text =
                                              bed.sectionname ?? '';
                                          billcatgcontroller.text =
                                              bed.billingbedcategoryname ?? '';
                                          dueCeilingExeedingController.text =
                                              '${bed.dueceiling}/${bed.dueexeedinglimit}';
                                        });
                                        FocusScope.of(context).requestFocus(
                                            _nomineenameFocusnode);
                                      }
                                    } else {
                                      if (context.mounted) {
                                        CoreConsts().showCustomSnackBar(
                                          leading: FontAwesomeIcons.bedPulse,
                                          context: context,
                                          showCloseIcon: true,
                                          borderColor: Colors.orange.shade700,
                                          message: "Bed Screen Unavailable",
                                          subMessage:
                                              "Bed Screen is not available for this User",
                                          color: Colors.orange.shade700,
                                          duration: 3,
                                        );
                                      }
                                    }
                                  },
                                  controller: bedNocontroller,
                                  hintText: 'Bed No', // Pass custom hint text
                                  hintStyle: TextStyle(
                                      fontWeight: FontWeight.w400,
                                      fontSize: 11,
                                      color: Colors.grey.shade600),
                                  labelText: 'Bed No : ',
                                  labelStyle: TextStyle(
                                    fontWeight:
                                        FontWeight.w500, // Customize weight
                                    fontSize: 12, // Customize font size
                                    color:
                                        Colors.blueGrey[600], // Customize color
                                  ),
                                  textStyle: const TextStyle(
                                    fontSize:
                                        12, // Customize text font size inside the TextField
                                    color: Colors.black,
                                    fontWeight: FontWeight
                                        .bold, // Customize text weight
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(
                          height: 12,
                        ),
                        Padding(
                          padding: const EdgeInsets.only(
                            right: 10,
                          ),
                          child: SizedBox(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                RefNumberTextField(
                                  isEditable: false,
                                  controller: wardController,
                                  hintText: 'Ward', // Pass custom hint text
                                  hintStyle: TextStyle(
                                      fontWeight: FontWeight.w400,
                                      fontSize: 11,
                                      color: Colors.grey.shade600),
                                  labelText: 'Ward : ',
                                  labelStyle: TextStyle(
                                    fontWeight:
                                        FontWeight.w500, // Customize weight
                                    fontSize: 12, // Customize font size
                                    color: Colors.blueGrey[600],
                                    // Customize color
                                  ),
                                  textStyle: const TextStyle(
                                    fontSize:
                                        12, // Customize text font size inside the TextField
                                    color: Colors.black,
                                    fontWeight: FontWeight
                                        .bold, // Customize text weight
                                  ),
                                ),
                                RefNumberTextField(
                                  isEditable: false,
                                  controller: sectioncontroller,
                                  hintText: 'Section', // Pass custom hint text
                                  hintStyle: TextStyle(
                                      fontWeight: FontWeight.w400,
                                      fontSize: 11,
                                      color: Colors.grey.shade600),
                                  labelText: 'Section : ',
                                  labelStyle: TextStyle(
                                    fontWeight:
                                        FontWeight.w500, // Customize weight
                                    fontSize: 12, // Customize font size
                                    color:
                                        Colors.blueGrey[600], // Customize color
                                  ),
                                  textStyle: const TextStyle(
                                    fontSize:
                                        12, // Customize text font size inside the TextField
                                    color: Colors.black,
                                    fontWeight: FontWeight
                                        .bold, // Customize text weight
                                  ),
                                ),
                                RefNumberTextField(
                                  isEditable: false,
                                  controller: blockcontroller,
                                  hintText: 'Block', // Pass custom hint text
                                  hintStyle: TextStyle(
                                      fontWeight: FontWeight.w400,
                                      fontSize: 11,
                                      color: Colors.grey.shade600),
                                  labelText: 'Block : ',
                                  labelStyle: TextStyle(
                                    fontWeight:
                                        FontWeight.w500, // Customize weight
                                    fontSize: 12, // Customize font size
                                    color:
                                        Colors.blueGrey[600], // Customize color
                                  ),
                                  textStyle: const TextStyle(
                                    fontSize:
                                        12, // Customize text font size inside the TextField
                                    color: Colors.black,
                                    fontWeight: FontWeight
                                        .bold, // Customize text weight
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(
                          height: 12,
                        ),
                        Padding(
                          padding: const EdgeInsets.only(
                            right: 10,
                          ),
                          child: SizedBox(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                RefNumberTextField(
                                  isEditable: false,
                                  controller: bedcatgcontroller,
                                  hintText: 'Bed Catg', // Pass custom hint text
                                  hintStyle: TextStyle(
                                      fontWeight: FontWeight.w400,
                                      fontSize: 11,
                                      color: Colors.grey.shade600),
                                  labelText: 'Bed Catg : ',
                                  labelStyle: TextStyle(
                                    fontWeight:
                                        FontWeight.w500, // Customize weight
                                    fontSize: 12, // Customize font size
                                    color: Colors.blueGrey[600],
                                    // Customize color
                                  ),
                                  textStyle: const TextStyle(
                                    fontSize:
                                        12, // Customize text font size inside the TextField
                                    color: Colors.black,
                                    fontWeight: FontWeight
                                        .bold, // Customize text weight
                                  ),
                                ),
                                RefNumberTextField(
                                  isEditable: false,
                                  controller: billcatgcontroller,
                                  hintText:
                                      'Bill Catg', // Pass custom hint text
                                  hintStyle: TextStyle(
                                      fontWeight: FontWeight.w400,
                                      fontSize: 11,
                                      color: Colors.grey.shade600),
                                  labelText: 'Bill Catg : ',
                                  labelStyle: TextStyle(
                                    fontWeight:
                                        FontWeight.w500, // Customize weight
                                    fontSize: 12, // Customize font size
                                    color:
                                        Colors.blueGrey[600], // Customize color
                                  ),
                                  textStyle: const TextStyle(
                                    fontSize:
                                        12, // Customize text font size inside the TextField
                                    color: Colors.black,
                                    fontWeight: FontWeight
                                        .bold, // Customize text weight
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(
                          height: 8,
                        ),
                        const Divider(thickness: 1, color: Colors.black38),
                        const Divider(
                          thickness: 1,
                          color: Colors.black38,
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 10, top: 4),
                          child: Text(
                            'Nominee Details',
                            style: TextStyle(
                                fontSize: FontSizes.subHeading(context) - 2,
                                fontWeight: FontWeight.bold,
                                color: const Color.fromARGB(255, 0, 33, 117)),
                          ),
                        ),
                        const SizedBox(height: 10),
                        Padding(
                          padding: const EdgeInsets.only(
                            right: 10,
                          ),
                          child: SizedBox(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                RefNumberTextField(
                                  focusNode: _nomineenameFocusnode,
                                  isEditable: true,
                                  controller:nomineenamecontroller,
                                  hintText: 'Name', // Pass custom hint text
                                  hintStyle: TextStyle(
                                      fontWeight: FontWeight.w400,
                                      fontSize: 11,
                                      color: Colors.grey.shade600),

                                  labelText: 'Name : ',
                                  onsubmitted: (_) {
                                    FocusScope.of(context).requestFocus(
                                        _nomineerelationFocusNode);
                                  },
                                  inputFormatters: [
                                    FilteringTextInputFormatter.allow(RegExp(
                                        r'[a-zA-Z .]')), // Allow letters, spaces, and dot
                                    custom.SafeUpperCaseTextFormatter(),
                                  ],
                                  labelStyle: TextStyle(
                                    fontWeight:
                                        FontWeight.w500, // Customize weight
                                    fontSize: 12, // Customize font size
                                    color:
                                        Colors.blueGrey[600], // Customize color
                                  ),
                                  textStyle: const TextStyle(
                                    fontSize:
                                        12, // Customize text font size inside the TextField
                                    color: Colors.black,
                                    fontWeight: FontWeight
                                        .bold, // Customize text weight
                                  ),
                                ),
                                RefNumberTextField(
                                  focusNode: _nomineerelationFocusNode,
                                  isEditable: true,
                                  controller: nomineerelationcontroller,
                                  hintText: 'Relation', // Pass custom hint text

                                  hintStyle: TextStyle(
                                      fontWeight: FontWeight.w400,
                                      fontSize: 11,
                                      color: Colors.grey.shade600),
                                  labelText: 'Relation : ',
                                  labelStyle: TextStyle(
                                    fontWeight:
                                        FontWeight.w500, // Customize weight
                                    fontSize: 12, // Customize font size
                                    color:
                                        Colors.blueGrey[600], // Customize color
                                  ),
                                  onsubmitted: (_) {
                                    FocusScope.of(context)
                                        .requestFocus(_nomineeaddressFocusNode);
                                  },
                                  inputFormatters: [
                                    custom.SafeUpperCaseTextFormatter(),
                                  ],
                                  textStyle: const TextStyle(
                                    fontSize:
                                        12, // Customize text font size inside the TextField
                                    color: Colors.black,
                                    fontWeight: FontWeight
                                        .bold, // Customize text weight
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(
                          height: 12,
                        ),
                        Padding(
                          padding: const EdgeInsets.only(
                            right: 10,
                          ),
                          child: SizedBox(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                RefNumberTextField(
                                  focusNode:_nomineeaddressFocusNode,
                                  isEditable: true,
                                  controller: nomineeaddressController,
                                  hintText: 'Address', // Pass custom hint text
                                  hintStyle: TextStyle(
                                      fontWeight: FontWeight.w400,
                                      fontSize: 11,
                                      color: Colors.grey.shade600),
                                  labelText: 'Address : ',
                                  labelStyle: TextStyle(
                                    fontWeight:
                                        FontWeight.w500, // Customize weight
                                    fontSize: 12, // Customize font size
                                    color: Colors.blueGrey[600],
                                    // Customize color
                                  ),
                                  textStyle: const TextStyle(
                                    fontSize:
                                        12, // Customize text font size inside the TextField
                                    color: Colors.black,
                                    fontWeight: FontWeight
                                        .bold, // Customize text weight
                                  ),
                                  onsubmitted: (_) {
                                    FocusScope.of(context)
                                        .requestFocus(_nomineephoneFocusNode);
                                  },
                                  inputFormatters: [
                                    custom.SafeUpperCaseTextFormatter(),
                                  ],
                                ),
                                RefNumberTextField(
                                  focusNode:_nomineephoneFocusNode,
                                  isEditable: true,
                                  controller: nomineephonecontroller,
                                  hintText: 'Phone', // Pass custom hint text
                                  hintStyle: TextStyle(
                                      fontWeight: FontWeight.w400,
                                      fontSize: 11,
                                      color: Colors.grey.shade600),
                                  labelText: 'Phone : ',
                                  labelStyle: TextStyle(
                                    fontWeight:
                                        FontWeight.w500, // Customize weight
                                    fontSize: 12, // Customize font size
                                    color:
                                        Colors.blueGrey[600], // Customize color
                                  ),

                                  textStyle: const TextStyle(
                                    fontSize:
                                        12, // Customize text font size inside the TextField
                                    color: Colors.black,
                                    fontWeight: FontWeight
                                        .bold, // Customize text weight
                                  ),
                                  inputFormatters: [
                                    FilteringTextInputFormatter.allow(
                                        RegExp(r'[0-9]')),
                                    LengthLimitingTextInputFormatter(10),
                                    custom.SafeUpperCaseTextFormatter(),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(
                          height: 8,
                        ),
                        const Divider(thickness: 1, color: Colors.black38),
                        const Divider(
                          thickness: 1,
                          color: Colors.black38,
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 10, top: 4),
                          child: Text(
                            'Payment Details',
                            style: TextStyle(
                                fontSize: FontSizes.subHeading(context) - 2,
                                fontWeight: FontWeight.bold,
                                color: const Color.fromARGB(255, 0, 33, 117)),
                          ),
                        ),
                        const SizedBox(height: 10),
                        Padding(
                          padding: const EdgeInsets.only(
                            right: 10,
                          ),
                          child: SizedBox(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                RefNumberTextField(
                                  isEditable: true,
                                  controller: paymentcontroller,
                                  hintText: 'Payment', // Pass custom hint text
                                  labelText: 'Payment : ',
                                  hintStyle: TextStyle(
                                      fontWeight: FontWeight.w400,
                                      fontSize: 11,
                                      color: Colors.grey.shade600),
                                  labelStyle: TextStyle(
                                    fontWeight:
                                        FontWeight.w500, // Customize weight
                                    fontSize: 12, // Customize font size
                                    color:
                                        Colors.blueGrey[600], // Customize color
                                  ),
                                  textStyle: const TextStyle(
                                    fontSize:
                                        12, // Customize text font size inside the TextField
                                    color: Colors.black,
                                    fontWeight: FontWeight
                                        .bold, // Customize text weight
                                  ),
                                ),
                                RefNumberTextField(
                                  isEditable: false,
                                  isEmptyBorder: true,
                                  controller: dueCeilingExeedingController,
                                  labelText: 'Due Ceiling/Exeeding Details : ',
                                  labelStyle: TextStyle(
                                    fontWeight:
                                        FontWeight.w500, // Customize weight
                                    fontSize: 10, // Customize font size
                                    color:
                                        Colors.blueGrey[600], // Customize color
                                  ),
                                  textStyle: const TextStyle(
                                    fontSize:
                                        13, // Customize text font size inside the TextField
                                    color: Colors.red,
                                    fontWeight: FontWeight
                                        .bold, // Customize text weight
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
                        Padding(
                          padding: const EdgeInsets.only(
                            right: 10,
                          ),
                          child: SizedBox(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                RefNumberTextField(
                                  isEditable: false,
                                  controller:concessionController,
                                  hintText: 'Conc.', // Pass custom hint text
                                  labelText: 'Conc. : ',
                                  hintStyle: TextStyle(
                                      fontWeight: FontWeight.w400,
                                      fontSize: 11,
                                      color: Colors.grey.shade600),
                                  labelStyle: TextStyle(
                                    fontWeight:
                                        FontWeight.w500, // Customize weight
                                    fontSize: 12, // Customize font size
                                    color:
                                        Colors.blueGrey[600], // Customize color
                                  ),
                                  textStyle: TextStyle(
                                    fontSize:
                                        12, // Customize text font size inside the TextField
                                    color: Colors.blueGrey[700],
                                    fontWeight: FontWeight
                                        .bold, // Customize text weight
                                  ),
                                ),
                                RefNumberTextField(
                                  isEditable: true,
                                  controller: remarksController,
                                  hintText: 'Remarks',
                                  labelText: 'Remarks : ',
                                  labelStyle: TextStyle(
                                    fontWeight:
                                        FontWeight.w500, // Customize weight
                                    fontSize: 10, // Customize font size
                                    color:
                                        Colors.blueGrey[600], // Customize color
                                  ),
                                  textStyle: const TextStyle(
                                    fontSize:
                                        12, // Customize text font size inside the TextField
                                    color: Colors.black,
                                    fontWeight: FontWeight
                                        .bold, // Customize text weight
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(
                          height: 15,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            )
          ]
        ],
      ),
    );
  }
}
