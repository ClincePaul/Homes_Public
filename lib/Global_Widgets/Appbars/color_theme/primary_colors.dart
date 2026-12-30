import 'package:flutter/material.dart';

class PrimaryColors extends StatefulWidget {
  final Function(Color color) selectedColor;

  const PrimaryColors({
    super.key,
    required this.selectedColor,
  });

  @override
  State<PrimaryColors> createState() => _PrimaryColorsState();
}

class _PrimaryColorsState extends State<PrimaryColors> {
  int? selectedIndex;

  final List<Map<String, dynamic>> colors = [
    {
      "name": "Steel Blue",
      "color": const Color.fromARGB(255, 82, 107, 158),
    },
    {
      "name": "Teal Breeze",
      "color": const Color.fromARGB(255, 9, 141, 158),
    },
    {
      "name": "Ocean Blue",
      "color": const Color.fromARGB(255, 48, 138, 212),
    },
    {
      "name": "Pastel Orchid",
      "color": const Color.fromARGB(255, 243, 131, 224),
    },
    {
      "name": "Brick Red",
      "color": const Color.fromARGB(255, 112, 52, 52),
    },
    {
      "name": "Indigo",
      "color": const Color.fromARGB(255, 165, 7, 38),
    },
    {
      "name": "Emerald Green",
      "color": const Color.fromARGB(255, 39, 174, 96),
    },
    {
      "name": "Sunset Orange",
      "color": const Color.fromARGB(255, 230, 126, 34),
    },
    {
      "name": "Royal Purple",
      "color": const Color.fromARGB(255, 142, 68, 173),
    },
    {
      "name": "Midnight Blue",
      "color": const Color.fromARGB(255, 44, 62, 80),
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(3),
      child: Container(
        height: 170,
        decoration: BoxDecoration(
          color: Colors.grey.shade100,
          border: Border.all(
            width: 1,
            color: Colors.black38,
          ),
        ),
        padding: const EdgeInsets.only(
          left: 10,
          right: 10,
          top: 4,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(
                  Icons.format_color_fill,
                  size: 18,
                ),
                SizedBox(
                  width: 5,
                ),
                Text(
                  'Primary Colors',
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Expanded(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  return GridView.builder(
                    itemCount: colors.length,

                    // Allows scrolling only inside container
                    physics: const BouncingScrollPhysics(),

                    gridDelegate:
                        const SliverGridDelegateWithMaxCrossAxisExtent(
                      // Automatically adjusts columns according to width
                      maxCrossAxisExtent: 130,

                      mainAxisSpacing: 8,
                      crossAxisSpacing: 8,

                      childAspectRatio: 2,
                    ),

                    itemBuilder: (context, index) {
                      final item = colors[index];

                      final isSelected = selectedIndex == index;

                      return InkWell(
                        onTap: () {
                          setState(() {
                            selectedIndex = index;
                          });

                          // Send selected color to parent
                          widget.selectedColor(item["color"]);
                        },
                        child: Stack(
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                color: item["color"],
                                borderRadius: BorderRadius.circular(3),
                                border: Border.all(
                                  color: isSelected
                                      ? Colors.white
                                      : Colors.black12,
                                  width: isSelected ? 3 : 1,
                                ),
                              ),
                              child: Center(
                                child: Text(
                                  item["name"],
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                            ),
                            if (isSelected)
                              const Positioned(
                                right: 3,
                                top: 3,
                                child: CircleAvatar(
                                  radius: 7,
                                  backgroundColor: Colors.black54,
                                  child: Icon(
                                    Icons.check,
                                    size: 10,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
