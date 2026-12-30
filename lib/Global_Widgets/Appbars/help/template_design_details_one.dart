import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/Appbars/help/dashboard_help_audio_video_img.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/Models/help/help_contents_model.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:flutter_material_design_icons/flutter_material_design_icons.dart';
import 'package:provider/provider.dart';

class TemplateDesignDetailsOne extends StatefulWidget {
  final List<HelpDetail> details;
  final LoginModel user;

  const TemplateDesignDetailsOne({
    super.key,
    required this.details,
    required this.user,
  });

  @override
  State<TemplateDesignDetailsOne> createState() =>
      _TemplateDesignDetailsOneState();
}

class _TemplateDesignDetailsOneState extends State<TemplateDesignDetailsOne> {
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: widget.details.length,
      itemBuilder: (context, index) {
        final detail = widget.details[index];

        return Container(
          margin: const EdgeInsets.only(bottom: 12, left: 6, right: 6, top: 12),
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(0),
            border: Border.all(
              color: Colors.black26,
              width: 1,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 2,
                      vertical: 1,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.blue.shade50,
                      borderRadius: BorderRadius.circular(2),
                    ),
                    child: Icon(
                      MdiIcons.handPointingRight,
                      size: 15,
                      color: Provider.of<ColorNotifier>(context, listen: false)
                          .selectedColor,
                    ),
                  ),
                  const SizedBox(
                    width: 4,
                  ),
                  Expanded(
                    child: Text(
                      detail.helpdescriptionsummary,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 2),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 5,
                        vertical: 1,
                      ),
                      decoration: BoxDecoration(
                          color: Colors.purple.shade50,
                          borderRadius: BorderRadius.circular(2),
                          border: Border.all(width: 1, color: Colors.black26)),
                      child: Text(
                        "${index + 1}",
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 3,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.blue.shade50,
                      borderRadius: BorderRadius.circular(2),
                    ),
                    child: Icon(
                      Icons.message,
                      size: 14,
                      color: Provider.of<ColorNotifier>(context, listen: false)
                          .selectedColor,
                    ),
                  ),
                  const SizedBox(
                    width: 4,
                  ),
                  Expanded(
                    child: Text(
                      detail.helpdescription,
                      style: TextStyle(
                        fontSize: 11.5,
                        color: Colors.grey.shade800,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
              if (detail.helpimage.isNotEmpty ||
                  detail.helpvideo.isNotEmpty ||
                  detail.helpaudio.isNotEmpty) ...[
                const SizedBox(height: 12),
               
                DashboardHelpAudioVideoImg(
                  detail: detail,
                  user: widget.user,
                )
              ],
            ],
          ),
        );
      },
    );
  }
}
