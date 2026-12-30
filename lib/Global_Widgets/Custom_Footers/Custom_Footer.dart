import 'package:flutter/material.dart';

import 'package:homes/Models/Login_Screen_Model.dart';

import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:homes/constants/color_consts.dart';
import 'package:homes/utils/icon_helper/mdi_lookup.dart';
import 'package:homes/utils/platform_checker/platform_utils.dart';
import 'package:flutter_material_design_icons/flutter_material_design_icons.dart';
import 'package:provider/provider.dart';

class CustomFooter extends StatefulWidget {
  final List<optionsavailabless> availableOptions;
  final List<realavailableoptiondetails> availableRights;
  final LoginModel user;
  final String currentType;
  //final Function(int)? onOptionSelected;
  final void Function(int optionType)? onOptionSelected;
  final bool showRights;
  final VoidCallback? loadAvailableRightsCallback;
  final void Function(String, String, BuildContext)? onAvailableRightSelected;

  const CustomFooter({
    super.key,
    required this.availableOptions,
    required this.availableRights,
    required this.user,
    required this.currentType,
    this.onOptionSelected,
    this.showRights = false,
    this.loadAvailableRightsCallback,
    this.onAvailableRightSelected,
  });

  @override
  _CustomFooterState createState() => _CustomFooterState();
}

class _CustomFooterState extends State<CustomFooter> {
  final GlobalKey _moreKey = GlobalKey();
  int _selectedIndex = 0;
  OverlayEntry? _overlayEntry;

