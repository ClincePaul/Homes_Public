import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/Buttons/Custom_Button.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:flutter_material_design_icons/flutter_material_design_icons.dart';
import 'package:provider/provider.dart';

final List<Map<String, dynamic>> advanceRefundFilterOptions = [
  {
    'name': 'All',
    'icon': MdiIcons.calendarSearchOutline,
    'code': 'A',
  },
  {
    'name': 'OP',
    'icon': MdiIcons.receiptTextEditOutline,
    'code': 'O',
  },
  {
    'name': 'IP',
    'icon': MdiIcons.ipNetwork,
    'code': 'I',
  },
];

class AdvanceRefundFilterWidget extends StatefulWidget {
  final Function(String selectedCode) selectedSecondryFilter;
  final String? selectedCodeFromParent;

  const AdvanceRefundFilterWidget({
    super.key,
    required this.selectedSecondryFilter,
    this.selectedCodeFromParent,
  });

  @override
  State<AdvanceRefundFilterWidget> createState() =>
      _AdvanceRefundFilterWidgetState();
}

class _AdvanceRefundFilterWidgetState
    extends State<AdvanceRefundFilterWidget> {
  int selectedIndex = 0;

  @override
  void initState() {
    super.initState();

    /// Set initial selected index from parent code
    if (widget.selectedCodeFromParent != null) {
      final index = advanceRefundFilterOptions.indexWhere(
        (item) => item['code'] == widget.selectedCodeFromParent,
      );

      if (index != -1) {
        selectedIndex = index;
      }
    }
  }

  @override
  void didUpdateWidget(covariant AdvanceRefundFilterWidget oldWidget) {
    super.didUpdateWidget(oldWidget);

    /// Update selected index if parent changes code
    if (widget.selectedCodeFromParent !=
        oldWidget.selectedCodeFromParent) {
      final index = advanceRefundFilterOptions.indexWhere(
        (item) => item['code'] == widget.selectedCodeFromParent,
      );

      if (index != -1) {
        setState(() {
          selectedIndex = index;
        });
      }
    }
  }

  void selectTab(int index) {
    setState(() {
      selectedIndex = index;
    });

    final selectedCode =
        advanceRefundFilterOptions[index]['code'] as String;

    widget.selectedSecondryFilter(selectedCode);
  }

  @override
  Widget build(BuildContext context) {
    final selectedColor =
        Provider.of<ColorNotifier>(context).selectedColor;

    return SizedBox(
      height: 25,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: advanceRefundFilterOptions.length,
        itemBuilder: (context, index) {
          final item = advanceRefundFilterOptions[index];

          final icon = item['icon'] as IconData;
          final name = item['name'] as String;

          final isSelected = selectedIndex == index;

          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: CustomButton(
              onPressed: () => selectTab(index),
              icon: icon,
              text: name,
              showVertically: false,
              iconSize: 16,
              fontSize: 11,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              backgroundColor:
                  isSelected ? selectedColor : Colors.grey.shade100,
              textColor:
                  isSelected ? Colors.white : Colors.black,
              iconcolor:
                  isSelected ? Colors.white : selectedColor,
              borderColor: Colors.grey.shade300,
            ),
          );
        },
      ),
    );
  }
}