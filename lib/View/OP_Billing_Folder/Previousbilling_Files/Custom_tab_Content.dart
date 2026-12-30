import 'package:flutter/material.dart';
import 'package:homes/Controllers/OPIP_Common_Controllers/OPIP_Common_Jasper_Controller.dart';
import 'package:homes/Controllers/OP_Billing_Controllers/Bill_Card_Controller.dart';
import 'package:homes/Global_Widgets/CircularProgressindicators/Square_Shape_Bubble.dart';
import 'package:homes/Global_Widgets/CustomBottomsheet.dart';
import 'package:homes/Global_Widgets/Custom_Footers/Navigation_functions.dart';
import 'package:homes/Global_Widgets/Custom_TextFields/Custom_Textfield.dart';
import 'package:homes/Global_Widgets/Nodata_image_showing_widget.dart';
import 'package:homes/Global_Widgets/OPIP_Common_widgets/OPIP_Bottomsheet_PDF.dart';
import 'package:homes/Global_Widgets/OPIP_Common_widgets/OPIP_Common_Footer_Indicator.dart';
import 'package:homes/Global_Widgets/OPIP_Common_widgets/OPIP_Jasper_Widget.dart';
import 'package:homes/Global_Widgets/OP_Billing_States/Choice_Chip_State.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/Models/OP_BillScreen_Models/OPIP_Common_Jasper_Model.dart';
import 'package:homes/Models/OP_BillScreen_Models/Patient_Bill_Card_Model.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/constants/footer_codes.dart';
import 'package:homes/theme/base/app_fontsize.dart';
import 'package:homes/constants/assets_image_constants.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class CustomTabContent extends StatefulWidget {
  final String tabName;
  final PatientBillingCardModel patient;
  final LoginModel user;
  final String whichScreen;
  const CustomTabContent(
      {super.key,
      required this.tabName,
      required this.patient,
      required this.user,
      required this.whichScreen
      });

  @override
  _CustomTabContentState createState() => _CustomTabContentState();
}

class _CustomTabContentState extends State<CustomTabContent> {
  late BillCardController _controller;
  late Future<List<BillCardModel>> _billCardsFuture;
  //late BillCardRemovelController _Rcontroller;
  String todayDate = DateFormat('yyyy-MM-dd').format(DateTime.tryParse(CoreConsts.currentdate) ?? DateTime.now());
  bool showCancelright = false;
  bool dateshow = false;

