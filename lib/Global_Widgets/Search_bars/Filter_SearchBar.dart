import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:homes/Global_Widgets/Buttons/Custom_Icon_Button.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:provider/provider.dart';

// class SearchBarWidget extends StatefulWidget {
//   final bool needPopUp;
//   final void Function(String)? onChanged;
//   final void Function(PointerDownEvent)? onTapOutside;
//   final bool needOnChanged;
//   final bool needController;
//   final Future<String?>? Function() popUpMenu;
//   final TextEditingController? externalController;
//   final String? hintText;
//   final double? width; // Optional width parameter
//   final double? height;
//   final bool? cancelpressfunction;
//   final VoidCallback? onCancelPressed;
//   final VoidCallback? onCleared;
//   final  bool? needonclear;

//   const SearchBarWidget(
//       {super.key,
//       this.onChanged,
//       required this.popUpMenu,
//       this.needPopUp = true,
//       this.needOnChanged = true,
//       this.needController = true,
//       this.externalController,
//       this.onTapOutside,
//       this.hintText,
//       this.width, // Accept width parameter
//       this.height,
//       this.cancelpressfunction,
//       this.onCancelPressed,
//       this.onCleared,
//       this.needonclear,
//       });

//   @override
//   State<SearchBarWidget> createState() => _SearchBarWidgetState();
// }

// class _SearchBarWidgetState extends State<SearchBarWidget> {
//   late TextEditingController _controller;
//   String _selectedFilter = 'Name';
//   String _lastValue = '';

//   @override
//   void initState() {
//     super.initState();
//     _controller = widget.needController
//         ? TextEditingController()
//         : widget.externalController ?? TextEditingController();

//          _lastValue = _controller.text;

//   // Listen to changes
//   if(widget.needonclear == true){
//    _controller.addListener(_handleTextChange);
//   }
 
//   }

//   @override
//   void dispose() {
//     // if (widget.needController) {
//     //   _controller.dispose();
//     // }
//      if (widget.needController) {
//     _controller.dispose();
//   } else {
//     _controller.removeListener(_handleTextChange);
//   }
//     super.dispose();
//   }

// void _handleTextChange() {
//   final currentValue = _controller.text;
//   // Trigger only if previously had value, and now it's empty
//   if (_lastValue.isNotEmpty && currentValue.isEmpty) {
//     widget.onCleared?.call(); // 🔥 Trigger your callback
//   }
//   _lastValue = currentValue;
// }

//   @override
//   Widget build(BuildContext context) {
//     // Use the passed width or default to normal width
//     double width = widget.width ?? MediaQuery.of(context).size.width;
//     double screenWidth = MediaQuery.of(context).size.width;
//     double fontSize = screenWidth >= 600
//         ? 16 // Larger font for tablets
//         : screenWidth >= 400
//             ? 14 // Medium font for medium screen sizes (phones)
//             : 12; // Smaller font for smaller devices

//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 4),
//       child: Container(
//         width:
//             width, // Use the width from the constructor or default screen width
//         height: widget.height ?? 45,
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(5),
//           boxShadow: [
//             BoxShadow(
//               // ignore: deprecated_member_use
//               color: Colors.grey.withOpacity(0.5),
//               spreadRadius: 1,
//               blurRadius: 7,
//               offset: const Offset(0, 3),
//             ),
//           ],
//         ),
//         child: Row(
//           children: [
//             // Search Icon
//             Padding(
//               padding: const EdgeInsets.all(6),
//               child: Icon(
//                 Icons.search,
//                 color: Provider.of<ColorNotifier>(context).selectedColor,
//               ),
//             ),
//             // Divider
//             Container(
//               height: 30,
//               width: 1,
//               color: Colors.blueGrey.shade200,
//             ),
//             // TextField
//             Expanded(
//               child: Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 8),
//                 child: TextField(
//                   onTapOutside: widget.onTapOutside,
//                   controller: _controller,
//                   inputFormatters: [
//                     UpperCaseTextFormatter(),
//                   ],
//                   style: TextStyle(
//                     fontSize: fontSize,
//                     fontWeight: FontWeight.bold,
//                   ),
//                   decoration: InputDecoration(
//                     hintText: widget.needPopUp
//                         ? 'Search by $_selectedFilter...'
//                         : widget.hintText ?? 'Search..',
//                     hintStyle: const TextStyle(
//                       fontWeight: FontWeight.w500,
//                     ),
//                     border: InputBorder.none,
//                   ),
                  
