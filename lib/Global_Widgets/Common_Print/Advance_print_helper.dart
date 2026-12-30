import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:homes/Controllers/Advance_Screen_Controllers/AdvanceScreen_Jasper_Controller.dart';
import 'package:homes/Controllers/Refund_Screen_Controllers/Refund_Jasper_Controller.dart';
import 'package:homes/Global_Widgets/CircularProgressindicators/Square_Shape_Bubble.dart';
import 'package:homes/Global_Widgets/Common_Print/Common_Print_Screen.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/constants/color_consts.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
//for advance only ok code passed jasper controller is advance screens controller
void commonCodeBasedJspPrinting({
  required LoginModel user,
  required BuildContext context,
  required int code,
  required String location,
  required bool automaticprinting,
  required bool fromAdvance,
}) async {
  // 🔵 Show Loader
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (_) => const Center(child: CustomProgressIndicator()),
  );

  try {
    final jasperController = JasperReportController();
    final refundJasperController = JasperRefundReportController();

    Uint8List? pdfData;

    if (fromAdvance) {
      pdfData = await jasperController.fetchPdfReport(code);
    } else {
      pdfData = await refundJasperController.fetchRefundPdfReport(code, context);
    }
 
    //  🔹 Close loader once
    if (Navigator.canPop(context)) Navigator.pop(context);

    if (pdfData != null && context.mounted) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => InpatientAdvanceReceiptPrintScreen(
            pdfData: pdfData,
            user: user,
            location: location,
            printAutomaticallyFromInitState: automaticprinting,
          ),
        ),
      );
    } else {
      // Only show error message
      if(!context.mounted) return;
      CoreConsts().showCustomSnackBar(
        leading: FontAwesomeIcons.exclamationCircle,
        context: context,
        showCloseIcon: true,
        borderColor: ColorConstants.brightRed,
        message: "Failed to fetch PDF",
        subMessage: "Something went wrong. Please try again.",
        color: Colors.red,
        duration: 3,
      );
    }
  } catch (e) {
    // Close loader on error
    if(!context.mounted) return;
    if (Navigator.canPop(context)) Navigator.pop(context);

    CoreConsts().showCustomSnackBar(
      leading: FontAwesomeIcons.exclamationCircle,
      context: context,
      showCloseIcon: true,
      borderColor: ColorConstants.brightRed,
      message: "Error",
      subMessage: e.toString(),
      color: Colors.red,
      duration: 3,
    );
  }
}