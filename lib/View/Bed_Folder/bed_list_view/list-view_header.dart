// import 'package:flutter/material.dart';
// import 'package:flutter_switch/flutter_switch.dart';
// import 'package:homes/constants/color_consts.dart';

// class ListViewHeader extends StatefulWidget {
//   final Function(String option, bool isGroupView) selectedOption;

//   const ListViewHeader({
//     super.key,
//     required this.selectedOption,
//   });

//   @override
//   State<ListViewHeader> createState() => _ListViewHeaderState();
// }

// class _ListViewHeaderState extends State<ListViewHeader> {
//   int selectedIndex = 2;
//   bool isEnabled = false;

//   final List<String> options = [
//     'Ward',
//     'Bed No',
//     'Patient Name',
//     'Place',
//     'Doctor Name',
//     'Clinical Unit',
//     'Bed Category',
//     'Patient No',
//     'Father/Husband',
//     'House Name',
//     'Admitted Date',
//   ];

//   void _notify() {
//     widget.selectedOption(
//       options[selectedIndex],
//       isEnabled,
//     );
//   }

//   @override
//   void initState() {
//     super.initState();

//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       _notify();
//     });
//   }

//   void _selectOption(int index) {
//     setState(() {
//       selectedIndex = index;
//     });

//     _notify();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return LayoutBuilder(
//       builder: (context, constraints) {
//         int crossAxisCount = constraints.maxWidth < 600 ? 3 : 5;
//         final rowCount = (options.length / crossAxisCount).ceil();

//         return Stack(
//           children: [
//             // ---------------- GRID ----------------
//             Container(
//               height: rowCount * 43.0,
//               width: double.infinity,
//               color: Colors.grey.shade50,
//               padding: const EdgeInsets.all(6),
//               child: GridView.builder(
//                 physics: const NeverScrollableScrollPhysics(),
//                 itemCount: options.length,
//                 gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//                   crossAxisCount: crossAxisCount,
//                   crossAxisSpacing: 8,
//                   mainAxisSpacing: 8,
//                   mainAxisExtent: 33,
//                 ),
//                 itemBuilder: (context, index) {
//                   final isSelected = selectedIndex == index;

//                   return InkWell(
//                     onTap: () => _selectOption(index),
//                     child: Container(
//                       decoration: BoxDecoration(
//                         color: isSelected
//                             ? Colors.blue.shade50
//                             : Colors.grey.shade50,
//                         border: Border.all(
//                           color: isSelected
//                               ? Colors.green
//                               : Colors.grey.shade400,
//                         ),
//                       ),
//                       child: Row(
//                         children: [
//                           Transform.scale(
//                             scale: 0.75,
//                             child: Radio<int>(
//                               value: index,
//                               groupValue: selectedIndex,
//                               onChanged: (value) {
//                                 if (value != null) {
//                                   _selectOption(value);
//                                 }
//                               },
//                             ),
//                           ),
//                           Expanded(
//                             child: Text(
//                               options[index],
//                               overflow: TextOverflow.ellipsis,
//                               style: TextStyle(
//                                 fontSize: 11.5,
//                                 fontWeight: isSelected
//                                     ? FontWeight.bold
//                                     : FontWeight.w500,
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   );
//                 },
//               ),
//             ),

//             // ---------------- GROUP TOGGLE ----------------
//             Positioned(
//               bottom: 8,
//               right: 6,
//               child: InkWell(
//                 onTap: () {
//                   setState(() {
//                     isEnabled = !isEnabled;
//                   });

//                   _notify(); // 🔥 IMPORTANT
//                 },
//                 child: Container(
//                   height: 30,
//                   padding: const EdgeInsets.symmetric(horizontal: 6),
//                   decoration: BoxDecoration(
//                     border: Border.all(color: Colors.grey.shade400),
//                     borderRadius: BorderRadius.circular(2),
//                     color: isEnabled
//                         ? ColorConstants.brightOrange
//                         : Colors.grey.shade400,
//                   ),
//                   child: Row(
//                     mainAxisSize: MainAxisSize.min,
//                     children: [
//                       const Text(
//                         "Group View",
//                         style: TextStyle(
//                           fontSize: 11.5,
//                           fontWeight: FontWeight.bold,
//                           color: Colors.white,
//                         ),
//                       ),
//                       const SizedBox(width: 6),

