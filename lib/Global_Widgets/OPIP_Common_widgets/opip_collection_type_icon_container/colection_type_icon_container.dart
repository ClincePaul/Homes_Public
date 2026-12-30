import 'package:flutter/material.dart';

Widget collectionTypeIconContainer(
    {required Map<String, dynamic> collectionTypeData}) {
  return Tooltip(
    message: collectionTypeData['name'],
    preferBelow: false,
    verticalOffset: 8,
    padding: const EdgeInsets.symmetric(
      horizontal: 6,
      vertical: 2,
    ),
    textStyle: const TextStyle(
      color: Colors.white,
      fontSize: 12,
    ),
    decoration: BoxDecoration(
      color: Colors.black87,
      borderRadius: BorderRadius.circular(4),
    ),
    child: Container(
      decoration: BoxDecoration(
          color: collectionTypeData['color'].withOpacity(0.25),
          borderRadius: BorderRadius.circular(3)),
      child: Padding(
        padding: const EdgeInsets.all(3),
        child: Icon(
          collectionTypeData['icon'],
          size: 15,
          color: collectionTypeData['color'],
        ),
      ),
    ),
  );
}
