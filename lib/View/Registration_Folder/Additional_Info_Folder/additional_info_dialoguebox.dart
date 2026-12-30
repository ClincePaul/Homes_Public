import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/Dialogue_Boxes/Big_Dialoguebox.dart';
import 'package:homes/Global_Widgets/Nodata_image_showing_widget.dart'
    show shownodataimageandmessage;
import 'package:homes/Global_Widgets/Search_bars/Filter_SearchBar.dart';
import 'package:homes/Global_Widgets/Selection_Containers_insidelist.dart';
import 'package:homes/Global_Widgets/keyboard_Listeners/escape_listener.dart';
import 'package:homes/constants/assets_image_constants.dart';

Future<void> showaddinfoDialogue({
  required BuildContext context,
  required List<Map<String, dynamic>> dataList,
  required IconData icon,
  required String heading,
  required Function(String displayValue, String? dataValue) selectedValues,
  required double height,
  required bool showSearchBar,
}) {
  List<Map<String, dynamic>> filtereddetailsList = List.from(dataList);

  return showDialog(
    context: context,
    barrierDismissible: true,
    builder: (context) {
      return StatefulBuilder(
        builder: (context, setState) {
          void filterSearch(String value) {
            setState(() {
              if (value.isEmpty) {
                filtereddetailsList = List.from(dataList);
              } else {
                filtereddetailsList = dataList.where((item) {
                  final name =
                      (item['displayvalue'] ?? '').toString().toLowerCase();
                  return name.contains(value.toLowerCase());
                }).toList();
              }
            });
          }

          return SlideUpDialog(
            width: 500,
            height: height,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(vertical: 9, horizontal: 5),
                child: Row(
                  children: [
                    Icon(icon, size: 16, color: Colors.blueGrey),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        heading,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
          
              // 🔹 Search Bar
              if (showSearchBar)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 3),
                  child: SearchBarWidget(
                    width: MediaQuery.of(context).size.width * 0.98,
                    hintText: "Search $heading...",
                    onTapOutside: (p0) => FocusScope.of(context).unfocus(),
                    popUpMenu: () => null,
                    needPopUp: false,
                    onChanged: filterSearch,
                  ),
                ),
          
              Expanded(
                child: filtereddetailsList.isEmpty
                    ? Center(
                        child: shownodataimageandmessage(
                            context,
                            CommonImages.nomessagefound,
                            100,
                            160,
                            'No Matching Results !!',
                            false,
                            '',
                            Colors.grey),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        itemCount: filtereddetailsList.length,
                        itemBuilder: (context, index) {
                          final item = filtereddetailsList[index];
          
                          String displayvalue = item['displayvalue'] ?? '';
                          //String datavalue = item['datavalue'] ?? '';
                          String? datavalue = item['datavalue']?.toString();
                          Color colorvalue = item.containsKey('color') &&
                                  item['color'] is Color
                              ? item['color'] as Color
                              : Colors.blueGrey.shade800;
          
                          return InkWell(
                            onTap: () {
                              selectedValues(displayvalue, datavalue);
                              Navigator.pop(context);
                            },
                            child: selectioncontainer(
                              context,
                              displayvalue.trim(),
                              icon,
                              Icons.arrow_outward,
                              null,
                              colorvalue,
                            ),
                          );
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
