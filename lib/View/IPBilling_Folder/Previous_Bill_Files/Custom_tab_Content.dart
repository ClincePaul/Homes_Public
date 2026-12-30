import 'package:flutter/material.dart';
import 'package:homes/Controllers/IP_Billing_Controllers/Bill_Card_Controller.dart';
import 'package:homes/Controllers/OPIP_Common_Controllers/OPIP_Common_Jasper_Controller.dart';
import 'package:homes/Global_Widgets/CircularProgressindicators/Square_Shape_Bubble.dart';
import 'package:homes/Global_Widgets/CustomBottomsheet.dart';
import 'package:homes/Global_Widgets/Custom_Footers/Navigation_functions.dart';
import 'package:homes/Global_Widgets/IP_Billing_States/Choice_Chip.dart';
import 'package:homes/Global_Widgets/Nodata_image_showing_widget.dart';
import 'package:homes/Global_Widgets/OPIP_Common_widgets/OPIP_Bottomsheet_PDF.dart';
import 'package:homes/Global_Widgets/OPIP_Common_widgets/OPIP_Common_Footer_Indicator.dart';
import 'package:homes/Global_Widgets/OPIP_Common_widgets/OPIP_Jasper_Widget.dart';
import 'package:homes/Models/IP_Billing_Models/IP_Patient_Card_Model.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/Models/OP_BillScreen_Models/OPIP_Common_Jasper_Model.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/constants/footer_codes.dart';
import 'package:homes/theme/base/app_fontsize.dart';
import 'package:homes/constants/assets_image_constants.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class CustomTabContent extends StatefulWidget {
  final String tabName;
  final InpatientCardModel patient;
  final LoginModel user;
  final String whichScreen; //navigation depends on this use carefully
  final int? footericoncode;

  const CustomTabContent({
    super.key,
    required this.tabName,
    required this.patient,
    required this.user,
    required this.whichScreen,
    this.footericoncode,
  });

  @override
  _CustomTabContentState createState() => _CustomTabContentState();
}

class _CustomTabContentState extends State<CustomTabContent> {

  late BillCardController _controller;
  late Future<List<BillCardModel>> _billCardsFuture;
  String todayDate = DateFormat('yyyy-MM-dd').format(DateTime.tryParse(CoreConsts.currentdate) ?? DateTime.now());
   bool showCancelright = false;
   bool dateshow = false;

  @override
  void initState() {
    super.initState();
    _controller = BillCardController();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<IPChoiceChipProvider>(context, listen: false).selectIndex(0);
    });
    _fetchBillCards(name: "Today");

    // updateavailablerights();

    final result = updateAvailableRightsCommon(
      widget.footericoncode ?? ScreenCodes.requisition,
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
        selectedChoiceChip:
            Provider.of<IPChoiceChipProvider>(context, listen: false).choices[
                Provider.of<IPChoiceChipProvider>(context, listen: false)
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
          Provider.of<IPChoiceChipProvider>(context, listen: false);
      choiceChipProvider.selectIndex(0); // Select the first chip
      _fetchBillCards(); // Refetch data when tab changes
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 10),          
        Consumer<IPChoiceChipProvider>(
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
                        color:
                            Provider.of<ColorNotifier>(context).selectedColor,
                      ),
                      showCheckmark: false,
                      checkmarkColor: Colors.green,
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
                    fontWeight: FontWeight.bold,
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
                      fontWeight: FontWeight.bold,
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
                                100,
                                160,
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
                    crossAxisSpacing: 5,
                    mainAxisSpacing: 8,
                    childAspectRatio: 220 / 290,
                  ),
                  itemCount: snapshot.data!.length,
                  itemBuilder: (context, index) {
                    final billData = snapshot.data![index];
                    return BillCardWidget(
                      ontap: () => CustomBottomSheet.show(
                        context: context,
                        builder: (context, scrollController) {
                          return Padding(
                            padding: EdgeInsets.only(
                              bottom:
                                  MediaQuery.of(context).viewInsets.bottom + 10,
                            ),
                            child: SizedBox(
                              height: MediaQuery.of(context).size.height * 0.85,
                              child: FullScreenPdfViewer(
                                whichscreen: widget.whichScreen,
                                pdfDataFuture: OPIPCommonJasperController()
                                    .opipCommonJasperReport(
                                        billData.code, context, widget.tabName , 0),
                                tabName: widget.tabName,
                                user: widget.user,
                                cancefromip:(widget.whichScreen == 'IpBilling' && showCancelright),
                                cancelfromipConsultation: (widget.whichScreen == 'IpConsultation' && showCancelright),
                                cancelfromop: false,
                                ippatient: widget.patient,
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
      ],
    );
  }
}
