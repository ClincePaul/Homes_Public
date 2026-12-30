
// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:path_provider/path_provider.dart';
// import 'package:url_launcher/url_launcher.dart';

// class HtmlView extends StatefulWidget {
//   final String htmlReportData;

//   const HtmlView({
//     super.key,
//     required this.htmlReportData,
//   });

//   @override
//   State<HtmlView> createState() => _HtmlViewState();
// }

// class _HtmlViewState extends State<HtmlView> {
//   String? _filePath;
//   bool _loading = true;

//   @override
//   void initState() {
//     super.initState();
//     _prepareAndOpen();
//   }

//   /// 1. Save HTML locally
//   Future<void> _prepareAndOpen() async {
//     try {
//       final dir = await getTemporaryDirectory();
//       final file = File('${dir.path}/report.html');

//       await file.writeAsString(
//         widget.htmlReportData,
//         flush: true,
//       );

//       _filePath = file.path;

//       if (Platform.isWindows) {
//         _openInEdgeAppMode(_filePath!);
//       } else {
//         _openInWebViewOrBrowser(_filePath!);
//       }

//       if (mounted) {
//         setState(() {
//           _loading = false;
//         });
//       }
//     } catch (e) {
//       debugPrint("Error preparing HTML: $e");
//     }
//   }

// Future<void> _openInEdgeAppMode(String path) async {
//   final fileUri = Uri.file(path).toString();

//   final possiblePaths = [
//     r'C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe',
//     r'C:\Program Files\Microsoft\Edge\Application\msedge.exe',
//   ];

//   String? edgePath;

//   for (final p in possiblePaths) {
//     if (File(p).existsSync()) {
//       edgePath = p;
//       break;
//     }
//   }

//   if (edgePath != null) {
//     // ✅ Edge available → best UX
//     await Process.run(edgePath, [
//       '--app=$fileUri',
//       '--start-maximized',
//     ]);
//   } else {
//     // ⚠️ fallback → try system handler
//     await launchUrl(
//       Uri.file(path),
//       mode: LaunchMode.platformDefault,
//     );
//   }
// }
//   Future<void> _openInWebViewOrBrowser(String path) async {
//     final uri = Uri.file(path);

