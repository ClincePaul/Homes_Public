// import 'dart:io';
// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:flutter/material.dart';
// import 'package:homes/Controllers/printer_controllers/printer_list_fetch.dart';
// import 'package:homes/Global_Widgets/CustomBottomsheet.dart';
// import 'package:homes/Global_Widgets/Buttons/Custom_Button.dart';
// import 'package:homes/Global_Widgets/Custom_Footers/Custom_Footer.dart';
// import 'package:homes/View/Starting_Folder/footer_navigation.dart';
// import 'package:homes/View/Starting_Folder/footer_navigation_for_adv_searches.dart';
// import 'package:homes/Global_Widgets/Custom_TextFields/Custom_Textfield.dart';
// import 'package:homes/Global_Widgets/Selection_Containers_insidelist.dart';
// import 'package:homes/Models/AdvanceSearch_Models/AdvanceSearch_Model.dart';
// import 'package:homes/Models/Login_Screen_Model.dart';
// import 'package:homes/Providers/Color_Changer_provider.dart';
// import 'package:homes/Global_Widgets/notifications/FlushBar.dart';
// import 'package:homes/Global_Widgets/notifications/core_consts.dart';
// import 'package:homes/constants/assets_image_constants.dart';
// import 'package:homes/constants/network_image_constants.dart';
// import 'package:homes/theme/base/app_fontsize.dart';
// import 'package:homes/Services/Http_Service.dart';
// import 'package:homes/Providers/Starting_Page_Provider.dart';
// import 'package:homes/View/Starting_Folder/printer_selection.dart';
// import 'package:provider/provider.dart';

// class HomesStartingPage extends StatefulWidget {
//   final LoginModel user;
//   final bool section;

//   const HomesStartingPage({
//     super.key,
//     required this.user,
//     required this.section,
//   });

//   @override
//   State<HomesStartingPage> createState() => _HomesStartingPageState();
// }

// class _HomesStartingPageState extends State<HomesStartingPage> {
//   List<realavailableoptiondetails> availableRightsForScreen = [];
//   List<realavailableoptions> realavailableoptionslist = [];

//   final TextEditingController sectioncontroller = TextEditingController();
//   final TextEditingController financialyearcontroller = TextEditingController();
//   final printersController = MobilePrintersList();
//   List<Map<String, dynamic>> labelPrintersList = [];
//   List<Map<String, dynamic>> cardPrintersList = [];
//   List<Map<String, dynamic>> defaultPrintersList = [];

//   int? selectedSuCompany;
//   int? selectedSuFinancialYear;
//   int financialyearvaluefromdialoguebox = 0;
//   int sectionvaluefromdialoguebox = 0;

//   String sectioncontrollerfromdialoguebox = '';
//   String financialyearcontrollerfromdialoguebox = '';
//   String sectioncontrollerfrominitstate = '';
//   String financialyearcontrollerfrominitstate = '';
//   String imageUrl = '';
//   String address = '';

//   bool validator = false;
//   Future<PatientSearchModel>? futureData;

//   @override
//   void initState() {
//     super.initState();
//     if (widget.section == true) {
//       final sectionList = widget.user.data?.sections ?? [];
//       Section? selectedSection;

//       try {
//         selectedSection =
//             sectionList.firstWhere((section) => section.selected == true);
//       } catch (_) {
//         selectedSection = null;
//       }
//       if (selectedSection != null && sectioncontroller.text.isEmpty) {
//         sectioncontroller.text = selectedSection.sectionname;
//         selectedSuCompany = selectedSection.sucompany;
//         imageUrl = selectedSection.imageUrl ?? '';
//         address = selectedSection.address ?? '';
//       } else if (sectioncontroller.text.isEmpty) {
//         sectioncontroller.text = '';
//         selectedSuCompany = null;
//         imageUrl = '';
//         address = '';
//       }

//       final yearList = widget.user.data?.Financialyears ?? [];

//       final selectedYear = yearList.firstWhere(
//         (fy) => fy.selected == true,
//         orElse: () => Financialyear(
//           Sufinancialyear: 0,
//           Finanacialyearname: '',
//           selected: false,
//         ),
//       );

//       if (selectedYear.Finanacialyearname.isNotEmpty &&
//           financialyearcontroller.text.isEmpty) {
//         financialyearcontroller.text = selectedYear.Finanacialyearname;
//         selectedSuFinancialYear = selectedYear.Sufinancialyear;
//       } else if (financialyearcontroller.text.isEmpty) {
//         financialyearcontroller.text = '';
//         selectedSuFinancialYear = null;
//       }

// //initally assigning datas to providers
//       if (selectedSuCompany != null &&
//           selectedSuFinancialYear != null &&
//           sectioncontroller.text.isNotEmpty &&
//           financialyearcontroller.text.isNotEmpty) {
//         WidgetsBinding.instance.addPostFrameCallback((_) {
//           if (mounted) {
//             context.read<startingpageprovider>().getvaluefromselection(
//                   selectionvalue: selectedSuCompany!,
//                   finanacialyearvalue: selectedSuFinancialYear!,
//                   sectionname: sectioncontroller.text,
//                   finanacialyeaname: financialyearcontroller.text,
//                   isenter: false,
//                   addressdata: address,
//                   imageurl: imageUrl,
//                 );
//           }
//         });
//       }
//     } else {
//       //this else block will only works whn we navigate to base page from all other screens except from loginscreen
//       WidgetsBinding.instance.addPostFrameCallback((_) {
//         if (!mounted) return;

//         final provider = context.read<startingpageprovider>();
//         final isEnterPressed = provider.isenter;

//         if (isEnterPressed == false) {
//           //thsi is enter pressed is to identify whether the user select another section name from then dialogue box
//           if (selectedSuCompany != null &&
//               selectedSuFinancialYear != null &&
//               sectioncontroller.text.isNotEmpty &&
//               financialyearcontroller.text.isNotEmpty) {
//             provider.getvaluefromselection(
//               selectionvalue: selectedSuCompany!,
//               finanacialyearvalue: selectedSuFinancialYear!,
//               sectionname: sectioncontroller.text,
//               finanacialyeaname: financialyearcontroller.text,
//               isenter: false,
//               addressdata: address,
//               imageurl: imageUrl,
//             );
//           }
//         } else {
//           //here in the below block user press the enter and choose different section or financial year
//           if (sectioncontrollerfromdialoguebox.isNotEmpty &&
//               financialyearcontrollerfromdialoguebox.isNotEmpty) {
//             provider.getvaluefromselection(
//               selectionvalue: sectionvaluefromdialoguebox,
//               finanacialyearvalue: financialyearvaluefromdialoguebox,
//               sectionname: sectioncontrollerfromdialoguebox,
//               finanacialyeaname: financialyearcontrollerfromdialoguebox,
//               isenter: true,
//               addressdata: address,
//               imageurl: imageUrl,
//             );
//           }
//         }
//       });
//     }

//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       fetchDefaultPrinters();
//     });
//   }

//   @override
//   void dispose() {
//     sectioncontroller.dispose();
//     financialyearcontroller.dispose();
//     super.dispose();
//   }

//   void clearPrinters() {
//     HTTPService.defaultprinter = '';
//     HTTPService.labelPrinter = '';
//     HTTPService.cardPrinter = '';
//     HTTPService.mobilePrinter = '';
//     //below codes is only used to giev color to the bottom sheets selected printers
//     HTTPService.cardPrinterCode = null;
//     HTTPService.labelPrinterCode = null;
//     HTTPService.mobilePriunterCode = null;
//   }

