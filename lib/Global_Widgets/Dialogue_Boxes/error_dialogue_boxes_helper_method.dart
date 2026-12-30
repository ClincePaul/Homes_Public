
import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/Buttons/Custom_Button.dart';

class showLeaveWithoutConsultingDialog {
  static Future<void> show({
    required BuildContext context,
    required String heading,
    required String message,
    String confirmButtonText = 'Yes',
    String cancelButtonText = 'No',
    required Color headerBackgroundColor,
    required Color confirmButtonColor,
    required Color cancelbuttoncolor,
    final Color? cancelButtonTextcolor,
    final Color? confirmbuttontextcolor,
    Color headingTextColor = Colors.white,
    VoidCallback? onConfirm,
    VoidCallback? onCancel,
    bool? onlyshowconfirmbutton = false,
  }) {
    return showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext dialogContext) {
        return _LeaveDialogWidget(
          heading: heading,
          message: message,
          confirmButtonText: confirmButtonText,
          cancelButtonText: cancelButtonText,
          headerBackgroundColor: headerBackgroundColor,
          cancelButtonTextcolor: cancelButtonTextcolor,
          confirmbuttontextcolor: confirmbuttontextcolor,
          confirmButtonColor: confirmButtonColor,
          cancelbuttoncolor: cancelbuttoncolor,
          headingTextColor: headingTextColor,
          onConfirm: onConfirm,
          onCancel: onCancel,
          onlyshowconfirmbutton: onlyshowconfirmbutton,
        );
      },
    );
  }
}

class _LeaveDialogWidget extends StatelessWidget {
  final String heading;
  final String message;
  final String confirmButtonText;
  final String cancelButtonText;
  final Color headerBackgroundColor;
  final Color confirmButtonColor;
  final Color cancelbuttoncolor;
  final Color? cancelButtonTextcolor;
  final Color? confirmbuttontextcolor;
  final Color headingTextColor;
  final VoidCallback? onConfirm;
  final VoidCallback? onCancel;
  final bool? onlyshowconfirmbutton;