//     await launchUrl(
//       uri,
//       mode: LaunchMode.externalApplication,
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Center(
//         child: _loading
//             ? Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: const [
//                   CircularProgressIndicator(),
//                   SizedBox(height: 12),
//                   Text("Opening report..."),
//                 ],
//               )
//             : const Text(
//                 "Report opened in Edge window",
//                 style: TextStyle(fontSize: 16),
//               ),
//       ),
//     );
//   }
// }
//above code opens external browser and shows thsi report 

//below code is for opening the report in webview2 but will not works ok
// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:path_provider/path_provider.dart';
// import 'package:url_launcher/url_launcher.dart';
// import 'package:webview_windows/webview_windows.dart';

// class HtmlView extends StatefulWidget {
//   final String htmlReportData;

//   const HtmlView({super.key, required this.htmlReportData});

//   @override
//   State<HtmlView> createState() => _HtmlViewState();
// }

// class _HtmlViewState extends State<HtmlView> {
//   final WebviewController _controller = WebviewController();

//   String? _filePath;
//   bool _loading = true;
//   bool _webviewReady = false;

//   @override
//   void initState() {
//     super.initState();
//     _init();
//   }


// Future<void> _init() async {
//     try {
//       final dir = await getTemporaryDirectory();
//       final file = File('${dir.path}/report.html');

//       await file.writeAsString(widget.htmlReportData, flush: true);
//       _filePath = file.path;

//       if (Platform.isWindows) {
//         try {
//           await _controller.initialize();
//           await _controller.loadUrl(Uri.file(_filePath!).toString());

//           setState(() {
//             _webviewReady = true;
//             _loading = false;
//           });
//         } catch (e) {
//           debugPrint("WebView2 failed → fallback: $e");
//           await _openEdgeFallback(_filePath!);
//         }
//       } else {
//         await launchUrl(Uri.file(_filePath!),
//             mode: LaunchMode.externalApplication);
//         setState(() => _loading = false);
//       }
//     } catch (e) {
//       debugPrint("Init error: $e");
//     }
//   }

//   /// 🔥 SAFE FALLBACK (no WebView2 required)
//   Future<void> _openEdgeFallback(String path) async {
//     final uri = Uri.file(path).toString();
//     final edgePaths = [
//       r'C:\Program Files\Microsoft\Edge\Application\msedge.exe',
//       r'C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe',
//     ];
//     for (final p in edgePaths) {
//       if (File(p).existsSync()) {
//         await Process.run(p, ['--app=$uri', '--start-maximized']);
//         break;
//       }
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     if (_loading) {
//       return const Center(child: CircularProgressIndicator());
//     }

//     if (Platform.isWindows && _webviewReady) {
//       return SizedBox.expand(child: Webview(_controller));
//     }

//     return const Center(
//       child: Text("Report opened externally (fallback mode)"),
//     );
//   }
// }


//dummy tst

// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:path_provider/path_provider.dart';
// import 'package:webview_windows/webview_windows.dart';
// import 'package:url_launcher/url_launcher.dart';

// class HtmlView extends StatefulWidget {
//   final String htmlReportData;

//   const HtmlView({super.key, required this.htmlReportData});

//   @override
//   State<HtmlView> createState() => _HtmlViewState();
// }

// class _HtmlViewState extends State<HtmlView> {
//   final WebviewController _controller = WebviewController();

//   String? _filePath;
//   bool _loading = true;
//   bool _webviewReady = false;

//   @override
//   void initState() {
//     super.initState();
//     _init();
//   }

//   Future<void> _init() async {
//     try {
//       // -------------------------
//       // 1. SAVE HTML FILE
//       // -------------------------
//       final dir = await getTemporaryDirectory();
//       final file = File('${dir.path}/report.html');
//       await file.writeAsString(widget.htmlReportData, flush: true);
//       _filePath = file.path;
//       if (_filePath == null) {
//         throw Exception("File path is null");
//       }
//       // -------------------------
//       // 2. WINDOWS ONLY → TRY WEBVIEW2
//       // -------------------------
//       if (Platform.isWindows) {
//         try {
//           await _controller.initialize();
//           await _controller.loadUrl(Uri.file(_filePath!).toString());
//           setState(() {
//             _webviewReady = true;
//             _loading = false;
//           });
//           return;
//         } catch (e) {
//           debugPrint("WebView2 failed → fallback: $e");
//         }
//       }
//       // -------------------------
//       // 3. FALLBACK (EXTERNAL BROWSER)
//       // -------------------------
//       await _openInDefaultHandler(_filePath!);
//       setState(() {
//         _loading = false;
//         _webviewReady = false;
//       });
//     } catch (e) {
//       debugPrint("Init error: $e");
//       setState(() {
//         _loading = false;
//         _webviewReady = false;
//       });
//     }
//   }

//   // -------------------------
//   // EXTERNAL FALLBACK HANDLER
//   // -------------------------
//   Future<void> _openInDefaultHandler(String path) async {
//     final uri = Uri.file(path);
//     try {
//       await launchUrl(uri, mode: LaunchMode.externalApplication);
//     } catch (e) {
//       debugPrint("External open failed: $e");
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     if (_loading) {
//       return const Center(child: CircularProgressIndicator());
//     }

//     if (Platform.isWindows && _webviewReady) {
//       return SizedBox.expand(
//         child: Webview(_controller),
//       );
//     }

//     return const Center(
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Icon(Icons.open_in_new, size: 40),
//           SizedBox(height: 10),
//           Text("Report opened externally"),
//         ],
//       ),
//     );
//   }
// }