  List<realavailableoptiondetails> visibleRights = [];
  List<optionsavailabless> visiableavailableoptions = [];
  @override
  Widget build(BuildContext context) {
    _selectedIndex = _getSelectedIndex();
    final bool showRights = widget.showRights;
    final double screenWidth = MediaQuery.of(context).size.width;

    // Filter visible rights only once

    visibleRights =
        widget.availableRights.where((item) => item.visible).toList();

    visiableavailableoptions =
        widget.availableOptions.where((item) => item.visibility).toList();

    int iconcount = screenWidth > 700
        ? 6
        : (screenWidth >= 600 && screenWidth <= 700)
            ? 4
            : 3;

    int rightsIconCount = screenWidth > 700
        ? 6
        : (screenWidth >= 600 && screenWidth <= 700)
            ? 5
            : 4;
    return SafeArea(
      top: false,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 5),
        decoration: BoxDecoration(
          color: Colors.grey.shade200,
          border: Border(
            top: BorderSide(
              color: Colors.blueGrey.shade200,
              width: 1,
            ),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            ...showRights
                ? _buildRightsIcons(visibleRights, screenWidth, rightsIconCount)
                : _buildFooterIcons(
                    visiableavailableoptions, screenWidth, iconcount),
            if (showRights
                ? visibleRights.length > rightsIconCount
                : visiableavailableoptions.length > iconcount)
              _buildMoreIcon(iconcount, rightsIconCount),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildFooterIcons(List<optionsavailabless> itemsToDisplay,
      double screenwidth, int iconcount) {
    List<Widget> icons = [];
    for (int i = 0; i < iconcount && i < itemsToDisplay.length; i++) {
      final item = itemsToDisplay[i];

      icons.add(
        IconButton(
          onPressed: () {
            setState(() {
              _selectedIndex = i;
            });

            //widget.onOptionSelected?.call(i);
            widget.onOptionSelected?.call(item.type);
          },
          icon: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Icon(
              //   MdiIcons.fromString(
              //     item.icon?.isNotEmpty == true ? item.icon! : "check-circle",
              //   ),
              //   size: 23,
              //   color: getItemColor(item, context),
              // ),
              Icon(
                mdiFromString(
                  item.icon?.isNotEmpty == true ? item.icon! : "check-circle",
                ),
                size: 23,
                color: getItemColor(item, context),
              ),
              const SizedBox(height: 3),
              Text(
                item.name,
                overflow: TextOverflow.fade,
                style: TextStyle(
                  color: getItemColor(item, context),
                  fontWeight: FontWeight.bold,
                  fontSize: (PlatformUtils.isComputer()) ? 8 : 8,
                ),
              ),
            ],
          ),
        ),
      );
    }

    return icons;
  }

  List<Widget> _buildRightsIcons(List<realavailableoptiondetails> rights,
      double screenwidth, int rightIconCount) {
    List<Widget> icons = [];

    final visibleItems = rights.where((item) => item.visible).toList();

    for (int i = 0; i < rightIconCount && i < visibleItems.length; i++) {
      final item = visibleItems[i];

      icons.add(
        IconButton(
          onPressed: () {
            setState(() {
              _selectedIndex = i;
            });

            if (widget.onAvailableRightSelected != null) {
              widget.onAvailableRightSelected!(
                item.availablerights ?? "",
                item.rightstype ?? "",
                context,
              );
            }
          },
          icon: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Icon(
              //   MdiIcons.fromString(
              //     item.icon?.isNotEmpty == true ? item.icon! : "check-circle",
              //   ),
              //   size: 24,
              //   color: getItemColor(item, context),
              // ),
              Icon(
                mdiFromString(
                  item.icon?.isNotEmpty == true ? item.icon! : "check-circle",
                ),
                size: 24,
                color: getItemColor(item, context),
              ),
              const SizedBox(height: 3),
              Text(
                item.availablerights ?? '',
                style: TextStyle(
                  color: getItemColor(item, context),
                  fontWeight: FontWeight.bold,
                  fontSize: (PlatformUtils.isComputer()) ? 10 : 8,
                ),
              ),
            ],
          ),
        ),
      );
    }

    return icons;
  }

  Color getItemColor(dynamic item, BuildContext context) {
    const defaultColor = Color.fromARGB(255, 19, 101, 139);
    // Provider.of<ColorNotifier>(context, listen: false).selectedColor;

    if (item is optionsavailabless &&
        (item.color?.trim().isNotEmpty ?? false)) {
      return ColorConstants().hexToColor(item.color!, context);
    }

    return defaultColor;
  }

  Widget _buildMoreIcon(int iconcount, int rightcount) {
    return GestureDetector(
      key: _moreKey,
      onTap: () {
        _showMoreOptionsBox(iconcount, rightcount);
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.menu,
            size: 23,
            color: Provider.of<ColorNotifier>(context).selectedColor,
          ),
          const SizedBox(height: 3),
          Text(
            'More',
            style: TextStyle(
              color: Provider.of<ColorNotifier>(context).selectedColor,
              fontWeight: FontWeight.bold,
              fontSize: 9,
            ),
          ),
        ],
      ),
    );
  }

  void _showMoreOptionsBox(int iconcount, int rightcount) {
    if (_overlayEntry != null) return;

    int displayIconsCount = widget.showRights ? rightcount : iconcount;
//List<dynamic> itemsToDisplay = widget.showRights ? widget.availableRights : widget.availableOptions;
    List<dynamic> itemsToDisplay =
        widget.showRights ? visibleRights : visiableavailableoptions;
    List<dynamic> moreItems =
        itemsToDisplay.sublist(displayIconsCount); //here is the chnaged place

    _overlayEntry = OverlayEntry(
      builder: (context) => GestureDetector(
        behavior: HitTestBehavior.translucent,
        onTap: _removeOverlay,
        child: Stack(
          children: [
            Positioned(
              bottom: MediaQuery.of(context).padding.bottom +
                  60, // Lifted above the footer
              left: 0,
              right: 0, // Stretch across the width of the screen
              child: Material(
                color: Colors.transparent,
                child: Align(
                  alignment: Alignment.centerRight, // Align to the right
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      mainAxisSize: MainAxisSize
                          .min, // Ensures the row only takes as much space as needed
                      children: List.generate(moreItems.length, (index) {
                        int actualIndex = index + 4;
                        var item = moreItems[index];
                        return GestureDetector(
                          onTap: () {
                            // widget.onOptionSelected!(actualIndex);
                            widget.onOptionSelected?.call(item.type);
                            if (widget.showRights &&
                                widget.onAvailableRightSelected != null) {
                              String selectedRight = item.availablerights;
                              String rightstype = item.rightstype;
                              widget.onAvailableRightSelected!(
                                  selectedRight, rightstype, context);
                            }

                            setState(() {
                              _selectedIndex = actualIndex;
                            });
                            _removeOverlay();
                          },
                          child: Container(
                            margin: const EdgeInsets.symmetric(
                                horizontal: 4, vertical: 4),
                            padding: const EdgeInsets.symmetric(
                                vertical: 3, horizontal: 6),
                            decoration: BoxDecoration(
                                color: ColorConstants.dialogueboxcolor,
                                borderRadius: BorderRadius.circular(2),
                                border: Border.all(
                                    width: 0.5, color: Colors.grey.shade200)),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  mdiFromString(
                                    item.icon?.isNotEmpty ?? false
                                        ? item.icon
                                        : "check-circle",
                                  ),
                                  size: (PlatformUtils.isComputer()) ? 23 : 21,
                                  //color: Provider.of<ColorNotifier>(context, listen: false).selectedColor,
                                  color:
                                      (item.color?.trim().isNotEmpty ?? false)
                                          ? ColorConstants()
                                              .hexToColor(item.color!, context)
                                          : Provider.of<ColorNotifier>(context)
                                              .selectedColor,
                                ),
                                const SizedBox(height: 3),
                                Text(
                                  widget.showRights
                                      ? item.availablerights
                                      : item.name,
                                  style: TextStyle(
                                    fontSize: 9,
                                    fontWeight: FontWeight.bold,
                                    // color: Provider.of<ColorNotifier>(context, listen: false).selectedColor,
                                    color: (item.color?.trim().isNotEmpty ??
                                            false)
                                        ? ColorConstants()
                                            .hexToColor(item.color!, context)
                                        : Provider.of<ColorNotifier>(context)
                                            .selectedColor,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );

    Overlay.of(context).insert(_overlayEntry!);
  }

  void _removeOverlay() {
    _overlayEntry?.remove();
    _overlayEntry = null;
  }

  int _getSelectedIndex() {
    List<dynamic> itemsToDisplay =
        widget.showRights ? widget.availableRights : widget.availableOptions;

    for (int i = 0; i < itemsToDisplay.length; i++) {
      if (itemsToDisplay[i] is realavailableoptions &&
          itemsToDisplay[i].type == widget.currentType) {
        return i;
      }
    }
    return 0;
  }
}