  const _LeaveDialogWidget({
    Key? key,
    required this.heading,
    required this.message,
    this.confirmButtonText = 'Yes',
    this.cancelButtonText = 'No',
    required this.headerBackgroundColor,
    required this.confirmButtonColor,
    required this.cancelbuttoncolor,
    this.cancelButtonTextcolor,
    this.confirmbuttontextcolor,
    this.headingTextColor = Colors.white,
    this.onConfirm,
    this.onCancel,
    this.onlyshowconfirmbutton = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
      child: Container(
        width: 300,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(4),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Header with custom background color + logout icon
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: headerBackgroundColor,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(4),
                  topRight: Radius.circular(4),
                ),
              ),
              child: Row(
                children: [
                  // GestureDetector(
                  //   onTap: onCancel ?? () => Navigator.of(context).pop(false),
                  //   child: const Icon(
                  //     Icons.logout,
                  //     color: Colors.white,
                  //     size: 20,
                  //   ),
                  // ),
                  const SizedBox(width: 2),
                  Expanded(
                    child: Text(
                      heading,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: headingTextColor,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ],
              ),
            ),

            // Content with message
            Padding(
              padding: const EdgeInsets.all(20),
              child: Text(
                message,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey[700],
                ),
                textAlign: TextAlign.center,
              ),
            ),

            // Buttons
            Padding(
              padding: const EdgeInsets.only(bottom: 16, left: 16, right: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: CustomButton(
                      onPressed: () {
                        Navigator.of(context).pop(true);
                        if (onConfirm != null) onConfirm!();
                      },
                    
                      text: confirmButtonText,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(2)),
                      textColor: confirmbuttontextcolor ?? Colors.black,
                      fontWeight: FontWeight.bold,
                      backgroundColor: confirmButtonColor,
                      borderWidth: 1,
                      borderColor: Colors.blueGrey.shade100,
                    ),
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                  if (onlyshowconfirmbutton == false)
                    Expanded(
                      child: CustomButton(
                        onPressed: () {
                          Navigator.of(context).pop(false);
                          if (onCancel != null) onCancel!();
                        },
                        
                        text: cancelButtonText,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(2)),
                        textColor: cancelButtonTextcolor ?? Colors.black,
                        fontWeight: FontWeight.bold,
                        backgroundColor: cancelbuttoncolor,
                        borderWidth: 1,
                        borderColor: Colors.blueGrey.shade100,
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}





// import 'package:flutter/material.dart';
// import 'package:homes/Global_Widgets/Buttons/Custom_Button.dart';
// import 'package:flutter/services.dart';

// class showLeaveWithoutConsultingDialog {
//   static Future<void> show({
//     required BuildContext context,
//     required String heading,
//     required String message,
//     String confirmButtonText = 'Yes',
//     String cancelButtonText = 'No',
//     required Color headerBackgroundColor,
//     required Color confirmButtonColor,
//     required Color cancelbuttoncolor,
//     final Color? cancelButtonTextcolor,
//     final Color? confirmbuttontextcolor,
//     Color headingTextColor = Colors.white,
//     VoidCallback? onConfirm,
//     VoidCallback? onCancel,
//     bool? onlyshowconfirmbutton = false,
//   }) {
//     return showDialog(
//       context: context,
//       barrierDismissible: false,
//       builder: (BuildContext dialogContext) {
//         return _LeaveDialogWidget(
//           heading: heading,
//           message: message,
//           confirmButtonText: confirmButtonText,
//           cancelButtonText: cancelButtonText,
//           headerBackgroundColor: headerBackgroundColor,
//           cancelButtonTextcolor: cancelButtonTextcolor,
//           confirmbuttontextcolor: confirmbuttontextcolor,
//           confirmButtonColor: confirmButtonColor,
//           cancelbuttoncolor: cancelbuttoncolor,
//           headingTextColor: headingTextColor,
//           onConfirm: onConfirm,
//           onCancel: onCancel,
//           onlyshowconfirmbutton: onlyshowconfirmbutton,
//         );
//       },
//     );
//   }
// }

// class _LeaveDialogWidget extends StatelessWidget {
//   final String heading;
//   final String message;
//   final String confirmButtonText;
//   final String cancelButtonText;
//   final Color headerBackgroundColor;
//   final Color confirmButtonColor;
//   final Color cancelbuttoncolor;
//   final Color? cancelButtonTextcolor;
//   final Color? confirmbuttontextcolor;
//   final Color headingTextColor;
//   final VoidCallback? onConfirm;
//   final VoidCallback? onCancel;
//   final bool? onlyshowconfirmbutton;

//   const _LeaveDialogWidget({
//     Key? key,
//     required this.heading,
//     required this.message,
//     this.confirmButtonText = 'Yes',
//     this.cancelButtonText = 'No',
//     required this.headerBackgroundColor,
//     required this.confirmButtonColor,
//     required this.cancelbuttoncolor,
//     this.cancelButtonTextcolor,
//     this.confirmbuttontextcolor,
//     this.headingTextColor = Colors.white,
//     this.onConfirm,
//     this.onCancel,
//     this.onlyshowconfirmbutton = false,
//   }) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     final isDesktop = [
//       TargetPlatform.windows,
//       TargetPlatform.linux,
//       TargetPlatform.macOS
//     ].contains(Theme.of(context).platform);

//     // Original dialog content
//     Widget dialogContent = Dialog(
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
//       child: Container(
//         width: 300,
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(4),
//         ),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             // Header
//             Container(
//               width: double.infinity,
//               padding: const EdgeInsets.all(16),
//               decoration: BoxDecoration(
//                 color: headerBackgroundColor,
//                 borderRadius: const BorderRadius.only(
//                   topLeft: Radius.circular(4),
//                   topRight: Radius.circular(4),
//                 ),
//               ),
//               child: Row(
//                 children: [
//                   const SizedBox(width: 2),
//                   Expanded(
//                     child: Text(
//                       heading,
//                       style: TextStyle(
//                         fontSize: 14,
//                         fontWeight: FontWeight.bold,
//                         color: headingTextColor,
//                       ),
//                       textAlign: TextAlign.center,
//                     ),
//                   ),
//                 ],
//               ),
//             ),

//             // Message
//             Padding(
//               padding: const EdgeInsets.all(20),
//               child: Text(
//                 message,
//                 style: TextStyle(
//                   fontSize: 12,
//                   fontWeight: FontWeight.bold,
//                   color: Colors.grey[700],
//                 ),
//                 textAlign: TextAlign.center,
//               ),
//             ),

//             // Buttons
//             Padding(
//               padding: const EdgeInsets.only(bottom: 16, left: 16, right: 16),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Expanded(
//                     child: CustomButton(
//                       onPressed: () {
//                         Navigator.of(context).pop(true);
//                         if (onConfirm != null) onConfirm!();
//                       },
//                       text: confirmButtonText,
//                       shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(2)),
//                       textColor: confirmbuttontextcolor ?? Colors.black,
//                       fontWeight: FontWeight.bold,
//                       backgroundColor: confirmButtonColor,
//                       borderWidth: 1,
//                       borderColor: Colors.blueGrey.shade100,
//                     ),
//                   ),
//                   const SizedBox(width: 10),
//                   if (onlyshowconfirmbutton == false)
//                     Expanded(
//                       child: CustomButton(
//                         onPressed: () {
//                           Navigator.of(context).pop(false);
//                           if (onCancel != null) onCancel!();
//                         },
//                         text: cancelButtonText,
//                         shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(2)),
//                         textColor: cancelButtonTextcolor ?? Colors.black,
//                         fontWeight: FontWeight.bold,
//                         backgroundColor: cancelbuttoncolor,
//                         borderWidth: 1,
//                         borderColor: Colors.blueGrey.shade100,
//                       ),
//                     ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );

//     // Wrap with ESC listener **only on desktop**
//     if (isDesktop) {
//       dialogContent = Shortcuts(
//         shortcuts: {
//           LogicalKeySet(LogicalKeyboardKey.escape): const ActivateIntent(),
//         },
//         child: Actions(
//           actions: {
//             ActivateIntent: CallbackAction<ActivateIntent>(
//               onInvoke: (_) {
//                 // Trigger confirm button when ESC is pressed
//                 Navigator.of(context).pop(true);
//                 if (onConfirm != null) onConfirm!();
//                 return null;
//               },
//             ),
//           },
//           child: Focus(
//             autofocus: true,
//             child: dialogContent,
//           ),
//         ),
//       );
//     }

//     return dialogContent;
//   }
// }
