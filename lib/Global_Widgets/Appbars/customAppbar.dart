import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/Buttons/Custom_Icon_Button.dart';
import 'package:homes/constants/network_image_constants.dart';
import 'package:homes/theme/base/app_fontsize.dart';
import 'package:homes/Services/Http_Service.dart';
import 'package:homes/utils/image_error_builder/img_error_builder.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final bool showbaseButton;
  final VoidCallback? baseFunction;
  final bool showcurrentversion;
  const CustomAppBar({
    super.key,
    required this.showbaseButton,
    this.baseFunction,
    required this.showcurrentversion,
  });

  @override
  Size get preferredSize =>
      const Size.fromHeight(55.0); // Set preferred height for AppBar

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double iconSize = screenWidth < 600 ? 22 : 25;

    return AppBar(
        toolbarHeight: 50,
        leadingWidth: (
                HTTPService.textserver.isNotEmpty)
            ? 400
            : 140,
        leading: (
                HTTPService.textserver.isNotEmpty)
            ? Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 20),
                    child: SizedBox(
                      width: 140,
                      height: 70,
                      child: Image.network(
                        NetworkImageConstants.hospitalLogo,
                        width: 140,
                        height: 130,
                        fit: BoxFit.contain,
                        errorBuilder: ImageHelpers.errorBuilder,
                        ),
                    ),
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                  Text(
                    HTTPService.textserver,
                    style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.blueGrey.shade800,
                        fontSize: 14),
                  )
                ],
              )
            : Padding(
                padding: const EdgeInsets.only(left: 20),
                child: SizedBox(
                  width: 140,
                  height: 70,
                  child: Image.network(
                    NetworkImageConstants.hospitalLogo,
                    width: 140,
                    height: 130,
                    fit: BoxFit.contain,
                    errorBuilder: ImageHelpers.errorBuilder,
                  ),
                ),
              ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Colors.blue.shade50,
                Colors.grey.shade200,
              ],
            ),
          ),
        ),
        actions: [
          if (showcurrentversion == true)
            Padding(
              padding: const EdgeInsets.only(bottom: 5.0, right: 10.0),
              child: Align(
                alignment: Alignment.bottomCenter,
                child: Text(
                  'V ${HTTPService.currentversion}',
                  style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                      fontSize: FontSizes.body(context)),
                ),
              ),
            ),
          if (showbaseButton == true)
            CustomIconButton(
              onTap: () {
                Navigator.pop(context);
              },
              icon: Icons.reply,
              iconColor: Colors.black,
              iconSize: iconSize,
            )
        ]);
  }
}