//   void fetchDefaultPrinters() async {
//     int suuser = widget.user.data?.userdata.suuser ?? 0;
//     //call based on section too other wise always call default printers. even if they select
//     // final cardPrinters = await printersController.fetchPrinterList(suuser, 1);
//     // if (cardPrinters.isNotEmpty) {
//     //   cardPrintersList = cardPrinters;

//     //   if (widget.section == true) {
//     //     final defaultcardPrinter = cardPrintersList.firstWhere(
//     //       (printer) => printer['defaulttype'] == true,
//     //       orElse: () => {},
//     //     );

//     //     if (defaultcardPrinter.isNotEmpty && mounted) {
//     //       setState(() {
//     //         HTTPService.cardPrinter = defaultcardPrinter['printername'];
//     //         HTTPService.cardPrinterCode = defaultcardPrinter['hosuavailableprinter'];
//     //       });
//     //     }

//     //   }
//     // }

//     final cardPrinters = await printersController.fetchPrinterList(suuser, 1);

//     if (cardPrinters.isNotEmpty) {
//       cardPrintersList = cardPrinters;

//       if (widget.section == true) {
//         final defaultcardPrinter = cardPrintersList.firstWhere(
//           (printer) => printer['defaulttype'] == true,
//           orElse: () => {},
//         );

//         if (mounted) {
//           setState(() {
//             if (defaultcardPrinter.isNotEmpty) {
//               HTTPService.cardPrinter = defaultcardPrinter['printername'] ?? '';
//               HTTPService.cardPrinterCode =
//                   defaultcardPrinter['hosuavailableprinter'] ?? 0;
//             } else {
//               HTTPService.cardPrinter = '';
//               HTTPService.cardPrinterCode = 0;
//             }
//           });
//         }
//       }
//     } else {
//       if (mounted) {
//         setState(() {
//           HTTPService.cardPrinter = '';
//           HTTPService.cardPrinterCode = 0;
//         });
//       }
//     }

//     // final labelPrinters = await printersController.fetchPrinterList(suuser, 2);
//     // if (labelPrinters.isNotEmpty) {
//     //   labelPrintersList = labelPrinters;

//     //   if (widget.section == true) {
//     //     final defaultlabelPrinter = labelPrintersList.firstWhere(
//     //       (printer) => printer['defaulttype'] == true,
//     //       orElse: () => {},
//     //     );

//     //     if (defaultlabelPrinter.isNotEmpty && mounted) {
//     //       setState(() {
//     //         HTTPService.labelPrinter = defaultlabelPrinter['printername'];
//     //         HTTPService.labelPrinterCode = defaultlabelPrinter['hosuavailableprinter'];
//     //       });
//     //     }
//     //   }
//     // }

//     final labelPrinters = await printersController.fetchPrinterList(suuser, 2);

//     if (labelPrinters.isNotEmpty) {
//       labelPrintersList = labelPrinters;

//       if (widget.section == true) {
//         final defaultlabelPrinter = labelPrintersList.firstWhere(
//           (printer) => printer['defaulttype'] == true,
//           orElse: () => {},
//         );

//         if (mounted) {
//           setState(() {
//             if (defaultlabelPrinter.isNotEmpty) {
//               HTTPService.labelPrinter =
//                   defaultlabelPrinter['printername'] ?? '';
//               HTTPService.labelPrinterCode =
//                   defaultlabelPrinter['hosuavailableprinter'] ?? 0;
//             } else {
//               // ✅ No default found
//               HTTPService.labelPrinter = '';
//               HTTPService.labelPrinterCode = 0;
//             }
//           });
//         }
//       }
//     } else {
//       // ✅ List itself empty
//       if (mounted) {
//         setState(() {
//           HTTPService.labelPrinter = '';
//           HTTPService.labelPrinterCode = 0;
//         });
//       }
//     }

//     //below will only render if its a mobile devices
//     // final defaultPrinters =
//     //     await printersController.fetchPrinterList(suuser, 3);
//     // if (defaultPrinters.isNotEmpty) {
//     //   defaultPrintersList = defaultPrinters;

//     //   if (widget.section == true && (Platform.isAndroid || Platform.isIOS)) {
//     //     final defaultreceiptPrinter = defaultPrintersList.firstWhere(
//     //       (printer) => printer['defaulttype'] == true,
//     //       orElse: () => {},
//     //     );

//     //     if (defaultreceiptPrinter.isNotEmpty && mounted) {
//     //       setState(() {
//     //         HTTPService.mobilePrinter = defaultreceiptPrinter['printername'];
//     //         HTTPService.mobilePriunterCode = defaultreceiptPrinter['hosuavailableprinter'];
//     //       });
//     //     }

//     //   }
//     // }

//     final defaultPrinters =
//         await printersController.fetchPrinterList(suuser, 3);

//     if (defaultPrinters.isNotEmpty) {
//       defaultPrintersList = defaultPrinters;

//       if (widget.section == true && (Platform.isAndroid || Platform.isIOS)) {
//         final defaultreceiptPrinter = defaultPrintersList.firstWhere(
//           (printer) => printer['defaulttype'] == true,
//           orElse: () => {},
//         );

//         if (mounted) {
//           setState(() {
//             if (defaultreceiptPrinter.isNotEmpty) {
//               HTTPService.mobilePrinter =
//                   defaultreceiptPrinter['printername'] ?? '';
//               HTTPService.mobilePriunterCode =
//                   defaultreceiptPrinter['hosuavailableprinter'] ?? 0;
//             } else {
//               // ✅ No default found
//               HTTPService.mobilePrinter = '';
//               HTTPService.mobilePriunterCode = 0;
//             }
//           });
//         }
//       }
//     } else {
//       // ✅ List itself empty
//       if (mounted &&
//           widget.section == true &&
//           (Platform.isAndroid || Platform.isIOS)) {
//         setState(() {
//           HTTPService.mobilePrinter = '';
//           HTTPService.mobilePriunterCode = 0;
//         });
//       }
//     }
//   }

// //   void _showsectioiondialoguebox(BuildContext context) {
// //     int? selectedSuCompany;
// //     int? selectedSuFinancialYear;

// //     final sectionList = widget.user.data?.sections ?? [];
// //     final yearList = widget.user.data?.Financialyears ?? [];

// // // 🔍 Look for selected section
// //     final selectedSection = sectionList.firstWhere(
// //       (section) => section.selected == true,
// //       orElse: () => Section(sucompany: 0, sectionname: '', selected: false),
// //       // if using `collection` package, use `firstWhereOrNull`
// //     );

// // // 👁️ Show in UI if selected and field is still empty
// //     if (selectedSection != null && sectioncontroller.text.isEmpty) {
// //       sectioncontroller.text = selectedSection.sectionname;
// //       selectedSuCompany = selectedSection.sucompany;
// //       hospitalName = selectedSection.hospitalName ?? '';
// //       address = selectedSection.address ?? '';
// //       imageUrl = selectedSection.imageUrl ?? '';
// //     }

// //     final selectedYear = yearList.firstWhere(
// //       (fy) => fy.selected == true,
// //       orElse: () => Financialyear(
// //           Sufinancialyear: 0, Finanacialyearname: '', selected: false),
// //     );

// //     if (selectedYear != null && financialyearcontroller.text.isEmpty) {
// //       financialyearcontroller.text = selectedYear.Finanacialyearname;
// //       selectedSuFinancialYear = selectedYear.Sufinancialyear;
// //     }

