import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:homes/Global_Widgets/Appbars/help/dashboard_help_templates.dart';
import 'package:homes/Global_Widgets/Nodata_image_showing_widget.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/Models/help/help_contents_model.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:homes/constants/assets_image_constants.dart';
import 'package:provider/provider.dart';

class HelpContents extends StatefulWidget {
  final HelpOption option;
  final bool showBackButton;
  final VoidCallback? onBack;
  final LoginModel user;

  const HelpContents({
    super.key,
    required this.option,
    this.showBackButton = false,
    this.onBack,
    required this.user,
  });

  @override
  State<HelpContents> createState() => _HelpContentsState();
}

class _HelpContentsState extends State<HelpContents> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(0, 3, 4, 3),
          child: Row(
            children: [
              if (widget.showBackButton)
                InkWell(
                  onTap: widget.onBack,
                  child: const Padding(
                    padding: EdgeInsets.all(6),
                    child: Icon(Icons.reply),
                  ),
                ),
              if (widget.showBackButton == false)
                const SizedBox(
                  width: 6,
                ),
              Expanded(
                child: Text(
                  widget.option.optiondetailname,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(left: 8, right: 8, top: 2),
          child: Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              border: Border.all(width: 1, color: Colors.blue),
              color: const Color.fromARGB(255, 244, 248, 252),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    FaIcon(
                      FontAwesomeIcons.userGroup,
                      size: 12,
                      color: Provider.of<ColorNotifier>(context, listen: false)
                          .selectedColor,
                    ),
                    const SizedBox(
                      width: 7,
                    ),
                    Expanded(
                      child: Text(
                        widget.option.groupname,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 11.5,
                          color: Color.fromARGB(255, 7, 109, 11),
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: const Color.fromARGB(255, 244, 215, 248),
                        borderRadius: BorderRadius.circular(3),
                      ),
                      child: Text(
                        "${widget.option.templates.length} Templates",
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ],
                ),
                if (widget.option.remarks.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 2),
                        child: Icon(
                          Icons.info,
                          size: 14,
                          color:
                              Provider.of<ColorNotifier>(context, listen: false)
                                  .selectedColor,
                        ),
                      ),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          widget.option.remarks,
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.grey.shade700,
                            height: 1.4,
                          ),
                        ),
                      ),
                    ],
                  )
                ]
              ],
            ),
          ),
        ),
        if (widget.option.templates.isNotEmpty) ...[
          TemplateDesign(
            templates: widget.option.templates,
            user: widget.user,
          )
        ] else ...[
          Center(
            child: shownodataimageandmessage(
              context,
              CommonImages.nomessagefound,
              120,
              170,
              'No Templates Found.',
              false,
              '',
              Colors.grey,
            ),
          )
        ]
      ],
    );
  }
}
