import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

Widget showInvestigationImage({
  required String? imageUrl,
}) {
  return Container(
    width: 60,
    height: 60,
    decoration: BoxDecoration(
      color: Colors.grey.shade200,
      borderRadius: BorderRadius.circular(3),
      image: imageUrl != null && imageUrl.isNotEmpty
          ? DecorationImage(
              image: CachedNetworkImageProvider(imageUrl),
              fit: BoxFit.cover,
            )
          : null,
    ),
    child:(imageUrl == null || imageUrl.isEmpty)
        ? const Icon(
            Icons.science,
            size: 28,
            color: Colors.blueGrey,
          )
        : null,
  );
}
