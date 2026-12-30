import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:homes/Controllers/Booking_Screen_Controllers/Token_controller.dart';
import 'package:homes/Controllers/Booking_Screen_Controllers/credit_or_cash_bill_controller.dart';
import 'package:homes/Controllers/sms_controller.dart';
import 'package:homes/Global_Widgets/Booking_Tokens/token_details.dart';
import 'package:homes/Global_Widgets/Booking_Tokens/token_screen_heading.dart';
import 'package:homes/Global_Widgets/Buttons/Custom_Button.dart';
import 'package:homes/Global_Widgets/CircularProgressindicators/Square_Shape_Bubble.dart';
import 'package:homes/Global_Widgets/Cards/Patient_Card/Patient_BookingCard.dart';
import 'package:homes/Global_Widgets/Custom_TextFields/Custom_Textfield.dart';
import 'package:homes/Global_Widgets/PaymentMethodTable/Payment_Methode_Table.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Models/Booking_Screen_Models/Doctor_Model.dart';
import 'package:homes/Models/Booking_Screen_Models/Token_Model.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/Models/Patient_Card_Model.dart';
import 'package:homes/Models/Payment_Methode_Table_Model.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/View/Phone_Booking_folder/phone_booking_screen.dart';
import 'package:homes/View/appointment_folder/Booking_Screen.dart';
import 'package:homes/theme/base/app_fontsize.dart';
import 'package:homes/Services/Http_Service.dart';
import 'package:homes/Controllers/printer_controllers/common_printing_function.dart';
import 'package:homes/Providers/Starting_Page_Provider.dart';
import 'package:homes/constants/color_consts.dart';
import 'package:homes/utils/date_converters/Date_Converter.dart';
import 'package:homes/utils/input_formaters/digit_only_formater.dart';
import 'package:provider/provider.dart';
import 'package:syncfusion_flutter_core/theme.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

bool isLoading = false;

class TokenOverlayWidget extends StatefulWidget {
  final Doctor doctor;
 // final String doctorname; //we can take doctorname from above doctor model class. the reason why we are doing this is because when we come from patient cards token button . then we didnt get the doctor model also in this screen now we are only using doctor name 
  final int patientId;
  final String date;
  final LoginModel user;
  final PatientCardModel? patient;
  final Token selectedToken;
  final double? tokenNTime;
  final double? consultationtime;
  final String? bookingTypes;
  final double? mrngOrEvng;
  final VoidCallback? onRefresh;
  final bool showPhoneTokensInsteadOfAllTokens;
  final String? buttonText3;
  final bool? showConfirmButton;
  final bool changeAmountForPatientCardToken;
  final int hospitalcentreCode;

  const TokenOverlayWidget({
    super.key,
    required this.doctor,
    required this.patientId,
    required this.date,
    required this.user,
    this.onRefresh,
    this.patient,
    required this.selectedToken,
    this.tokenNTime,
    this.consultationtime,
    this.bookingTypes,
    this.mrngOrEvng,
    required this.showPhoneTokensInsteadOfAllTokens,
    this.buttonText3,
    this.showConfirmButton,
    required this.changeAmountForPatientCardToken,
    required this.hospitalcentreCode,
  });

  @override
  State<TokenOverlayWidget> createState() => TokenOverlayWidgetState();
}