// //     showDialog(
// //       context: context,
// //       barrierDismissible: false,
// //       barrierColor: Colors.black87,
// //       builder: (BuildContext context) {
// //         return StatefulBuilder(
// //           builder: (context, setState) {
// //             final sectionList = widget.user.data?.sections ?? [];

// //             Section? selectedSection;
// //             try {
// //               selectedSection =
// //                   sectionList.firstWhere((section) => section.selected == true);
// //             } catch (_) {
// //               selectedSection = null;
// //             }

// //             if (selectedSection != null && sectioncontroller.text.isEmpty) {
// //               sectioncontroller.text = selectedSection.sectionname;
// //               selectedSuCompany = selectedSection.sucompany;

// //               hospitalName = selectedSection.hospitalName ?? '';
// //               address = selectedSection.address ?? '';
// //               imageUrl = selectedSection.imageUrl ?? '';
// //             } else if (sectioncontroller.text.isEmpty) {
// //               sectioncontroller.text = '';
// //               selectedSuCompany = null;
// //               hospitalName = '';
// //               address = '';
// //               imageUrl = '';
// //             }

// //             final yearList = widget.user.data?.Financialyears ?? [];
// //             final selectedYear = yearList.firstWhere(
// //               (fy) => fy.selected == true,
// //               orElse: () => Financialyear(
// //                 Sufinancialyear: 0,
// //                 Finanacialyearname: '',
// //                 selected: false,
// //               ),
// //             );

// //             if (selectedYear != null && financialyearcontroller.text.isEmpty) {
// //               financialyearcontroller.text = selectedYear.Finanacialyearname;
// //               selectedSuFinancialYear = selectedYear.Sufinancialyear;
// //             } else if (financialyearcontroller.text.isEmpty) {
// //               financialyearcontroller.text = '';
// //               selectedSuFinancialYear = null;
// //             }

// //             return Stack(
// //               alignment: Alignment.center,
// //               children: [
// //                 Dialog(
// //                   shape: RoundedRectangleBorder(
// //                     borderRadius: BorderRadius.circular(4),
// //                   ),
// //                   elevation: 0,
// //                   backgroundColor: Colors.white,
// //                   child: SizedBox(
// //                     width: 400,
// //                     height: 260,
// //                     child: Padding(
// //                       padding: const EdgeInsets.all(16),
// //                       child: Column(
// //                         mainAxisAlignment: MainAxisAlignment.center,
// //                         children: <Widget>[
// //                           const Text(
// //                             'Select Section & Financial Year',
// //                             style: TextStyle(
// //                               fontWeight: FontWeight.bold,
// //                               color: Color(
// //                                   0xFF37474F), // Approx for Colors.blueGrey.shade800
// //                               fontSize: 14, // Replace with your fixed font size
// //                             ),
// //                           ),
// //                           const SizedBox(height: 20),
// //                           CustomTextField(
// //                             label: 'Section',
// //                             controller: sectioncontroller,
// //                             isRequired: true,
// //                             prefixIcon: Icons.category,
// //                             iconsize: 18,
// //                             labelColor: Colors.blueGrey.shade800,
// //                             readOnly: true,
// //                             onTap: () {
// //                               final sections = widget.user.data?.sections ?? [];
// //                               _showBasicBottomSheet<Section>(
// //                                   context,
// //                                   'Choose Section',
// //                                   sections,
// //                                   sectioncontroller,
// //                                   (section) => section.sucompany,
// //                                   (section) => section.sectionname,
// //                                   (section) => section.selected, (section) {
// //                                 setState(() {
// //                                   selectedSuCompany = section.sucompany;
// //                                   hospitalName = section.hospitalName ?? ''; // ✅ add
// //                                   address = section.address ?? ''; // ✅ add
// //                                   imageUrl = section.imageUrl ?? ''; // ✅ add
// //                                 });
// //                               }, () {
// //                                 setState(() {}); // <- refreshes the main UI
// //                               });
// //                             },
// //                           ),
// //                           const SizedBox(height: 16),
// //                           CustomTextField(
// //                             label: 'Financial year',
// //                             controller: financialyearcontroller,
// //                             isRequired: true,
// //                             prefixIcon: Icons.calendar_month,
// //                             iconsize: 18,
// //                             labelColor: Colors.blueGrey.shade800,
// //                             readOnly: true,
// //                             onTap: () {
// //                               final financialYears =
// //                                   widget.user.data?.Financialyears ?? [];
// //                               _showBasicBottomSheet<Financialyear>(
// //                                 context,
// //                                 'Choose Financial Year',
// //                                 financialYears,
// //                                 financialyearcontroller,
// //                                 (fy) => fy.Sufinancialyear,
// //                                 (fy) => fy.Finanacialyearname,
// //                                 (fy) => fy.selected,
// //                                 (fy) {
// //                                   setState(() {
// //                                     selectedSuFinancialYear =
// //                                         fy.Sufinancialyear;
// //                                   });
// //                                 },
// //                                 () {
// //                                   setState(
// //                                       () {}); // ✅ This will refresh the UI and update the text
// //                                 },
// //                               );
// //                             },
// //                           ),
// //                           const SizedBox(height: 24),
// //                           Row(
// //                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //                             children: [
// //                               CustomButton(
// //                                 onPressed: () {
// //                                   Navigator.pop(context);
// //                                 },
// //                                 text: 'Back',
// //                                 shape: RoundedRectangleBorder(
// //                                   borderRadius: BorderRadius.circular(0),
// //                                 ),
// //                                 backgroundColor: Provider.of<ColorNotifier>(
// //                                         context,
// //                                         listen: false)
// //                                     .selectedColor,
// //                                 fontSize: FontSizes.body(context),
// //                                 icon: Icons.arrow_back,
// //                                 iconcolor: Colors.white,
// //                                 iconSize: 16,
// //                               ),
// //                               CustomButton(
// // //
// //                                 onPressed: () {
// //                                   // ❌ Block if either controller text is empty
// //                                   if (sectioncontroller.text.isEmpty ||
// //                                       financialyearcontroller.text.isEmpty) {
// //                                     CoreConsts().showFlushBarNotification(
// //                                       context: context,
// //                                       message: 'Invalid credentials',
// //                                       subMessage:
// //                                           'Please choose a section and financial year to continue.',
// //                                       color: Colors.red,
// //                                       duration: 2,
// //                                     );
// //                                     return;
// //                                   }

// //                                   // ✅ Fallback: If hidden values are still null, try to infer from controller text
// //                                   if (selectedSuCompany == null) {
// //                                     try {
// //                                       final matchedSection = widget
// //                                           .user.data?.sections
// //                                           ?.firstWhere(
// //                                         (section) =>
// //                                             section.sectionname ==
// //                                             sectioncontroller.text,
// //                                       );
// //                                       selectedSuCompany =
// //                                           matchedSection?.sucompany;
// //                                     } catch (_) {
// //                                       selectedSuCompany = null;
// //                                     }
// //                                   }

// //                                   if (selectedSuFinancialYear == null) {
// //                                     try {
// //                                       final matchedYear = widget
// //                                           .user.data?.Financialyears
// //                                           ?.firstWhere(
// //                                         (fy) =>
// //                                             fy.Finanacialyearname ==
// //                                             financialyearcontroller.text,
// //                                       );
// //                                       selectedSuFinancialYear =
// //                                           matchedYear?.Sufinancialyear;
// //                                     } catch (_) {
// //                                       selectedSuFinancialYear = null;
// //                                     }
// //                                   }

