import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:homes/Controllers/Registration_Screen_Controllers/registration_screen_controller.dart';
import 'package:homes/Global_Widgets/Boxshadow_Container.dart';
import 'package:homes/Global_Widgets/Custom_Footers/Navigation_functions.dart';
import 'package:homes/Global_Widgets/OTP_widget.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/Models/Payment_Methode_Table_Model.dart';
import 'package:homes/Global_Widgets/Appbars/CommonAppbar.dart';
import 'package:homes/Providers/Starting_Page_Provider.dart';
import 'package:homes/constants/footer_codes.dart';
import 'package:homes/theme/base/app_fontsize.dart';
import 'package:provider/provider.dart';
import 'package:syncfusion_flutter_core/theme.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

class PdfView extends StatefulWidget {
  final Uint8List pdfData;
  final LoginModel user;
  final PatientRegistrationController controller;
  final Map<String,dynamic>? comeBackForRebooking;

  const PdfView({
    super.key, 
    required this.pdfData,
    required this.user,
    required this.controller,
    this.comeBackForRebooking,
  });

  @override
  _PdfViewState createState() => _PdfViewState();
}

class _PdfViewState extends State<PdfView> {
  late ScrollController _scrollController;
  PaymentMethodTableModel? paymentMethod;

  bool isEditing = false;
  bool showRegister = false;
  bool showpaymentmethodetable = false;

  double totalAmount = 0.0;
  double investigationCharge = 0.0;

  String investigationname = "";
  String statusMessage = '';

  int sectiondata = 0;
  int finanacialyeardata = 0;

  // Function to handle payment method creation and passing the model
  void handlePaymentMethod(PaymentMethodTableModel model) {
    setState(() {
      paymentMethod = model; // Set the model when payment method is created
    });
  }

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController(); // Initialize ScrollController here
    final result = updateAvailableRightsCommon(
      ScreenCodes.registration,
      widget.user,
      showsavebutton: showRegister,
    );
      showRegister = result.showsavebutton ?? false;
    

      // ✅ Wait for first frame to finish rendering before scrolling
  WidgetsBinding.instance.addPostFrameCallback((_) {
    if (_scrollController.hasClients) {
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 500), // Smooth scroll
        curve: Curves.easeOut,
      );
    }
  });


  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    sectiondata =
        context.watch<startingpageprovider>().selectedsection!.toInt();
    finanacialyeardata =
        context.watch<startingpageprovider>().selectedfinancialyear!.toInt();
  }

  @override
  void dispose() {
    _scrollController.dispose(); // Don't forget to dispose the ScrollController
    super.dispose();
  }

  void onOtpVerified() {
    setState(() {
      showpaymentmethodetable = true;
    });
  }


  @override
  Widget build(BuildContext context) {
    if (widget.controller.avatarImage != null) {
      isEditing = true;
    }
    return Scaffold(
      appBar: CommonAppbar(
        user: widget.user,
        name: widget.user.data?.userdata.username ?? '',
        dept: widget.user.data?.userdata.department ?? '',
        showActions: true,
        showbaseButton: true,
        showBackButton: true,
      ),
      body: SingleChildScrollView(
         controller: _scrollController,
        scrollDirection: Axis.vertical,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 700),
            child: SingleChildScrollView(
              // controller: _scrollController, // Add ScrollController here
              child: Container(
                padding: const EdgeInsets.all(8),
                child: Column(children: [
                  customContainerWithNeumorphism(
                    height: ResponsiveHeights.height(context),
                    width:double.infinity,
                    border: Border.all( color: Colors.blueGrey.shade200,
                      width: 1,),
                    child: SfPdfViewerTheme(
                      data: const SfPdfViewerThemeData(
                        backgroundColor:
                            Colors.white, // Set the background color to white
                      ),
                      child: SfPdfViewer.memory(
                        widget.pdfData,
                        maxZoomLevel: 1,
                        initialZoomLevel: 1,
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 15,
                  ),
                  if (widget.controller.editflagcontroller == 2 &&
                      showRegister == true) ...[
                    SizedBox(
                        height: 360,
                        child: OTPPage(
                          isEditing: isEditing,
                          jasper: false,
                          user: widget.user,
                          controller: widget.controller,
                          comeBackForRebooking:widget.comeBackForRebooking, //this is for return back to phone/appointment screen with patient id after editing
                        ))
                  ] else if (showRegister == true &&
                      widget.controller.editflagcontroller != 2) ...[
                    SizedBox(
                      height: 360,
                      child: OTPPage(
                        user: widget.user,
                        controller: widget.controller, // this controller contains all fields of registration
                        onOtpVerified: onOtpVerified,
                        isEditing: false,
                        jasper: true,
                      ),
                    ),
                  ],
                ]),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