//                   onChanged: widget.needOnChanged
//                       ? (value) {
//                           if (widget.onChanged != null || widget.needPopUp) {
//                             widget.onChanged!(widget.needPopUp
//                                 ? '$_selectedFilter: $value'
//                                 : value);
//                           }
//                         }
//                       : null,
//                   onSubmitted: widget.needOnChanged
//                       ? (value) {
//                           if (widget.onChanged != null || widget.needPopUp) {
//                             widget.onChanged!(widget.needPopUp
//                                 ? '$_selectedFilter: $value'
//                                 : value);
//                           }
//                         }
//                       : null,
//                 ),
//               ),
//             ),
//             // Button for PopUp
//             if (widget.needPopUp)
//               Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 4),
//                 child: IconButton(
//                   icon: const Icon(Icons.menu),
//                   onPressed: () async {
//                     final result = await widget.popUpMenu();
//                     if (result != null) {
//                       setState(() {
//                         _selectedFilter = result;
//                       });
//                     }
//                   },
//                 ),
//               ),
//             // Cancel button
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 4),
//               child: CustomIconButton(
//                 onTap: () {
//                   if (widget.cancelpressfunction == true) {
//                      widget.onCancelPressed?.call();
//                   } else {
//                     _controller.clear();
//                     widget.externalController?.clear();
//                     if (widget.needOnChanged && widget.onChanged != null) {
//                       widget.onChanged!('');
//                     }
//                   }
//                 },
//                 icon: Icons.cancel,
//                 iconSize: 21,
//                 buttonSize: 30,
//                 iconColor: Provider.of<ColorNotifier>(context).selectedColor,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }


// class UpperCaseTextFormatter extends TextInputFormatter {
//   @override
//   TextEditingValue formatEditUpdate(
//     TextEditingValue oldValue,
//     TextEditingValue newValue,
//   ) {
//     return newValue.copyWith(
//       text:
//           newValue.text.toUpperCase(), // Allow spaces, just uppercases letters
//       selection: newValue.selection,
//     );
//   }
// }




class SearchBarWidget extends StatefulWidget {
  final bool needPopUp;
  final void Function(String)? onChanged;
  final void Function(PointerDownEvent)? onTapOutside;
  final bool needOnChanged;
  final bool needController;
  final Future<String?>? Function() popUpMenu;
  final TextEditingController? externalController;
  final String? hintText;
  final TextStyle? hintStyle;
  final double? width; // Optional width parameter
  final double? height;
  final bool? cancelpressfunction;
  final VoidCallback? onCancelPressed;
  final VoidCallback? onCleared;
  final bool? needonclear;
  final FocusNode? externalfocusnode;
 final ValueChanged<String>? onSubmitted;
 final double? verticalPadding;
 final double? horizontalPadding;
 final EdgeInsets? contentPadding;
  const SearchBarWidget({
    super.key,
    this.onChanged,
    required this.popUpMenu,
    this.needPopUp = true,
    this.needOnChanged = true,
    this.needController = true,
    this.externalController,
    this.onTapOutside,
    this.hintText,
    this.width,
    this.height,
    this.cancelpressfunction,
    this.onCancelPressed,
    this.onCleared,
    this.needonclear,
    this.externalfocusnode,
     this.onSubmitted,
     this.verticalPadding,
     this.horizontalPadding,
     this.contentPadding,
     this.hintStyle,
  });

  @override
  State<SearchBarWidget> createState() => _SearchBarWidgetState();
}

class _SearchBarWidgetState extends State<SearchBarWidget> {
  late TextEditingController _controller;
  String _selectedFilter = 'Name';
  String _lastValue = '';

