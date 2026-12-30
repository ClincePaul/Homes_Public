import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:homes/Controllers/OPIP_Common_Controllers/OPIP_Common_Jasper_Controller.dart';
import 'package:homes/Global_Widgets/Appbars/Appbar_for_printing.dart';
import 'package:homes/Global_Widgets/Buttons/floating_action_button/Common_Floatingactionbutton.dart';
import 'package:homes/Global_Widgets/CircularProgressindicators/Square_Shape_Bubble.dart';
import 'package:homes/Global_Widgets/Nodata_image_showing_widget.dart';
import 'package:homes/Global_Widgets/OP_Billing_States/Billing_States.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:homes/View/OP_Billing_Folder/OP_Billing_Screen.dart';
import 'package:homes/theme/base/app_fontsize.dart';
import 'package:homes/Services/Http_Service.dart';
import 'package:homes/Controllers/printer_controllers/common_printing_function.dart';
import 'package:homes/constants/assets_image_constants.dart';
import 'package:provider/provider.dart';
import 'package:syncfusion_flutter_core/theme.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

// class BillPrintScreen extends StatefulWidget {
//   const BillPrintScreen(
//       {super.key,
//       required this.code,
//       this.tabname,
//       this.status,
//       required this.user,
//       required this.previewData,
//       required this.patientid});

//   final int code;
//   final int? status;
//   final LoginModel user;
//   final String? tabname;
//   final Map<String, dynamic> previewData;
//   final TextEditingController patientid;

//   @override
//   _BillPrintScreenState createState() => _BillPrintScreenState();
// }

// class _BillPrintScreenState extends State<BillPrintScreen>
//     with SingleTickerProviderStateMixin {
//   late AnimationController _controller;

//   bool isPrintLoading = false;
//   bool _hasPrinted = false;
//   Uint8List? _pdfData;

//   @override
//   void initState() {
//     super.initState();
//     _controller = AnimationController(
//       duration: const Duration(seconds: 1),
//       vsync: this,
//     )..repeat();
//   }

//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final BillPreviewController controller = BillPreviewController();
//     // final patient = widget.previewData['data'];
//     return WillPopScope(
//       onWillPop: () async {
//            Navigator.pushReplacement(
//           context,
//           MaterialPageRoute(
//             builder: (context) => ChangeNotifierProvider(
//               create: (_) => BillingState(),
//               child: OPBillingScreen(user: widget.user),
//             ),
//           ),
//         );
//         // Prevent the back button from working (don't pop the current screen)
//         return false;
//       },
//       child: Scaffold(
//         appBar: AppBarForPrinting(
//           title: 'OutPatient Cash Receipt',
//           onBack: () {

//                Navigator.pushReplacement(
//           context,
//           MaterialPageRoute(
//             builder: (context) => ChangeNotifierProvider(
//               create: (_) => BillingState(),
//               child: OPBillingScreen(user: widget.user),
//             ),
//           ),
//         );
//           },
//           pdfData: _pdfData,
//           filename: 'OP-Cash-Receipt ID-( ${widget.patientid.text} )',
//         ),
//         body: FutureBuilder<ResponseModel>(
//           future: controller.fetchData(
//               widget.code, widget.status ?? 0, widget.tabname ?? "", context),
//           builder: (context, snapshot) {
//             if (snapshot.connectionState == ConnectionState.waiting) {
//               return const Center(child: Text("Loading...."));
//             } else if (snapshot.hasError) {
//               return Center(
//                 child: shownodataimageandmessage(
//                     context,
//                     CommonImages.nomessagefound,
//                     100,
//                     160,
//                     'No PDF data found.',
//                     false,
//                     '',
//                     Colors.grey),
//               );
//             } else if (!snapshot.hasData) {
//               return const Center(child: Text('No data available'));
//             }

//             final data = snapshot.data!;
//             final patient = data.data.data.first;

//             return SingleChildScrollView(
//               padding:
//                   const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
//               child: Center(
//                 child: ConstrainedBox(
//                   constraints: const BoxConstraints(
//                     maxWidth: 700,
//                   ),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.stretch,
//                     children: [
//                       Container(
//                         height: ResponsiveHeights.height(context),
//                         decoration: BoxDecoration(
//                           color: Colors.white,
//                           borderRadius: BorderRadius.circular(0),
//                           border: Border.all(
//                               color: Colors.blueGrey.shade200, width: 1),
//                           boxShadow: [
//                             BoxShadow(
//                               color: Colors.grey.withOpacity(0.1),
//                               blurRadius: 12,
//                               offset: const Offset(0, 4),
//                             ),
//                           ],
//                         ),
//                         child: ClipRRect(
//                           borderRadius: BorderRadius.circular(0),
//                           child: FutureBuilder<Uint8List?>(
//                             future: OPIPCommonJasperController()
//                                 .opipCommonJasperReport(widget.code, context,
//                                     widget.tabname ?? 'Outpatient' , 1),
//                             builder: (context, snapshot) {
//                               if (snapshot.connectionState ==
//                                   ConnectionState.waiting) {
//                                 return const Center(child: CustomProgressIndicator());
//                               } else if (snapshot.hasError) {
//                                 return Center(
//                                   child: Text(
//                                     'Error loading PDF: ${snapshot.error}',
//                                     style: const TextStyle(color: Colors.red),
//                                     textAlign: TextAlign.center,
//                                   ),
//                                 );
//                               } else if (snapshot.hasData &&
//                                   snapshot.data != null) {
//                                 if (_pdfData == null) {
//                                   // Only set once to avoid rebuilding infinitely
//                                   WidgetsBinding.instance
//                                       .addPostFrameCallback((_) {
//                                     setState(() {
//                                       _pdfData = snapshot.data;
//                                     });
//                                   });
//                                 }

