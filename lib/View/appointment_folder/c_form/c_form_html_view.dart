import 'dart:io';
import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/Appbars/CommonAppbar.dart';
import 'package:homes/Global_Widgets/Buttons/floating_action_button/Common_Floatingactionbutton.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:open_file/open_file.dart';
import 'package:path_provider/path_provider.dart';
import 'package:webview_flutter/webview_flutter.dart';

class CFormHtmlViewer extends StatefulWidget {
  final String html;
  final LoginModel user;

  const CFormHtmlViewer({
    super.key,
    required this.html,
    required this.user,
  });

  @override
  State<CFormHtmlViewer> createState() => _CFormHtmlViewerState();
}

class _CFormHtmlViewerState extends State<CFormHtmlViewer> {
  late final WebViewController controller;

  bool isDownloading = false;

  @override
  void initState() {
    super.initState();

    controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageFinished: (url) {
            debugPrint('C-Form HTML loaded');
          },
          onWebResourceError: (error) {
            debugPrint(
              'WebView error: ${error.description}',
            );
          },
        ),
      )
      ..loadHtmlString(widget.html);
  }

  Future<void> downloadHtmlReport() async {
    if (isDownloading) return;

    setState(() {
      isDownloading = true;
    });

    try {
      final Directory dir = await getApplicationDocumentsDirectory();

      final String filePath = '${dir.path}/c_form_report.html';

      final File file = File(filePath);

      await file.writeAsString(
        widget.html,
        flush: true,
      );

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text(
            'C-Form downloaded',
            style: TextStyle(
              color: Colors.black,
              fontSize: 12,
            ),
          ),
          backgroundColor: const Color.fromARGB(
            255,
            240,
            247,
            252,
          ),
          action: SnackBarAction(
            textColor: const Color.fromARGB(
              255,
              13,
              109,
              16,
            ),
            label: 'VIEW',
            onPressed: () {
              OpenFile.open(filePath);
            },
          ),
        ),
      );
    } catch (e) {
      debugPrint(
        'Download error: $e',
      );

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Unable to download C-Form.',
          ),
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          isDownloading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppbar(
        user: widget.user,
        name: widget.user.data?.userdata.username ?? '',
        dept: widget.user.data?.userdata.department ?? '',
        showActions: true,
        showbaseButton: true,
        baseFunction: () {
          Navigator.pop(context);
        },
      ),
      body: WebViewWidget(
        controller: controller,
      ),
      floatingActionButton: commonFloatingActionButton(
        context: context,
        height: 42,
        width: 75,
        herotag: 'downloadCForm',
        topicon: Icons.download,
        topiconsize: 22,
        buttonname: isDownloading ? 'Saving...' : 'Download',
        SizedBoxheight_between_topicon_and_text: 0,
        buttonTextFontSize: 11,
        iconsize: 16,
        buttoncolor: const Color.fromARGB(255, 20, 92, 151),
        onPressed: isDownloading
            ? null
            : () async {
                await downloadHtmlReport();
              },
      ),
    );
  }
}
