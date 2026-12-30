import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:homes/Global_Widgets/CustomBottomsheet.dart';
import 'package:homes/Global_Widgets/Selection_Containers_insidelist.dart';
import 'package:homes/View/AdvanceSearch_Folder/Advance_Search/Operators.dart';

void showDropdownMenu(
    {required BuildContext context,
    required String searchType,
    required Function(Map<String, dynamic> item) onOperatorSelected}) {
  List<Map<String, dynamic>> dropdownItems = getDropdownItems(searchType);
  CustomBottomSheet.show(
    context: context,
    backgroundColor: Colors.white,
    headerText: "Choose Operator",
    headerIcon: FontAwesomeIcons.userTie,
    builder: (context, scrollController) {
      return Column(
        children: [
          Divider(
            thickness: 1,
            color: Colors.blueGrey.shade200,
          ),
          Expanded(
            child: ListView.builder(
              controller: scrollController,
              itemCount: dropdownItems.length,
              itemBuilder: (BuildContext context, int itemIndex) {
                final item = dropdownItems[itemIndex];
                final label = item['label'];
                final icon = item['icon'];

                return InkWell(
                  onTap: () {
                    onOperatorSelected(item);

                    Navigator.pop(context);
                  },
                  child: selectioncontainer(
                      context, label, icon, null, null, null),
                );
              },
            ),
          ),
        ],
      );
    },
  );
}