//                                 //---------------------------this is where printing happens----------
//                                 if (!_hasPrinted) {
//                                   _hasPrinted = true;
//                                   printallPdf(snapshot.data!, context,
//                                       HTTPService.defaultprinter);
//                                 }
//                                 //---------------------------this is where printing  ends----------
//                                 return SfPdfViewerTheme(
//                                   data: const SfPdfViewerThemeData(
//                                     backgroundColor: Colors.white,
//                                   ),
//                                   child: SfPdfViewer.memory(snapshot.data!),
//                                 );
//                               } else {
//                                 return Center(
//                                   child: shownodataimageandmessage(
//                                       context,
//                                       CommonImages.nomessagefound,
//                                       100,
//                                       180,
//                                       'No Pdf data available !!',
//                                       false,
//                                       '',
//                                       Colors.grey),
//                                 );
//                               }
//                             },
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             );
//           },
//         ),
//       ),
//     );
//   }
// }

class BillPrintScreen extends StatefulWidget {
  final int code;
  final int? status;
  final LoginModel user;
  final String? tabname;
  final TextEditingController patientid;
  final String? whichScreen;
  final bool? printAutomaticallyFromInitState;

  const BillPrintScreen({
    super.key,
    required this.code,
    this.tabname,
    this.status,
    required this.user,
    required this.patientid,
    this.whichScreen,
    this.printAutomaticallyFromInitState = true,
  });

  @override
  _BillPrintScreenState createState() => _BillPrintScreenState();
}

class _BillPrintScreenState extends State<BillPrintScreen>
    with SingleTickerProviderStateMixin {
  bool isPrintLoading = false;
  bool _hasPrinted = false;
  bool _isPdfLoading = true;

  Uint8List? _pdfData;

  @override
  void initState() {
    super.initState();
    _loadPdf(); // 🔥 CALL ONLY ONCE
  }

  /// Load Jasper PDF only once
  Future<void> _loadPdf() async {
    try {
      final pdf = await OPIPCommonJasperController().opipCommonJasperReport(
        widget.code,
        context,
        widget.tabname ?? 'Outpatient',
        widget.whichScreen == 'OPIPReport' ? 0 : 1,
      );

      if (!mounted) return;

      setState(() {
        _pdfData = pdf;
        _isPdfLoading = false;
      });

      /// PRINT ONLY ONCE
      if (pdf != null &&
          !_hasPrinted &&
          widget.printAutomaticallyFromInitState == true) {
        _hasPrinted = true;
        printallPdf(
            pdfData: pdf,
            context: context,
            targetPrinterName: HTTPService.defaultprinter,
            mobilePrinter: HTTPService.mobilePrinter);
      }
    } catch (e) {
      setState(() {
        _isPdfLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        _performbackaction();
        return false;
      },
      child: Scaffold(
        appBar: AppBarForPrinting(
          title: 'OutPatient Receipt',
          onBack: () {
            _performbackaction();
          },
          pdfData: _pdfData,
          filename: 'OP-Receipt ID-( ${widget.patientid.text} )',
        ),

        /// 🔹 YOU CAN KEEP THIS FUTUREBUILDER IF YOU NEED BILL DATA
        body: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 700),
              child: Container(
                height: ResponsiveHeights.height(context),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: Colors.blueGrey.shade200),
                ),
                child: _buildPdfView(),
              ),
            ),
          ),
        ),
        floatingActionButton: widget.printAutomaticallyFromInitState == false
            ? commonFloatingActionButton(
                context: context,
                height: 43,
                width: 48,
                herotag: 'print_Btn',
                topicon: Icons.print,
                topiconsize: 22,
                buttonTextFontSize: 11,
                SizedBoxheight_between_topicon_and_text: 2,
                buttonname: _hasPrinted ? 'Wait...' : 'Receipt',
                buttoncolor: _hasPrinted
                    ? Colors.green
                    : Provider.of<ColorNotifier>(context).selectedColor,
                onPressed: () async {
                  // Guard against multiple clicks
                  if (_hasPrinted) return;

                  if (_pdfData != null) {
                    setState(() {
                      _hasPrinted = true;
                    });

                    try {
                      await printallPdf(
                        pdfData: _pdfData!,
                        context: context,
                        targetPrinterName: HTTPService.defaultprinter,
                        mobilePrinter: HTTPService.mobilePrinter,
                      );
                    } catch (e) {
                      debugPrint("Print error: $e");
                    } finally {
                      // Allow printing again after process completes
                      setState(() {
                        _hasPrinted = false;
                      });
                    }
                  }
                },
              )
            : null,
      ),
    );
  }

  /// 🔹 PDF VIEW SECTION (NO FUTUREBUILDER)
  Widget _buildPdfView() {
    if (_isPdfLoading) {
      return const Center(child: CustomProgressIndicator());
    }

    if (_pdfData == null) {
      return Center(
        child: shownodataimageandmessage(
          context,
          CommonImages.nomessagefound,
          100,
          180,
          'No Pdf data available !!',
          false,
          '',
          Colors.grey,
        ),
      );
    }

    return SfPdfViewerTheme(
      data: const SfPdfViewerThemeData(
        backgroundColor: Colors.white,
      ),
      child: SfPdfViewer.memory(_pdfData!),
    );
  }

  void _performbackaction() {
    if (widget.whichScreen == 'OPIPReport') {
      Navigator.pop(context);
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => ChangeNotifierProvider(
            create: (_) => BillingState(),
            child: OPBillingScreen(user: widget.user),
          ),
        ),
      );
    }
  }
}
