import 'dart:async';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:homes/Controllers/Registration_Screen_Controllers/save_edited_files_controller.dart';
import 'package:homes/Global_Widgets/Appbars/Appbar_for_printing.dart';
import 'package:homes/Global_Widgets/Boxshadow_Container.dart';
import 'package:homes/Global_Widgets/CircularProgressindicators/Square_Shape_Bubble.dart';
import 'package:homes/Global_Widgets/Buttons/floating_action_button/Common_Floatingactionbutton.dart';
import 'package:homes/Global_Widgets/Custom_Footers/Navigation_functions.dart';
import 'package:homes/Global_Widgets/Dialogue_Boxes/error_dialogue_boxes_helper_method.dart';
import 'package:homes/Global_Widgets/Nodata_image_showing_widget.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/Models/Patient_Model.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:homes/View/Phone_Booking_folder/phone_booking_screen.dart';
import 'package:homes/View/appointment_folder/Booking_Screen.dart';
import 'package:homes/constants/color_consts.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/constants/footer_codes.dart';
import 'package:homes/theme/base/app_fontsize.dart';
import 'package:homes/Services/Http_Service.dart';
import 'package:homes/View/Base_Page.dart';
import 'package:homes/View/Registration_Folder/Registration_Screen.dart';
import 'package:homes/View/Registration_Folder/registration_completed_helper.dart';
import 'package:homes/constants/assets_image_constants.dart';
import 'package:provider/provider.dart';
import 'package:syncfusion_flutter_core/theme.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
import 'dart:typed_data';
import 'package:homes/Controllers/printer_controllers/common_printing_function.dart';

class BillReceiptPage extends StatefulWidget {
  final String hopapatient;
  final String receiptType;
  final LoginModel user;

  const BillReceiptPage(
      {super.key,
      required this.hopapatient,
      required this.receiptType,
      required this.user});

  @override
  _BillReceiptPageState createState() => _BillReceiptPageState();
}

class _BillReceiptPageState extends State<BillReceiptPage> {
  Uint8List? pdfData;

