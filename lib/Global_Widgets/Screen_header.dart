import 'package:flutter/material.dart';
import 'package:homes/constants/color_consts.dart';
import 'package:homes/theme/base/app_fontsize.dart';

// class ScreenHeader extends StatelessWidget {
//   final String screenname;
//   final IconData? icon;
//   final double? iconSize;
//   final bool? showLeftOrientedHeader;
//   final String? secondTextName;
//   final IconData? secondTextIcon;
//   final bool? showblinking;

//   const ScreenHeader({
//     super.key,
//     required this.screenname,
//     this.icon,
//     this.iconSize,
//     this.showLeftOrientedHeader,
//     this.secondTextName,
//     this.secondTextIcon,
//     this.showblinking,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       height: 24,
//       width: double.infinity,
//       decoration: const BoxDecoration(
//         color: ColorConstants.tintWhite,
//         border: Border(
//           bottom: BorderSide(
//             color: ColorConstants.blueGrey,
//           ),
//         ),
//       ),
//       child: Padding(
//         padding: const EdgeInsets.only(right: 10, top: 1, bottom: 1, left: 10),
//         child: Row(
//           mainAxisAlignment: (showLeftOrientedHeader == true)
//               ? MainAxisAlignment.start
//               : MainAxisAlignment.end,
//           children: [
//             if (showLeftOrientedHeader != true) ...[
//               Text(
//                 screenname,
//                 style: TextStyle(
//                   color: ColorConstants.blueGrey,
//                   fontSize: FontSizes.subHeading(context) - 3, // Text size
//                   fontWeight: FontWeight.w700,
//                 ),
//               ),
//               const SizedBox(width: 6), // Space between icon and text
//               Icon(
//                 icon,
//                 color: ColorConstants.blueGrey,
//                 size: iconSize ?? 13,
//               ),
//               if (secondTextName != null && (secondTextName?.isNotEmpty ?? false)) ...[
//                 Text(
//                  " / ${secondTextName ?? ''} ",
//                   style: TextStyle(
//                     color: ColorConstants.blueGrey,
//                     fontSize: FontSizes.subHeading(context) - 3, // Text size
//                     fontWeight: FontWeight.w700,
//                   ),
//                 ),
//                 const SizedBox(width: 6), // Space between icon and text
//                 Icon(
//                   secondTextIcon,
//                   color: ColorConstants.blueGrey,
//                   size: iconSize ?? 13,
//                 ),
//               ]
//             ] else ...[
//               Icon(
//                 icon,
//                 color: ColorConstants.blueGrey,
//                 size: iconSize ?? 13,
//               ),
//               const SizedBox(width: 6), // Space between icon and text
//               Text(
//                 screenname,
//                 style: TextStyle(
//                   color: ColorConstants.blueGrey,
//                   fontSize: FontSizes.subHeading(context) - 3, // Text size
//                   fontWeight: FontWeight.w700,
//                 ),
//               ),
//             ]
//           ],
//         ),
//       ),
//     );
//   }
// }

class ScreenHeader extends StatefulWidget {
  final String screenname;
  final double? screenNameFontSize;
  final IconData? icon;
  final double? iconSize;
  final bool? showLeftOrientedHeader;
  final String? secondTextName;
  final IconData? secondTextIcon;
  final bool? showblinking;
  final Color? iconColor;
  final Color? screennameColor;


  const ScreenHeader({
    super.key,
    required this.screenname,
    this.icon,
    this.screenNameFontSize,
    this.iconSize,
    this.showLeftOrientedHeader,
    this.secondTextName,
    this.secondTextIcon,
    this.showblinking,
    this.iconColor,
    this.screennameColor
  });

  @override
  State<ScreenHeader> createState() => _ScreenHeaderState();
}

class _ScreenHeaderState extends State<ScreenHeader>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );

    _animation = Tween<double>(begin: 1.0, end: 0.0).animate(_controller);

    if (widget.showblinking == true) {
      _controller.repeat(reverse: true);
    }
  }

  @override
  void didUpdateWidget(covariant ScreenHeader oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (widget.showblinking == true && !_controller.isAnimating) {
      _controller.repeat(reverse: true);
    } else if (widget.showblinking != true && _controller.isAnimating) {
      _controller.stop();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    Widget screenNameText = FadeTransition(
      opacity: widget.showblinking == true
          ? _animation
          : const AlwaysStoppedAnimation(1.0),
      child: Text(
        widget.screenname,
        style: TextStyle(
          color: widget.screennameColor ?? ColorConstants.blueGrey,
          fontSize: widget.screenNameFontSize ?? FontSizes.subHeading(context) - 3,
          fontWeight: FontWeight.w700,
        ),
      ),
    );

    Widget ScreenIcon = FadeTransition(
      opacity: widget.showblinking == true
          ? _animation
          : const AlwaysStoppedAnimation(1.0),
      child: Icon(
        widget.icon,
        color:widget.iconColor ?? ColorConstants.blueGrey,
        size: widget.iconSize ?? 13,
      ),
    );


    return Container(
      height: 24,
      width: double.infinity,
      decoration: const BoxDecoration(
        color: ColorConstants.tintWhite,
        border: Border(
          bottom: BorderSide(
            color: ColorConstants.blueGrey,
          ),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 1),
        child: Row(
          mainAxisAlignment: (widget.showLeftOrientedHeader == true)
              ? MainAxisAlignment.start
              : MainAxisAlignment.end,
          children: [
            if (widget.showLeftOrientedHeader != true) ...[
              screenNameText,
              const SizedBox(width: 6),
              ScreenIcon,
              if (widget.secondTextName != null &&
                  (widget.secondTextName?.isNotEmpty ?? false)) ...[
                Text(
                  " / ${widget.secondTextName ?? ''} ",
                  style: TextStyle(
                    color: ColorConstants.blueGrey,
                    fontSize: FontSizes.subHeading(context) - 3,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(width: 6),
                Icon(
                  widget.secondTextIcon,
                  color: ColorConstants.blueGrey,
                  size: widget.iconSize ?? 13,
                ),
              ]
            ] else ...[
              ScreenIcon,
              const SizedBox(width: 6),
              screenNameText,
            ]
          ],
        ),
      ),
    );
  }
}
