import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:homes/constants/network_image_constants.dart';

Widget imageViewer({
  required String? imageUrl,
}) {
  String image = '${NetworkImageConstants.imageViewer}$imageUrl';
  return Container(
    width: 40,
    height: 40,
    decoration: BoxDecoration(
      color: Colors.grey.shade200,
      borderRadius: BorderRadius.circular(3),
      image: imageUrl != null && imageUrl.isNotEmpty
          ? DecorationImage(
              image: CachedNetworkImageProvider(image),
              fit: BoxFit.cover,
            )
          : null,
    ),
    child:(imageUrl == null || imageUrl.isEmpty)
        ? Icon(
            Icons.business_outlined,
            size: 28,
            color: Colors.pink.shade200,
          )
        : null,
  );
}
