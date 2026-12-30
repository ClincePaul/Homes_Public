// import 'dart:io' show Platform;
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';

// typedef BackNavigationBuilder = Widget Function();

// class GlobalBackHandler {
//   static void performBackAction({
//     required BuildContext context,
//     BackNavigationBuilder? targetScreen,
//   }) {
//     if (targetScreen != null) {
//       Navigator.pushReplacement(
//         context,
//         MaterialPageRoute(builder: (_) => targetScreen()),
//       );
//     } else {
//       if (Navigator.of(context).canPop()) {
//         Navigator.of(context).pop();
//       }
//     }
//   }

//   /// Desktop-only ESC listener wrapper
//   static Widget desktopBackWrapper({
//     required Widget child,
//     required BuildContext context,
//     BackNavigationBuilder? targetScreen,
//   }) {
//     final isDesktop =
//         Platform.isWindows || Platform.isLinux || Platform.isMacOS;

//     if (!isDesktop) return child;

//     return Shortcuts(
//       shortcuts:{
//         LogicalKeySet(LogicalKeyboardKey.escape): const ActivateIntent(),
//       },
//       child: Actions(
//         actions: {
//           ActivateIntent: CallbackAction<ActivateIntent>(
//             onInvoke: (_) {
//               performBackAction(
//                 context: context,
//                 targetScreen: targetScreen,
//               );
//               return null;
//             },
//           ),
//         },
//         child: child,
//       ),
//     );
//   }
// }





// import 'dart:io' show Platform;
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';

// typedef BackCallback = void Function();

// class GlobalBackHandler {
//   /// Desktop-only ESC listener wrapper
//   static Widget desktopBackWrapper({
//     required Widget child,
//     required BuildContext context,
//     required BackCallback onBackPressed,
//     required bool isDialogOpen, // Flag to ignore ESC when dialog open
//   }) {
//     final isDesktop =
//         Platform.isWindows || Platform.isLinux || Platform.isMacOS;

//     if (!isDesktop) return child;

//     return Shortcuts(
//       shortcuts: {
//         LogicalKeySet(LogicalKeyboardKey.escape): const ActivateIntent(),
//       },
//       child: Actions(
//         actions: {
//           ActivateIntent: CallbackAction<ActivateIntent>(
//             onInvoke: (_) {
//               if (!isDialogOpen) {
//                 onBackPressed();
//               }
//               return null;
//             },
//           ),
//         },
//         child: Focus(
//           autofocus: true,
//           child: child,
//         ),
//       ),
//     );
//   }

//   /// Optional helper to navigate back / push a target screen
//   static void performBackAction({
//     required BuildContext context,
//     Widget? targetScreen,
//   }) {
//     if (targetScreen != null) {
//       Navigator.pushReplacement(
//         context,
//         MaterialPageRoute(builder: (_) => targetScreen),
//       );
//     } else {
//       if (Navigator.of(context).canPop()) {
//         Navigator.of(context).pop();
//       }
//     }
//   }
// }



import 'dart:io' show Platform;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

typedef BackCallback = void Function();

class GlobalBackHandler {
  /// Desktop-only ESC listener wrapper (global listener)
  /// Works even when TextField or other widgets have focus
  static Widget desktopBackWrapper({
    required Widget child,
    required BuildContext context,
    required BackCallback onBackPressed,
    required bool isDialogOpen,
  }) {
    if (!(Platform.isWindows || Platform.isLinux || Platform.isMacOS)) {
      return child;
    }

    // Only attach the global listener once per widget tree
    return _GlobalKeyListenerWrapper(
      child: child,
      onBackPressed: onBackPressed,
      isDialogOpen: isDialogOpen,
    );
  }

  /// Optional helper to navigate back / push a target screen
  static void performBackAction({
    required BuildContext context,
    Widget? targetScreen,
  }) {
    if (targetScreen != null) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => targetScreen),
      );
    } else {
      if (Navigator.of(context).canPop()) {
        Navigator.of(context).pop();
      }
    }
  }
}

/// Internal widget to attach RawKeyboard global listener
class _GlobalKeyListenerWrapper extends StatefulWidget {
  final Widget child;
  final BackCallback onBackPressed;
  final bool isDialogOpen;

  const _GlobalKeyListenerWrapper({
    Key? key,
    required this.child,
    required this.onBackPressed,
    required this.isDialogOpen,
  }) : super(key: key);

  @override
  State<_GlobalKeyListenerWrapper> createState() =>
      _GlobalKeyListenerWrapperState();
}

class _GlobalKeyListenerWrapperState extends State<_GlobalKeyListenerWrapper> {
  @override
  void initState() {
    super.initState();
    // Attach global keyboard listener
    RawKeyboard.instance.addListener(_handleKey);
  }

  void _handleKey(RawKeyEvent event) {
    if (event is RawKeyDownEvent &&
        event.logicalKey == LogicalKeyboardKey.escape) {
      if (!widget.isDialogOpen) {
        widget.onBackPressed();
      }
    }
  }

  @override
  void dispose() {
    RawKeyboard.instance.removeListener(_handleKey);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return widget.child;
  }
}
