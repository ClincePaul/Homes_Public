import 'package:flutter/material.dart';
import 'package:flutter_material_design_icons/flutter_material_design_icons.dart';

Map<String, dynamic> showIcon(dynamic requisition,) {
    switch (requisition.collectiontype.toUpperCase()) {
      case 'I': //investigation
        return {
          'icon': MdiIcons.flask,
          'color': Colors.blue,
          'name': 'investigation'
        };
      case 'P': //procedure
        return {
          'icon': MdiIcons.accountInjury,
          'color': Colors.orange,
          'name': 'Procedure',
        };
      case 'F': //facility
        return {
          'icon': Icons.add_home_work,
          'color': const Color.fromARGB(255, 40, 163, 44),
          'name': 'Facility',
        };
      case 'C': //Anesthesia
        return {
          'icon': MdiIcons.faceMask,
          'color': Colors.deepPurple,
          'name': 'Anaesthesia',
        };
      case 'S': //surgery
        return {
          'icon': MdiIcons.needle,
          'color': Colors.red,
          'name': 'Surgery',
        };
      default:
        return {
          'icon': MdiIcons.informationOutline,
          'color': Colors.grey,
          'name': 'Other',
        };
    }
  }