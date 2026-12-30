import 'package:flutter/material.dart';
import 'package:homes/Models/BedScreen_Models/BedScreen_Model.dart';
import 'package:homes/constants/color_consts.dart';
import 'package:flutter_material_design_icons/flutter_material_design_icons.dart';

class BedStatusButtonData {
  final String status;
  final String label;
  final IconData icon;
  final Color color;
  final int count;

  BedStatusButtonData({
    required this.status,
    required this.label,
    required this.icon,
    required this.color,
    required this.count,
  });
}

List<BedStatusButtonData> getBedStatusButtons(BedData? bedData) {
  final beds = bedData?.data?.data ?? [];

  int getCount(String status) =>
      beds.where((e) => e.bedstatus == status).length;

  return [
    BedStatusButtonData(
      status: 'ALL',
      label: 'All',
      icon: MdiIcons.bedQueenOutline,
      color: Colors.black,
      count: beds.length,
    ),
    BedStatusButtonData(
      status: 'V',
      label: 'Vacant',
      icon: MdiIcons.bedEmpty,
      color: const Color.fromARGB(255, 6, 126, 10),
      count: getCount('V'),
    ),
    BedStatusButtonData(
      status: 'O',
      label: 'Occupied',
      icon: MdiIcons.bed,
      color: const Color.fromARGB(255, 214, 3, 3),
      count: getCount('O'),
    ),
    BedStatusButtonData(
      status: 'R',
      label: 'Retained',
      icon: MdiIcons.bedClock,
      color: Colors.blue,
      count: getCount('R'),
    ),
    BedStatusButtonData(
      status: 'D',
      label: 'Discharged',
      icon: MdiIcons.bedQueen,
      color: ColorConstants.brightOrange2,
      count: getCount('D'),
    ),
  ];
}
