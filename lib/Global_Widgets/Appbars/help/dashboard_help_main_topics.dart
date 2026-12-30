import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:homes/Global_Widgets/Search_bars/Filter_SearchBar.dart';
import 'package:homes/Models/help/help_contents_model.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:provider/provider.dart';

class HelpAllTopicsList extends StatefulWidget {
  final List options; // Replace with your actual model list
  final Function(HelpOption option) onOptionTap;

  const HelpAllTopicsList({
    super.key,
    required this.options,
    required this.onOptionTap,
  });

  @override
  State<HelpAllTopicsList> createState() => _HelpOptionsListState();
}

class _HelpOptionsListState extends State<HelpAllTopicsList> {
  final TextEditingController _searchController = TextEditingController();

  late List _filteredOptions;

  @override
  void initState() {
    super.initState();
    _filteredOptions = widget.options;
  }

  void _search(String value) {
    setState(() {
      _filteredOptions = widget.options.where((option) {
        return option.optiondetailname
            .toLowerCase()
            .contains(value.toLowerCase());
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 6, right: 6, bottom: 14),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 6, right: 6),
            child: Text(
              "Find help articles and guides for using the app.",
              style: TextStyle(
                color: Colors.grey.shade600,
                fontSize: 12,
              ),
            ),
          ),
          SearchBarWidget(
            hintText: 'Search Help Topics...',
            externalController: _searchController,
            needPopUp: false,
            popUpMenu: () async => null,
            onChanged: _search,
          ),
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                const Text(
                  "Topics :",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 11,
                  ),
                ),
                const SizedBox(width: 2),
                Text(
                  "${_filteredOptions.length}",
                  style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                      color: Color.fromARGB(255, 15, 94, 18)),
                ),
              ],
            ),
          ),
          const SizedBox(height: 6),
          Expanded(
            child: ListView.separated(
             
              itemCount: _filteredOptions.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final option = _filteredOptions[index];

                return InkWell(
                  onTap: () {
                    widget.onOptionTap(option);
                  },
                  child: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                          color: const Color.fromARGB(255, 244, 248, 252),
                          borderRadius: BorderRadius.circular(5),
                          border: Border.all(width: 1, color: Colors.black26)),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color:
                                  const Color.fromARGB(255, 225, 239, 248), // blue shade background

                              borderRadius:
                                  BorderRadius.circular(3), // square corners
                            ),
                            child: FaIcon(
                              FontAwesomeIcons.bookOpen,
                              size: 20,
                              color: Provider.of<ColorNotifier>(context,
                                      listen: false)
                                  .selectedColor,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Text(
                                      option.optiondetailname,
                                      style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 12.5),
                                    ),
                                    const Spacer(),
                                    Icon(
                                      Icons.keyboard_double_arrow_right,
                                      size: 22,
                                      color: Provider.of<ColorNotifier>(context,
                                              listen: false)
                                          .selectedColor,
                                    ),
                                  ],
                                ),
                                const SizedBox(
                                  height: 3,
                                ),
                                Text(
                                  option.remarks,
                                  overflow: TextOverflow.ellipsis,
                                  maxLines: 3,
                                  style: TextStyle(
                                      color: Colors.blueGrey.shade700,
                                      fontWeight: FontWeight.w500,
                                      fontSize: 11.5),
                                ),
                                if (option.remarks != null) ...[
                                  const SizedBox(
                                    height: 6,
                                  ),
                                  Row(
                                    children: [
                                      FaIcon(
                                        FontAwesomeIcons.userGroup,
                                        size: 11,
                                        color: Provider.of<ColorNotifier>(
                                                context,
                                                listen: false)
                                            .selectedColor,
                                      ),
                                      const SizedBox(
                                        width: 6,
                                      ),
                                      Text(
                                        option.groupname,
                                        style: const TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 11.5,
                                            color: Color.fromARGB(
                                                255, 7, 109, 11)),
                                      ),
                                    ],
                                  ),
                                ]
                              ],
                            ),
                          ),
                        ],
                      )),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