// //                                   // ❌ Final safety check: If either value is still null, show error
// //                                   if (selectedSuCompany == null ||
// //                                       selectedSuFinancialYear == null) {
// //                                     CoreConsts().showFlushBarNotification(
// //                                       context: context,
// //                                       message: 'Missing selection data',
// //                                       subMessage:
// //                                           'Please reselect section or financial year.',
// //                                       color: Colors.orange,
// //                                       duration: 2,
// //                                     );
// //                                     return;
// //                                   }

// //                                   sectionvaluefromdialoguebox =
// //                                       selectedSuCompany!;
// //                                   sectioncontrollerfromdialoguebox =
// //                                       sectioncontroller.text;
// //                                   financialyearvaluefromdialoguebox =
// //                                       selectedSuFinancialYear!;
// //                                   financialyearcontrollerfromdialoguebox =
// //                                       financialyearcontroller.text;

// //                                   if (mounted && context.mounted) {
// //                                     context
// //                                         .read<startingpageprovider>()
// //                                         .getvaluefromselection(
// //                                           selectionvalue:
// //                                               sectionvaluefromdialoguebox,
// //                                           finanacialyearvalue:
// //                                               financialyearvaluefromdialoguebox,
// //                                           sectionname:
// //                                               sectioncontrollerfromdialoguebox,
// //                                           finanacialyeaname:
// //                                               financialyearcontrollerfromdialoguebox,
// //                                           isenter: true,
// //                                           hospitalname: hospitalName,
// //                                           addressdata: address,
// //                                           imageurl: imageUrl,
// //                                         );
// //                                   }

// //                                   Navigator.pop(context); // Close the dialog
// //                                 },

// //                                 text: 'Enter',
// //                                 shape: RoundedRectangleBorder(
// //                                   borderRadius: BorderRadius.circular(0),
// //                                 ),
// //                                 backgroundColor: Provider.of<ColorNotifier>(
// //                                         context,
// //                                         listen: false)
// //                                     .selectedColor,
// //                                 fontSize: FontSizes.body(context),
// //                                 prefixicon: Icons.login,
// //                                 iconcolor: Colors.white,
// //                                 iconSize: 16,
// //                               ),
// //                             ],
// //                           ),
// //                         ],
// //                       ),
// //                     ),
// //                   ),
// //                 ),
// //               ],
// //             );
// //           },
// //         );
// //       },
// //     );
// //   }

//   void _showsectioiondialoguebox(BuildContext context) {
//     int? selectedSuCompany;
//     int? selectedSuFinancialYear;

//     // ✅ Do the initial lookup ONCE here, not again inside StatefulBuilder
//     final sectionList = widget.user.data?.sections ?? [];
//     final yearList = widget.user.data?.Financialyears ?? [];

//     Section? initialSection;
//     try {
//       initialSection = sectionList.firstWhere((s) => s.selected == true);
//     } catch (_) {
//       initialSection = null;
//     }

//     if (initialSection != null) {
//       if (sectioncontroller.text.isEmpty) {
//         sectioncontroller.text = initialSection.sectionname;
//       }
//       selectedSuCompany = initialSection.sucompany;
//       imageUrl = initialSection.imageUrl ?? '';
//       address = initialSection.address ?? '';
//     }

//     Financialyear? initialYear;
//     try {
//       initialYear = yearList.firstWhere((fy) => fy.selected == true);
//     } catch (_) {
//       initialYear = null;
//     }

//     if (initialYear != null) {
//       if (financialyearcontroller.text.isEmpty) {
//         financialyearcontroller.text = initialYear.Finanacialyearname;
//       }
//       selectedSuFinancialYear = initialYear.Sufinancialyear;
//     }

//     showDialog(
//       context: context,
//       barrierDismissible: false,
//       barrierColor: Colors.black87,
//       builder: (BuildContext dialogContext) {
//         return StatefulBuilder(
//           builder: (dialogContext, setDialogState) {
//             return Stack(
//               alignment: Alignment.center,
//               children: [
//                 Dialog(
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(4),
//                   ),
//                   elevation: 0,
//                   backgroundColor: Colors.white,
//                   child: SizedBox(
//                     width: 400,
//                     height: 260,
//                     child: Padding(
//                       padding: const EdgeInsets.all(16),
//                       child: Column(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: <Widget>[
//                           const Text(
//                             'Select Section & Financial Year',
//                             style: TextStyle(
//                               fontWeight: FontWeight.bold,
//                               color: Color(0xFF37474F),
//                               fontSize: 14,
//                             ),
//                           ),
//                           const SizedBox(height: 20),

//                           // ── Section field ──────────────────────────────────
//                           CustomTextField(
//                             label: 'Section',
//                             controller: sectioncontroller,
//                             isRequired: true,
//                             prefixIcon: Icons.category,
//                             iconsize: 18,
//                             labelColor: Colors.blueGrey.shade800,
//                             readOnly: true,
//                             onTap: () {
//                               _showBasicBottomSheet<Section>(
//                                 dialogContext,
//                                 'Choose Section',
//                                 widget.user.data?.sections ?? [],
//                                 sectioncontroller,
//                                 (section) => section.sucompany,
//                                 (section) => section.sectionname,
//                                 (section) => section.selected,
//                                 (section) {
//                                   // ✅ update all 4 values when user picks a section
//                                   setDialogState(() {
//                                     selectedSuCompany = section.sucompany;
//                                     address = section.address ?? '';
//                                     imageUrl = section.imageUrl ?? '';
//                                   });
//                                 },
//                                 () => setDialogState(() {}),
//                               );
//                             },
//                           ),
//                           const SizedBox(height: 16),

//                           // ── Financial Year field ───────────────────────────
//                           CustomTextField(
//                             label: 'Financial year',
//                             controller: financialyearcontroller,
//                             isRequired: true,
//                             prefixIcon: Icons.calendar_month,
//                             iconsize: 18,
//                             labelColor: Colors.blueGrey.shade800,
//                             readOnly: true,
//                             onTap: () {
//                               _showBasicBottomSheet<Financialyear>(
//                                 dialogContext,
//                                 'Choose Financial Year',
//                                 widget.user.data?.Financialyears ?? [],
//                                 financialyearcontroller,
//                                 (fy) => fy.Sufinancialyear,
//                                 (fy) => fy.Finanacialyearname,
//                                 (fy) => fy.selected,
//                                 (fy) {
//                                   setDialogState(() {
//                                     selectedSuFinancialYear =
//                                         fy.Sufinancialyear;
//                                   });
//                                 },
//                                 () => setDialogState(() {}),
//                               );
//                             },
//                           ),
//                           const SizedBox(height: 24),

//                           // ── Buttons ────────────────────────────────────────
//                           Row(
//                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                             children: [
//                               CustomButton(
//                                 onPressed: () => Navigator.pop(dialogContext),
//                                 text: 'Back',
//                                 shape: RoundedRectangleBorder(
//                                   borderRadius: BorderRadius.circular(0),
//                                 ),
//                                 backgroundColor: Provider.of<ColorNotifier>(
//                                         context,
//                                         listen: false)
//                                     .selectedColor,
//                                 fontSize: FontSizes.body(context),
//                                 icon: Icons.arrow_back,
//                                 iconcolor: Colors.white,
//                                 iconSize: 16,
//                               ),
//                               CustomButton(
//                                 text: 'Enter',
//                                 shape: RoundedRectangleBorder(
//                                   borderRadius: BorderRadius.circular(0),
//                                 ),
//                                 backgroundColor: Provider.of<ColorNotifier>(
//                                         context,
//                                         listen: false)
//                                     .selectedColor,
//                                 fontSize: FontSizes.body(context),
//                                 prefixicon: Icons.login,
//                                 iconcolor: Colors.white,
//                                 iconSize: 16,
//                                 onPressed: () {
//                                   // ── Validation ───────────────────────────
//                                   if (sectioncontroller.text.isEmpty ||
//                                       financialyearcontroller.text.isEmpty) {
//                                     CoreConsts().showFlushBarNotification(
//                                       context: dialogContext,
//                                       message: 'Invalid credentials',
//                                       subMessage:
//                                           'Please choose a section and financial year to continue.',
//                                       color: Colors.red,
//                                       duration: 2,
//                                     );
//                                     return;
//                                   }

