import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:homes/Controllers/OPIP_Common_Controllers/OPIP_Common_Jasper_Controller.dart';
import 'package:homes/Global_Widgets/Buttons/Custom_Icon_Button.dart';
import 'package:homes/Global_Widgets/CircularProgressindicators/Square_Shape_Bubble.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/Models/OP_BillScreen_Models/OPIP_Common_Jasper_Model.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:homes/theme/base/app_fontsize.dart';
import 'package:homes/Services/Http_Service.dart';
import 'package:homes/Controllers/printer_controllers/common_printing_function.dart';
import 'package:provider/provider.dart';
import 'package:syncfusion_flutter_core/theme.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
import 'package:visibility_detector/visibility_detector.dart';

class BillCardWidget extends StatefulWidget {
  final BillCardModel billData;
  final BuildContext context;
  final String tabName;
  final VoidCallback ontap;
  final LoginModel user;

  const BillCardWidget({
    required this.billData,
    required this.context,
    required this.tabName,
    required this.ontap,
    required this.user,
    super.key,
  });

  @override
  State<BillCardWidget> createState() => _BillCardWidgetState();
}

class _BillCardWidgetState extends State<BillCardWidget> {
  Uint8List? pdfData;
  bool hasLoaded = false;
  Color _getIndicatorColor(BillCardModel billData) {
    if (billData.cashOrCredit == "C") {
      return const Color.fromARGB(255, 0, 112, 169);
    } else if (billData.cashOrCredit == "R") {
      return const Color.fromARGB(255, 169, 0, 113);
    } else {
      return Colors.transparent; // No indicator if neither C nor R
    }
  }    

  bool isLoading = false;

  void _loadPdf() async {
    if (hasLoaded || isLoading) return;

    isLoading = true;
    final data = await OPIPCommonJasperController().opipCommonJasperReport(
      widget.billData.code,
      widget.context,
      widget.tabName,
      0
    );
    if (mounted) {
      setState(() {
        pdfData = data;
        hasLoaded = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return VisibilityDetector(
      key: Key('bill-${widget.billData.billNo}'),
      onVisibilityChanged: (info) {
        if (info.visibleFraction > 0.2) {
          _loadPdf(); // Load when at least 20% visible
        }
      },
      child: SizedBox(
        width: 180,
        height: 310,
        child: Card(
          color: Colors.white,
          shape: RoundedRectangleBorder(
            side: BorderSide(
              color: Colors.blueGrey.shade200, // Border color
              width: 1, // Border width
            ),
            borderRadius: BorderRadius.circular(0),
          ),
          child: Stack(
            children: [
              if (widget.billData.cashOrCredit == "C" ||
                  widget.billData.cashOrCredit == "R")
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  child: Container(
                    height: 4,
                    color: _getIndicatorColor(widget.billData),
                  ),
                ),
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  height: 6,
                  color: widget.billData.cancelstatus == 'Y'
                      ? Colors.grey.shade400
                      : (widget.billData.cancelstatus == 'N'
                          ? const Color.fromARGB(255, 3, 77, 5)
                          : Colors.transparent),
                ),
              ),
              // top and bottom indicators here...
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Bill No :${widget.billData.billNo}",
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: FontSizes.body(context) - 1,
                            color: widget.billData.cancelstatus == 'Y'
                                ? Colors.grey.shade800
                                : Colors.black)),
                    const SizedBox(
                      height: 2,
                    ),
                    Expanded(
                     

                        child: pdfData != null
                            ? SfPdfViewerTheme(
                                data: const SfPdfViewerThemeData(
                                  backgroundColor: Colors
                                      .white, // Set the background color to white
                                ),
                                child: SfPdfViewer.memory(onTap: (_) {
                                  widget.ontap();
                                }, pdfData!),
                              )
                            :const Center(child: CustomProgressIndicator())),
                    Align(
                      alignment: Alignment.bottomRight,
                      child: CustomIconButton(
                        onTap: () {
                          if (pdfData != null) {
                            // await Printing.layoutPdf(
                            //     onLayout: (format) async => pdfData!);
                            printallPdf(
                             pdfData:pdfData!,
                             context:context,
                             targetPrinterName:HTTPService.defaultprinter,
                             mobilePrinter:HTTPService.mobilePrinter);
                          }
                        },
                        icon: Icons.print,
                        iconColor: widget.billData.cancelstatus == 'Y'
                            ? Colors.grey.shade400
                            : Provider.of<ColorNotifier>(context).selectedColor,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
