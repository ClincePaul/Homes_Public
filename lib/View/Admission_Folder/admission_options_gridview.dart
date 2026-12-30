import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/Boxshadow_Container.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:flutter_material_design_icons/flutter_material_design_icons.dart';

final List<Map<String, dynamic>> patientActions = [
  {
    'icon': MdiIcons.bed,
    'color': Colors.blue.shade600,
    'label': 'Admission',
    'onTap': () {
      debugLog('Admission tapped');
    },
  },
  {
    'icon': Icons.swap_horiz,
    'color': Colors.orange.shade700,
    'label': 'Transfer',
    'onTap': () {
      debugLog('Transfer tapped');
    },
  },
  {
    'icon': MdiIcons.bedClock,
    'color': Colors.green.shade600,
    'label': 'Retain',
    'onTap': () {
      debugLog('Retain tapped');
    },
  },
  {
    'icon': MdiIcons.clockOut,
    'color': Colors.purple.shade600,
    'label': 'Release',
    'onTap': () {
      debugLog('Release tapped');
    },
  },
  {
    'icon': MdiIcons.bedEmpty,
    'color': Colors.teal.shade400,
    'label': 'Discharge',
    'onTap': () {
      debugLog('Discharge tapped');
    },
  },
  {
    'icon': MdiIcons.accountRemove,
    'color': Colors.red.shade600,
    'label': 'Discharge Cancellation',
    'onTap': () {
      debugLog('Discharge Cancellation tapped');
    },
  },
  {
    'icon': MdiIcons.accountCancel,
    'color': Colors.indigo.shade400,
    'label': 'General Admission',
    'onTap': () {
      debugLog('General Admission tapped');
    },
  },
  {
    'icon': MdiIcons.noteEdit,
    'color': Colors.brown.shade400,
    'label': 'Admission Modify',
    'onTap': () {
      debugLog('Admission Modify tapped');
    },
  },
  {
    'icon': MdiIcons.printer,
    'color': Colors.cyan.shade600,
    'label': 'Admission Print',
    'onTap': () {
      debugLog('Admission Print tapped');
    },
  },
];

class GridBox extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const GridBox({
    super.key,
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: customContainerWithNeumorphism(
        color: Colors.white,
        borderRadius: 0,
        border: Border.all(color: color.withOpacity(0.4)),
        offsetX: 0,
        offsetY: 0,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: color, size: 20),
              const SizedBox(height: 8),
              Text(
                label,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: color,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