//                                   // ── Fallback lookup if IDs still null ────
//                                   // (can happen if controller was pre-filled but
//                                   //  user never tapped to pick from the list)
//                                   if (selectedSuCompany == null) {
//                                     try {
//                                       final match = widget.user.data?.sections
//                                           ?.firstWhere((s) =>
//                                               s.sectionname ==
//                                               sectioncontroller.text);
//                                       if (match != null) {
//                                         selectedSuCompany = match.sucompany;
//                                           address = match.address ?? '';
//                                     imageUrl = match.imageUrl ?? '';
//                                       }
//                                     } catch (_) {}
//                                   }

//                                   if (selectedSuFinancialYear == null) {
//                                     try {
//                                       final match = widget
//                                           .user.data?.Financialyears
//                                           ?.firstWhere((fy) =>
//                                               fy.Finanacialyearname ==
//                                               financialyearcontroller.text);
//                                       selectedSuFinancialYear =
//                                           match?.Sufinancialyear;
//                                     } catch (_) {}
//                                   }

//                                   if (selectedSuCompany == null ||
//                                       selectedSuFinancialYear == null) {
//                                     CoreConsts().showFlushBarNotification(
//                                       context: dialogContext,
//                                       message: 'Missing selection data',
//                                       subMessage:
//                                           'Please reselect section or financial year.',
//                                       color: Colors.orange,
//                                       duration: 2,
//                                     );
//                                     return;
//                                   }

//                                   // ── Save to state vars & provider ────────
//                                   sectionvaluefromdialoguebox =
//                                       selectedSuCompany!;
//                                   sectioncontrollerfromdialoguebox =
//                                       sectioncontroller.text;
//                                   financialyearvaluefromdialoguebox =
//                                       selectedSuFinancialYear!;
//                                   financialyearcontrollerfromdialoguebox =
//                                       financialyearcontroller.text;

//                                   if (mounted && context.mounted) {
//                                     context
//                                         .read<startingpageprovider>()
//                                         .getvaluefromselection(
//                                           selectionvalue:
//                                               sectionvaluefromdialoguebox,
//                                           finanacialyearvalue:
//                                               financialyearvaluefromdialoguebox,
//                                           sectionname:
//                                               sectioncontrollerfromdialoguebox,
//                                           finanacialyeaname:
//                                               financialyearcontrollerfromdialoguebox,
//                                           isenter: true,
//                                           addressdata: address,
//                                           imageurl: imageUrl,
//                                         );
//                                   }

//                                   Navigator.pop(dialogContext);
//                                 },
//                               ),
//                             ],
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             );
//           },
//         );
//       },
//     );
//   }

//   void _showBasicBottomSheet<T>(
//     BuildContext context,
//     String title,
//     List<T> items,
//     TextEditingController controller,
//     int Function(T) getHiddenValue,
//     String Function(T) getDisplayValue,
//     bool Function(T) isSelected,
//     void Function(T item)? onSelected,
//     void Function()? onValueChanged,
//   ) {
//     CustomBottomSheet.show(
//       context: context,
//       backgroundColor: Colors.white,
//       headerText: title,
//       builder: (context, scrollController) {
//         return SizedBox(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               // Header

//               Divider(thickness: 1, color: Colors.blueGrey.shade200),

//               // List
//               Expanded(
//                 child: ListView.builder(
//                   itemCount: items.length,
//                   itemBuilder: (context, index) {
//                     final item = items[index];
//                     final itemTitle = getDisplayValue(item);

//                     return GestureDetector(
//                       onTap: () {
//                         setState(() {
//                           controller.text = getDisplayValue(item);
//                           if (onSelected != null) {
//                             onSelected(item); // Save the hidden value
//                           }
//                         });
//                         Navigator.pop(context);
//                       },
//                       child: selectioncontainer(
//                           context, itemTitle, Icons.category, null, null, null),
//                     );
//                   },
//                 ),
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     var showingsection = context.watch<startingpageprovider>();