  @override
  void initState() {
    super.initState();
    _controller = BillCardController();
    // _Rcontroller = BillCardRemovelController();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<ChoiceChipProvider>(context, listen: false).selectIndex(0);
    });
    _fetchBillCards(name: "Today");

    // updateavailablerights();

    final result = updateAvailableRightsCommon(
      ScreenCodes.opBilling,
      widget.user,
      showcancelicon: showCancelright,
    );

    setState(() {
      showCancelright = result.showcancelicon ?? false;
    });
  }

  void _fetchBillCards({String? name}) {
    _billCardsFuture = _controller.fetchBillCards(
        context: context,
        selectedChoiceChip: name ??
            Provider.of<ChoiceChipProvider>(context, listen: false).choices[
                Provider.of<ChoiceChipProvider>(context, listen: false)
                    .selectedIndex],
        selectedTabName: widget.tabName,
        patient: widget.patient,
        startdate: fromDateStr,
        enddate: toDateStr);
  }

  @override
  void didUpdateWidget(CustomTabContent oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.tabName != oldWidget.tabName) {
      final choiceChipProvider =
          Provider.of<ChoiceChipProvider>(context, listen: false);
      choiceChipProvider.selectIndex(0); // Select the first chip
      _fetchBillCards(); // Refetch data when tab changes
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
       crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 8),
        
        Consumer<ChoiceChipProvider>(
                builder: (context, provider, child) {
                  return SizedBox(
                    height: 35.0,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: provider.choices.length,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 4.0),
                          child: ChoiceChip(
                            avatar: Icon(
                              Icons.calendar_month,
                              size: 18,
                              color: Provider.of<ColorNotifier>(context).selectedColor,
                            ),
                            showCheckmark: false,
                            label: Text(
                              provider.choices[index],
                              style: TextStyle(
                                fontSize: FontSizes.body(context) - 1,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            selected: provider.selectedIndex == index,
                            
                            onSelected: (selected) {
                              provider.selectIndex(
                                  selected ? index : provider.selectedIndex);
                              if (provider.choices[index] == 'Date') {
                                setState(() {
                                  dateshow = true;
                                });
                                showDialog(
                                  context: context,
                                  builder: (context) {
                                    return buildDateRangePopup(
                                      onCancel: (hide) {
                                        dateshow = hide;
                                        fromDateStr = null;
                                        toDateStr = null;
                                        setState(() {
                                          _fetchBillCards();
                                        });
                                      },
                                      context: context,
                                      onApply: (from, to) {
                                        // This will only run when "Apply" is pressed
                                        setState(() {
                                          _fetchBillCards();
                                        });
                                      },
                                    );
                                  },
                                );
                              } else {
                                dateshow = false;
                                fromDateStr = null;
                                toDateStr = null;
                                setState(() {
                                  _fetchBillCards();
                                });
                                // regular fetch
                              }
                            },
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(0)),
                            backgroundColor: provider.selectedIndex == index
                                ? Colors.grey.shade50
                                : Colors.white,
                          ),
                        );
                      },
                    ),
                  );
                },
              ),
           
      
        Divider(
          color: Colors.blueGrey.shade200,
        ),
        const SizedBox(
          height: 5,
        ),
        if (dateshow && fromDateStr != null)
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              SizedBox(
                  child: Text(
                "From : ${fromDateStr ?? ""}",
                style: TextStyle(
                    fontWeight: FontWeight.w500,
                    color: Colors.blueGrey.shade700,
                    fontSize: FontSizes.body(context) - 1),
              )),
              const SizedBox(
                width: 15,
              ),
              Padding(
                padding: const EdgeInsets.only(right: 10),
                child: SizedBox(
                    child: Text(
                  "To : ${toDateStr ?? todayDate}",
                  style: TextStyle(
                      fontWeight: FontWeight.w500,
                      color: Colors.blueGrey.shade700,
                      fontSize: FontSizes.body(context) - 1),
                )),
              )
            ],
          ),
        Expanded(
          child: FutureBuilder<List<BillCardModel>>(
            future: _billCardsFuture,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CustomProgressIndicator());
              } else if (snapshot.hasError) {
                return Center(
                    child:shownodataimageandmessage(
                                context,
                                CommonImages.nomessagefound,
                                110,
                                170,
                                'No bills found !!',
                                false,
                                '',
                                Colors.grey),
                          );
                
              } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                return Center(
                    child:shownodataimageandmessage(
                                context,
                                CommonImages.nomessagefound,
                                100,
                                160,
                                'No bills found !!',
                                false,
                                '',
                                Colors.grey),
                );
              } else {
                return GridView.builder(
                  padding: const EdgeInsets.all(7),
                  gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                    maxCrossAxisExtent: 200, // maximum width per item
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                    childAspectRatio: 220 / 290,
                  ),
                  itemCount: snapshot.data!.length,
                  itemBuilder: (context, index) {
                    final billData = snapshot.data![index];

                    return BillCardWidget(
                      ontap: () => CustomBottomSheet.show(
                        context: context,
                        backgroundColor: Colors.white,
                        builder: (context, scrollController) {
                          return Padding(
                            padding: EdgeInsets.only(
                              bottom:
                                  MediaQuery.of(context).viewInsets.bottom + 10,
                            ),
                            child: SizedBox(
                              child: FullScreenPdfViewer(
                                whichscreen: widget.whichScreen,
                                pdfDataFuture: OPIPCommonJasperController()
                                    .opipCommonJasperReport(
                                        billData.code, context, widget.tabName , 0),
                                tabName: widget.tabName,
                                cancefromip: false,
                                cancelfromop: showCancelright,
                                oppatient: widget.patient,
                                cancelfromipConsultation: false,
                                
                                // goback: () {
                                //   Navigator.push(
                                //       context,
                                //       MaterialPageRoute(
                                //           builder: (context) =>
                                //               PreviousBillingPage(
                                //                 patient: widget.patient,
                                //                 user: widget.user,
                                //               )));
                                // },
                                user: widget.user,
                                billData: billData,
                              ),
                            ),
                          );
                        },
                      ),
                      billData: billData,
                      context: context,
                      tabName: widget.tabName,
                      user: widget.user,
                    );
                  },
                );
              }
            },
          ),
        ),
        footerindicator(context),
        const SizedBox(
          height: 5,
        ),
      ],
    );
  }
}




//belwo one contains search with reference no and entry user too 

