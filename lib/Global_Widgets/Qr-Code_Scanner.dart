import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:barcode_scan2/barcode_scan2.dart';
import 'package:homes/constants/color_consts.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart'; // Import your barcode scanner package

Future<void> scanBarcode(
    BuildContext context, TextEditingController searchValue) async {
  if (kIsWeb ||
      defaultTargetPlatform == TargetPlatform.windows ||
      defaultTargetPlatform == TargetPlatform.macOS ||
      defaultTargetPlatform == TargetPlatform.linux) {
    _showPlatformNotification(context);
  } else {
    try {
      final result = await BarcodeScanner.scan();
      String scannedData = result.rawContent.trim(); // <- key line

      if (scannedData.isNotEmpty) {
        if (RegExp(r'^\d+$').hasMatch(scannedData)) {
          searchValue.text = scannedData;
        } else {
          CoreConsts().showCustomSnackBar(
            context: context,
            showCloseIcon: false,
            borderColor: ColorConstants.brightRed,
            message: "Scanned content is not a number",
            subMessage: "Please scan a valid numeric ID or code.",
            color: Colors.redAccent,
            duration: 2,
          );
        }
      }
    } catch (e) {
     //
    }
  }
}

void _showPlatformNotification(BuildContext scaffoldContext) {
  // Show a customized SnackBar
  CoreConsts().showCustomSnackBar(
    context: scaffoldContext,
    showCloseIcon: false,
    borderColor: ColorConstants.brightOrange2,
    message: "Mobile Only Feature",
    subMessage: "Available only on mobile devices.",
    color: ColorConstants.brightOrange2,
    duration: 1,
  );
}
