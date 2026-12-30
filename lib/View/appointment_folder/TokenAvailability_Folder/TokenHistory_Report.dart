// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:font_awesome_flutter/font_awesome_flutter.dart';
// import 'package:homes/Controllers/Booking_Screen_Controllers/Doctor_FullList_Controller.dart';
// import 'package:homes/Controllers/Booking_Screen_Controllers/Doctor_List_Controllers.dart';
// import 'package:homes/Global_Widgets/Appbars/CommonAppbar.dart';
// import 'package:homes/Global_Widgets/Buttons/Custom_Button.dart';
// import 'package:homes/Global_Widgets/Common_Floatingactionbutton.dart';
// import 'package:homes/Global_Widgets/CustomBottomsheet.dart';
// import 'package:homes/Global_Widgets/Custom_TextFields/Advance_Refund_Textfield.dart';
// import 'package:homes/Global_Widgets/Cards/Doctor_Card/Doctortile.dart';
// import 'package:homes/Global_Widgets/Dialogue_Boxes/error_dialogue_boxes_helper_method.dart';
// import 'package:homes/Global_Widgets/Emptywidget.dart';
// import 'package:homes/Global_Widgets/Search_bars/Filter_SearchBar.dart';
// import 'package:homes/Global_Widgets/Selection_Containers_insidelist.dart';
// import 'package:homes/Models/Booking_Screen_Models/Doctor_List_Model.dart';
// import 'package:homes/Models/Login_Screen_Model.dart';
// import 'package:homes/Providers/Color_Changer_provider.dart';
// import 'package:homes/Services/Color_Folder/color_consts.dart';
// import 'package:homes/Services/Color_Folder/core_consts.dart';
// import 'package:homes/Services/Fontsize.dart';
// import 'package:homes/Services/Http_Service.dart' show HTTPService;
// import 'package:homes/Services/Normal_Printer.dart';
// import 'package:homes/View/Booking_Screen_Files/TokenHistory_Folder/Monthpicker.dart';
// import 'package:intl/intl.dart';
// import 'package:flutter_material_design_icons/flutter_material_design_icons.dart';
// import 'package:provider/provider.dart';
// import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

// class DoctorsFullListScreen extends StatefulWidget {
//   final LoginModel user;
//   final String? selectedDoctorName;
//   final int? selectedHosuConsultant;

//   const DoctorsFullListScreen({
//     super.key,
//     required this.user,
//    this.selectedDoctorName,
//    this.selectedHosuConsultant,
//   });

//   @override
//   _DoctorDetailScreenState createState() => _DoctorDetailScreenState();
// }

// class _DoctorDetailScreenState extends State<DoctorsFullListScreen> {
//   TextEditingController consultantcontroller = TextEditingController();
//   TextEditingController clinicalunitcontroller = TextEditingController();
//   TextEditingController monthController = TextEditingController();
//   final doctorlistcontroller = DoctorListController();
//   Uint8List? pdfdata;

//   int consultant = 0;
//   int clinicalunit = 0;

//   DoctorsList? doctorslist;
//   bool showdoctorlist = false;
//   bool showclinicallist = false;
//   String? selectedFromDate;
//   String? selectedToDate;
//   bool isSearchPressd = false;
//   bool _hasPrinted = false;

//   final doctorfulllistcontroller = DoctorFullListController();

//   @override
//   void initState() {
//     super.initState();
//     _loadDoctorList();

//     final controllers = {
//       consultantcontroller: () {
//         if (consultantcontroller.text.isEmpty) consultant = 0;
//       },
//       clinicalunitcontroller: () {
//         if (clinicalunitcontroller.text.isEmpty) clinicalunit = 0;
//       },
//     };

//     controllers.forEach((controller, onEmpty) {
//       controller.addListener(() {
//         onEmpty(); // handle empty text
//         setState(() {}); // refresh UI
//       });
//     });
//   }

//   Future<void> _loadDoctorList() async {
//     final result = await doctorlistcontroller.doctorCards();

//     // Check if the widget is still mounted before updating state
//     if (!mounted) return;

//     if (result != null && result.data.allDoctorList.isNotEmpty) {
//       setState(() {
//         doctorslist = result;
//       });
//     }

//     if(widget.selectedHosuConsultant != null && widget.selectedDoctorName !=null){
//       consultant = widget.selectedHosuConsultant ?? 0; 
//       consultantcontroller.text = widget.selectedDoctorName ?? '';
//     } 


//   }

//   @override
//   Widget build(BuildContext context) {
//     final screenWidth = MediaQuery.of(context).size.width;

