import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/Buttons/Custom_Icon_Button.dart';
import 'package:homes/Global_Widgets/Download_Pdf.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:homes/constants/color_consts.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/theme/base/app_fontsize.dart';
import 'package:provider/provider.dart';

class AppBarForPrinting extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final VoidCallback onBack;
  final Uint8List? pdfData;
  final String filename;

  const AppBarForPrinting({
    super.key,
    required this.title,
    required this.onBack,
    required this.pdfData,
    required this.filename,
  });

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Provider.of<ColorNotifier>(context).selectedColor,
      child: SafeArea(
        child: Container(
          height: kToolbarHeight,
          padding:const EdgeInsets.symmetric(horizontal: 8),
          child: Row(
            children: [
              IconButton(
                icon:const Icon(Icons.reply, color: Colors.white),
                padding: EdgeInsets.zero,
                constraints:const BoxConstraints(),
                onPressed: onBack,
              ),
             const SizedBox(width: 8), // minimal gap
              Text(
                title,
                style: TextStyle(
                  fontWeight: FontWeight.w500,
                  fontSize: FontSizes.heading(context),
                  color: Colors.white,
                ),
              ),
             const Spacer(),
              CustomIconButton(
                onTap: () async {
                  if (pdfData != null && pdfData!.isNotEmpty) {
                    try {
                      await PdfSaver.downloadPdf(pdfData!, filename, context);
                    } catch (e) {
                      if (context.mounted) {
                        CoreConsts().showCustomSnackBar(
                          context: context,
                          showCloseIcon: false,
                          borderColor: ColorConstants.brightRed,
                          message: "Download Failed",
                          subMessage: 'Error: $e',
                          color: Colors.red,
                          duration: 3,
                        );
                      }
                    }
                  } else {
                    if (context.mounted) {
                      CoreConsts().showCustomSnackBar(
                        context: context,
                        showCloseIcon: false,
                        borderColor: ColorConstants.brightRed,
                        message: "Download Failed",
                        subMessage: 'PDF data is not available.',
                        color: Colors.red,
                        duration: 3,
                      );
                    }
                  }
                },
                icon: Icons.download,
                iconSize: 21,
                iconColor: Colors.white,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