//     return Scaffold(
//       resizeToAvoidBottomInset: false,
//       body: Column(
//         mainAxisSize: MainAxisSize.max,
//         //mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           if ((showingsection.selectedsectionname?.isNotEmpty ?? false) &&
//               (showingsection.selectedfinanacialyearname?.isNotEmpty ??
//                   false)) ...[
//             Align(
//               alignment: Alignment.topRight,
//               child: Padding(
//                 padding: const EdgeInsets.all(8.0),
//                 child: GestureDetector(
//                   onTap: () {
//                     _showsectioiondialoguebox(context);
//                   },
//                   child: Container(
//                     decoration: BoxDecoration(
//                         border: Border.all(color: Colors.blueGrey.shade200)),
//                     child: Padding(
//                       padding: const EdgeInsets.only(
//                           left: 8, right: 8, top: 4, bottom: 4),
//                       child: Column(
//                         mainAxisAlignment: MainAxisAlignment.start,
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           RichText(
//                             maxLines: 1,
//                             overflow: TextOverflow.ellipsis,
//                             text: TextSpan(
//                               children: [
//                                 const TextSpan(
//                                   text: '🏨',
//                                   style: TextStyle(
//                                     fontWeight: FontWeight.bold,
//                                     fontSize: 11.5,
//                                   ),
//                                 ),
//                                 const WidgetSpan(
//                                   alignment: PlaceholderAlignment.middle,
//                                   child: SizedBox(
//                                       width:
//                                           6), // horizontal spacing, not vertical
//                                 ),
//                                 TextSpan(
//                                   text: '${showingsection.selectedsectionname}',
//                                   style: const TextStyle(
//                                     fontWeight: FontWeight.w500,
//                                     fontSize: 11.5,
//                                     color: Colors.black,
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                           const SizedBox(
//                             width: 200,
//                             child: Divider(
//                               color: Color(0xFFBDBDBD), // shade400 equivalent
//                               thickness: 1,
//                             ),
//                           ),
//                           RichText(
//                             text: TextSpan(
//                               children: [
//                                 const WidgetSpan(
//                                   alignment: PlaceholderAlignment.middle,
//                                   child: Icon(
//                                     Icons.calendar_month,
//                                     size: 16,
//                                     color: Color.fromARGB(255, 76, 175, 80),
//                                   ),
//                                 ),
//                                 // spacing
//                                 const WidgetSpan(
//                                   alignment: PlaceholderAlignment.middle,
//                                   child: SizedBox(
//                                       width:
//                                           6), // horizontal spacing, not vertical
//                                 ),

//                                 TextSpan(
//                                   text:
//                                       '${showingsection.selectedfinanacialyearname}',
//                                   style: const TextStyle(
//                                     fontWeight: FontWeight.bold,
//                                     fontSize: 11.5,
//                                     color: Colors
//                                         .black, // Important for TextSpan to be visible
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           ],
//           Align(
//             alignment: Alignment.topRight,
//             child: Padding(
//               padding: const EdgeInsets.all(8.0),
//               child: Container(
//                 decoration: BoxDecoration(
//                     border: Border.all(color: Colors.blueGrey.shade200)),
//                 child: Padding(
//                   padding: const EdgeInsets.only(
//                       left: 8, right: 8, top: 4, bottom: 4),
//                   child: Column(
//                     mainAxisAlignment: MainAxisAlignment.start,
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       InkWell(
//                         onTap: () async {
//                           showprintersList(
//                             context: context,
//                             printerList: cardPrintersList,
//                             printerheading: 'Choose Card Printer',
//                             printericon: Icons.card_membership_outlined,
//                             headerIconColor: Colors.deepOrange,
//                             defaultPruter: HTTPService.cardPrinterCode ?? 0,
//                             user: widget.user,
//                             selectedPrinter: (printerName, printerCode) {
//                               setState(() {
//                                 HTTPService.cardPrinter = printerName;
//                                 HTTPService.cardPrinterCode = printerCode;
//                               });
//                             },
//                           );
//                         },
//                         child: RichText(
//                           maxLines: 1,
//                           overflow: TextOverflow.ellipsis,
//                           text: TextSpan(
//                             children: [
//                               const WidgetSpan(
//                                 alignment: PlaceholderAlignment.middle,
//                                 child: Icon(
//                                   Icons.card_membership_outlined,
//                                   size: 16,
//                                   color: Colors.deepOrange,
//                                 ),
//                               ),
//                               const WidgetSpan(
//                                 alignment: PlaceholderAlignment.middle,
//                                 child: SizedBox(
//                                     width:
//                                         6), // horizontal spacing, not vertical
//                               ),
//                               const TextSpan(
//                                 text: 'Card  : ',
//                                 style: TextStyle(
//                                   fontWeight: FontWeight.w600,
//                                   fontSize: 11.5,
//                                   color: Colors
//                                       .black, // Important for TextSpan to be visible
//                                 ),
//                               ),
//                               const WidgetSpan(
//                                 alignment: PlaceholderAlignment.middle,
//                                 child: SizedBox(
//                                     width:
//                                         6), // horizontal spacing, not vertical
//                               ),
//                               TextSpan(
//                                 text: HTTPService.cardPrinter,
//                                 style: const TextStyle(
//                                   fontWeight: FontWeight.w600,
//                                   fontSize: 11.5,
//                                   color: Colors.black,
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ),
//                       const SizedBox(
//                         width: 200,
//                         child: Divider(
//                           color: Color(0xFFBDBDBD), // shade400 equivalent
//                           thickness: 1,
//                         ),
//                       ),
//                       InkWell(
//                         onTap: () {
//                           showprintersList(
//                             context: context,
//                             printerList: labelPrintersList,
//                             printerheading: 'Choose Label Printer',
//                             printericon: Icons.label,
//                             headerIconColor: Colors.blue,
//                             defaultPruter: HTTPService.labelPrinterCode ?? 0,
//                             user: widget.user,
//                             selectedPrinter: (printerName, printerCode) {
//                               setState(() {
//                                 HTTPService.labelPrinter = printerName;
//                                 HTTPService.labelPrinterCode = printerCode;
//                               });
//                             },
//                           );
//                         },
//                         child: RichText(
//                           text: TextSpan(
//                             children: [
//                               const WidgetSpan(
//                                 alignment: PlaceholderAlignment.middle,
//                                 child: Icon(
//                                   Icons.label,
//                                   size: 16,
//                                   color: Colors.blue,
//                                 ),
//                               ),

//                               const WidgetSpan(
//                                 alignment: PlaceholderAlignment.middle,
//                                 child: SizedBox(
//                                     width:
//                                         6), // horizontal spacing, not vertical
//                               ),
//                               const TextSpan(
//                                 text: 'Label : ',
//                                 style: TextStyle(
//                                   fontWeight: FontWeight.w600,
//                                   fontSize: 11.5,
//                                   color: Colors
//                                       .black, // Important for TextSpan to be visible
//                                 ),
//                               ),

//                               // spacing
//                               const WidgetSpan(
//                                 alignment: PlaceholderAlignment.middle,
//                                 child: SizedBox(
//                                     width:
//                                         6), // horizontal spacing, not vertical
//                               ),

//                               TextSpan(
//                                 text: HTTPService.labelPrinter,
//                                 style: const TextStyle(
//                                   fontWeight: FontWeight.w600,
//                                   fontSize: 11.5,
//                                   color: Colors
//                                       .black, // Important for TextSpan to be visible
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ),
//                       if (Platform.isAndroid || Platform.isIOS) ...[
//                         const SizedBox(
//                           width: 200,
//                           child: Divider(
//                             color: Color(0xFFBDBDBD), // shade400 equivalent
//                             thickness: 1,
//                           ),
//                         ),
//                         InkWell(
//                           onTap: () {
//                             showprintersList(
//                               user: widget.user,
//                               context: context,
//                               printerList: defaultPrintersList,
//                               printerheading: 'Choose Receipt Printer',
//                               printericon: Icons.print,
//                               defaultPruter:
//                                   HTTPService.mobilePriunterCode ?? 0,
//                               headerIconColor:
//                                   const Color.fromARGB(255, 3, 129, 7),
//                               selectedPrinter: (printerName, printerCode) {
//                                 setState(() {
//                                   HTTPService.mobilePrinter = printerName;
//                                   HTTPService.mobilePriunterCode = printerCode;
//                                 });
//                               },
//                             );
//                           },
//                           child: RichText(
//                             text: TextSpan(
//                               children: [
//                                 const WidgetSpan(
//                                   alignment: PlaceholderAlignment.middle,
//                                   child: Icon(
//                                     Icons.print_outlined,
//                                     size: 16,
//                                     color: Color.fromARGB(255, 3, 129, 7),
//                                   ),
//                                 ),

//                                 const WidgetSpan(
//                                   alignment: PlaceholderAlignment.middle,
//                                   child: SizedBox(
//                                       width:
//                                           6), // horizontal spacing, not vertical
//                                 ),
//                                 const TextSpan(
//                                   text: 'Receipt  : ',
//                                   style: TextStyle(
//                                     fontWeight: FontWeight.w600,
//                                     fontSize: 11.5,
//                                     color: Colors
//                                         .black, // Important for TextSpan to be visible
//                                   ),
//                                 ),

//                                 // spacing
//                                 const WidgetSpan(
//                                   alignment: PlaceholderAlignment.middle,
//                                   child: SizedBox(
//                                       width:
//                                           6), // horizontal spacing, not vertical
//                                 ),

