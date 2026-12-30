// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';

// class EscBackHandler extends StatelessWidget {
//   final Widget child;
//   final VoidCallback? onBackPressed;

//   const EscBackHandler({
//     super.key,
//     required this.child,
//     this.onBackPressed,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Focus(
//       autofocus: true,
//       onKeyEvent: (node, event) {
//         if (event is KeyDownEvent &&
//             event.logicalKey == LogicalKeyboardKey.escape) {
//           if (onBackPressed != null) {
//             onBackPressed!();
//           } else if (Navigator.canPop(context)) {
//             Navigator.pop(context);
//           }

//           return KeyEventResult.handled;
//         }

//         return KeyEventResult.ignored;
//       },
//       child: child,
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class EscBackHandler extends StatelessWidget {
  final Widget child;
  final VoidCallback? onBackPressed;

  const EscBackHandler({
    super.key,
    required this.child,
    this.onBackPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Shortcuts(
      shortcuts: const <ShortcutActivator, Intent>{
        SingleActivator(LogicalKeyboardKey.escape): DismissIntent(),
      },
      child: Actions(
        actions: <Type, Action<Intent>>{
          DismissIntent: CallbackAction<DismissIntent>(
            onInvoke: (intent) {
              if (onBackPressed != null) {
                onBackPressed!();
              } else if (Navigator.canPop(context)) {
                Navigator.pop(context);
              }
              return null;
            },
          ),
        },
        child: Focus(
          autofocus: true,
          child: child,
        ),
      ),
    );
  }
}

class DismissIntent extends Intent {
  const DismissIntent();
}
