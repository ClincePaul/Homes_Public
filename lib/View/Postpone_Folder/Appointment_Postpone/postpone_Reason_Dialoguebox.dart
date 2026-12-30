import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/Buttons/Custom_Button.dart';
import 'package:homes/Global_Widgets/Custom_TextFields/Custom_Textfield.dart';
import 'package:homes/Global_Widgets/Dialogue_Boxes/Big_Dialoguebox.dart';
import 'package:homes/Models/Postpone/Postpone_Table_Model.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:provider/provider.dart';

void postponeReasonDialoue(
    BuildContext context,
    List<TextEditingController> individualReasonController,
    List<PostponeTokenTableModel> tokens) {
  final TextEditingController globalReasonController = TextEditingController();
  final FocusNode globalReasonfocusNode = FocusNode();

  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (context) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        globalReasonfocusNode.requestFocus();
      });
      return SlideUpDialog(
        width: 420,
        height: 200,
        children: [
          const Padding(
            padding: EdgeInsets.only(left: 15, right: 15, top: 10),
            child: Align(
              alignment: Alignment.topLeft,
              child: Text(
                "Enter Reason",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
              ),
            ),
          ),
          const SizedBox(height: 4),
          Padding(
            padding:
                const EdgeInsets.only(left: 12, right: 12, bottom: 5, top: 4),
            child: SizedBox(
              width: 400,
              height: 100,
              child: CustomTextField(
                focusNode: globalReasonfocusNode,
                controller: globalReasonController, // <-- attach the controller
                label: 'Reason (applied to all patients)',
                maxLines: 5,
                prefixIcon: Icons.message,
                onSubmitted: (_) {
                  if (globalReasonController.text.isNotEmpty) {
                    for (int i = 0;
                        i < individualReasonController.length;
                        i++) {
                      individualReasonController[i].text =
                          globalReasonController.text; // <-- update text
                    }
                    globalReasonController.text = '';
                    Navigator.of(context).pop(); // close the dialog
                  } else {
                    Navigator.of(context).pop();
                  }
                },
              ),
            ),
          ),
          const SizedBox(height: 4),
          Padding(
            padding: const EdgeInsets.only(left: 12, right: 12),
            child: CustomButton(
              onPressed: () {
                if (globalReasonController.text.isNotEmpty) {
                  for (int i = 0; i < individualReasonController.length; i++) {
                    individualReasonController[i].text =
                        globalReasonController.text; // <-- update text
                  }
                  globalReasonController.text = '';
                  Navigator.of(context).pop(); // close the dialog
                } else {
                  Navigator.of(context).pop();
                }
              },
              text: 'Apply',
              icon: Icons.save,
              backgroundColor:
                  Provider.of<ColorNotifier>(context).selectedColor,
            ),
          )
        ],
      );
    },
  );
}