//     return Scaffold(
//       appBar: CommonAppbar(
//         user: widget.user,
//         name: widget.user.data?.userdata.username ?? '',
//         dept: widget.user.data?.userdata.department ?? '',
//         showActions: true,
//         showbaseButton: true,
//         baseFunction: () {
//           _performbackaction();
//         },
//       ),
//       body: Padding(
//         padding: const EdgeInsets.only(left: 4, right: 4, top: 7, bottom: 7),
//         child: Center(
//           child: Container(
//             width: screenWidth > 820 ? 800 : screenWidth * 0.95,
//             decoration: BoxDecoration(
//               border: Border.all(width: 1, color: Colors.blueGrey.shade200),
//               borderRadius: BorderRadius.circular(0),
//             ),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
                
//                 Container(
//                   width: double.infinity,
//                   decoration: BoxDecoration(
//                     color: Colors.grey[50],
//                     borderRadius: const BorderRadius.only(
//                       topLeft: Radius.circular(3),
//                       topRight: Radius.circular(3),
//                     ),
//                   ),
//                   child: Padding(
//                     padding: const EdgeInsets.all(8.0),
//                     child: Row(
//                       children: [
//                         Text(
//                           'Token History',
//                           style: TextStyle(
//                             fontWeight: FontWeight.bold,
//                             fontSize: FontSizes.subHeading(context),
//                             color: Colors.blueGrey.shade800,
//                           ),
//                         ),
//                         const Spacer(),
//                         Icon(
//                           MdiIcons.noteSearch,
//                           size: 20,
//                           color:
//                               Provider.of<ColorNotifier>(context).selectedColor,
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//                 const SizedBox(
//                   height: 10,
//                 ),
//                 SizedBox(
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       RefNumberTextField(
//                         height: 33,
//                         isEditable:
//                             clinicalunitcontroller.text.isEmpty ? true : false,
//                         enableTap:
//                             clinicalunitcontroller.text.isEmpty ? true : false,
//                         prefixIcon: FontAwesomeIcons.userDoctor,
//                         size: 16,
//                         controller: consultantcontroller,

//                         inputFormatters: [
//                           FilteringTextInputFormatter.deny(RegExp(r'.*')),
//                         ],
//                         onTap: () {
//                           if (doctorslist != null) {
//                             showdoctorlist = true;
//                             showclinicallist = false;

//                             _openConsultantBottomSheet(
//                                 doctorslist!,
//                                 'Consultant List',
//                                 showdoctorlist,
//                                 showclinicallist);
//                           } else {}
//                         },

//                         hintText: 'Enter consultant', // Pass custom hint text
//                         hintStyle: const TextStyle(fontSize: 11),

//                         textStyle: const TextStyle(
//                             fontSize: 12, fontWeight: FontWeight.bold),
//                         labelText: 'Consultant:',
//                         labelStyle: TextStyle(
//                           fontWeight: FontWeight.bold, // Customize weight
//                           fontSize: 12, // Customize font size
//                           color: Colors.blueGrey[600], // Customize color
//                         ),
//                       ),
//                       RefNumberTextField(
//                         height: 33,
//                         isEditable:
//                             consultantcontroller.text.isEmpty ? true : false,
//                         enableTap:
//                             consultantcontroller.text.isEmpty ? true : false,
//                         controller: clinicalunitcontroller,
//                         inputFormatters: [
//                           FilteringTextInputFormatter.deny(RegExp(r'.*')),
//                         ],
//                         onTap: () {
//                           if (doctorslist != null) {
//                             showdoctorlist = false;
//                             showclinicallist = true;
//                             _openConsultantBottomSheet(
//                                 doctorslist!,
//                                 'Clinical Units',
//                                 showdoctorlist,
//                                 showclinicallist);
//                           } else {}
//                         },
//                         prefixIcon: FontAwesomeIcons.userDoctor,
//                         size: 16,
//                         textStyle: const TextStyle(
//                             fontSize: 12, fontWeight: FontWeight.bold),
//                         hintText:
//                             'Enter Clinical Unit', // Pass custom hint text
//                         hintStyle: const TextStyle(fontSize: 11),
//                         // controller: _ReceptNoController,
//                         labelText: 'Clinical Unit:',
//                         labelStyle: TextStyle(
//                           fontWeight: FontWeight.bold, // Customize weight
//                           fontSize: 12, // Customize font size
//                           color: Colors.blueGrey[600], // Customize color
//                         ),
//                       ),
//                       const SizedBox(
//                         width: 10,
//                       )
//                     ],
//                   ),
//                 ),
//                 const SizedBox(height: 10),
//                 SizedBox(
//                   child: Padding(
//                     padding: const EdgeInsets.only(right: 8),
//                     child: Row(
//                       children: [
//                         RefNumberTextField(
//                           controller: monthController,
//                           onChanged: (_) {
//                             selectedFromDate = null;
//                             selectedToDate = null;
//                             monthController.text = '';
//                           },
//                           isEmptyBorder: true,
//                           requiredMark: true,
//                           onTap: () async {
//                             await showCustomMonthPicker(
//                               context: context,
//                               onMonthSelected: (from, to) {
//                                 monthController.text =
//                                     "From: ${DateFormat('dd/MM/yyyy').format(from)}  To: ${DateFormat('dd/MM/yyyy').format(to)}";

//                                 // Optional: Save from & to if you need them elsewhere

//                                 selectedFromDate = DateFormat('yyyy-MM-dd').format(from);
//                                 selectedToDate = DateFormat('yyyy-MM-dd').format(to);
//                               },
//                             );
                            
                            
//                           },
//                           isEditable: true,
//                           enableTap: true,
//                           prefixIcon: Icons.calendar_month,
//                           labelText: 'Month:',
//                           hintText: 'Enter Month',
//                           height: 33,
//                           size: 16,
//                           hintStyle: const TextStyle(fontSize: 11),
//                           textStyle: const TextStyle(
//                               fontSize: 12, fontWeight: FontWeight.bold),
//                           labelStyle: TextStyle(
//                             fontWeight: FontWeight.bold,
//                             fontSize: FontSizes.body(context),
//                             color: Colors.blueGrey[600],
//                           ),
//                         ),
//                         const SizedBox(
//                           width: 8,
//                         ),
//                         Padding(
//                           padding: const EdgeInsets.only(top: 20),
//                           child: SizedBox(
//                             height: 31,
//                             child: CustomButton(
//                               onPressed: isSearchPressd
//                                   ? () {}
//                                   : () async {
//                                       if ((consultantcontroller
//                                                   .text.isNotEmpty ||
//                                               clinicalunitcontroller
//                                                   .text.isNotEmpty) &&
//                                           (selectedFromDate != null &&
//                                               selectedToDate != null)) {
//                                         setState(() {
//                                           isSearchPressd =
//                                               true; // show progress indicator
//                                         });

//                                         try {
//                                           final datas =
//                                               await doctorfulllistcontroller
//                                                   .fetchDoctorFullListPdf(
//                                             consultant,
//                                             clinicalunit,
//                                             selectedFromDate ?? '',
//                                             selectedToDate ?? '',
//                                           );
//                                           setState(() {
//                                             pdfdata =
//                                                 datas; // update UI with new PDF data
//                                             isSearchPressd = false;
//                                           });
//                                         } catch (e) {


//                                           if (mounted) {
//                                             CoreConsts().showCustomSnackBar(
//                                               leading:
//                                                   FontAwesomeIcons.exclamation,
//                                               context: context,
//                                               showCloseIcon: true,
//                                               borderColor:
//                                                   ColorConstants.brightRed,
//                                               message: 'Failed!',
//                                               subMessage:
//                                                   'Unable to fetch PDF. Please try again.',
//                                               color: Colors.red.shade700,
//                                               duration: 3,
//                                             );
//                                           }

//                                           setState(() {
//                                             isSearchPressd = false;
//                                           });
//                                         }
//                                       } else {
//                                         setState(() {
//                                           isSearchPressd = false;
//                                         });
//                                         if (context.mounted) {
//                                           CoreConsts().showCustomSnackBar(
//                                             leading:
//                                                 FontAwesomeIcons.exclamation,
//                                             context: context,
//                                             showCloseIcon: true,
//                                             borderColor:
//                                                 ColorConstants.brightOrange,
//                                             message: 'Input Required!',
//                                             subMessage:
//                                                 'Choose a consultant/unit and month before searching.',
//                                             color: Colors.orange.shade700,
//                                             duration: 3,
//                                           );
//                                         }
//                                       }
//                                     },
//                               text: isSearchPressd ? 'Wait...' : 'Search',
//                               backgroundColor: isSearchPressd
//                                   ? Colors.green
//                                   : Provider.of<ColorNotifier>(context,
//                                           listen: false)
//                                       .selectedColor,
//                               icon: isSearchPressd
//                                   ? null
//                                   : Icons.file_copy_outlined,
//                               iconSize: 18,
//                               fontSize: FontSizes.body(context),
//                               shape: RoundedRectangleBorder(
//                                   borderRadius: BorderRadius.circular(2)),
//                             ),
//                           ),
//                         )
//                       ],
//                     ),
//                   ),
//                 ),
//                 const SizedBox(
//                   height: 5,
//                 ),
//                 Divider(
//                   color: Colors.blueGrey.shade200,
//                 ),
//                 if (pdfdata != null && pdfdata!.isNotEmpty)
//                   Expanded(
//                     child: SfPdfViewer.memory(
//                       pdfdata!,
//                       canShowPaginationDialog: true,
//                       canShowScrollHead: true,
//                       enableTextSelection: true,
//                     ),
//                   )
//                 else
//                   Column(
//                     children: [
//                       const SizedBox(
//                         height: 100,
//                       ),
//                       Center(
//                         child: EmptyWidget(
//                           message: "Tap 'Search' to generate your report",
//                           messageTextColor: Colors.grey,
//                           color: const Color.fromARGB(255, 82, 94, 119),
//                           main: "No PDF Report Found",
//                           mainTextColor: const Color.fromARGB(255, 82, 94, 119),
//                           icon: MdiIcons.fileSearch,
//                         ),
//                       ),
//                     ],
//                   ),
//               ],
//             ),
//           ),
//         ),
//       ),
//       floatingActionButton: (pdfdata != null)
//           ? commonFloatingActionButton(
//               context: context,
//               height: 40,
//               width: 40,
//               herotag: 'Print_Pdf',
//               topicon: Icons.print,
//               buttonname: _hasPrinted ? 'Wait...' : 'Report',
//               SizedBoxheight_between_topicon_and_text: 0,
//               buttoncolor: _hasPrinted
//                   ? Colors.green
//                   : Provider.of<ColorNotifier>(context).selectedColor,
//               topiconsize: 22,
//               onPressed: () async {
//                 if (!_hasPrinted) {
//                   setState(() {
//                     _hasPrinted = true; // Prevent multiple prints
//                   });

//                   try {
//                     // Await the print function if it returns a Future
//                     await printallPdf(
//                         pdfdata!, context, HTTPService.defaultprinter);
//                   } catch (e) {
//                     //
//                   } finally {
//                     setState(() {
//                       _hasPrinted = false;
//                     });
//                   }
//                 }
//               },
//             )
//           : null,
//     );
//   }

//   void _performbackaction() {
//     bool allEmpty = consultantcontroller.text.isEmpty &&
//         clinicalunitcontroller.text.isEmpty &&
//         monthController.text.isEmpty;

//     if (allEmpty) {
//       // All fields empty → just go back
//       Navigator.pop(context);
//     } else {
//       // At least one field has value → show warning dialog
//       showLeaveWithoutConsultingDialog.show(
//         context: context,
//         confirmButtonColor: Colors.white,
//         headerBackgroundColor: Colors.red.shade600,
//         heading: 'Leave Token History Screen?',
//         message:
//             'You have unsaved data in the current screen. Do you want to leave?',
//         cancelButtonText: 'No',
//         confirmButtonText: 'Yes',
//         headingTextColor: Colors.white,
//         cancelbuttoncolor: Colors.red.shade600,
//         confirmbuttontextcolor: Colors.grey.shade700,
//         cancelButtonTextcolor: Colors.white,
//         onConfirm: () {
//           Navigator.pop(context);
//         },
//       );
//     }
//   }

//   void _openConsultantBottomSheet(
//     DoctorsList doctorslist,
//     String headertext,
//     bool showdoctorlist,
//     bool showclinicallist,
//   ) {
//     TextEditingController searchController = TextEditingController();
//     String searchQuery = '';
//     CustomBottomSheet.show(
//       backgroundColor: Colors.white,
//       context: context,
//       headerIcon: showdoctorlist
//           ? FontAwesomeIcons.userDoctor
//           : FontAwesomeIcons.notesMedical,
//       headerText: headertext,
//       builder: (BuildContext context, ScrollController scrollController) {
//         return StatefulBuilder(
//           builder: (context, setModalState) {
//             final String query = searchQuery.toLowerCase();
//             // Filter doctors based on search query
//             final List<Doctor> filteredDoctors =
//                 doctorslist.data.allDoctorList.where((doctor) {
//               final name = doctor.username?.toLowerCase() ?? '';
//               final hosu =
//                   doctor.hosuconsultant?.toString().toLowerCase() ?? '';
//               final clinical = doctor.clinicalunit.toLowerCase();
//               return name.contains(query) ||
//                   hosu == query ||
//                   clinical.contains(query);
//             }).toList();
//             final q = searchQuery.trim();
//             final qInt = int.tryParse(q); // null if not a number
//             final exactMatches = doctorslist.data.allDoctorList
//                 .where((d) => qInt != null && d.hosuclinicalunit == qInt)
//                 .toList();

//             final partialMatches = doctorslist.data.allDoctorList
//                 .where((d) =>
//                     d.clinicalunit.toLowerCase().contains(q.toLowerCase()) &&
//                     (qInt == null || d.hosuclinicalunit != qInt))
//                 .toList();

//             final filteredClinicalUnits = {
//               for (var d in [...exactMatches, ...partialMatches])
//                 d.clinicalunit: d.hosuclinicalunit,
//             };

//             return Padding(
//               padding: EdgeInsets.only(
//                 bottom: MediaQuery.of(context).viewInsets.bottom,
//                 left: 6,
//                 right: 6,
//                 top: 0,
//               ),
//               child: Column(
//                 children: [
//                   SearchBarWidget(
//                     width: double.infinity,
//                     hintText: "Consultants / Dept...",
//                     onTapOutside: (p0) => FocusScope.of(context).unfocus(),
//                     popUpMenu: () => null,
//                     needPopUp: false,
//                     needOnChanged: true,
//                     needController: false,
//                     externalController: searchController,
//                     onChanged: (value) {
//                       setModalState(() {
//                         searchQuery = value;
//                       });
//                     },
//                   ),
//                   const SizedBox(height: 8),

//                   // Doctor View
//                   if (showdoctorlist && !showclinicallist) ...[
//                     Expanded(
//                       child: ListView.builder(
//                         controller: scrollController,
//                         itemCount: filteredDoctors.length,
//                         itemBuilder: (context, index) {
//                           final doctor = filteredDoctors[index];
//                           return DoctorTile(
//                             ShowTokenhistory: false,
//                             needEndSliding: false,
//                             onTap: () {
//                               consultantcontroller.text = doctor.username;
//                               consultant = doctor.hosuconsultant;
//                               Navigator.pop(context);
//                             },
//                             fromadvancesearch: false,
//                             showinvestigationimage: false,
//                             name: doctor.username,
//                             clinicalUnit: doctor.clinicalunit,
//                             patientName: '',
//                             hosuconsultant: doctor.hosuconsultant,
//                             user: widget.user,
//                             consultationremarks: doctor.consultationremarks,
//                             displayenglish: doctor.displayenglish,
//                             currenttoken: doctor.currenttoken,
//                             consultationdays: doctor.consultationdays
//                                 .map((e) => e.day)
//                                 .toList(),
//                             opDays: doctor.opdays.map((e) => e.day).toList(),
//                             qualification: doctor.qualification,
//                             experience: doctor.experience,
//                             imageUrl: doctor.imageurl,
//                             offtheswipe: false,
//                             recentlyvisited: doctor.recentlyvisited,
//                           );
//                         },
//                       ),
//                     ),
//                   ]

//                   // Clinical Unit View
//                   else ...[
//                     // Expanded(
//                     //   child: ListView.builder(
//                     //     controller: scrollController,
//                     //     itemCount: filteredClinicalUnits.length,
//                     //     itemBuilder: (context, index) {
//                     //       final unit = filteredClinicalUnits[index];
//                     //       return GestureDetector(
//                     //           onTap: () {
//                     //             clinicalunitcontroller.text = unit;
//                     //             clinicalunit
//                     //             Navigator.pop(context);
//                     //           },
//                     //           child: selectioncontainer(context, unit,
//                     //               FontAwesomeIcons.notesMedical));
//                     //     },
//                     //   ),
//                     // ),

//                     Expanded(
//                       child: ListView.builder(
//                         controller: scrollController,
//                         itemCount: filteredClinicalUnits.length,
//                         itemBuilder: (context, index) {
//                           final entry =
//                               filteredClinicalUnits.entries.elementAt(index);
//                           final unitName = entry.key;
//                           final unitId = entry.value;

//                           return GestureDetector(
//                             onTap: () {
//                               clinicalunitcontroller.text = unitName;
//                               // store the ID if needed
//                               clinicalunit = unitId;
//                               Navigator.pop(context);
//                             },
//                             child: selectioncontainer(
//                               context,
//                               "$unitName - ( $unitId )", // 👈 show ID beside name
//                               FontAwesomeIcons.notesMedical,
//                             ),
//                           );
//                         },
//                       ),
//                     ),
//                   ],
//                 ],
//               ),
//             );
//           },
//         );
//       },
//     );
//   }
// }