// import 'package:flutter/material.dart';
// import 'package:homes/Controllers/OPIP_Common_Controllers/OPIP_Common_Jasper_Controller.dart';
// import 'package:homes/Controllers/OP_Billing_Controllers/Bill_Card_Controller.dart';
// import 'package:homes/Global_Widgets/CircularProgressindicators/Square_Shape_Bubble.dart';
// import 'package:homes/Global_Widgets/CustomBottomsheet.dart';
// import 'package:homes/Global_Widgets/Custom_Footers/Navigation_functions.dart';
// import 'package:homes/Global_Widgets/Custom_TextFields/Custom_Textfield.dart';
// import 'package:homes/Global_Widgets/Nodata_image_showing_widget.dart';
// import 'package:homes/Global_Widgets/OPIP_Common_widgets/OPIP_Bottomsheet_PDF.dart';
// import 'package:homes/Global_Widgets/OPIP_Common_widgets/OPIP_Common_Footer_Indicator.dart';
// import 'package:homes/Global_Widgets/OPIP_Common_widgets/OPIP_Jasper_Widget.dart';
// import 'package:homes/Global_Widgets/OP_Billing_States/Choice_Chip_State.dart';
// import 'package:homes/Models/Login_Screen_Model.dart';
// import 'package:homes/Models/OP_BillScreen_Models/OPIP_Common_Jasper_Model.dart';
// import 'package:homes/Models/OP_BillScreen_Models/Patient_Bill_Card_Model.dart';
// import 'package:homes/Providers/Color_Changer_provider.dart';
// import 'package:homes/Global_Widgets/notifications/core_consts.dart';
// import 'package:homes/constants/footer_codes.dart';
// import 'package:homes/theme/base/app_fontsize.dart';
// import 'package:homes/constants/assets_image_constants.dart';
// import 'package:intl/intl.dart';
// import 'package:provider/provider.dart';

// class CustomTabContent extends StatefulWidget {
//   final String tabName;
//   final PatientBillingCardModel patient;
//   final LoginModel user;
//   final String whichScreen;
//   const CustomTabContent(
//       {super.key,
//       required this.tabName,
//       required this.patient,
//       required this.user,
//       required this.whichScreen
//       });

//   @override
//   _CustomTabContentState createState() => _CustomTabContentState();
// }

// class _CustomTabContentState extends State<CustomTabContent> {
//   late BillCardController _controller;
//   late Future<List<BillCardModel>> _billCardsFuture;
//   //late BillCardRemovelController _Rcontroller;
//   String todayDate = DateFormat('yyyy-MM-dd').format(DateTime.tryParse(CoreConsts.currentdate) ?? DateTime.now());
//   bool showCancelright = false;
//   bool dateshow = false;

// final TextEditingController _refController = TextEditingController();
// final TextEditingController _entryController = TextEditingController();

// String _cancelStatus = "All";

// List<BillCardModel> _allBills = [];
// List<BillCardModel> _filteredBills = [];

//   @override
//   void initState() {
//     super.initState();
//     _controller = BillCardController();
//     // _Rcontroller = BillCardRemovelController();
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       Provider.of<ChoiceChipProvider>(context, listen: false).selectIndex(0);
//     });
//     _fetchBillCards(name: "Today");

//     // updateavailablerights();

//     final result = updateAvailableRightsCommon(
//       ScreenCodes.opBilling,
//       widget.user,
//       showcancelicon: showCancelright,
//     );

//     setState(() {
//       showCancelright = result.showcancelicon ?? false;
//     });
//   }

// void _fetchBillCards({String? name}) {
//   setState(() {
//      _allBills.clear();
//      _filteredBills.clear();

//     _billCardsFuture = _controller.fetchBillCards(
//       context: context,
//       selectedChoiceChip: name ??
//           Provider.of<ChoiceChipProvider>(context, listen: false)
//               .choices[
//               Provider.of<ChoiceChipProvider>(context, listen: false)
//                   .selectedIndex],
//       selectedTabName: widget.tabName,
//       patient: widget.patient,
//       startdate: fromDateStr,
//       enddate: toDateStr,
//     );
//   });
// }
  
//   void _applyFilters() {
//   final ref = _refController.text.trim().toLowerCase();
//   final entry = _entryController.text.trim().toLowerCase();

//   setState(() {
//     _filteredBills = _allBills.where((bill) {
//       final refMatch = bill.billRefNo
//               ?.toLowerCase()
//               .contains(ref) ??
//           false;

//       final entryMatch = bill.entryPerson
//               ?.toLowerCase()
//               .contains(entry) ??
//           false;