class TokenOverlayWidgetState extends State<TokenOverlayWidget>
    with TickerProviderStateMixin {
  late Future<List<Token>?> futureTokens;
  String selectedMethod = 'Cash';
  String cashOrCreditBill = 'C';
  bool showQRCode = false;
  bool showpayment = false;
  Map<String, dynamic>? bookingDetails;

  bool isLoading = true; // To show loading indicator while fetching the PDF
  Uint8List? pdfData;
  Uint8List? SecondpdfData;
  bool hasFetchedSecondReceipt = false;
  bool showProceedbutton = false;
  //bool showConfirmButton = false;
  bool showWaitingInsteadOfButtonName = false;
  String buttonText1 = '';
  // String buttonText3 = '';
  final bool makemetrue = false;
  bool isFirstPdfPrinted = false;
  bool isSecondPdfPrinted = false;
  bool _isPrinting = false; // simple lock to prevent overlapping prints

  PaymentMethodTableModel? paymentMethod;
  // Function to handle payment method creation and passing the model
  void handlePaymentMethod(PaymentMethodTableModel model) {
    setState(() {
      paymentMethod = model; // Set the model when payment method is created
    });
  }

  double totalAmount = 0.0;
  final ScrollController _confirmationscrolldown = ScrollController();
  final TextEditingController _remarksController = TextEditingController();
  final TextEditingController _bookedByPhoneNo = TextEditingController();
  final CreditOrCashBillController cashorcreditcontroller = CreditOrCashBillController();
  late PdfViewerController _pdfController1;
  late PdfViewerController _pdfController2;
  int sectiondata = 0;
  int finanacialyeardata = 0;

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_confirmationscrolldown.hasClients) {
        _confirmationscrolldown.animateTo(
          _confirmationscrolldown.position.maxScrollExtent,
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  void initState() {
    super.initState();
    _pdfController1 = PdfViewerController();
    _pdfController2 = PdfViewerController();

    WidgetsBinding.instance.addPostFrameCallback((_) => _scrollToBottom());
    // Set "Cash" as the default selected method
    if(widget.changeAmountForPatientCardToken == true){
       totalAmount = widget.selectedToken.amount ?? 0.0;
    }else{
     totalAmount = (widget.selectedToken.amount ?? 0.0) ;
     //+(widget.selectedToken.totalAmount ?? 0.0);
    }
   

    HTTPService.isLoading = true;

    // updateavailablerights();
    // final result = updateAvailableRightsCommon(
    //   51020,
    //   widget.user,
    //   showConfirmButton: showConfirmButton,
    //   buttonText3: buttonText3,
    // );
    // showConfirmButton = result.showConfirmButton ?? false;
    // buttonText3 = result.buttonText3 ?? '';

 
    final int hopapatient = int.tryParse(widget.patient?.hoppid ?? '') ?? 0;
    final double investigationRate = widget.selectedToken.totalAmount ?? 0.0;
    checkingCreditOrCashBill(hopapatient, investigationRate);
  }

  void checkingCreditOrCashBill(
      int hopapatient, double investigationrate) async {
    try {
      final result = await cashorcreditcontroller.fetchingCreditOrCash(
           hopapatient,
           investigationrate,
           extractDateOnly(widget.date) 
           );

      setState(() {
        cashOrCreditBill = result?['cashorcredit'];
      });
    } catch (e) {
      //
    }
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
  _confirmationscrolldown.dispose();
  _remarksController.dispose();
  _bookedByPhoneNo.dispose();
  super.dispose();
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: WillPopScope(
        onWillPop: () async {
          // Navigate to a new screen when the back button is pressed
          CoreConsts().showCustomSnackBar(
              leading: Icons.keyboard_double_arrow_left,
              context: context,
              borderColor: ColorConstants.brightOrange2,
              message: "No back action",
              subMessage: "Use the above back button to return.",
              color: Colors.orange.shade700);

          // Prevent the back button from working (don't pop the current screen)
          return false;
        },
        child: SingleChildScrollView(
          controller: _confirmationscrolldown,
          scrollDirection: Axis.vertical,
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: 800,
              ),

              child: (showQRCode == false)
                  ? Column(
                      children: [
                        buildConfirmation(widget.selectedToken),
                        const SizedBox(
                          height: 5,
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 5, right: 5),
                          child: Column(
                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Icon(
                                    Icons
                                        .info_outline, // You can change this to any icon you prefer
                                    color: Colors.blue, // Customize icon color
                                    size: 14, // Customize icon size
                                  ),
                                  const SizedBox(
                                      width: 6), // Space between icon and text
                                  Expanded(
                                    child: RichText(
                                      text: const TextSpan(
                                        text:
                                            'Consultation time may vary according to the emergency situations and availability of Doctors.',
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 12,
                                          color: Colors.black,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(
                                height: 10,
                              ),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Icon(
                                    Icons
                                        .info_outline, // You can change this to any icon you prefer
                                    color: Colors.blue, // Customize icon color
                                    size: 14, // Customize icon size
                                  ),
                                  const SizedBox(
                                      width: 6), // Space between icon and text
                                  Expanded(
                                    child: RichText(
                                      text: TextSpan(
                                        text:
                                            'ബുക്കിങ്ങിനെത്തുടർന്ന് ഡോക്ടറിനെ കാണാൻ താങ്കൾക്ക് ലഭിച്ചിരിക്കുന്ന സമയം അടിയന്തര  ഘട്ടങ്ങളിലും, ഡോക്ടേഴ്സിൻ്റെ ലഭ്യതയ്ക്കനുസരിച്ചും വ്യത്യാസം വരുവാൻ സാധ്യതയുണ്ട്',
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: FontSizes.body(context) - 1,
                                          color: Colors.black,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(
                                height: 10,
                              ),
                              CustomTextField(
                                label: 'Booked By (Phone Number)',
                                maxLines: 1,
                                controller: _bookedByPhoneNo,
                                inputFormatters: [
                                  OnlyDigitsFormatter(),
                                  LengthLimitingTextInputFormatter(10),
                                ],
                                prefixIcon: Icons.phone,
                              ),
                              const SizedBox(
                                height: 12
                              ),
                              CustomTextField(
                                label: 'Add Remarks (optional)',
                                maxLines: 3,
                                controller: _remarksController,
                                prefixIcon: Icons.message,
                              )
                            ],
                          ),
                        ),
                        buildPaymentmethodedetails(widget.selectedToken)
                      ],
                    )
                  : Padding(
                      padding: const EdgeInsets.only(left: 10, right: 10),
                      child: buildQRCodeView(), //this is the jasper view
                    ),

              //  : buildQRCodeView(),
            ),
          ),
        ),
      ),
    );
  }

  Widget buildConfirmation(Token token) {
    return Padding(
      padding: const EdgeInsets.all(4),
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: Colors.blueGrey.shade200, width: 1),
        ),
        child: Padding(
          padding: const EdgeInsets.only(left: 5, right: 5, bottom: 5),
          child: Column(
            mainAxisSize: MainAxisSize.max,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              tokenScreenHeading(
                  context: context,
                  headingText: 'APPOINTMENT CONFIRMATION',
                  lefticon: FontAwesomeIcons.userDoctor,
                  showrightIcon: false,
                  user: widget.user),

              const SizedBox(
                height: 10,
              ),
              const Padding(
                  padding: EdgeInsets.only(left: 5),
                  child: Text(
                    'Consultant :',
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 11,
                    ),
                  )),
              Padding(
                padding: const EdgeInsets.only(left: 20, top: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    FaIcon(
                      FontAwesomeIcons
                          .userDoctor, // Replace with any FontAwesome icon
                      color: Provider.of<ColorNotifier>(context).selectedColor,
                      size: 20, // Icon color
                    ),
                    const SizedBox(width: 8), // Space between icon and text
                    // Text
                    Text(
                      widget.doctor.username, // Replace with your desired text
                      style: TextStyle(
                          color: Colors.blueGrey.shade800, // Text color
                          fontSize: 12,
                          fontWeight: FontWeight.bold // Text size
                          ),
                    ),
                  ],
                ),
              ),

              const Padding(
                padding: EdgeInsets.only(left: 10, right: 10),
                child: Divider(
                  thickness: 1,
                  color: Colors.grey,
                ),
              ),

              Padding(
                padding: const EdgeInsets.only(
                    left: 6, right: 6, top: 10, bottom: 10),
                child: PatientCard(
                  showendactionpane: false,
                  showblockscreen: false,
                  showunblockscreen: false,
                  showPatientBlockScreen: false,
                  whichScreen: 'Token_Overlay',
                  goToBookingNotPatientInfo: false,
                  consultationcancellation: false,
                  showleftsideedgecolor: false,
                  enablebookingfrombottomsheet: false,
                  showstartaction: false,
                  showpatintinfo: false,
                  bookdoctorfromanotherscreen: false,
                  forbedscreensize: false,
                  showpatienteditdetails: false,
                  needelevation: 0,
                  borderColor: const Color(0xFFB0BEC5),
                  image: widget.patient?.imageUrl,
                  hopapatint:
                      0, // no need pf card or lablel printing from this screen
                  user: widget.user,
                  showrighticon: true,
                  name: widget.patient?.patientName,
                  postoffice: widget.patient?.postoffice,
                  age: widget.patient?.age,
                  patientId: widget.patient?.pid,
                  sex: widget.patient?.gender,
                  houseName: widget.patient?.address,
                  phone: widget.patient?.phoneNumber,
                  lastvisiteddate: widget.patient?.lastvisiteddate,
                  concession: widget.patient?.concession,
                  credit: widget.patient?.credit,
                  creditcolor: widget.patient?.creditcolor,
                  concessioncolor: widget.patient?.concessioncolor,
                  admittedstatus: widget.patient?.admittedstatus,
                  admittedstatuscolor: widget.patient?.admittedstatuscolor,
                  inpatientno: widget.patient?.inpatientno,
                  mlcstatus: widget.patient?.mlcstatus,
                  mlcstatuscolor: widget.patient?.mlcstatuscolor,
                  lastvisistconsultantname:
                      widget.patient?.lastvisistconsultantname,
                  bednumber: widget.patient?.bednumber,
                  wardnumber: widget.patient?.wardnumber,
                  admittedate: widget.patient?.admittedate,
                  admittedconsultant: widget.patient?.admittedconsultant,
                  hopapatientblocking: widget.patient?.hopapatientblocking,
                  patientBlockDetails: widget.patient?.patientBlockingDetails,
                ),
              ),

              Padding(
                  padding: const EdgeInsets.only(
                      top: 5, left: 7, right: 7, bottom: 10),
                  child: tokenDetailsInBookingConfir(
                      changeAmountForPatientCardToken: widget.changeAmountForPatientCardToken,
                      context: context,
                      token: token,
                      consultationDate: widget.date)),

              const SizedBox(
                height: 5,
              ),
              //shift to new screen-------------------------------------------------------------------------------------
            ],
          ),
        ),
      ),
    );
  }          

  Future<void> _processPayment(
      String selectedMethod,
      Token token,
      PaymentMethodTableModel table,
      int patientId,
      bool showPhoneTokensInsteadOfAllTokens) async {
    setState(() {
      isLoading = true; // start loading
      HTTPService.isLoading = true;
    });

    TokenController tokenController = TokenController();
    try {
      // 1️⃣ Book appointment
      final result = await tokenController.bookAppointment(
          context: context,
          user: widget.user,
          token: token,
          patientId: patientId,
          totalAmount: totalAmount,
          cashamount: table.cashamount,
          upiamount: table.upiamount,
          upitransactionid: table.upitransactionid,
          upibankname: table.upibankname,
          upiremarks: table.upiremarks,
          cardamount: table.cardamount,
          cardtransactionid: table.cardtransactionid,
          cardbankname: table.cardbankname,
          cardremarks: table.cardremarks,
          netbankingamount: table.netbankingamount,
          netbankingtransactionid: table.netbankingtransactionid,
          netbankingbankname: table.netbankingbankname,
          netbankingremarks: table.netbankingremarks,
          hosufinancialyear: finanacialyeardata,
          sucompany: sectiondata,
          optionalRemarks: _remarksController.text,
          bookedByPhoneNo: _bookedByPhoneNo.text,
          showPhoneTokensInsteadOfAllTokens: showPhoneTokensInsteadOfAllTokens,
          hospitalCentreCode: widget.hospitalcentreCode
          );

      if (result == null) {
        throw Exception("Consultation Error: Appointment booking failed.");
      }

      setState(() {
        bookingDetails = result;
      });

      if (HTTPService.enableSMS &&
          widget.selectedToken.tokenNo != null &&
          widget.selectedToken.bookingDate != null &&
          widget.doctor.username.isNotEmpty) {
        SMSController.sendBookingSMS(
            isBookingSms: true,
            smstype: "BOOKING",
            organization: HTTPService.otp_organization_name,
            mobileno: widget.patient?.phoneNumber?.toString() ?? '',
            tokenNo: widget.selectedToken.tokenNo.toString(),
            doctorName: widget.doctor.username,
            bookingDate: widget.selectedToken.fakebookingDate ?? '',
            consultationTime: token.consultationTime.toString(),
            bookingFromDate: '',
            patientID: widget.patient?.pid.toString() ?? '',
            patientName: widget.patient?.patientName.toString() ?? '');
      }

      if (bookingDetails?['data']?['code'] != null &&
          bookingDetails!['data']['code'].toString().isNotEmpty &&
          widget.showPhoneTokensInsteadOfAllTokens == true) {
        if (context.mounted) {
          CoreConsts().showCustomSnackBar(
            leading: Icons.check_circle,
            context: context,
            showCloseIcon: true,
            borderColor: ColorConstants.successColor,
            message: "Saved Successfully",
            subMessage: 'Your phone booking has been successfully completed.',
            color: ColorConstants.successColor,
            duration: 3,
          );
        }
        Navigator.pushReplacement(
            context,
            MaterialPageRoute(
                builder: (context) => PhoneBookingScreen(
                      user: widget.user,
                      availableRights: const [],
                    )));
      }
      // 2️⃣ Send SMS if enabled

      if (widget.showPhoneTokensInsteadOfAllTokens == false) {
        try {
          await Future.wait([
            _fetchBillReceipt(),
            _fetchsecondBillReceipt(),
          ]);
        } catch (e) {
          //
        }
      }
    } catch (e) {
      if (context.mounted) {
        CoreConsts().showCustomSnackBar(
          leading: Icons.wifi_off,
          context: context,
          showCloseIcon: true,
          borderColor: ColorConstants.brightRed,
          message: "Consultation Error",
          subMessage:
              "Some error occurred during consultation. Please try again.",
          color: Colors.red,
          button2Text: "GO Back",
          onButton2Pressed: () {
            if (widget.showPhoneTokensInsteadOfAllTokens == false) {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => PatientBookingScreen(
                    user: widget.user,
                    availableRights: const [],
                  ),
                ),
              );
            } else {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => PhoneBookingScreen(
                    user: widget.user,
                    availableRights: const [],
                  ),
                ),
              );
            }
          },
          duration: 3,
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
          HTTPService.isLoading = false;
        });
      }
    }
  }

  Widget buildPaymentmethodedetails(Token token) {
    return SizedBox(
      child: Padding(
        padding: const EdgeInsets.only(left: 4, right: 4, top: 12, bottom: 12),
        child: PaymentmethodeTable(
          isCreditBill: cashOrCreditBill == 'R' ? true : false,
          isCreditColor: cashOrCreditBill == 'R'
              ? const Color.fromARGB(255, 4, 17, 143).withOpacity(0.9)
              : null,
          totalAmount: totalAmount,
          creditOrCash: cashOrCreditBill == 'R' ? 'Credit' : 'Cash',
          onPaymentMethodCreated: handlePaymentMethod,
          text: true,
          button1: true,
          buttontext2name:
              showWaitingInsteadOfButtonName ? 'Wait...' : widget.buttonText3,
          butontexttwoColor: showWaitingInsteadOfButtonName
              ? Colors.green
              : Provider.of<ColorNotifier>(context).selectedColor,
          button2: widget.showConfirmButton ?? false,
          onCancelPressed: () {
            setState(() {
              CoreConsts().showCustomSnackBar(
                leading: FontAwesomeIcons.circleExclamation,
                context: context,
                borderColor: ColorConstants.brightOrange2,
                message: "Holding State",
                subMessage: "The token will remain in a holding state.",
                color: Colors.orange.shade700,
              );
              HTTPService.isLoading = false;
              if (widget.onRefresh != null) {
                widget.onRefresh!();
              }
              Navigator.pop(context);
            });
          },
          onConfirmPressed: () async {
            if (showWaitingInsteadOfButtonName) return;

            setState(() {
              showWaitingInsteadOfButtonName = true;
              isLoading = true;
              showQRCode =
                  widget.showPhoneTokensInsteadOfAllTokens ? false : true;
            });

            try {
              await _processPayment(
                selectedMethod,
                widget.selectedToken,
                paymentMethod!,
                widget.patientId,
                widget.showPhoneTokensInsteadOfAllTokens,
              );
            } finally {
              if (!mounted) return;
              setState(() {
                showWaitingInsteadOfButtonName = false;
              });
            }
          },
        ),
      ),
    );
  }

  Future<void> handlePdfPrint(Uint8List? pdfData, BuildContext context) async {
    if (pdfData != null) {
      await printallPdf(
       pdfData:pdfData,
       context:context,
       targetPrinterName:HTTPService.defaultprinter,
       mobilePrinter:HTTPService.mobilePrinter);
    } else {
      if (context.mounted) {
        CoreConsts().showCustomSnackBar(
          leading: FontAwesomeIcons.faceSadTear,
          context: context,
          message: 'Sorry',
          subMessage: "Failed to print pdf data",
          color: ColorConstants.errorColor,
        );
      }
    }
  }

  Future<void> _fetchBillReceipt() async {
    TokenController tokenController = TokenController();
    try {
      final pdfsData = await tokenController
          .callReceiptPrintAPI(bookingDetails?['data']['bookingfilelink']);

      if (!mounted) return;

      setState(() {
        pdfData = pdfsData;
        isLoading = false;
        HTTPService.isLoading = false;
      });

      _scrollToBottom();

      if (pdfsData.isNotEmpty) {
        debugLog("✅ First PDF fetched. Trying to print...");
        await _waitAndPrint(pdfsData);
      } else {
        debugLog("⚠️ First PDF empty, skipping print.");
      }
    } catch (e) {
      debugLog("❌ Error fetching first bill receipt: $e");
      if (mounted) {
        setState(() {
          isLoading = false;
          HTTPService.isLoading = false;
        });
      }
    }
  }

  Future<void> _fetchsecondBillReceipt() async {
    TokenController tokenController = TokenController();
    try {
      debugLog("Fetching second bill receipt...");
      final secondpdfData = await tokenController.callReceiptPrintSecondAPI(
        context,
        bookingDetails?['data']['bookingfilelink2'],
      );

      if (!mounted) return;

      setState(() {
        SecondpdfData = secondpdfData;
        isLoading = false;
        hasFetchedSecondReceipt = true;
      });

      _scrollToBottom();

      if (secondpdfData.isNotEmpty) {
        debugLog("✅ Second PDF fetched. Trying to print...");
        await _waitAndPrint(secondpdfData);
      } else {
        debugLog("⚠️ Second PDF empty, skipping print.");
      }
    } catch (e) {
      debugLog("❌ Error fetching second bill receipt: $e");
      if (mounted) {
        setState(() {
          isLoading = false;
          hasFetchedSecondReceipt = true;
        });
      }
    }
  }

  /// Ensures print jobs don't overlap
  Future<void> _waitAndPrint(Uint8List pdfData) async {
    // Wait if another print job is still running
    while (_isPrinting) {
      debugLog("⏳ Waiting for previous print job to finish...");
      await Future.delayed(const Duration(seconds: 1));
    }

    _isPrinting = true; // lock printing
    try {
      await _safePrint(pdfData);
    } finally {
      // Unlock after print finishes
      _isPrinting = false;
    }
  }

  /// Safe print method
  Future<void> _safePrint(Uint8List pdfData) async {
    try {
      debugLog("🖨 Sending PDF to printer...");
      await printallPdf(
       pdfData: pdfData,
       context: context,
       targetPrinterName:HTTPService.defaultprinter,
       mobilePrinter:HTTPService.mobilePrinter);
      debugLog("✅ Print completed successfully.");
      await Future.delayed(const Duration(seconds: 2)); // printer cooldown
    } catch (e) {
      debugLog("❌ Print failed: $e");
      if (context.mounted) {
        CoreConsts().showCustomSnackBar(
          context: context,
          message: "Print Failed",
          subMessage: e.toString(),
          color: Colors.red,
        );
      }
    }
  }

