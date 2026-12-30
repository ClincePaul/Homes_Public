//====================== ************************* ====================================================

// used in
// - Advance screen
// - Refund screen
// - due entry ecreen
// - collection screen

//====================== ************************* ====================================================

import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:homes/Controllers/patient_edit_history_controller.dart';
import 'package:homes/Global_Widgets/Appbars/CommonAppbar.dart';
import 'package:homes/Global_Widgets/Boxshadow_Container.dart';
import 'package:homes/Global_Widgets/Buttons/floating_action_button/Common_Floatingactionbutton.dart';
import 'package:homes/Global_Widgets/Cards/Patient_Card/edit_history_bottomSheet.dart';
import 'package:homes/Global_Widgets/CircularProgressindicators/Square_Shape_Bubble.dart';
import 'package:homes/Global_Widgets/Common_Print/Card_Print.dart';
import 'package:homes/Global_Widgets/Common_Print/Label_Print_Function.dart';
import 'package:homes/Global_Widgets/Nodata_image_showing_widget.dart';
import 'package:homes/Global_Widgets/keyboard_Listeners/escape_listener.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/Models/OP_BillScreen_Models/Selected_Item_Model.dart';
import 'package:homes/Models/patient_edit_history_model.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:homes/constants/assets_image_constants.dart';
import 'package:homes/constants/color_consts.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/theme/base/app_fontsize.dart';
import 'package:homes/Services/Http_Service.dart';
import 'package:homes/Controllers/printer_controllers/common_printing_function.dart';
import 'package:homes/View/AdvanceOrRefund_Folder/advance_refund_main_screen.dart';
import 'package:homes/View/Collection_Folder/Collection.dart';
import 'package:homes/View/Due_Folder/Due_Entry.dart';
import 'package:provider/provider.dart';
import 'package:syncfusion_flutter_core/theme.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

class InpatientAdvanceReceiptPrintScreen extends StatefulWidget {
  final Uint8List? pdfData;
  final LoginModel user;
  final String? location;
  final List<SelectedItem>? selectedItems;
  final int? hopapatient;
  final bool printAutomaticallyFromInitState;

  const InpatientAdvanceReceiptPrintScreen({
    super.key,
    required this.pdfData,
    required this.user,
    this.location,
    this.selectedItems,
    this.hopapatient,
    required this.printAutomaticallyFromInitState,
  });

  @override
  State<InpatientAdvanceReceiptPrintScreen> createState() =>
      _InpatientAdvanceReceiptPrintScreenState();
}

