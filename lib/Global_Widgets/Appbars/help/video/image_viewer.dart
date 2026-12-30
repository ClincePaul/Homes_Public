import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/Appbars/CommonAppbar.dart';
import 'package:homes/Global_Widgets/keyboard_listeners/escape_listener.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/constants/network_image_constants.dart';
import 'package:homes/utils/image_error_builder/img_error_builder.dart';

class HelpImageViewer extends StatefulWidget {
  final LoginModel user;
  final String imageName;

  const HelpImageViewer({
    super.key,
    required this.user,
    required this.imageName,
  });

  @override
  State<HelpImageViewer> createState() => _HelpImageViewerState();
}

class _HelpImageViewerState extends State<HelpImageViewer> {

  @override
  Widget build(BuildContext context) {

    final imageUrl =
        '${NetworkImageConstants.imageViewer}${widget.imageName}';

    return EscBackHandler(
      child: Scaffold(
        backgroundColor: Colors.black,
      
        appBar: CommonAppbar(
          user: widget.user,
          name: widget.user.data?.userdata.username ?? '',
          dept: widget.user.data?.userdata.username ?? '',
          showActions: true,
          showbaseButton: true,
          showBackButton: true,
        ),
      
        body: Center(
          child: InteractiveViewer(
            minScale: 0.5,
            maxScale: 5,
            child: Image.network(
              imageUrl,
              fit: BoxFit.contain,
              width: double.infinity,
              height: double.infinity,
              errorBuilder: ImageHelpers.errorBuilder,
            ),
          ),
        ),
      ),
    );
  }
}