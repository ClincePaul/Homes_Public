// import 'package:flutter/material.dart';

// class PanelOneLeftBox extends StatefulWidget {
//   final Function(Color color) selectedColor;
//   const PanelOneLeftBox({super.key , required this.selectedColor});

//   @override
//   State<PanelOneLeftBox> createState() => _PanelOneLeftBoxState();
// }

// class _PanelOneLeftBoxState extends State<PanelOneLeftBox> {
//   final ScrollController _colorScrollController = ScrollController();

//   @override
//   void dispose() {
//     _colorScrollController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final List<Color> colors = [
//       Colors.blue,
//       Colors.red,
//       Colors.green,
//       Colors.orange,
//       Colors.purple,
//       Colors.teal,
//       Colors.indigo,
//       Colors.pink,
//       Colors.amber,
//       Colors.cyan,
//       Colors.brown,
//       Colors.deepOrange,
//       Colors.lime,
//       Colors.blueGrey,
//       Colors.deepPurple,
//       Colors.lightBlue,
//       Colors.blueAccent,
//       Colors.redAccent,
//       Colors.greenAccent,
//       Colors.orangeAccent,
//       Colors.purpleAccent,
//       Colors.tealAccent,
//       Colors.indigoAccent,
//       Colors.pinkAccent,
//       Colors.amberAccent,
//       Colors.cyanAccent,
//       Colors.grey,
//       Colors.black,
//       const Color(0xff1abc9c),
//       const Color(0xff2ecc71),
//       const Color(0xff3498db),
//       const Color(0xff9b59b6),
//       const Color(0xff34495e),
//       const Color(0xfff39c12),
//       const Color(0xffe74c3c),
//     ];

//     return Container(
//       height: 195,
//       padding: const EdgeInsets.all(3),
//       color: Colors.white,
//       child: SingleChildScrollView(
//         controller: _colorScrollController,
//         child: Wrap(
//           spacing: 10,
//           runSpacing: 10,
//           children: colors.map((color) {
//             return InkWell(
//               onTap: () {
//                 widget.selectedColor(color);
//               },
//               child: Container(
//                 width: 45,
//                 height: 35,
//                 decoration: BoxDecoration(
//                   color: color,
//                   borderRadius: BorderRadius.circular(3),
//                   border: Border.all(
//                     color: Colors.black12,
//                     width: 1,
//                   ),
//                 ),
//               ),
//             );
//           }).toList(),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';

class PanelOneLeftBox extends StatefulWidget {
  final Function(Color color) selectedColor;

  const PanelOneLeftBox({
    super.key,
    required this.selectedColor,
  });

  @override
  State<PanelOneLeftBox> createState() => _PanelOneLeftBoxState();
}

class _PanelOneLeftBoxState extends State<PanelOneLeftBox> {
  final ScrollController _colorScrollController = ScrollController();

  int? selectedIndex;

  @override
  void dispose() {
    _colorScrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final List<Color> colors = [
      Colors.blue,
      Colors.red,
      Colors.green,
      Colors.orange,
      Colors.purple,
      Colors.teal,
      Colors.indigo,
      Colors.pink,
      Colors.amber,
      Colors.cyan,
      Colors.brown,
      Colors.deepOrange,
      Colors.lime,
      Colors.blueGrey,
      Colors.deepPurple,
      Colors.lightBlue,
      Colors.blueAccent,
      Colors.redAccent,
      Colors.greenAccent,
      Colors.orangeAccent,
      Colors.purpleAccent,
      Colors.tealAccent,
      Colors.indigoAccent,
      Colors.pinkAccent,
      Colors.amberAccent,
      Colors.cyanAccent,
      Colors.grey,
      Colors.black,
      const Color(0xff1abc9c),
      const Color(0xff2ecc71),
      const Color(0xff3498db),
      const Color(0xff9b59b6),
      const Color(0xff34495e),
      const Color(0xfff39c12),
      const Color(0xffe74c3c),
    ];

    return Container(
      height: 195,
      padding: const EdgeInsets.all(3),
      color: Colors.white,
      child: SingleChildScrollView(
        controller: _colorScrollController,
        child: Wrap(
          spacing: 10,
          runSpacing: 10,
          children: List.generate(colors.length, (index) {
            final color = colors[index];

            final isSelected = selectedIndex == index;

            return InkWell(
              onTap: () {
                setState(() {
                  selectedIndex = index;
                });

                widget.selectedColor(color);
              },
              child: Stack(
                children: [
                  Container(
                    width: 45,
                    height: 35,
                    decoration: BoxDecoration(
                      color: color,
                      borderRadius: BorderRadius.circular(3),
                      border: Border.all(
                        color: isSelected ? Colors.white : Colors.black12,
                        width: isSelected ? 3 : 1,
                      ),
                    ),
                  ),
                  if (isSelected)
                    Positioned(
                      right: 2,
                      top: 2,
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.black54,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.check,
                          size: 12,
                          color: Colors.white,
                        ),
                      ),
                    ),
                ],
              ),
            );
          }),
        ),
      ),
    );
  }
}