  bool neednavigation = false;
  bool navigateToPhoneBooking = false;
  bool isLoading = true; // To show loading indicator while fetching the PDF
  bool printenabled = false;
  Patient? patientDetails;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      opnpatientinfojasper('', widget.hopapatient, context);
    });

    final result = updateAvailableRightsCommon(
      ScreenCodes.registration,
      widget.user,
      bookingscreenavailable: neednavigation,
      phoneBookingScreenAvailable: navigateToPhoneBooking,
    );

    neednavigation = result.bookingscreenavailable ?? false;
    navigateToPhoneBooking = result.phoneBookingScreenAvailable ?? false;
  }

  // Future<void> opnpatientinfojasper(
  //     String mobileno, String patintid, BuildContext context) async {
  //   try {
  //     final controller = PatientController();
  //     int patientId = int.tryParse(patintid) ?? 0;

  //     // Fetch patient data
  //     Patient patient = await controller.fetchEditpatientData(
  //       patientId,
  //       mobileno,
  //       context,
  //     );

  //     if (patient != null) {
  //       // Fetch Jasper PDF after getting patient data
  //       final pdfsData = await sendPatientToJasper(
  //           patient: patient,
  //           context: context,
  //           user: widget.user,
  //           circularprogressindicator: false);
  //       // Update state if PDF is fetched successfully
  //       if (pdfsData != null && mounted) {
  //         //storingpdfdatainsystemCache(pdfsData);
  //         final file = await storingpdfdatainsystemCache(pdfsData);

  //         setState(() {
  //           pdfData = pdfsData;
  //           isLoading = false; // Optional: handle loading state
  //         });
  //       }
  //     }
  //   } catch (e) {
  //     if (mounted) {
  //       setState(() {
  //         isLoading = false; // Optional: handle loading state
  //       });

  //       CoreConsts().showCustomSnackBar(
  //         leading: FontAwesomeIcons.faceSadTear,
  //         context: context,
  //         message: 'Sorry',
  //         subMessage: 'Failed to fetch patient info or generate PDF.',
  //         color: ColorConstants.errorColor,
  //       );
  //     }
  //   }
  // }

  Future<void> opnpatientinfojasper(
    String mobileno,
    String hopapatient,
    BuildContext context,
  ) async {
    try {
      final int hopapatientno = int.tryParse(hopapatient) ?? 0;

      final Map<String, dynamic>? serverSavedfileUrl =
          await skipPatientJasperForEdit(
        '',
        hopapatientno,
        context,
        widget.user,
      );

      final String? fileUri = serverSavedfileUrl?['fileUri'] as String?;
      final Uint8List? pdfsData = serverSavedfileUrl?['pdfData'] as Uint8List?;

      if (pdfsData != null && mounted) {
        setState(() {
          pdfData = pdfsData;
          patientDetails = serverSavedfileUrl?['patient'] as Patient?;
        });
      }

      if (fileUri != null && fileUri.isNotEmpty) {
        final keepEditedJaspers = SaveEditedFilesController();
        try {
          await keepEditedJaspers.saveEditedFile(
            fileName: fileUri,
            entryUser: widget.user.data?.userdata.suuser ?? 0,
            hopapatient: patientDetails?.hopapatient ?? 0,
          );
        } catch (e) {
          // Log error but continue
          if (mounted) {
            CoreConsts().showCustomSnackBar(
              context: context,
              showCloseIcon: false,
              borderColor: ColorConstants.brightRed,
              message: "Sorry",
              subMessage: "failed to keep your edited information",
              color: ColorConstants.brightRed,
              duration: 3,
            );
          }
        }
      }
    } catch (e) {
      if (mounted) {
        CoreConsts().showCustomSnackBar(
          leading: FontAwesomeIcons.exclamation,
          context: context,
          showCloseIcon: true,
          borderColor: ColorConstants.brightRed,
          message: "Sorry",
          subMessage: "failed to save your information",
          color: ColorConstants.brightRed,
          duration: 3,
        );
      }
    } finally {
      // ✅ ALWAYS executed
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  void navigate() {
    Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => BasePage(
            user: widget.user,
            section: false,
          ),
        ));
  }

  void _handlePdfPrinting() async {
    if (pdfData != null) {
      printallPdf(
       pdfData:pdfData!,
       context:context,
       targetPrinterName:HTTPService.defaultprinter,
       mobilePrinter:HTTPService.mobilePrinter);

      Timer(const Duration(seconds: 3), () {
        if (mounted) {
          setState(() {
            printenabled = false;
          });
        }
      });
    } else {
      if (context.mounted) {
        setState(() {
          printenabled = false;
        });
        CoreConsts().showCustomSnackBar(
          context: context,
          showCloseIcon: true,
          borderColor: ColorConstants.brightRed,
          message: "Sorry !!",
          subMessage: "No PDF data to print. Kindly register again.",
          color: Colors.red,
          duration: 3,
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBarForPrinting(
          title: 'Registration Receipt',
          onBack: () {
            _gobackfunction();
          },
          pdfData: pdfData,
          filename: 'Reg-Receipt ID-( ${patientDetails?.patientid} )',
        ),
        body: WillPopScope(
          onWillPop: () async {
            _gobackfunction();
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
                        ),
                        height: ResponsiveHeights.height(context),
                        width: 700,
                        child: isLoading
                            ? const CustomProgressIndicator() // Show a loading indicator while fetching the PDF
                            : pdfData == null
                                ? shownodataimageandmessage(
                                    context,
                                    CommonImages.nomessagefound,
                                    100,
                                    180,
                                    'Failed to load PDF data. !!',
                                    false,
                                    '',
                                    Colors.grey.shade700)
                                : customContainerWithNeumorphism(
                                    width: 500,
                                    border: Border.all(
                                      color: Colors.blueGrey.shade200,
                                      width: 1, // or any width you prefer
                                    ),
                                    child: SfPdfViewerTheme(
                                      data: const SfPdfViewerThemeData(
                                        backgroundColor: Colors
                                            .white, // Set the background color to white
                                      ),
                                      child: SfPdfViewer.memory(pdfData!),
                                    ),
                                  ),
                      ),
                      const SizedBox(
                        height: 20,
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
            if (neednavigation)
              commonFloatingActionButton(
                context: context,
                height: 42,
                width: 48,
                herotag: 'consult',
                SizedBoxheight_between_topicon_and_text: 3,
                topicon: FontAwesomeIcons.userDoctor,
                buttonname: 'Consult',
                onPressed: () async {
                  if (patientDetails?.patientid != null) {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => PatientBookingScreen(
                                  user: widget.user,
                                  availableRights: const [],
                                  patientNo:
                                      patientDetails?.patientid.toString(),
                                )));
                  } else {
                    if (context.mounted) {
                      CoreConsts().showCustomSnackBar(
                        context: context,
                        showCloseIcon: false,
                        borderColor: ColorConstants.brightRed,
                        message: "Patient ID Not Found",
                        subMessage:
                            'Patient ID is missing. Unable to proceed with consultation.',
                        color: Colors.red,
                        duration: 3,
                      );
                    }
                  }
                },
              ),
            const SizedBox(
              width: 12,
            ),
           
            if (navigateToPhoneBooking)...[
             commonFloatingActionButton(
                context: context,
                height: 42,
                width: 48,
                herotag: 'Phone',
                SizedBoxheight_between_topicon_and_text: 3,
                topicon: Icons.phone_in_talk,
                buttonname: 'Phone',
                onPressed: () async {
                  if (patientDetails?.patientid != null) {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => PhoneBookingScreen(
                                  user: widget.user,
                                  availableRights: const [],
                                  patientNo:patientDetails?.patientid.toString(),
                                )));
                  } else {
                    if (context.mounted) {
                      CoreConsts().showCustomSnackBar(
                        context: context,
                        showCloseIcon: false,
                        borderColor: ColorConstants.brightRed,
                        message: "Patient ID Not Found",
                        subMessage:
                            'Patient ID is missing. Unable to proceed with consultation.',
                        color: Colors.red,
                        duration: 3,
                      );
                    }
                  }
                },
              ),
            const SizedBox(
              width: 12,
            ),
            ],
            commonFloatingActionButton(
              context: context,
              height: 42,
              width: 45,
              herotag: 'Print',
              topicon: (printenabled == false) ? Icons.print : null,
              buttonname: (printenabled == false) ? 'Form' : 'wait...',
              buttoncolor: (printenabled == false)
                  ? Provider.of<ColorNotifier>(context).selectedColor
                  : Colors.green,
              iconsize: 22,
              SizedBoxheight_between_topicon_and_text: 2,
              onPressed: () async {
                if (pdfData!.isNotEmpty) {
                  setState(() {
                    printenabled = true;
                  });
                  _handlePdfPrinting();
                }
              },
            ),
          ],
        ));
  }

  void _gobackfunction() {
    if (patientDetails?.patientid != null && neednavigation == true) {
      showLeaveWithoutConsultingDialog.show(
        context: context,
        confirmButtonColor: Colors.white,
        headerBackgroundColor: Colors.red.shade600,
        heading: 'Leave Without Consulting ?',
        message:
            'Please confirm if you want to exit without consulting or downloading the Receipt.',
        cancelButtonText: 'No',
        confirmButtonText: 'Yes',
        headingTextColor: Colors.white,
        cancelbuttoncolor: Colors.red.shade600,
        confirmbuttontextcolor: Colors.grey.shade700,
        cancelButtonTextcolor: Colors.white,
        onConfirm: () {
          Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                  builder: (context) => PatientRegistrationPage(
                        user: widget.user,
                        availableRights: const [],
                      )));
        },
      );
    } else {
      Navigator.pushReplacement(
          context,
          MaterialPageRoute(
              builder: (context) => PatientRegistrationPage(
                    user: widget.user,
                    availableRights: const [],
                  )));
    }
  }
}