//                       FlutterSwitch(
//                         width: 50,
//                         height: 23,
//                         toggleSize: 18,
//                         value: isEnabled,
//                         activeColor: Colors.green,
//                         inactiveColor: Colors.grey,
//                         borderRadius: 14,
//                         padding: 2,
//                         showOnOff: true,
//                         activeText: 'ON',
//                         inactiveText: 'OFF',
//                         valueFontSize: 10,
//                         activeTextColor: Colors.white,
//                         inactiveTextColor: Colors.white,

//                         onToggle: (val) {
//                           setState(() {
//                             isEnabled = val;
//                           });

//                           _notify(); // 🔥 THIS WAS MISSING
//                         },
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         );
//       },
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter_switch/flutter_switch.dart';
import 'package:homes/constants/color_consts.dart';

class ListViewHeader extends StatefulWidget {
  final Function(String option, bool isGroupView) selectedOption;

  const ListViewHeader({
    super.key,
    required this.selectedOption,
  });

  @override
  State<ListViewHeader> createState() => _ListViewHeaderState();
}

class _ListViewHeaderState extends State<ListViewHeader> {
  int selectedIndex = 2;
  bool isEnabled = false;

  final List<String> options = [
    'Ward',
    'Bed No',
    'Patient Name',
    'Place',
    'Doctor Name',
    'Clinical Unit',
    'Bed Category',
    'Patient No',
    'Father/Husband',
    'House Name',
    'Admitted Date',
  ];

  void _notify() {
    widget.selectedOption(
      options[selectedIndex],
      isEnabled,
    );
  }

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _notify();
    });
  }

  void _selectOption(int index) {
    setState(() {
      selectedIndex = index;
    });

    _notify();
  }

  void _toggleGroupView(bool value) {
    setState(() {
      isEnabled = value;
    });

    _notify();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        int crossAxisCount = constraints.maxWidth < 600 ? 3 : 5;
        final rowCount = (options.length / crossAxisCount).ceil();

        return Stack(
          children: [
            //---------------- GRID ----------------//

            Container(
              height: rowCount * 43.0,
              width: double.infinity,
              color: Colors.grey.shade50,
              padding: const EdgeInsets.all(6),
              child: GridView.builder(
                physics: const NeverScrollableScrollPhysics(),
                itemCount: options.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: crossAxisCount,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 8,
                  mainAxisExtent: 33,
                ),
                itemBuilder: (context, index) {
                  final isSelected = selectedIndex == index;

                 
                  return Opacity(
                    opacity: 1,
                    child: InkWell(
                      onTap: () => _selectOption(index),
                      child: Container(
                        decoration: BoxDecoration(
                          color: isSelected
                              ? Colors.blue.shade50
                              : Colors.grey.shade50,
                          borderRadius: BorderRadius.circular(2),
                          border: Border.all(
                            color: isSelected
                                ? Colors.green
                                : Colors.grey.shade400,
                          ),
                        ),
                        child: Row(
                          children: [
                            Transform.scale(
                              scale: 0.75,
                              child: Radio<int>(
                                value: index,
                                groupValue: selectedIndex,
                               onChanged: (value) {
  if (value != null) {
    _selectOption(value);
  }
},
                              ),
                            ),
                            Expanded(
                              child: Text(
                                options[index],
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 11.5,
                                  fontWeight: isSelected
                                      ? FontWeight.bold
                                      : FontWeight.w500,
                                  color: Colors.black,
                                ),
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

            //---------------- GROUP VIEW ----------------//

            Positioned(
              bottom: 8,
              right: 6,
              child: InkWell(
                borderRadius: BorderRadius.circular(2),
                onTap: () => _toggleGroupView(!isEnabled),
                child: Container(
                  height: 30,
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey.shade400),
                    borderRadius: BorderRadius.circular(2),
                    color: isEnabled
                        ? ColorConstants.brightOrange
                        : Colors.grey.shade400,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text(
                        "Group View",
                        style: TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(width: 6),

                      FlutterSwitch(
                        width: 50,
                        height: 23,
                        toggleSize: 18,
                        value: isEnabled,
                        activeColor: Colors.green,
                        inactiveColor: Colors.grey,
                        borderRadius: 14,
                        padding: 2,
                        showOnOff: true,
                        activeText: 'ON',
                        inactiveText: 'OFF',
                        valueFontSize: 10,
                        activeTextColor: Colors.white,
                        inactiveTextColor: Colors.white,
                        onToggle: (val) => _toggleGroupView(val),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}