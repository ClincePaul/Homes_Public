import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/Appbars/color_theme/panel_one_left_box.dart';
import 'package:homes/Global_Widgets/Appbars/color_theme/panel_one_right_container.dart';
import 'package:homes/Global_Widgets/Appbars/color_theme/primary_colors.dart';
import 'package:homes/Global_Widgets/Buttons/Custom_Button.dart';
import 'package:homes/Global_Widgets/CustomBottomsheet.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:provider/provider.dart';

void showcolorthemeList(BuildContext context) {
  Color selectedColor =
      Provider.of<ColorNotifier>(context, listen: false).selectedColor;
  Color customizedColor = selectedColor;
  CustomBottomSheet.show(
    context: context,
    headerText: "Color Theme",
    backgroundColor: Colors.grey.shade50,
    headerIcon: Icons.palette,
    headerIconColor: Colors.black,
    builder: (context, scrollController) {
      return StatefulBuilder(
        builder: (context, setState) {
          return Column(
            children: [
              Container(
                decoration: BoxDecoration(
                  border: Border.all(
                    width: 1,
                    color: Colors.black12,
                  ),
                ),
                child: Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: PanelOneLeftBox(
                        selectedColor: (color) {
                          setState(() {
                            selectedColor = color;
                            customizedColor = color;
                          });
                        },
                      ),
                    ),
                    PanelOneRightContainer(
                      selectedColor: selectedColor,
                      onColorChanged: (color) {
                        setState(() {
                          customizedColor = color;
                        });
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 15),
              PrimaryColors(
                selectedColor: (color) {
                  setState(() {
                    selectedColor = color;
                    customizedColor = color;
                  });
                },
              ),
              const Spacer(),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: CustomButton(
                  text: 'Apply',
                  icon: Icons.check,
                  backgroundColor:
                      Provider.of<ColorNotifier>(context).selectedColor,
                  height: 35,
                  onPressed: () {
                    context.read<ColorNotifier>().setSelectedColor(
                          context.read<ColorNotifier>().selectedIndex,
                          customizedColor,
                        );
                    Navigator.pop(context);
                  },
                ),
              ),
            ],
          );
        },
      );
    },
  );
}
