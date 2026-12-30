import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:homes/Controllers/OPIP_Common_Controllers/OPIP_Common_Jasper_Controller.dart';
import 'package:homes/Global_Widgets/Buttons/Custom_Button.dart';
import 'package:homes/Global_Widgets/OPIP_Common_widgets/OPIP_CancelDialogue_Box.dart';
import 'package:homes/Models/IP_Billing_Models/IP_Patient_Card_Model.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/Models/OP_BillScreen_Models/OPIP_Common_Jasper_Model.dart';
import 'package:homes/Models/OP_BillScreen_Models/Patient_Bill_Card_Model.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:homes/constants/assets_image_constants.dart';
import 'package:homes/constants/color_consts.dart';
import 'package:homes/theme/base/app_fontsize.dart';
import 'package:homes/Services/Http_Service.dart';
import 'package:homes/Controllers/printer_controllers/common_printing_function.dart';
import 'package:provider/provider.dart';
import 'package:syncfusion_flutter_core/theme.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

class FullScreenPdfViewer extends StatefulWidget {
  final Future<Uint8List?> pdfDataFuture;
  final String tabName;
  final BillCardModel billData;
  final LoginModel user;
  final bool cancefromip;
  final bool cancelfromop;
  final bool cancelfromipConsultation;
  final InpatientCardModel? ippatient;
  final PatientBillingCardModel? oppatient;
  final String whichscreen;

  const FullScreenPdfViewer({
    super.key,
    required this.pdfDataFuture,
    required this.tabName,
    required this.user,
    required this.billData,
    required this.cancefromip,
    required this.cancelfromop,
    this.ippatient,
    this.oppatient,
    required this.cancelfromipConsultation,
    required this.whichscreen
  });

  @override
  State<FullScreenPdfViewer> createState() => _FullScreenPdfViewerState();
}

class _FullScreenPdfViewerState extends State<FullScreenPdfViewer> {
  late Future<Uint8List?> _pdfDataFuture;
  bool billCancelled = false;
  bool isReportPrinted = false;

  @override
  void initState() {
 
    super.initState();
    _pdfDataFuture = widget.pdfDataFuture;
    billCancelled =
        (widget.tabName == "Outpatient" || widget.tabName == "Requisition") &&
            widget.billData.cancelstatus == 'Y';
            
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) => Container(
        padding: const EdgeInsets.only(left: 8, right: 8),
        decoration: BoxDecoration(
          color: billCancelled ? Colors.grey.shade300 : Colors.white,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(0)),
        ),
        child: Column(
          children: [
            // Header
            Row(
              children: [
                Icon(
                  billCancelled ? Icons.block : Icons.receipt,
                  color: billCancelled
                      ? Colors.red.shade900
                      : Colors.green.shade900,
                  size: 24,
                ),
                const SizedBox(width: 8),
                Text(
                  billCancelled ? "Cancelled Bill" : "Active Bill",
                  style: TextStyle(
                    fontSize: FontSizes.heading(context),
                    fontWeight: FontWeight.bold,
                    color: billCancelled
                        ? Colors.red.shade900
                        : Colors.green.shade900,
                  ),
                ),
                const Spacer(),
                IconButton(
                  icon: Icon(Icons.cancel,
                      color: Provider.of<ColorNotifier>(context).selectedColor),
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ],
            ),
            const SizedBox(
              height: 4,
            ),

            // PDF Viewer or Error Message
            Expanded(
              child: FutureBuilder<Uint8List?>(
                future: _pdfDataFuture,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (snapshot.hasError || snapshot.data == null) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(
                            CommonImages.nomessagefound,
                            height: 100,
                            width: 150,
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'Oops! Unable to load the PDF.',
                            style: TextStyle(
                              fontSize: FontSizes.subHeading(context),
                              fontWeight: FontWeight.w500,
                              color: Colors.grey.shade700,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    );
                  } else {
                    return Container(
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey.shade300),
                        borderRadius: BorderRadius.circular(0),
                      ),
                      child: SfPdfViewerTheme(
                        data: const SfPdfViewerThemeData(
                          backgroundColor: Colors.white,
                        ),
                        child: SfPdfViewer.memory(snapshot.data!),
                      ),
                    );
                  }
                },
              ),
            ),

            const SizedBox(height: 8),

            // Action Buttons
            Row(
              children: [
                if ((widget.tabName == "Outpatient") &&
                    (widget.cancelfromop) &&
                    widget.billData.cancelstatus != 'Y')
                  CustomButton(
                    onPressed: () {
                      showCancelDialogs(context, widget.billData);
                    },
                    text: 'Cancel Bill',
                    icon: Icons.block,
                    fontSize: 12,
                    backgroundColor: ColorConstants.errorColor,
                    padding: const EdgeInsets.all(0),
                    buttonSize: const Size(100, 30),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(2)),
                  ),
                if ((widget.tabName == "Requisition") &&
                    (widget.cancefromip) &&
                    widget.billData.cancelstatus != 'Y')
                  CustomButton(
                    onPressed: () {
                      showCancelDialogs(context, widget.billData);
                    },
                    text: 'Cancel Bill',
                    icon: Icons.block,
                    fontSize: 12,
                    backgroundColor: ColorConstants.errorColor,
                    padding: const EdgeInsets.all(0),
                    buttonSize: const Size(100, 30),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(2)),
                  ),



                   if ((widget.tabName == "IP Consultation")
                      && (widget.cancelfromipConsultation)
                     && widget.billData.cancelstatus != 'Y'
                     )
                  CustomButton(
                    onPressed: () {
                      showCancelDialogs(context, widget.billData);
                    },
                    text: 'Cancel Bill',
                    icon: Icons.block,
                    fontSize: 12,
                    backgroundColor: ColorConstants.errorColor,
                    padding: const EdgeInsets.all(0),
                    buttonSize: const Size(100, 30),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(2)),
                  ),

                  
                const Spacer(),
                CustomButton(
                  onPressed: () async {
                    setState(() {
                      isReportPrinted = true;
                    });
                    final pdfData = await OPIPCommonJasperController()
                        .opipCommonJasperReport(
                            widget.billData.code, context, widget.tabName, 0);
                    if (pdfData != null) {
                      printallPdf(
                       pdfData:pdfData,
                       context: context,
                       targetPrinterName:HTTPService.defaultprinter,
                       mobilePrinter:HTTPService.mobilePrinter);
                    }
                    Future.delayed(const Duration(seconds: 2), () {
                      if (mounted) {
                        setState(() {
                          isReportPrinted = false;
                        });
                      }
                    });
                  },
                  text: (isReportPrinted == true) ? 'Wait...' : 'Receipt',
                  icon: Icons.print,
                  fontSize: 12,
                  backgroundColor: (isReportPrinted == true)
                      ? Colors.green
                      : Provider.of<ColorNotifier>(context).selectedColor,
                  padding: const EdgeInsets.all(0),
                  buttonSize: const Size(80, 30),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(2)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void showCancelDialogs(BuildContext context, BillCardModel billData) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return CancelDialog(
          whichScreen: widget.whichscreen,
          billtype: widget.cancelfromop ? 'O' : 'I',
          billcard: billData,
          user: widget.user,
          tabname: widget.tabName,
          oppatient: widget.oppatient,
          ippatient: widget.ippatient,
        );
      },
    );
  }
}
