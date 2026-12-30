import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:homes/Controllers/IP_Billing_Controllers/Previous_Bills_Controller.dart'
    show BillPreviewController;
import 'package:homes/Controllers/OPIP_Common_Controllers/OPIP_Common_Jasper_Controller.dart';
import 'package:homes/Global_Widgets/Appbars/Appbar_for_printing.dart';
import 'package:homes/Global_Widgets/CircularProgressindicators/Square_Shape_Bubble.dart';
import 'package:homes/Global_Widgets/Buttons/floating_action_button/Common_Floatingactionbutton.dart';
import 'package:homes/Global_Widgets/IP_Billing_States/IP_Bill_State.dart';
import 'package:homes/Global_Widgets/Nodata_image_showing_widget.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/Models/OP_BillScreen_Models/Bill_Preview_Model.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:homes/constants/assets_image_constants.dart';
import 'package:homes/theme/base/app_fontsize.dart';
import 'package:homes/Services/Http_Service.dart';
import 'package:homes/Controllers/printer_controllers/common_printing_function.dart';
import 'package:homes/View/IP-Consultation_Folder/ip_consultation_screen.dart';
import 'package:homes/View/IPBilling_Folder/IP_Billing_Screen.dart';
import 'package:provider/provider.dart';
import 'package:syncfusion_flutter_core/theme.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

class BillPrintScreenIP extends StatefulWidget {
  final int code;
  final int? status;
  final String? tabname;
  final LoginModel user;
  final TextEditingController patientid;
  final String? whichScreen;
  final bool? printAutomaticallyFromInitState;

  const BillPrintScreenIP({
    super.key,
    required this.code,
    this.tabname,
    required this.user,
    this.status,
    required this.patientid,
    this.whichScreen,
    this.printAutomaticallyFromInitState = true,
  });

  @override
  _BillPrintScreenIPState createState() => _BillPrintScreenIPState();
}

class _BillPrintScreenIPState extends State<BillPrintScreenIP>
    with SingleTickerProviderStateMixin {
  bool _hasPrinted = false;
  bool isLoading = true;
  String? errorMessage;

  Uint8List? _pdfData;
  ResponseModel? billData;

  final BillPreviewController _billPreviewController = BillPreviewController();

  @override
  void initState() {
    super.initState();

    _loadData();
  }

  /// 🔹 Load everything once
  Future<void> _loadData() async {
    try {
      // 1️⃣ Fetch bill data
      billData = await _billPreviewController.fetchData(
        widget.code,
        widget.status ?? 0,
        widget.tabname ?? "Requisition",
        context,
      );

      // 2️⃣ Fetch PDF
      _pdfData = await OPIPCommonJasperController().opipCommonJasperReport(
        widget.code,
        context,
        widget.tabname ?? 'Requisition',
        widget.whichScreen == 'OPIPReport' ? 0 : 1,
      );

      if (_pdfData != null &&
          !_hasPrinted &&
          widget.printAutomaticallyFromInitState == true) {
        _hasPrinted = true;
        printallPdf(
          pdfData: _pdfData!,
          context: context,
          targetPrinterName: HTTPService.defaultprinter,
          mobilePrinter: HTTPService.mobilePrinter,
        );
      }
    } catch (e) {
      errorMessage = e.toString();
    } finally {
      _hasPrinted = false;
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  void _goBack() {
    if (widget.whichScreen != null && widget.whichScreen == 'IpConsultation') {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => IpConsultationScreen(
            user: widget.user,
            patientID: null,
            availableRights: const [],
          ),
        ),
      );
    } else if (widget.whichScreen != null &&
        widget.whichScreen == 'OPIPReport') {
      Navigator.pop(context);
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => ChangeNotifierProvider(
            create: (_) => IPBillingState(),
            child: IpbillingScreen(user: widget.user),
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        _goBack();
        return false;
      },
      child: Scaffold(
        appBar: AppBarForPrinting(
          title: (widget.whichScreen != null &&
                  widget.whichScreen == 'IpConsultation')
              ? 'InPatient Consultation Receipt'
              : 'InPatient Receipt',
          onBack: _goBack,
          pdfData: _pdfData,
          filename: 'IP-Receipt ID-( ${widget.patientid.text} )',
        ),
        body: _buildBody(),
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

  /// 🔹 UI Builder
  Widget _buildBody() {
    if (isLoading) {
      return const CustomProgressIndicator();
    }

    if (errorMessage != null || billData == null) {
      return Center(
        child: shownodataimageandmessage(
          context,
          CommonImages.nomessagefound,
          120,
          170,
          'NO Data Available',
          false,
          '',
          Colors.grey,
        ),
      );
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

    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 700),
            child: Container(
              height: ResponsiveHeights.height(context),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(
                  color: Colors.blueGrey.shade200,
                  width: 1,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.1),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: SfPdfViewerTheme(
                data: const SfPdfViewerThemeData(
                  backgroundColor: Colors.white,
                ),
                child: SfPdfViewer.memory(_pdfData!),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
