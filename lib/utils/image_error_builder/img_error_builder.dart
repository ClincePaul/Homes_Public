import 'package:flutter/material.dart';

class ImageHelpers {
  static Widget errorBuilder(
      BuildContext context, Object error, StackTrace? stackTrace) {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.center,crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text('Image...' , style: TextStyle(fontSize: 12 , fontWeight: FontWeight.w500 )),
        SizedBox(width: 3,),
         Icon(
          Icons.wifi_off,
          color: Colors.grey,
          size: 17,
        ),
      ],
    );
  }
}