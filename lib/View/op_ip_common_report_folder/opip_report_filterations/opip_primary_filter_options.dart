import 'package:flutter/material.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:flutter_material_design_icons/flutter_material_design_icons.dart';
import 'package:provider/provider.dart';

// Single list of maps containing label, value, and icon
final List<Map<String, dynamic>> filterOptions = [
  {
    'label': 'All',
    'value': 'A',
    'icon': MdiIcons.viewGrid,
    'color': Colors.black,
  },
  {
    'label': 'Cash',
    'value': 'C',
    'icon': MdiIcons.cash,
    'color': Colors.black,
  },
  {
    'label': 'Credit',
    'value': 'R',
    'icon': MdiIcons.creditCard,
    'color': const Color.fromARGB(255, 4, 17, 143),
  },
  {
    'label': 'Concession',
    'value': 'S',
    'icon': MdiIcons.percent,
    'color': const Color.fromARGB(255, 13, 107, 21)
  },
  {
    'label': 'Cancel',
    'value': 'Z',
    'icon': MdiIcons.closeCircle,
    'color': Colors.red,
  },
];

class PrimaryFilterOptions extends StatefulWidget {
  final String? selectedTabCode;
  final int? selectedTabIndex;
  final Function(String selecetdCode) selectedPrimaryFilter;
  const PrimaryFilterOptions({
    super.key,
    this.selectedTabCode,
    this.selectedTabIndex,
    required this.selectedPrimaryFilter,
  });

  @override
  State<PrimaryFilterOptions> createState() => _PrimaryFilterOptionsState();
}

class _PrimaryFilterOptionsState extends State<PrimaryFilterOptions> {
  int selectedIndex = 0; // default selected is the first one (All)


@override
void didUpdateWidget(covariant PrimaryFilterOptions oldWidget) {
  super.didUpdateWidget(oldWidget);

  if (widget.selectedTabIndex != oldWidget.selectedTabIndex) {
    setState(() {
      selectedIndex = widget.selectedTabIndex ?? 0;
    });
  }
}

  void selectTab(int index, String value) {
    setState(() {
      selectedIndex = index; // update selected index
    });
    
      widget.selectedPrimaryFilter(value);
    
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    Color selectedColor = Provider.of<ColorNotifier>(context).selectedColor;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 10),
      child: SizedBox(
        height: 25,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: filterOptions.length,
          itemBuilder: (context, index) {
            final item = filterOptions[index];
            final label = item['label'];
            final value = item['value'];
            final icon = item['icon'] as IconData;
            final color = item['color'];

            final isSelected = selectedIndex == index;

            return InkWell(
              onTap: () {
                selectTab(index, value);
              },
              child: Padding(
                padding: const EdgeInsets.all(1),
                child: Container(
                  margin: EdgeInsets.symmetric(
                      horizontal: screenWidth > 800 ? 6 : 4),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                  ),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: isSelected ? selectedColor : Colors.grey.shade100,
                    border: Border.all(
                      width: 1,
                      color:
                          isSelected ? selectedColor : Colors.blueGrey.shade100,
                    ),
                    borderRadius: BorderRadius.circular(0),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(icon,
                          size: 16, color: isSelected ? Colors.white : color),
                      const SizedBox(width: 5),
                      Text(
                        label,
                        style: TextStyle(
                          color: isSelected ? Colors.white : color,
                          fontWeight: FontWeight.bold,
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
