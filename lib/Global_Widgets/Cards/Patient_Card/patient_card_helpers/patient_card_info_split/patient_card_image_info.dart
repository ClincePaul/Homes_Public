import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/Cards/Patient_Card/Patient_BookingCard.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/constants/assets_image_constants.dart';
import 'package:homes/constants/color_consts.dart';
import 'package:homes/theme/base/app_fontsize.dart';

Widget patientCardImage({
  required PatientCard widget,
  required BuildContext context,
  required VoidCallback onImageTap,
  required VoidCallback copyPatientID,
  required double screenWidth,
  required bool isPressed,
}) {
  return Column(children: [
    GestureDetector(
      onTap: (widget.showCreditIndicator == true &&
              (widget.hopapatientblocking ?? 0) == 0)
          ? onImageTap
          : () {
              if (context.mounted) {
                CoreConsts().showCustomSnackBar(
                  context: context,
                  showCloseIcon: true,
                  borderColor: ColorConstants.brightRed,
                  message: 'Patient history cannot be displayed',
                  subMessage:
                      "You don’t have access to this patient’s history.",
                  color: Colors.red,
                  duration: 3,
                );
              }
            },
      child: Container(
        width: !widget.forbedscreensize
            ? 68
            : 50, // Set the width (same as the radius of CircleAvatar * 2)
        height: !widget.forbedscreensize
            ? 68
            : 50, // Set the height (same as the radius of CircleAvatar * 2)
        decoration: BoxDecoration(
          color: (widget.admittedstatus == 1)
              ? ColorConstants()
                  .hexToColor(widget.admittedstatuscolor!, context)
              : Colors.grey.shade200, // background color
          borderRadius: BorderRadius.circular(
              2), // Optionally, you can give it rounded corners
          image: widget.image != null && widget.image!.isNotEmpty
              ? DecorationImage(
                  image: (widget.image!.startsWith('http') ||
                          widget.image!.startsWith('https'))
                      ? CachedNetworkImageProvider(
                          widget.image!) // Use the image URL directly here
                      : AssetImage(widget.image!)
                          as ImageProvider, // Use local asset image
                  fit: BoxFit.cover, // To cover the whole container
                )
              : DecorationImage(
                  image: widget.sex?.toLowerCase() == 'm' ||
                          widget.sex?.toLowerCase() == 'male'
                      ? const AssetImage(CommonImages.boyimage)
                      : const AssetImage(CommonImages.girlimage),
                  fit: BoxFit.cover, // To cover the whole container
                ),
        ),
      ),
    ),
    const SizedBox(
      height: 2,
    ),
    GestureDetector(
      onDoubleTap: () {
        copyPatientID();
      },
      child: Container(
        color: isPressed
            ? Colors.blue.shade50
            : Colors.transparent, // ✅ background
        child: Text(
          " ${widget.patientId ?? ''} ",
          style: TextStyle(
            fontSize: !widget.forbedscreensize
                ? FontSizes.PatientCard(context)
                : FontSizes.PatientCard(context)-0.5,
            color: (widget.mlcstatus ?? 0) != 0
                ? ColorConstants()
                    .hexToColor(widget.mlcstatuscolor ?? '#faaca5', context)
                : const Color.fromARGB(255, 0, 0, 0),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    ),
    if (widget.tokenstatus == true && widget.forbedscreensize == false)
      Padding(
        padding: const EdgeInsets.only(top: 2),
        child: Row(
          children: [
            const Icon(
              Icons.person_pin_sharp,
              size: 13,
              color: Color(0xff00c853),
            ),
            const SizedBox(
              width: 4,
            ),
            Text(
              "Active Booking",
              style: TextStyle(
                fontSize: screenWidth < 600 ? 8 : 9,
                color: const Color(0xff00c853),
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
  ]);
}




