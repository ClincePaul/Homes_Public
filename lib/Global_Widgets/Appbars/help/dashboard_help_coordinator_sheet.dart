import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/Appbars/help/dashboard_help_main_topics.dart';
import 'package:homes/Global_Widgets/Appbars/help/dashboard_help_topics_overview.dart';
import 'package:homes/Global_Widgets/CustomBottomsheet.dart';
import 'package:homes/Global_Widgets/Nodata_image_showing_widget.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/Models/help/help_contents_model.dart';
import 'package:homes/constants/assets_image_constants.dart';

void showHelpContentsBottomSheet({
  required BuildContext context,
  required HelpContentsModel? helpData,
  required LoginModel user,
}) {
  if (helpData == null) return;

  final options = helpData.data.data;

  dynamic selectedOption = options.length == 1 ? options.first : null;

  CustomBottomSheet.show(
    context: context,
    headerText: "Help Center",
    height: MediaQuery.of(context).size.height *0.92,
    headerIcon: Icons.help_outline,
    builder: (context, scrollController) {
      return StatefulBuilder(
        builder: (context, setState) {
          if (options.isEmpty) {
            return Center(
              child: shownodataimageandmessage(
                context,
                CommonImages.nomessagefound,
                120,
                170,
                'No help content found.',
                false,
                '',
                Colors.grey,
              ),
            );
          }
          if (selectedOption != null) {
            return HelpContents(
              user: user,
              option: selectedOption,
              showBackButton: options.length > 1,
              onBack: options.length > 1
                  ? () {
                      setState(() {
                        selectedOption = null;
                      });
                    }
                  : null,
            );
          }
          return HelpAllTopicsList(
            options: options,
            onOptionTap: (option) {
              setState(() {
                selectedOption = option;
              });
            },
          );
        },
      );
    },
  );
}