//       final cancelMatch = _cancelStatus == "All"
//           ? true
//           : (bill.cancelstatus ?? "")
//                   .toLowerCase() ==
//               _cancelStatus.toLowerCase();

//       return refMatch && entryMatch && cancelMatch;
//     }).toList();
//   });
// }

//   @override
//   void didUpdateWidget(CustomTabContent oldWidget) {
//     super.didUpdateWidget(oldWidget);
//     if (widget.tabName != oldWidget.tabName) {
//       final choiceChipProvider =
//           Provider.of<ChoiceChipProvider>(context, listen: false);
//       choiceChipProvider.selectIndex(0); 
//       _fetchBillCards(); // Refetch data when tab changes
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//        crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const SizedBox(height: 8),
        
//         SingleChildScrollView(
//           scrollDirection: Axis.horizontal,
//           child: Row(
//             children: [
             
//               SizedBox(
//                 height: 35,
//                 width: 615,
//                 child: Consumer<ChoiceChipProvider>(
//                   builder: (context, provider, child) {
//                     return SizedBox(
//                       height: 35.0,
//                       child: ListView.builder(
//                         scrollDirection: Axis.horizontal,
//                         itemCount: provider.choices.length,
//                         itemBuilder: (context, index) {
//                           return Padding(
//                             padding: const EdgeInsets.symmetric(horizontal: 4.0),
//                             child: ChoiceChip(
//                               avatar: Icon(
//                                 Icons.calendar_month,
//                                 size: 18,
//                                 color: Provider.of<ColorNotifier>(context).selectedColor,
//                               ),
//                               showCheckmark: false,
//                               label: Text(
//                                 provider.choices[index],
//                                 style: TextStyle(
//                                   fontSize: FontSizes.body(context) - 1,
//                                   fontWeight: FontWeight.bold,
//                                 ),
//                               ),
//                               selected: provider.selectedIndex == index,
                              
//                               onSelected: (selected) {
//                                 provider.selectIndex(
//                                     selected ? index : provider.selectedIndex);
//                                 if (provider.choices[index] == 'Date') {
//                                   setState(() {
//                                     dateshow = true;
//                                   });
//                                   showDialog(
//                                     context: context,
//                                     builder: (context) {
//                                       return buildDateRangePopup(
//                                         onCancel: (hide) {
//                                           dateshow = hide;
//                                           fromDateStr = null;
//                                           toDateStr = null;
//                                           setState(() {
//                                             _fetchBillCards();
//                                           });
//                                         },
//                                         context: context,
//                                         onApply: (from, to) {
//                                           // This will only run when "Apply" is pressed
//                                           setState(() {
//                                             _fetchBillCards();
//                                           });
//                                         },
//                                       );
//                                     },
//                                   );
//                                 } else {
//                                   dateshow = false;
//                                   fromDateStr = null;
//                                   toDateStr = null;
//                                   setState(() {
//                                     _fetchBillCards();
//                                   });
//                                   // regular fetch
//                                 }
//                               },
//                               shape: RoundedRectangleBorder(
//                                   borderRadius: BorderRadius.circular(0)),
//                               backgroundColor: provider.selectedIndex == index
//                                   ? Colors.grey.shade50
//                                   : Colors.white,
//                             ),
//                           );
//                         },
//                       ),
//                     );
//                   },
//                 ),
//               ),
           
//              SizedBox(
//               height: 35,
//               width: 200,
//                child: CustomTextField(
//                  controller: _refController,
//                  label: "Search Ref# No...",
//                  prefixIcon: Icons.receipt,
//                  onChanged: (value) {
//                    _applyFilters();
//                  },
//                ),
//              ),

//               const SizedBox(width: 10,),
//               SizedBox(
//                 height: 35,
//                 width: 200,
//                 child: CustomTextField(
//                   controller: _entryController,
//                   label: "Entry Person",
//                   prefixIcon: Icons.person,
//                   onChanged: (value) {
//                     _applyFilters();
//                   },
//                 ),
//               ),
//               const SizedBox(width: 10,),
              
