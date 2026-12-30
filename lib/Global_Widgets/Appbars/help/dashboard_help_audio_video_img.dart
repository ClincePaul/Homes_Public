import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/Appbars/help/video/image_viewer.dart';
import 'package:homes/Global_Widgets/Appbars/help/video/play_audio.dart';
import 'package:homes/Global_Widgets/Appbars/help/video/play_video.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/Models/help/help_contents_model.dart';
import 'package:homes/Services/Http_Service.dart';
import 'package:homes/constants/assets_image_constants.dart';
import 'package:homes/constants/network_image_constants.dart';
import 'package:homes/utils/image_error_builder/img_error_builder.dart';

class DashboardHelpAudioVideoImg extends StatefulWidget {
  final HelpDetail detail;
  final LoginModel user;
  const DashboardHelpAudioVideoImg({
    super.key,
    required this.detail,
    required this.user,
  });

  @override
  State<DashboardHelpAudioVideoImg> createState() =>
      _DashboardHelpAudioVideoImgState();
}

class _DashboardHelpAudioVideoImgState
    extends State<DashboardHelpAudioVideoImg> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          if (widget.detail.helpimage.isNotEmpty)
            InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => HelpImageViewer(
                      user: widget.user,
                      imageName: widget.detail.helpimage,
                    ),
                  ),
                );
              },
              child: Container(
                height: 70,
                width: 120,
                margin: const EdgeInsets.only(right: 8),
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(4),
                  border: Border.all(color: Colors.purple.shade500, width: 1.3),
                ),
                child: Image.network(
                  // NetworkImageConstants.hospitalLogo,
                  '${HTTPService.emrBaseURL}/file/filedownload/patientprofile/${widget.detail.helpimage}',
                  width: 140,
                  height: 130,
                  fit: BoxFit.contain,
                  errorBuilder: ImageHelpers.errorBuilder,
                ),
              ),
            ),
          if (widget.detail.helpvideo.isNotEmpty)
            InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => DashboardHelpVideoPlayer(
                      videoUrl:
                          "${NetworkImageConstants.videoViewer}${widget.detail.helpvideo}",
                      user: widget.user,
                    ),
                  ),
                );
              },
              child: Container(
                height: 70,
                width: 120,
                margin: const EdgeInsets.only(right: 8),
                decoration: BoxDecoration(
                  color: Colors.black87,
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(color: Colors.blue.shade500, width: 1.3),
                ),
                child: const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.play_circle_fill,
                      color: Colors.white,
                      size: 32,
                    ),
                  ],
                ),
              ),
            ),
          if (widget.detail.helpaudio.isNotEmpty)
            InkWell(
              onTap: () {
                showDialog(
                  context: context,
                  barrierDismissible: true,
                  builder: (context) {
                    return CustomAudioPlayer(
                      audioUrl:
                          "${NetworkImageConstants.audioViewer}${widget.detail.helpaudio}",
                    );
                  },
                );
              },
              child: Container(
                height: 70,
                width: 120,
                margin: const EdgeInsets.only(right: 8),
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(4),
                  border: Border.all(
                    color: Colors.green.shade500,
                    width: 1.3,
                  ),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: Image.asset(
                    CommonImages.audio,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
