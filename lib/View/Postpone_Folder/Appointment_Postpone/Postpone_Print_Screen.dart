import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Services/Http_Service.dart';
import 'package:homes/Controllers/printer_controllers/common_printing_function.dart';
import 'package:homes/View/Phone_Booking_folder/phone_booking_screen.dart';
import 'package:homes/View/Postpone_Folder/mainScreen.dart';
import 'package:homes/View/appointment_folder/Booking_Screen.dart';
import 'package:syncfusion_flutter_core/theme.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
import 'package:homes/Global_Widgets/Appbars/CommonAppbar.dart';
import 'package:homes/Models/Login_Screen_Model.dart';

class PostponePrintScreen extends StatefulWidget {
  final LoginModel user;
  final Uint8List? jasper1;
  final Uint8List? jasper2;
  final bool iamFromIndPostponeScreen;
  final String? patientid;
  final String? whichScreen;

 const  PostponePrintScreen({
    super.key,
    required this.user,
    this.jasper1,
    this.jasper2,
    required this.iamFromIndPostponeScreen,
    this.patientid,
    this.whichScreen,
  });

  @override
  State<PostponePrintScreen> createState() => _PostponePrintScreenState();
}

class _PostponePrintScreenState extends State<PostponePrintScreen> {
  bool _printedOnce = false;

  late final Widget pdfViewer1;
  late final Widget pdfViewer2;

  @override
  void initState() {
    super.initState();

    if (widget.jasper1 != null) {
      pdfViewer1 = _buildPdfViewer(widget.jasper1!);
    }
    if (widget.jasper2 != null) {
      pdfViewer2 = _buildPdfViewer(widget.jasper2!);
    }

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_printedOnce) {
        _autoPrint(context);
      }
    });
  }


Widget _buildPdfViewer(Uint8List pdfBytes) {
  return Container(
    decoration: BoxDecoration(
      color: Colors.white, // white background
      border: Border.all(color: Colors.blueGrey.shade200, width: 1),
    ),
    child: SfPdfViewerTheme(
      data: const SfPdfViewerThemeData(
        backgroundColor: Colors.white, // PDF viewer background
      ),
      child: SfPdfViewer.memory(pdfBytes),
    ),
  );
}


  void _autoPrint(BuildContext context) async {
    if (_printedOnce) {
      debugLog("❌ AutoPrint skipped because already printed.");
      return;
    }
    _printedOnce = true;
    List<Uint8List> pdfs = [];
    if (widget.jasper1 != null && widget.jasper1!.isNotEmpty) {
    debugLog("✔ jasper1 available (${widget.jasper1!.lengthInBytes} bytes)");
      pdfs.add(widget.jasper1!);
    } else {
      debugLog("❌ jasper1 empty or null");
    }

    if (widget.jasper2 != null && widget.jasper2!.isNotEmpty) {
      debugLog(
          "✔ jasper2 available (${widget.jasper2!.lengthInBytes} bytes)");
      pdfs.add(widget.jasper2!);
    } else {
      debugLog("❌ jasper2 empty or null");
    }

    for (int i = 0; i < pdfs.length; i++) {
      debugLog("🖨 Printing PDF ${i + 1} of ${pdfs.length}");
     if(widget.whichScreen != 'Phone_Booking'){
      await printallPdf(
       pdfData: pdfs[i],
       context:context,
       targetPrinterName:HTTPService.defaultprinter,
       mobilePrinter:HTTPService.mobilePrinter);
     }
     

      if (i < pdfs.length - 1) {
        await Future.delayed(
            const Duration(milliseconds: 700)); // increase delay
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: CommonAppbar(
        user: widget.user,
        name: widget.user.data?.userdata.username ?? '',
        dept: widget.user.data?.userdata.department ?? '',
        showActions: true,
        showbaseButton: true,
        baseFunction: () => _performbackaction(context),
      ),
      body: WillPopScope(
        onWillPop: () async {
          _performbackaction(context);

          return false;
        },
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              double width = constraints.maxWidth;
              bool isWide = width > 800; // Responsive condition

              return Padding(
                padding: const EdgeInsets.all(12),
                child: isWide
                    ? _buildRowLayout(context)
                    : _buildColumnLayout(context),
              );
            },
          ),
        ),
      ),
    );
  }

  // ------------------ ROW LAYOUT --------------------
  Widget _buildRowLayout(BuildContext context) {
    bool has1 = widget.jasper1 != null;
    bool has2 = widget.jasper2 != null;
    double maxHeight = MediaQuery.of(context).size.height * 0.9;

    // Single PDF → center it
    if (has1 && !has2) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            width: 600,
            height: maxHeight,
            child: pdfViewer1,
          ),
        ],
      );
    }

    if (!has1 && has2) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            width: 600,
            height: maxHeight,
            child: pdfViewer2,
          ),
        ],
      );
    }

    // Both PDFs → normal row layout
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Center(
            child: SizedBox(
              width: 700,
              height:maxHeight,
              child: pdfViewer1,
            ),
          ),
        ),
        const SizedBox(width: 20),
        Expanded(
          child: Center(
            child: SizedBox(
              width: 700,
              height: maxHeight,
              child: pdfViewer2,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildColumnLayout(BuildContext context) {
    List<Widget> pdfWidgets = [];
    double maxColumnHeight = MediaQuery.of(context).size.height * 0.9;

    if (widget.jasper1 != null) {
      pdfWidgets.add(
        SizedBox(
          width: 600,
          height: maxColumnHeight,
          child: pdfViewer1,
        ),
      );
    }

    if (widget.jasper2 != null) {
      pdfWidgets.add(const SizedBox(height: 20));
      pdfWidgets.add(
        SizedBox(
          width: 600,
          height: maxColumnHeight,
          child: pdfViewer2,
        ),
      );
    }

    return SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: pdfWidgets,
      ),
    );
  }

  void _performbackaction(BuildContext context) {
    _printedOnce = false;

    if (widget.iamFromIndPostponeScreen && widget.whichScreen == 'Booking_Screen') {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => PatientBookingScreen(
            user: widget.user,
            availableRights: const[],
            patientNo: widget.patientid,
          ),
        ),
      );
    } else if(widget.iamFromIndPostponeScreen && widget.whichScreen == 'Phone_Booking'){
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => PhoneBookingScreen(
            user: widget.user,
            availableRights: const[],
            patientNo: widget.patientid,
          ),
        ),
      );
    }
    else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => PostponeMainScreen(
            user: widget.user,
          ),
        ),
      );
    }
  }
}
