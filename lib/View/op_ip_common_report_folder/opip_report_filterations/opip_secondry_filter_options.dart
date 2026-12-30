import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/Buttons/Custom_Button.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:flutter_material_design_icons/flutter_material_design_icons.dart';
import 'package:provider/provider.dart';

  final List<Map<String, dynamic>> secondryFilterOptions = [
    {
      'Name': 'Requisition Date',
      'Icon': MdiIcons.calendarSearchOutline,
      'code': 3
    },
    {
      'Name': 'Receipt/Requisition No',
      'Icon': MdiIcons.formatListNumbered,
      'code': 4
    },
    {
      'Name': 'Department Wise',
      'Icon': MdiIcons.hospitalBuilding,
      'code': 1
    },
    {
      'Name': 'Investigation Wise',
      'Icon': Icons.query_stats,
      'code': 2
    },
  ];

class SecondaryFilterWidget extends StatefulWidget {
  final Function(int selecetdCode) selectedSecondryFilter;
  final int? selectedIndexFromParent;
  const SecondaryFilterWidget({
    super.key,
    required this.selectedSecondryFilter,
    this.selectedIndexFromParent,
    });

  @override
  State<SecondaryFilterWidget> createState() => _SecondaryFilterWidgetState();
}

class _SecondaryFilterWidgetState extends State<SecondaryFilterWidget> {
  // Horizontal filter options

  int selectedIndex = 0; // Initially select first tab

@override
void didUpdateWidget(covariant SecondaryFilterWidget oldWidget) {
  super.didUpdateWidget(oldWidget);

  if (widget.selectedIndexFromParent != oldWidget.selectedIndexFromParent) {
    setState(() {
      selectedIndex = widget.selectedIndexFromParent ?? 0;
    });
  }
}

  void selectTab(int index, int code) {
    setState(() {
      selectedIndex = index; // update selected index
    });
    widget.selectedSecondryFilter(code);
  }

  @override
  Widget build(BuildContext context) {
    Color selectedColor = Provider.of<ColorNotifier>(context).selectedColor;
    return SizedBox(
      height: 28, // Height for horizontal buttons
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: secondryFilterOptions.length,
        itemBuilder: (context, index) {
          final item = secondryFilterOptions[index];
          final icon = item['Icon'] as IconData;
          final name = item['Name'] as String;
          final code = item['code'] as int;
          // Set background color based on selection
          final bgColor =
              selectedIndex == index ? selectedColor : Colors.grey.shade100;

          final textColor =
              selectedIndex == index ? Colors.white : Colors.black;

          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: CustomButton(
              onPressed: () {
                selectTab(index , code);
              },
              icon: icon,
              text: name,
              showVertically: false,
              iconSize: 16,
              fontSize: 11,
              backgroundColor: bgColor,
              padding: const EdgeInsets.symmetric(horizontal: 6),
              textColor: textColor,
              borderColor: Colors.grey.shade300,
              iconcolor:selectedIndex == index ? Colors.white : selectedColor,
            ),
          );
        },
      ),
    );
  }
}