  @override
  void initState() {
    super.initState();
    _controller = widget.needController
        ? TextEditingController()
        : widget.externalController ?? TextEditingController();

    _lastValue = _controller.text;
  }

  @override
  void dispose() {
    if (widget.needController) {
      _controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double width = widget.width ?? MediaQuery.of(context).size.width;
    double screenWidth = MediaQuery.of(context).size.width;
    double fontSize = screenWidth >= 600
        ? 16
        : screenWidth >= 400
            ? 14
            : 12;

    return Padding(
      padding:EdgeInsets.symmetric(vertical: widget.verticalPadding ??  10, horizontal: widget.horizontalPadding ?? 4),
      child: Container(
        width: width,
        height: widget.height ?? 45,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(5),
          border: Border.all(width: 1,color: Colors.blueGrey.shade100),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.5),
              spreadRadius: 1,
              blurRadius: 7,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            Padding(
              padding: const EdgeInsets.all(6),
              child: Icon(
                Icons.search,
                color: Provider.of<ColorNotifier>(context).selectedColor,
              ),
            ),
            Container(
              height: 30,
              width: 1,
              color: Colors.blueGrey.shade200,
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: TextField(
        
                  focusNode: widget.externalfocusnode,
                  onTapOutside: widget.onTapOutside,
                  controller: _controller,
                  inputFormatters: [
                    UpperCaseTextFormatter(),
                  ],
                  style: TextStyle(
                    fontSize: fontSize,
                    fontWeight: FontWeight.bold,
                  ),
                  decoration: InputDecoration(
                    hintText: widget.needPopUp
                        ? 'Search by $_selectedFilter...'
                        : widget.hintText ?? 'Search..',
                    hintStyle: widget.hintStyle ?? const TextStyle(
                      fontWeight: FontWeight.w500,
                    ),
                    border: InputBorder.none,
                    contentPadding: widget.contentPadding
                  ),
                  
                  onChanged: widget.needOnChanged
                      ? (value) {
                          // Trigger onCleared only when text is cleared
                          if (widget.needonclear == true &&
                              _lastValue.isNotEmpty &&
                              value.isEmpty) {
                            widget.onCleared?.call();
                          }

                          _lastValue = value;

                          if (widget.onChanged != null || widget.needPopUp) {
                            widget.onChanged!(widget.needPopUp
                                ? '$_selectedFilter: $value'
                                : value);
                          }
                        }
                      : null,
                  // onSubmitted: widget.needOnChanged
                  //     ? (value) {
                  //         if (widget.onChanged != null || widget.needPopUp) {
                  //           widget.onChanged!(widget.needPopUp
                  //               ? '$_selectedFilter: $value'
                  //               : value);
                  //         }
                          
                  //       }
                  //     : null,
                  onSubmitted: widget.needOnChanged
    ? (value) {
        final submitValue = widget.needPopUp
            ? '$_selectedFilter: $value'
            : value;

        // Existing behavior (unchanged)
        if (widget.onChanged != null || widget.needPopUp) {
          widget.onChanged?.call(submitValue);
        }

        // New optional callback
        widget.onSubmitted?.call(submitValue);
      }
    : null,
                        ),
              ),
            ),
            if (widget.needPopUp)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: IconButton(
                  icon: const Icon(Icons.menu),
                  onPressed: () async {
                    final result = await widget.popUpMenu();
                    if (result != null) {
                      setState(() {
                        _selectedFilter = result;
                      });
                    }
                  },
                ),
              ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: CustomIconButton(
                onTap: () {
                  if (widget.cancelpressfunction == true) {
                    widget.onCancelPressed?.call();
                  } else {
                    _controller.clear();
                    widget.externalController?.clear();
                    if (widget.needOnChanged && widget.onChanged != null) {
                      widget.onChanged!('');
                    }
                  }
                },
                icon: Icons.cancel,
                iconSize: 21,
                buttonSize: 30,
                iconColor: Provider.of<ColorNotifier>(context).selectedColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class UpperCaseTextFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    return newValue.copyWith(
      text: newValue.text.toUpperCase(),
      selection: newValue.selection,
    );
  }
}

