import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:homes/constants/assets_image_constants.dart';

Widget buildAvatar({
  required bool isDisabled,
  required Color primaryColor,
  required Color disabledColor,
  required bool showinvestigationimage,
  required String? imageUrl,
}) {
  return Container(
    width: 60,
    height: 60,
    decoration: BoxDecoration(
      color: isDisabled ? disabledColor : primaryColor,
      borderRadius: BorderRadius.circular(3),
      image: imageUrl != null && imageUrl.isNotEmpty
          ? DecorationImage(
              image: CachedNetworkImageProvider(imageUrl),
              fit: BoxFit.cover,
            )
          : null, // Will show default avatar below if null
    ),
    child: (imageUrl == null || imageUrl.isEmpty)
        ? buildDefaultAvatar(isDisabled, showinvestigationimage)
        : null,
  );
}

Widget buildDefaultAvatar(
  bool isDisabled,
  bool showinvestigationimage,
) {
  return !showinvestigationimage
      ? Image.asset(
          CommonImages.doctorimage, // Your image path here
          width: 60, // You can adjust the size as per your requirement
          height: 60, // Ensure the image is square or adjust accordingly
          fit: BoxFit.cover,
        )
      : Image.asset(
          CommonImages.investigationimage, // Your image path here
          width: 60, // You can adjust the size as per your requirement
          height: 60,
        );
}