class _InpatientAdvanceReceiptPrintScreenState
    extends State<InpatientAdvanceReceiptPrintScreen> {
  bool isLoading = false;
  bool _isPrinting = false;
  bool _iscardPrinting = false;
  bool _isEditHistoryClicked = false;
  bool _islabelPrinting = false;

  EditHistoryResponse? ediHistoryModel;
  final ShowPatientEditHistory editHistory = ShowPatientEditHistory();
  List<EditHistoryItem> historyData = [];

  void handleNavigation(BuildContext context, String? location) async {
    if (_isPrinting) return; // prevent navigation during printing

    if (location == 'consultation' ||
        location == 'patientinfo' ||
        location == 'Ipbillpreview' ||
        location == 'opbillpreview' ||
        location == '') {
      // Delay pop slightly to ensure all async tasks finish
      if (context.mounted) {
        Future.delayed(const Duration(milliseconds: 100), () {
          if (context.mounted) {
            Navigator.of(context).pop();
          }
        });
      }
    } else {
      final screens = {
        'Collection': () =>
            Collection(user: widget.user, availableRights: const []),
        'Due': () => DueEntry(user: widget.user, availableRights: const []),
        'Advance/Refund': () => AdvanceRefundMainScreen(
              user: widget.user,
              patientId: '',
            ),
      };

      final screenBuilder = screens[location];

      if (screenBuilder != null && context.mounted) {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => screenBuilder()),
        );
      }
    }
  }

  @override
  void initState() {
    super.initState();
      debugPrint(
    'printAutomaticallyFromInitState = ${widget.printAutomaticallyFromInitState}',
  );

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (widget.printAutomaticallyFromInitState == true) {
        _startPrinting();
      }
    });
  }

  Future<void> _startPrinting() async {
    if (widget.pdfData == null) {
      if (mounted && context.mounted) {
        CoreConsts().showCustomSnackBar(
          context: context,
          showCloseIcon: true,
          borderColor: ColorConstants.brightRed,
          message: "Sorry !!",
          subMessage: "No PDF data to print. Kindly save again.",
          color: Colors.red,
          duration: 3,
        );
      }
      return;
    }

    setState(() {
      _isPrinting = true;
    });

    try {
      await printallPdf(
          pdfData: widget.pdfData!,
          context: context,
          targetPrinterName: HTTPService.defaultprinter,
          mobilePrinter: HTTPService.mobilePrinter);
    } catch (e) {
      if (mounted && context.mounted) {
        CoreConsts().showCustomSnackBar(
          context: context,
          showCloseIcon: true,
          borderColor: ColorConstants.brightRed,
          message: "Print Failed",
          subMessage: e.toString(),
          color: Colors.red,
          duration: 3,
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isPrinting = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return EscBackHandler(
      onBackPressed: () {
        handleNavigation(context, widget.location);
      },
      child: Scaffold(
          appBar: CommonAppbar(
            user: widget.user,
            name: widget.user.data?.userdata.username ?? '',
            dept: widget.user.data?.userdata.department ?? '',
            showActions: true,
            baseFunction: () => handleNavigation(context, widget.location),
            showbaseButton: true,
          ),
          body: WillPopScope(
            onWillPop: () async {
              handleNavigation(context, widget.location);
              return false;
            },
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: double.infinity),
              child: SingleChildScrollView(
                child: Align(
                  alignment: Alignment.center,
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    width: 700,
                    child: Column(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: Colors.blueGrey.shade200,
                              width: 1,
                            ),
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(0),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withOpacity(0.1),
                                blurRadius: 12,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          height: ResponsiveHeights.height(context),
                          width: 700,
                          child: isLoading
                              ? const CustomProgressIndicator()
                              : widget.pdfData == null
                                  ? shownodataimageandmessage(
                                      context,
                                      CommonImages.nomessagefound,
                                      100,
                                      180,
                                      'Failed to load PDF data. !!',
                                      false,
                                      '',
                                      Colors.grey)
                                  : ClipRRect(
                                      borderRadius: BorderRadius.circular(0),
                                      child: customContainerWithNeumorphism(
                                        border: Border.all(
                                          color: Colors.blueGrey.shade200,
                                          width: 1, // or any width you prefer
                                        ),
                                        child: SfPdfViewerTheme(
                                          data: const SfPdfViewerThemeData(
                                            backgroundColor: Colors.white,
                                          ),
                                          child:
                                              SfPdfViewer.memory(widget.pdfData!),
                                        ),
                                      ),
                                    ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
          floatingActionButton: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              if (widget.location == 'patientinfo') ...[
                commonFloatingActionButton(
                  context: context,
                  height: 42,
                  width: 75,
                  herotag: 'Edit_History',
                  buttonname: !_isEditHistoryClicked ? 'Edit History' : "Wait...",
                  topicon: Icons.edit_document,
                  buttoncolor: !_isEditHistoryClicked
                      ? Provider.of<ColorNotifier>(context).selectedColor
                      : Colors.green,
                  SizedBoxheight_between_topicon_and_text: 2,
                  topiconsize: 19,
                  onPressed: !_isEditHistoryClicked
                      ? () async {
                          setState(() {
                            _isEditHistoryClicked = true;
                          });
      
                          try {
                            final result = await editHistory
                                .fetchEditHistory(widget.hopapatient ?? 0);
      
                            setState(() {
                              ediHistoryModel = result;
                              historyData = result.data.historyList;
                            });
      
                            openEditHistoryBottomSheet(context, historyData);
                          } catch (e) {
                            // optional: show error
                          } finally {
                            // ✅ ALWAYS reset click state
                            if (mounted) {
                              setState(() {
                                _isEditHistoryClicked = false;
                              });
                            }
                          }
                        }
                      : null,
                ),
                const SizedBox(width: 10),
                commonFloatingActionButton(
                  context: context,
                  height: 42,
                  width: 45,
                  herotag: 'Label_print',
                  buttonname: !_islabelPrinting ? 'Label' : 'Wait...',
                  buttoncolor: !_islabelPrinting
                      ? Provider.of<ColorNotifier>(context).selectedColor
                      : Colors.green,
                  topicon: Icons.label_important,
                  SizedBoxheight_between_topicon_and_text: 2,
                  topiconsize: 19,
                  onPressed: !_islabelPrinting
                      ? () async {
                          setState(() {
                            _islabelPrinting = true; // Show loading state
                          });
      
                          final navigatorContext1 =
                              Navigator.of(context, rootNavigator: true).context;
      
                          await printRegistrationLabelszpl(
                            context: navigatorContext1,
                            hopapatient: widget.hopapatient ?? 0,
                          );
      
                          // Small delay if needed
                          await Future.delayed(const Duration(milliseconds: 500));
      
                          if (mounted) {
                            setState(() {
                              _islabelPrinting = false; // Reset button state
                            });
                          }
                        }
                      : null, // Button disabled while printing
      
                  // onPressed: !_islabelPrinting
                  //     ? () async {
                  //         setState(() {
                  //           _islabelPrinting = true; // 🔄 Hide the button
                  //         });
                  //         final navigatorContext1 =
                  //             Navigator.of(context, rootNavigator: true)
                  //                 .context;
                  //         showLeaveWithoutConsultingDialog.show(
                  //           context: context,
                  //           confirmButtonColor: Colors.white,
                  //           headerBackgroundColor: Provider.of<ColorNotifier>(
                  //                   context,
                  //                   listen: false)
                  //               .selectedColor,
                  //           heading: 'Print Label',
                  //           message:
                  //               "Do you want to print using the Label printer?",
                  //           cancelButtonText: 'Print',
                  //           confirmButtonText: 'No',
                  //           headingTextColor: Colors.white,
                  //           cancelbuttoncolor: Provider.of<ColorNotifier>(
                  //                   context,
                  //                   listen: false)
                  //               .selectedColor,
                  //           confirmbuttontextcolor: Colors.grey.shade700,
                  //           cancelButtonTextcolor: Colors.white,
                  //           onCancel: () async {
                  //             await printRegistrationLabels(
                  //               context: navigatorContext1,
                  //               hopapatient: widget.hopapatient ?? 0,
                  //             );
                  //           },
                  //         );
      
                  //         await Future.delayed(const Duration(seconds: 1));
      
                  //         if (mounted) {
                  //           setState(() {
                  //             _islabelPrinting = false; // ✅ Show button again
                  //           });
                  //         }
                  //       }
                  //     : () {}),
                ),
                const SizedBox(width: 10),
                commonFloatingActionButton(
                  context: context,
                  height: 42,
                  width: 45,
                  herotag: 'Card_print',
                  buttonname: !_iscardPrinting ? 'Card' : "Wait...",
                  topicon: Icons.card_membership_outlined,
                  buttoncolor: !_iscardPrinting
                      ? Provider.of<ColorNotifier>(context).selectedColor
                      : Colors.green,
                  SizedBoxheight_between_topicon_and_text: 2,
                  topiconsize: 19,
      
                  onPressed: !_iscardPrinting
                      ? () async {
                          setState(() {
                            _iscardPrinting =
                                true; // Disable button while printing
                          });
      
                          final navigatorContext =
                              Navigator.of(context, rootNavigator: true).context;
      
                          try {
                            // Call the print function
                            await printRegistrationCard(
                              context: navigatorContext,
                              hopapatient: widget.hopapatient ?? 0,
                            );
                          } catch (e) {
                            debugPrint('Printing failed: $e');
                          } finally {
                            if (mounted) {
                              setState(() {
                                _iscardPrinting =
                                    false; // Re-enable button after success or failure
                              });
                            }
                          }
                        }
                      : null,
      
                  // onPressed: !_iscardPrinting
                  //     ? () async {
                  //         setState(() {
                  //           _iscardPrinting = true; // 🔄 Hide the button
                  //         });
                  //         final navigatorContext =
                  //             Navigator.of(context, rootNavigator: true)
                  //                 .context;
                  //         showLeaveWithoutConsultingDialog.show(
                  //           context: context,
                  //           confirmButtonColor: Colors.white,
                  //           headerBackgroundColor: Provider.of<ColorNotifier>(
                  //                   context,
                  //                   listen: false)
                  //               .selectedColor,
                  //           heading: 'Print Card',
                  //           message:
                  //               "Do you want to print using the card printer?",
                  //           cancelButtonText: 'Print',
                  //           confirmButtonText: 'No',
                  //           headingTextColor: Colors.white,
                  //           cancelbuttoncolor: Provider.of<ColorNotifier>(
                  //                   context,
                  //                   listen: false)
                  //               .selectedColor,
                  //           confirmbuttontextcolor: Colors.grey.shade700,
                  //           cancelButtonTextcolor: Colors.white,
                  //           onCancel: () async {
                  //             await printRegistrationCard(
                  //                 context: navigatorContext,
                  //                 patientId: widget.hopapatient);
                  //           },
                  //         );
      
                  //         await Future.delayed(const Duration(seconds: 1));
      
                  //         if (mounted) {
                  //           setState(() {
                  //             _iscardPrinting = false; // ✅ Show button again
                  //           });
                  //         }
                  //       }
                  //     : () {}),
                ),
              ],
              if (widget.location != 'Refund' &&
                  widget.location != 'Advance' &&
                  widget.location != 'Due' &&
                  widget.location != 'Collection' &&
                  widget.location != 'opbillpreview' &&
                  widget.location != 'Ipbillpreview') ...[
                const SizedBox(width: 10),
                commonFloatingActionButton(
                    context: context,
                    height: 42,
                    width: 45,
                    herotag: 'common_print_screen',
                    buttonname: !_isPrinting
                        ? (widget.location == 'patientinfo' ? 'Form' : 'Report')
                        : "Wait...",
                    topicon: Icons.print,
                    SizedBoxheight_between_topicon_and_text: 2,
                    buttoncolor: !_isPrinting
                        ? Provider.of<ColorNotifier>(context).selectedColor
                        : Colors.green,
                    topiconsize: 20,
                    onPressed: () {
                      _startPrinting();
                    }),
              ],
            ],
          )),
    );
  }
}
