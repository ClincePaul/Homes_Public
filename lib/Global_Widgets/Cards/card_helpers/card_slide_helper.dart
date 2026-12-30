
import 'package:flutter/material.dart';
import 'package:homes/theme/base/app_fontsize.dart';

// Widget buildSlidableChild(IconData icon, String text, BuildContext context) {
//   return Center(
//     child: Column(
//       mainAxisAlignment: MainAxisAlignment.center,
//       crossAxisAlignment: CrossAxisAlignment.center,
//       children: [
//         Icon(icon, size: 24),
//         const SizedBox(height: 5),
//         Text(
//           text,
//           textAlign: TextAlign.center,
//           style: TextStyle(fontSize: FontSizes.body(context) - 1.5),
//         ),
//       ],
//     ),
//   );
// }

import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:homes/theme/base/app_fontsize.dart';

Widget buildSlidableChild(Object icon, String text, BuildContext context) {
  return Center(
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        switch (icon) {
          FaIconData fa => FaIcon(fa, size: 24),
          IconData data => Icon(data, size: 24),
          _ => const SizedBox.shrink(),
        },
        const SizedBox(height: 5),
        Text(
          text,
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: FontSizes.body(context) - 1.5),
        ),
      ],
    ),
  );
}