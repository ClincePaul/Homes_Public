
// import 'package:flutter/material.dart';

// class TabBarWidget extends StatefulWidget {
//   final TabController? tabController;
//   final List<Widget> tabs;
//   final double? tabHeight;
//   final void Function(int)? onTap;
//   final List<Color>? tabColors; // indicator colors per tab
//   final List<Color>? tabTextIconColors; // text & icon color per tab when selected

//   const TabBarWidget({
//     super.key,
//     this.tabController,
//     required this.tabs,
//     this.tabHeight,
//     this.onTap,
//     this.tabColors,
//     this.tabTextIconColors,
//   });

//   @override
//   State<TabBarWidget> createState() => _TabBarWidgetState();
// }

// class _TabBarWidgetState extends State<TabBarWidget> {
 
 
//   @override
//   void initState() {
//     super.initState();
//     widget.tabController?.addListener(() {
//       setState(() {}); // rebuild on tab change
//     });
//   }


//   @override
//   Widget build(BuildContext context) {
//     final int currentIndex = widget.tabController?.index ?? 0;

//     Color indicatorColor = widget.tabColors != null &&
//             widget.tabColors!.length > currentIndex
//         ? widget.tabColors![currentIndex]
//         : Colors.blueGrey; // fallback

//     return Container(
//       decoration: const BoxDecoration(color: Colors.black12),
//       child: TabBar(
//         onTap: widget.onTap,
//         controller: widget.tabController,
//         indicatorSize: TabBarIndicatorSize.tab,
//         indicator: BoxDecoration(color: indicatorColor),
//         tabs: List.generate(widget.tabs.length, (index) {
//           Color color = (widget.tabTextIconColors != null &&
//                   widget.tabTextIconColors!.length > index)
//               ? widget.tabTextIconColors![index]
//               : Colors.white;

//           // if not selected, use unselected color
//           if (index != currentIndex) {
//             color = Colors.blueGrey.shade300;
//           }

//           // wrap icon & text in IconTheme and DefaultTextStyle
//           return SizedBox(
//             height: widget.tabHeight,
//             child: IconTheme(
//               data: IconThemeData(color: color),
//               child: DefaultTextStyle(
//                 style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 14),
//                 child: widget.tabs[index],
//               ),
//             ),
//           );
//         }),
//       ),
//     );
//   }
// }





import 'package:flutter/material.dart';

class TabBarWidget extends StatefulWidget {
  final TabController? tabController;
  final List<Widget> tabs;
  final double? tabHeight;
  final void Function(int)? onTap;
  final List<Color>? tabColors;        // indicator colors per tab
  final List<Color>? tabTextIconColors; // text & icon color per tab

  const TabBarWidget({
    super.key,
    this.tabController,
    required this.tabs,
    this.tabHeight,
    this.onTap,
    this.tabColors,
    this.tabTextIconColors,
  });

  @override
  State<TabBarWidget> createState() => _TabBarWidgetState();
}

class _TabBarWidgetState extends State<TabBarWidget> {
  VoidCallback? _tabListener;

  @override
  void initState() {
    super.initState();
    _addListener();
  }

  void _addListener() {
    if (widget.tabController == null) return;

    _tabListener = () {
      if (!mounted) return;
      setState(() {});
    };

    widget.tabController!.addListener(_tabListener!);
  }

  void _removeListener(TabController? controller) {
    if (controller != null && _tabListener != null) {
      controller.removeListener(_tabListener!);
    }
  }

  @override
  void didUpdateWidget(covariant TabBarWidget oldWidget) {
    super.didUpdateWidget(oldWidget);

    // If TabController changed, update listener
    if (oldWidget.tabController != widget.tabController) {
      _removeListener(oldWidget.tabController);
      _addListener();
    }
  }

  @override
  void dispose() {
    _removeListener(widget.tabController);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final int currentIndex = widget.tabController?.index ?? 0;

    final Color indicatorColor =
        widget.tabColors != null && widget.tabColors!.length > currentIndex
            ? widget.tabColors![currentIndex]
            : Colors.blueGrey;

    return Container(
      color: Colors.black12,
      child: TabBar(
        controller: widget.tabController,
        onTap: widget.onTap,
        indicatorSize: TabBarIndicatorSize.tab,
        indicator: BoxDecoration(color: indicatorColor),
        tabs: List.generate(widget.tabs.length, (index) {
          Color color = (widget.tabTextIconColors != null &&
                  widget.tabTextIconColors!.length > index)
              ? widget.tabTextIconColors![index]
              : Colors.white;

          if (index != currentIndex) {
            color = Colors.blueGrey.shade300;
          }

          return SizedBox(
            height: widget.tabHeight ?? 48,
            child: Center(
              child: IconTheme(
                data: IconThemeData(color: color),
                child: DefaultTextStyle(
                  style: TextStyle(
                    color: color,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                  child: widget.tabs[index],
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}
