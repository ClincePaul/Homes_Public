//beed screen helper methods--------------------------------------------------------------------------------
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:homes/constants/color_consts.dart';
import 'package:homes/theme/base/app_fontsize.dart';
import 'package:flutter_material_design_icons/flutter_material_design_icons.dart';

Widget bottomindicatorcontainers(
    BuildContext context, Color color, String text) {
  return Row(
    children: [
      Container(
        height: 10,
        width: 10,
        color: color,
      ),
      const SizedBox(
        width: 5,
      ),
      Text(
        text,
        style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.blueGrey.shade700,
            fontStyle: FontStyle.italic,
            fontSize: FontSizes.body(context) - 1),
      ),
    ],
  );
}

// giving color to the icons basd on category-------------------------------------------------------------
Color getStatusColor(String status) {
  switch (status) {
    case 'V':
      return const Color.fromARGB(255, 19, 168, 24);
    case 'O':
      return const Color.fromARGB(255, 214, 3, 3);
    case 'R':
      return Colors.blue;
    case 'D':
      return ColorConstants.brightOrange2;
    default:
      return Colors.black;
  }
}

//-------------------------------------------------------------------------------------

String formatAdmitDate(String? dateStr) {
  if (dateStr == null || dateStr.isEmpty) return '-';
  try {
    final date = DateTime.parse(dateStr);
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  } catch (_) {
    return '-';
  }
}

//---------------------------------------------------------------------------------------------------------
Widget statusIconFunction(String status) {
  switch (status) {
    case 'O': // Occupied
      return Icon(
        MdiIcons.bed,
        color: const Color.fromARGB(255, 214, 3, 3),
        size: 32,
      ); // Bed icon for occupied

    case 'V': // Vacant
      return Icon(
        MdiIcons.bedEmpty,
        color: const Color.fromARGB(255, 96, 211, 100),
        size: 32,
      ); // Available/event icon

    case 'R': // Retained
      return Icon(
        MdiIcons.bedClock,
        color: Colors.blue,
        size: 32,
      ); // Clock-lock to indicate retention

    case 'D': // Discharged
      return Icon(
        MdiIcons.bedQueen,
        color: ColorConstants.brightOrange2,
        size: 32,
      ); // Logout icon to indicate discharge

    default:
      return Icon(
        MdiIcons.bedQueenOutline,
        color: Colors.black,
        size: 32,
      ); // Fallback icon
  }
}

// Updated _showBedDetails function
String statusfunction(String status) {
  switch (status) {
    case 'V':
      return 'Bed is vacant, no patient admitted';
    case 'R':
      return 'Retained Bed';
    case 'D':
      return 'Patient Discharged';
    default:
      return 'Unknown Status';
  }
}

//bed screen tab icons and its datas -----------------------------------------------

final List<Map<String, dynamic>> tabLabels = [
  {
    'label': 'All',
    'count': 0,
    'Icon': Icon(MdiIcons.bedQueenOutline, size: 22, color: Colors.black)
  },
  {
    'label': 'Occupied',
    'count': 0,
    'Icon': Icon(MdiIcons.bed,
        size: 22, color: const Color.fromARGB(255, 214, 3, 3))
  }, //=======>. changed here

  {
    'label': 'Vacant',
    'count': 0,
    'Icon': Icon(
      MdiIcons.bedEmpty,
      size: 22,
      color: const Color.fromARGB(255, 96, 211, 100),
    )
  },

  {
    'label': 'Retained',
    'count': 0,
    'Icon': Icon(MdiIcons.bedClock,
        size: 22, color: Colors.blue)
  },
  {
    'label': 'Discharged',
    'count': 0,
    'Icon':
        Icon(MdiIcons.bedQueen, size: 22, color: ColorConstants.brightOrange2)
  },
];


String getStatusLabel(String? status) {
  switch (status) {
    case 'V':
      return 'Vacant';
    case 'O':
      return 'Occupied';
    case 'R':
      return 'Retained';
    case 'D':
      return 'Discharged';
    default:
      return '-';
  }
}