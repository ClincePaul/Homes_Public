import 'package:flutter/material.dart';
import 'package:homes/Controllers/BedScreen_Controllers/BedScreen_controller.dart';
import 'package:homes/Global_Widgets/Buttons/Custom_Icon_Button.dart';
import 'package:homes/Global_Widgets/Qr-Code_Scanner.dart';
import 'package:homes/Global_Widgets/Screen_header.dart';
import 'package:homes/Global_Widgets/Search_bars/Searchbar_with_button.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/View/Bed_Folder/Bed_Screen.dart';
import 'package:homes/utils/input_formaters/digit_only_formater.dart';
import 'package:flutter_material_design_icons/flutter_material_design_icons.dart';

class DueEntryHeader extends StatefulWidget {
  final LoginModel user;
  final double screenwidth;
  final TextEditingController patientIDSearchCtrl;
  final VoidCallback patientSearchPressed;
  final VoidCallback patientSearchCancelled;
  final bool bedscreenAvailable;
  final int hopapatientBlocking;
  final VoidCallback onrefreshPressed;
  const DueEntryHeader({
    super.key,
    required this.user,
    required this.screenwidth,
    required this.patientIDSearchCtrl,
    required this.patientSearchPressed,
    required this.patientSearchCancelled,
    required this.bedscreenAvailable,
    required this.hopapatientBlocking,
    required this.onrefreshPressed,
  });
  @override
  State<DueEntryHeader> createState() => _DueEntryHeaderState();
}

class _DueEntryHeaderState extends State<DueEntryHeader> {
  final FocusNode patientIDSearchFocusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    patientIDSearchFocusNode.requestFocus();
  }

  @override
  void dispose() {
    patientIDSearchFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // ScreenHeader(
        //   screenname: 'Due Entry',
        //   screennameColor: Colors.blueGrey.shade700,
        //   icon: Icons.request_quote,
        //   iconSize: 16,
        //   iconColor: Colors.blueGrey.shade700,
        // ),
        Padding(
          padding: const EdgeInsets.only(left: 6, top: 5, right: 6, bottom: 6),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              SearchBarWithButton(
                searchValue: widget.patientIDSearchCtrl, // Pass the controller
                focusNode: patientIDSearchFocusNode,
                hintText: "Patient ID...",
                // focusNode: widget.patientIdFocusNode,
                inputFormatters: [OnlyDigitsFormatter()],
                onPressed: () {
                  widget.patientSearchPressed();
                },
                // Use the callback for button press
                onSubmitted: (query) {
                  widget.patientSearchPressed();
                },
                onCancelPressed: () {
                  widget.patientSearchCancelled();
                },
              ),

              const Spacer(),

              if ((widget.hopapatientBlocking ?? 0) == 0)
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CustomIconButton(
                      onTap: () {
                        scanBarcode(context, widget.patientIDSearchCtrl);
                      },
                      icon: Icons.qr_code_scanner,
                      iconSize: widget.screenwidth < 600 ? 23 : 26,
                      buttonSize: widget.screenwidth < 600 ? 23 : 32,
                    ),
                    const SizedBox(
                      width: 8,
                    ),
                    CustomIconButton(
                      onTap: () {
                        widget.onrefreshPressed();
                      },
                      icon: MdiIcons.refreshCircle,
                      iconSize: widget.screenwidth < 600 ? 23 : 26,
                      buttonSize: widget.screenwidth < 600 ? 23 : 32,
                    ),
                    const SizedBox(
                      width: 8,
                    ),
                    if (widget.bedscreenAvailable)
                      CustomIconButton(
                        onTap: () {
                          Navigator.push(
                            context, //return navigation should chnage from bed screen
                            MaterialPageRoute(
                              builder: (context) => BedListWidget(
                                bedDataController: BedDataController(),
                                user: widget.user,
                                message: 'Due Entry',
                                neednavigation: true,
                              ),
                            ),
                          );
                        },
                        icon: Icons.hotel,
                        iconColor: Colors.black87,
                        iconSize: widget.screenwidth < 600 ? 25 : 26,
                        buttonSize: widget.screenwidth < 600 ? 23 : 32,
                      ),
                    const SizedBox(width: 3),
                  ],
                ),
              //this menu icon is used for advanced search
            ],
          ),
        ),
      ],
    );
  }
}
