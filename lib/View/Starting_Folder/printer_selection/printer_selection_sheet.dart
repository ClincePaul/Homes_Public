import 'package:flutter/material.dart';
import 'package:homes/Controllers/printer_controllers/printer_list_save.dart';
import 'package:homes/Global_Widgets/Buttons/floating_action_button/Common_Floatingactionbutton.dart';
import 'package:homes/Global_Widgets/CustomBottomsheet.dart';
import 'package:homes/Global_Widgets/Search_bars/Filter_SearchBar.dart';
import 'package:homes/Global_Widgets/Selection_Containers_insidelist.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:homes/constants/color_consts.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:provider/provider.dart';

void showprintersList({
  required BuildContext context,
  required List<Map<String, dynamic>> printerList,
  required String printerheading,
  required IconData printericon,
  required Function(String printerName, int printerCode) selectedPrinter,
  required Color headerIconColor,
  required int defaultPruter,
  required LoginModel user,
}) {
  List<Map<String, dynamic>> filteredList = List.from(printerList);


  CustomBottomSheet.show(
    context: context,
    backgroundColor: Colors.white,
    headerText: printerheading,
    headerIcon: printericon,
    gapbtheadbody: 6,
    headerIconColor: headerIconColor,
    builder: (context, scrollController) {
      int? selectedPrinterCode = defaultPruter;

      return StatefulBuilder(
        builder: (context, setState) {
          return Stack(
            children: [
              Column(
                children: [
                  Padding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 3, vertical: 3),
                    child: SearchBarWidget(
                      width: MediaQuery.of(context).size.width * 0.98,
                      hintText: "Search Printer",
                      onTapOutside: (p0) => FocusScope.of(context).unfocus(),
                      popUpMenu: () => null,
                      needPopUp: false,
                      onChanged: (value) {
                        setState(() {
                          filteredList = printerList.where((item) {
                            final name = (item['printername'] ?? '')
                                .toString()
                                .toLowerCase();
                            return name.contains(value.toLowerCase());
                          }).toList();
                        });
                      },
                    ),
                  ),
                  Expanded(
                    child: ListView.builder(
                      itemCount: filteredList.length,
                      itemBuilder: (context, index) {
                        final item = filteredList[index];
                        final printerName = item['printername'] ?? '';
                        final printerCode = item['hosuavailableprinter'] ?? '';

                        final isSelected = selectedPrinterCode == printerCode;

                        return InkWell(
                          onTap: () {
                            setState(() {
                              selectedPrinterCode = printerCode;
                              selectedPrinter(printerName, printerCode);
                            });
                          },
                          child: selectioncontainer(
                            context,
                            printerName,
                            printericon,
                            isSelected
                                ? Icons.check_circle
                                : Icons.arrow_outward,
                            isSelected ? Colors.blue.shade100 : null,
                            null,
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),

              /// ✅ Show Save button only if something selected
              if (selectedPrinterCode != null && selectedPrinterCode != 0)
                Positioned(
                  bottom: 16,
                  right: 10,
                  child: commonFloatingActionButton(
                    context: context,
                    height: 43,
                    width: 47,
                    herotag: 'Printer_selection',
                    buttonTextFontSize: 12,
                    buttoncolor:
                        Provider.of<ColorNotifier>(context).selectedColor,
                    buttonname: 'Save',
                    topicon: Icons.save,
                    SizedBoxheight_between_topicon_and_text: 1,
              onPressed:
               () async {
  if (selectedPrinterCode == null || selectedPrinterCode == 0) return;

  // 🔎 Find selected printer from list
  final selectedItem = printerList.firstWhere(
    (e) => e['hosuavailableprinter'] == selectedPrinterCode,
    orElse: () => {},
  );

  final String printerName = selectedItem['printername'] ?? '';
  final int printerCode = selectedPrinterCode!;

  // ✅ Call your controller API
  final controller = PrinterListSaveController();
  final result = await controller.submitPrinterList(
    context,
    printerCode,
    printerName,
    user,
  );

  if (result != null) {
     if (context.mounted) {
          CoreConsts().showCustomSnackBar(
            context: context,
            showCloseIcon: true,
            borderColor: ColorConstants.successColor,
            message: "Printer Saved Successfully" ,
            subMessage: "The printer has been saved and activated successfully.",
            color: ColorConstants.successColor,
            duration: 3,
          );
        }
    Navigator.pop(context);
  }
},

                    // onPressed: _guardSaving
                    //     ? null // disables button while saving
                    //     : () async {
                    //         if (selectedPrinterCode == null ||
                    //             selectedPrinterCode == 0) return;

                    //         setState(() {
                    //           _guardSaving = true;
                    //         });

                    //         try {
                    //           final selectedItem = printerList.firstWhere(
                    //             (e) =>
                    //                 e['hosuavailableprinter'] ==
                    //                 selectedPrinterCode,
                    //             orElse: () => {},
                    //           );

                    //           final String printerName =
                    //               selectedItem['printername'] ?? '';
                    //           final int printerCode = selectedPrinterCode!;

                    //           final controller = PrinterListSaveController();
                    //           final result = await controller.submitPrinterList(
                    //             context,
                    //             printerCode,
                    //             printerName,
                    //             user,
                    //           );

                    //           if (result != null && context.mounted) {
                    //             CoreConsts().showCustomSnackBar(
                    //               context: context,
                    //               showCloseIcon: true,
                    //               borderColor: ColorConstants.successColor,
                    //               message: "Printer Saved Successfully",
                    //               subMessage:
                    //                   "The printer has been saved and activated successfully.",
                    //               color: ColorConstants.successColor,
                    //               duration: 3,
                    //             );

                    //             Navigator.pop(context);
                    //           }
                    //         } finally {
                    //           setState(() {
                    //             _guardSaving = false;
                    //           });
                    //         }
                    //       },
                  ),
                ),
            ],
          );
        },
      );
    },
  );
}