//               SizedBox(
//   width: 180,
//   child: DropdownButtonFormField<String>(
//     value: _cancelStatus,
//     decoration: const InputDecoration(
//       border: OutlineInputBorder(),
//     ),
//     items: const [
//       DropdownMenuItem(
//         value: "All",
//         child: Text("All"),
//       ),
//       DropdownMenuItem(
//         value: "Cancelled",
//         child: Text("Cancelled"),
//       ),
//       DropdownMenuItem(
//         value: "Not Cancelled",
//         child: Text("Not Cancelled"),
//       ),
//     ],
//     onChanged: (value) {
//       _cancelStatus = value!;
//       _applyFilters();
//     },
//   ),
// )
        
        
//             ],
//           ),
//         ),


      
//         Divider(
//           color: Colors.blueGrey.shade200,
//         ),
//         const SizedBox(
//           height: 5,
//         ),
//         if (dateshow && fromDateStr != null)
//           Row(
//             mainAxisAlignment: MainAxisAlignment.end,
//             children: [
//               SizedBox(
//                   child: Text(
//                 "From : ${fromDateStr ?? ""}",
//                 style: TextStyle(
//                     fontWeight: FontWeight.w500,
//                     color: Colors.blueGrey.shade700,
//                     fontSize: FontSizes.body(context) - 1),
//               )),
//               const SizedBox(
//                 width: 15,
//               ),
//               Padding(
//                 padding: const EdgeInsets.only(right: 10),
//                 child: SizedBox(
//                     child: Text(
//                   "To : ${toDateStr ?? todayDate}",
//                   style: TextStyle(
//                       fontWeight: FontWeight.w500,
//                       color: Colors.blueGrey.shade700,
//                       fontSize: FontSizes.body(context) - 1),
//                 )),
//               )
//             ],
//           ),
//         Expanded(
//           child: FutureBuilder<List<BillCardModel>>(
//             future: _billCardsFuture,
//             builder: (context, snapshot) {
//               if (snapshot.connectionState == ConnectionState.waiting) {
//                 return const Center(child: CustomProgressIndicator());
//               } else if (snapshot.hasError) {
//                 return Center(
//                     child:shownodataimageandmessage(
//                                 context,
//                                 CommonImages.nomessagefound,
//                                 110,
//                                 170,
//                                 'No bills found !!',
//                                 false,
//                                 '',
//                                 Colors.grey),
//                           );
                
//               } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
//                 return Center(
//                     child:shownodataimageandmessage(
//                                 context,
//                                 CommonImages.nomessagefound,
//                                 100,
//                                 160,
//                                 'No bills found !!',
//                                 false,
//                                 '',
//                                 Colors.grey),
//                 );
//               } else {
                
//                  final bills = snapshot.data!;

//   if (_allBills.isEmpty) {
//     _allBills = bills;
//     _filteredBills = List.from(bills);
//   }

//                 return GridView.builder(
//                   padding: const EdgeInsets.all(7),
//                   gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
//                     maxCrossAxisExtent: 200, // maximum width per item
//                     crossAxisSpacing: 10,
//                     mainAxisSpacing: 10,
//                     childAspectRatio: 220 / 290,
//                   ),
//                   itemCount: _filteredBills.length,
//                   itemBuilder: (context, index) {
//                     final billData = _filteredBills[index];

//                     return BillCardWidget(
//                       ontap: () => CustomBottomSheet.show(
//                         context: context,
//                         backgroundColor: Colors.white,
//                         builder: (context, scrollController) {
//                           return Padding(
//                             padding: EdgeInsets.only(
//                               bottom:
//                                   MediaQuery.of(context).viewInsets.bottom + 10,
//                             ),
//                             child: SizedBox(
//                               child: FullScreenPdfViewer(
//                                 whichscreen: widget.whichScreen,
//                                 pdfDataFuture: OPIPCommonJasperController()
//                                     .opipCommonJasperReport(
//                                         billData.code, context, widget.tabName , 0),
//                                 tabName: widget.tabName,
//                                 cancefromip: false,
//                                 cancelfromop: showCancelright,
//                                 oppatient: widget.patient,
//                                 cancelfromipConsultation: false,
                                
//                                 // goback: () {
//                                 //   Navigator.push(
//                                 //       context,
//                                 //       MaterialPageRoute(
//                                 //           builder: (context) =>
//                                 //               PreviousBillingPage(
//                                 //                 patient: widget.patient,
//                                 //                 user: widget.user,
//                                 //               )));
//                                 // },
//                                 user: widget.user,
//                                 billData: billData,
//                               ),
//                             ),
//                           );
//                         },
//                       ),
//                       billData: billData,
//                       context: context,
//                       tabName: widget.tabName,
//                       user: widget.user,
//                     );
//                   },
//                 );
//               }
//             },
//           ),
//         ),
//         footerindicator(context),
//         const SizedBox(
//           height: 5,
//         ),
//       ],
//     );
//   }
// }
