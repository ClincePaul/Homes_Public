 import 'package:flutter/material.dart';

Widget buildEmptyPassportUpload({
 required bool forVisa
}) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Icon(
          Icons.image,
          size: 30,
          color: Colors.grey.shade400,
        ),
        const SizedBox(height: 6),
         Text(
          forVisa ? 'Add Visa Copy' :'Add Passport Copy',
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: Colors.grey,
          ),
        ),
        const SizedBox(height: 3),
        Text(
          'JPG, PNG...',
          style: TextStyle(
            fontSize: 10,
            color: Colors.blue.shade300,
          ),
        ),
      ],
    );
  }