//                                 TextSpan(
//                                   text: HTTPService.mobilePrinter,
//                                   style: const TextStyle(
//                                     fontWeight: FontWeight.w600,
//                                     fontSize: 11.5,
//                                     color: Colors
//                                         .black, // Important for TextSpan to be visible
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ),
//                       ]
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//           ),
//           const Spacer(),
//           SizedBox(
//             height: 320,
//             child: CachedNetworkImage(
//               imageUrl: NetworkImageConstants.hospitalBgImage,
//               width: double.infinity,
//               fit: BoxFit.fill,
//               placeholder: (context, url) =>
//                   const SizedBox(), // optional, shows while loading
//               errorWidget: (context, url, error) => Image.asset(
//                 CommonImages.jesconlogo, // fallback asset
//                 width: 140,
//                 height: 10,
//               ),
//             ),
//           ),
//         ],
//       ),
//       bottomNavigationBar: CustomFooter(
//         currentType: "W",
//         availableRights:
//             availableRightsForScreen, // Pass the filtered availableRights here
//         availableOptions: widget.user.data!.optionsavailables!
//             .where((item) => item.visibility)
//             .toList(),
//         user: widget.user,
//         onOptionSelected: (int type) {
//           //_navigateToScreen(type);
//           ScreenNavigationService.navigateToScreen(
//             context: context,
//             user: widget.user,
//             screenType: type,
//             setRights: (rights) {
//               setState(() {
//                 availableRightsForScreen = rights;
//               });
//             },
//             setRealAvailableOptions: (options) {
//               setState(() {
//                 realavailableoptionslist = options;
//               });
//             },
//             showBottomBorder: () {
//               AdvanceSearchBottomSheet.show(
//                 context: context,
//                 realavailableoptionslist: realavailableoptionslist,
//                 user: widget.user,
//               );
//             },
//           );
//         },
//       ),
//     );
//   }
// }

//above is the full working code ok =========================================================

import 'dart:io';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:homes/Controllers/printer_controllers/printer_list_fetch.dart';
import 'package:homes/Global_Widgets/Custom_Footers/Custom_Footer.dart';
import 'package:homes/View/Starting_Folder/footer_navigations/footer_navigation.dart';
import 'package:homes/View/Starting_Folder/footer_navigations/footer_navigation_for_adv_searches.dart';
import 'package:homes/Models/AdvanceSearch_Models/AdvanceSearch_Model.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/View/Starting_Folder/printer_selection/printers_selection_widget.dart';
import 'package:homes/View/Starting_Folder/section_&_financial_year_sheet.dart';
import 'package:homes/constants/assets_image_constants.dart';
import 'package:homes/constants/network_image_constants.dart';
import 'package:homes/Services/Http_Service.dart';
import 'package:homes/Providers/Starting_Page_Provider.dart';
import 'package:provider/provider.dart';

class HomesStartingPage extends StatefulWidget {
  final LoginModel user;
  final bool section;

  const HomesStartingPage({
    super.key,
    required this.user,
    required this.section,
  });

  @override
  State<HomesStartingPage> createState() => _HomesStartingPageState();
}

class _HomesStartingPageState extends State<HomesStartingPage> {
  List<realavailableoptiondetails> availableRightsForScreen = [];
  List<realavailableoptions> realavailableoptionslist = [];

  final TextEditingController sectioncontroller = TextEditingController();
  final TextEditingController financialyearcontroller = TextEditingController();
  int? selectedSectionCode;
  int? selectedSuFinancialYear;
  String imageUrl = '';
  String address = '';

  final printersController = MobilePrintersList();
  List<Map<String, dynamic>> labelPrintersList = [];
  List<Map<String, dynamic>> cardPrintersList = [];
  List<Map<String, dynamic>> defaultPrintersList = [];

  bool validator = false;
  Future<PatientSearchModel>? futureData;