//---------------------------------------------------------------------------------------------------------------

  Widget buildQRCodeView() {
    return SizedBox(
      width: double.infinity,
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            //reduce this guy
            tokenScreenHeading(
                context: context,
                headingText: 'APPOINTMENT RECEIPT',
                lefticon: FontAwesomeIcons.userDoctor,
                showrightIcon: !HTTPService.isLoading,
                user: widget.user),

            const SizedBox(
              height: 5,
            ),

            ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 800),
                child: HTTPService.isLoading
                    ? SizedBox(
                        height:
                            ResponsiveHeights.height(context), // full height
                        width: double.infinity,
                        child: const Center(
                          child:
                              CustomProgressIndicator(), // Centered in full area
                        ),
                      ) // Show a loading indicator while fetching the PDF
                    : pdfData == null
                        ? null
                        : Column(
                            children: [
                              Container(
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  border: Border.all(
                                    color: Colors.blueGrey.shade200,
                                    width: 1,
                                  ),
                                ),
                                height: ResponsiveHeights.height(context),
                                width: double.infinity,
                                child: SfPdfViewerTheme(
                                  data: const SfPdfViewerThemeData(
                                    backgroundColor: Colors
                                        .white, // Set the background color to white
                                  ),
                                  child: SfPdfViewer.memory(
                                    pdfData!,
                                    controller: _pdfController1,
                                  ),
                                ),
                              ),
                              if (pdfData != null)
                                const SizedBox(
                                  height: 15,
                                ),
                              SizedBox(
                                width: double.infinity,
                                child: CustomButton(
                                  onPressed: () {
                                    if (pdfData != null &&
                                        isFirstPdfPrinted == false) {
                                      setState(() {
                                        isFirstPdfPrinted =
                                            true; // Hide the button immediately
                                      });

                                      try {
                                        printallPdf(
                                         pdfData:pdfData!,
                                         context:context,
                                           targetPrinterName:HTTPService.defaultprinter,
                                          mobilePrinter:HTTPService.mobilePrinter);
                                      } catch (e) {
                                        if (context.mounted) {
                                          CoreConsts().showCustomSnackBar(
                                            leading:
                                                FontAwesomeIcons.faceSadTear,
                                            context: context,
                                            message: 'Sorry',
                                            subMessage:
                                                "Failed to print pdf data",
                                            color: ColorConstants.errorColor,
                                          );
                                        }
                                      }

                                      Future.delayed(const Duration(seconds: 3),
                                          () {
                                        if (mounted) {
                                          setState(() {
                                            isFirstPdfPrinted =
                                                false; // Show the button again
                                          });
                                        }
                                      });
                                    }
                                  },
                                  text: isFirstPdfPrinted == false
                                      ? 'Print First Receipt'
                                      : 'Please wait...',
                                  fontSize: 14,
                                  backgroundColor: isFirstPdfPrinted == false
                                      ? Provider.of<ColorNotifier>(context)
                                          .selectedColor
                                      : Colors.green,
                                  shape: RoundedRectangleBorder(
                                      borderRadius:
                                          BorderRadiusGeometry.circular(3)),
                                  prefixicon: isFirstPdfPrinted == false
                                      ? Icons.print
                                      : null,
                                  iconSize: 18,
                                ),
                              )
                            ],
                          )),

            const SizedBox(
              height: 15,
            ),

            //second pdf button------------------------------------------------------------------------
            if (SecondpdfData != null)
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 800),
                child: HTTPService.isLoading
                    ? SizedBox(
                        height:
                            ResponsiveHeights.height(context), // full height
                        width: double.infinity,
                        child: const Center(
                          child:
                              CustomProgressIndicator(), // Centered in full area
                        ),
                      ) // Show a loading indicator while fetching the second PDF
                    : Column(
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              border: Border.all(
                                color: Colors.blueGrey.shade200,
                                width: 1,
                              ),
                            ),
                            height: ResponsiveHeights.height(context),
                            width: double.infinity,
                            child: SfPdfViewerTheme(
                              data: const SfPdfViewerThemeData(
                                backgroundColor: Colors
                                    .white, // Set the background color to white
                              ),
                              child: SfPdfViewer.memory(
                                SecondpdfData!,
                                controller: _pdfController2,
                              ),
                            ),
                          ),
                          if (SecondpdfData != null) ...[
                            const SizedBox(
                              height: 15,
                            ),
                            SizedBox(
                              width: double.infinity,
                              child: CustomButton(
                                onPressed: () {
                                  if (SecondpdfData != null &&
                                      isSecondPdfPrinted == false) {
                                    setState(() {
                                      isSecondPdfPrinted =
                                          true; // Hide the button immediately
                                    });

                                    try {
                                      printallPdf(
                                       pdfData:SecondpdfData!,
                                       context:context,
                                         targetPrinterName:HTTPService.defaultprinter,
                                        mobilePrinter:HTTPService.mobilePrinter);
                                    } catch (e) {
                                      if (context.mounted) {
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
                                    }

                                    // Re-show the button after 1 second
                                    Future.delayed(const Duration(seconds: 3),
                                        () {
                                      if (mounted) {
                                        setState(() {
                                          isSecondPdfPrinted =
                                              false; // Show the button again
                                        });
                                      }
                                    });
                                  }
                                },
                                text: isSecondPdfPrinted == false
                                    ? 'Print Second Receipt'
                                    : 'Please wait...',
                                fontSize: 14,
                                backgroundColor: isSecondPdfPrinted == false
                                    ? Provider.of<ColorNotifier>(context)
                                        .selectedColor
                                    : Colors.green,
                                shape: RoundedRectangleBorder(
                                    borderRadius:
                                        BorderRadiusGeometry.circular(3)),
                                prefixicon: isSecondPdfPrinted == false
                                    ? Icons.print
                                    : null,
                                iconSize: 18,
                              ),
                            )
                          ]
                        ],
                      ),
              ),

            const SizedBox(
              height: 20,
            )
          ],
        ),
      ),
    );
  }
}