  @override
  void initState() {
    super.initState();
    if (widget.section == true) {
      final sectionList = widget.user.data?.sections ?? [];
      final yearList = widget.user.data?.Financialyears ?? [];
      Section? selectedSection =
          sectionList.firstWhere((section) => section.selected == true);
      final selectedYear = yearList.firstWhere(
        (fy) => fy.selected == true,
        orElse: () => Financialyear(
          Sufinancialyear: 0,
          Finanacialyearname: '',
          selected: false,
        ),
      );

      if (sectioncontroller.text.isEmpty ||
          financialyearcontroller.text.isEmpty) {
        sectioncontroller.text = selectedSection.sectionname;
        selectedSectionCode = selectedSection.sucompany;
        financialyearcontroller.text = selectedYear.Finanacialyearname;
        selectedSuFinancialYear = selectedYear.Sufinancialyear;
        imageUrl = selectedSection.imageUrl ?? '';
        address = selectedSection.address ?? '';
      } else{
        sectioncontroller.text = '';
        selectedSectionCode = null;
        financialyearcontroller.text = '';
        selectedSuFinancialYear = null;
        imageUrl = '';
        address = '';
      }

//initally assigning datas to providers
      if (selectedSectionCode != null &&
          selectedSuFinancialYear != null &&
          sectioncontroller.text.isNotEmpty &&
          financialyearcontroller.text.isNotEmpty) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) {
            context.read<startingpageprovider>().getvaluefromselection(
                  selectionvalue: selectedSectionCode!,
                  finanacialyearvalue: selectedSuFinancialYear!,
                  sectionname: sectioncontroller.text,
                  finanacialyeaname: financialyearcontroller.text,
                  addressdata: address,
                  imageurl: imageUrl,
                );
          }
        });
      }
    } else {
      //this else block will only works whn we navigate to base page from all other screens except from loginscreen
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
//thsi is enter pressed is to identify whether the user select another section name from then dialogue box
        final provider = context.read<startingpageprovider>();
        provider.getvaluefromselection(
          selectionvalue: provider.selectedsection ?? 0,
          finanacialyearvalue: provider.selectedfinancialyear ?? 0,
          sectionname: provider.selectedsectionname ?? '',
          finanacialyeaname: provider.selectedfinanacialyearname ?? '',
          addressdata: provider.address,
          imageurl: provider.imageUrl,
        );
      });
    }
  
      fetchDefaultPrinters();
  
  }

  @override
  void dispose() {
    sectioncontroller.dispose();
    financialyearcontroller.dispose();
    super.dispose();
  }

  void clearPrinters() {
    HTTPService.defaultprinter = '';
    HTTPService.labelPrinter = '';
    HTTPService.cardPrinter = '';
    HTTPService.mobilePrinter = '';
    //below codes is only used to giev color to the bottom sheets selected printers
    HTTPService.cardPrinterCode = null;
    HTTPService.labelPrinterCode = null;
    HTTPService.mobilePriunterCode = null;
  }

  void fetchDefaultPrinters() async {
    int suuser = widget.user.data?.userdata.suuser ?? 0;
    final cardPrinters = await printersController.fetchPrinterList(suuser, 1);

    if (cardPrinters.isNotEmpty) {
      cardPrintersList = cardPrinters;
      if (widget.section == true) {
        final defaultcardPrinter = cardPrintersList.firstWhere(
          (printer) => printer['defaulttype'] == true,
          orElse: () => {},
        );

        if (mounted) {
          setState(() {
            if (defaultcardPrinter.isNotEmpty) {
              HTTPService.cardPrinter = defaultcardPrinter['printername'] ?? '';
              HTTPService.cardPrinterCode =
                  defaultcardPrinter['hosuavailableprinter'] ?? 0;
            } else {
              HTTPService.cardPrinter = '';
              HTTPService.cardPrinterCode = 0;
            }
          });
        }
      }
    } else {
      if (mounted) {
        setState(() {
          HTTPService.cardPrinter = '';
          HTTPService.cardPrinterCode = 0;
        });
      }
    }
    final labelPrinters = await printersController.fetchPrinterList(suuser, 2);

    if (labelPrinters.isNotEmpty) {
      labelPrintersList = labelPrinters;
      if (widget.section == true) {
        final defaultlabelPrinter = labelPrintersList.firstWhere(
          (printer) => printer['defaulttype'] == true,
          orElse: () => {},
        );
        if (mounted) {
          setState(() {
            if (defaultlabelPrinter.isNotEmpty) {
              HTTPService.labelPrinter =defaultlabelPrinter['printername'] ?? '';
              HTTPService.labelPrinterCode =defaultlabelPrinter['hosuavailableprinter'] ?? 0;
            } else {
              HTTPService.labelPrinter = '';
              HTTPService.labelPrinterCode = 0;
            }
          });
        }
      }
    } else {
      // ✅ List itself empty
      if (mounted) {
        setState(() {
          HTTPService.labelPrinter = '';
          HTTPService.labelPrinterCode = 0;
        });
      }
    }
    final defaultPrinters =
        await printersController.fetchPrinterList(suuser, 3);

    if (defaultPrinters.isNotEmpty) {
      defaultPrintersList = defaultPrinters;

      if (widget.section == true && (Platform.isAndroid || Platform.isIOS)) {
        final defaultreceiptPrinter = defaultPrintersList.firstWhere(
          (printer) => printer['defaulttype'] == true,
          orElse: () => {},
        );

        if (mounted) {
          setState(() {
            if (defaultreceiptPrinter.isNotEmpty) {
              HTTPService.mobilePrinter =
                  defaultreceiptPrinter['printername'] ?? '';
              HTTPService.mobilePriunterCode =
                  defaultreceiptPrinter['hosuavailableprinter'] ?? 0;
            } else {
              // ✅ No default found
              HTTPService.mobilePrinter = '';
              HTTPService.mobilePriunterCode = 0;
            }
          });
        }
      }
    } else {
      // ✅ List itself empty
      if (mounted &&
          widget.section == true &&
          (Platform.isAndroid || Platform.isIOS)) {
        setState(() {
          HTTPService.mobilePrinter = '';
          HTTPService.mobilePriunterCode = 0;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    var showingsection = context.watch<startingpageprovider>();

    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Column(
        mainAxisSize: MainAxisSize.max,
        //mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Align(
            alignment: Alignment.topRight,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                decoration: BoxDecoration(
                    border: Border.all(color: Colors.blueGrey.shade200)),
                child: Padding(
                  padding: const EdgeInsets.only(
                      left: 8, right: 8, top: 4, bottom: 4),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      InkWell(
                        onTap: () {
                          sectionAndFinancialYearSheet(
                            context: context,
                            financialyearList: [],
                            headerIconColor: Colors.blueGrey.shade700,
                            heading: 'Select Section',
                            headingIcon: Icons.category,
                            sectionList: widget.user.data?.sections ?? [],
                            selectedSectionId: showingsection.selectedsection,
                            selectedFinancialYearId: null,
                            selecteddata: ({section, financialyear}) {
                              if (section != null) {
                                setState(() {
                                  sectioncontroller.text = section.sectionname;
                                  selectedSectionCode = section.sucompany;
                                  imageUrl = section.imageUrl ?? '';
                                  address = section.address ?? '';
                                });

                                context
                                    .read<startingpageprovider>()
                                    .getvaluefromselection(
                                      selectionvalue: section.sucompany,
                                      finanacialyearvalue: context
                                              .read<startingpageprovider>()
                                              .selectedfinancialyear ??
                                          0,
                                      sectionname: section.sectionname,
                                      finanacialyeaname: context
                                              .read<startingpageprovider>()
                                              .selectedfinanacialyearname ??
                                          '',
                                      addressdata: section.address,
                                      imageurl: section.imageUrl,
                                    );
                              }
                            },
                          );
                        },
                        child: RichText(
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          text: TextSpan(
                            children: [
                              const TextSpan(
                                text: '🏨',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 11.5,
                                ),
                              ),
                              const WidgetSpan(
                                alignment: PlaceholderAlignment.middle,
                                child: SizedBox(
                                    width:
                                        6), // horizontal spacing, not vertical
                              ),
                              TextSpan(
                                text: '${showingsection.selectedsectionname}',
                                style: const TextStyle(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 11.5,
                                  color: Colors.black,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(
                        width: 200,
                        child: Divider(
                          color: Color(0xFFBDBDBD), // shade400 equivalent
                          thickness: 1,
                        ),
                      ),
                      InkWell(
                        onTap: () {
                          sectionAndFinancialYearSheet(
                            context: context,
                            financialyearList:
                                widget.user.data?.Financialyears ?? [],
                            headerIconColor: Colors.blueGrey.shade700,
                            heading: 'Select Financial year',
                            headingIcon: Icons.calendar_month,
                            sectionList: [],
                            selectedSectionId: null,
                            selectedFinancialYearId:
                                showingsection.selectedfinancialyear,
                            selecteddata: ({section, financialyear}) {
                              if (financialyear != null) {
                                setState(() {
                                  financialyearcontroller.text =
                                      financialyear.Finanacialyearname;
                                  selectedSuFinancialYear =
                                      financialyear.Sufinancialyear;
                                });

                                context
                                    .read<startingpageprovider>()
                                    .getvaluefromselection(
                                      selectionvalue: context
                                              .read<startingpageprovider>()
                                              .selectedsection ??
                                          0,
                                      finanacialyearvalue:
                                          financialyear.Sufinancialyear,
                                      sectionname: context
                                              .read<startingpageprovider>()
                                              .selectedsectionname ??
                                          '',
                                      finanacialyeaname:
                                          financialyear.Finanacialyearname,
                                      addressdata: context
                                          .read<startingpageprovider>()
                                          .address,
                                      imageurl: context
                                          .read<startingpageprovider>()
                                          .imageUrl,
                                    );
                              }
                            },
                          );
                        },
                        child: RichText(
                          text: TextSpan(
                            children: [
                              const WidgetSpan(
                                alignment: PlaceholderAlignment.middle,
                                child: Icon(
                                  Icons.calendar_month,
                                  size: 16,
                                  color: Color.fromARGB(255, 76, 175, 80),
                                ),
                              ),
                              // spacing
                              const WidgetSpan(
                                alignment: PlaceholderAlignment.middle,
                                child: SizedBox(
                                    width:
                                        6), // horizontal spacing, not vertical
                              ),

                              TextSpan(
                                text:
                                    '${showingsection.selectedfinanacialyearname}',
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 11.5,
                                  color: Colors
                                      .black, // Important for TextSpan to be visible
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          PrintersSelectionWidget(
            cardPrintersList: cardPrintersList,
            labelPrintersList: labelPrintersList,
            defaultPrintersList: defaultPrintersList,
            user: widget.user,
          ),
          const Spacer(),
          SizedBox(
            height: 320,
            child: CachedNetworkImage(
              imageUrl: NetworkImageConstants.hospitalBgImage,
              width: double.infinity,
              fit: BoxFit.fill,
              placeholder: (context, url) =>
                  const SizedBox(), // optional, shows while loading
              errorWidget: (context, url, error) => Image.asset(
                CommonImages.jesconlogo, // fallback asset
                width: 140,
                height: 10,
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: CustomFooter(
        currentType: "W",
        availableRights:
            availableRightsForScreen, // Pass the filtered availableRights here
        availableOptions: widget.user.data!.optionsavailables!
            .where((item) => item.visibility)
            .toList(),
        user: widget.user,
        onOptionSelected: (int type) {
          //_navigateToScreen(type);
          ScreenNavigationService.navigateToScreen(
            context: context,
            user: widget.user,
            screenType: type,
            setRights: (rights) {
              setState(() {
                availableRightsForScreen = rights;
              });
            },
            setRealAvailableOptions: (options) {
              setState(() {
                realavailableoptionslist = options;
              });
            },
            showBottomBorder: () {
              AdvanceSearchBottomSheet.show(
                context: context,
                realavailableoptionslist: realavailableoptionslist,
                user: widget.user,
              );
            },
          );
        },
      ),
    );
  }
}
