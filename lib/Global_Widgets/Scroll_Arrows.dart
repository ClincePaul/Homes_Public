
import 'package:flutter/material.dart';
import 'dart:async';

class ScrollArrow extends StatefulWidget {
  final ScrollController scrollController;
  final bool isLeft;
  final double scrollDistance;
  final Color arrowColor;
  final Color backgroundColor;
  final double size;
  final double opacity;

  const ScrollArrow({
    Key? key,
    required this.scrollController,
    required this.isLeft,
    this.scrollDistance = 200,
    this.arrowColor = Colors.white,
    this.backgroundColor = Colors.black,
    this.size = 30,
    this.opacity = 1,
  }) : super(key: key);

  @override
  _ScrollArrowState createState() => _ScrollArrowState();
}

class _ScrollArrowState extends State<ScrollArrow> {
  Timer? _scrollTimer;
  double _currentScrollDistance = 0; // To dynamically change the scroll distance
  double _scrollSpeed = 200; // Initial scroll distance for one press
  Duration _scrollDuration = const Duration(milliseconds: 300); // Initial scroll duration

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _scroll,
      onLongPress: _startScrolling,
      onLongPressUp: _stopScrolling,
      onLongPressCancel: _stopScrolling,
      child: Container(
        width: widget.size,
        height: widget.size,
        decoration: BoxDecoration(
          shape: BoxShape.rectangle,
          color: widget.backgroundColor.withOpacity(widget.opacity),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              blurRadius: 4,
              spreadRadius: 2,
            ),
          ],
        ),
        child: Icon(
          widget.isLeft
              ? Icons.keyboard_double_arrow_left
              : Icons.keyboard_double_arrow_right,
          color: widget.arrowColor,
          size: widget.size * 0.7,
        ),
      ),
    );
  }

  void _scroll() {
    widget.scrollController.animateTo(
      widget.scrollController.offset + (widget.isLeft ? -widget.scrollDistance : widget.scrollDistance),
      duration: _scrollDuration,
      curve: Curves.easeInOut,
    );
  }

  void _startScrolling() {
    // Start scrolling with an initial distance
    _currentScrollDistance = widget.scrollDistance;
    _scrollSpeed = 200; // Reset the speed on long press

    _scrollTimer = Timer.periodic(const Duration(milliseconds: 30), (timer) {
      // Increase the scroll speed and distance over time
      _currentScrollDistance += _scrollSpeed;
      _scrollSpeed += 100; // Increase the speed faster (higher increment)

      // Smoothen the scroll duration as the speed increases
      _scrollDuration = Duration(milliseconds: (300 - (_scrollSpeed / 20).toInt()).clamp(100, 300));

      // Cap the speed at maximum limit
      if (_scrollSpeed > 1000) { // Increase the maximum speed limit to 1000 or adjust as needed
        _scrollSpeed = 1000; // Set the maximum speed
        _scrollDuration = const Duration(milliseconds: 50); // Keep the scroll duration very short at max speed
      }

      _scroll(); // Keep scrolling
    });
  }

  void _stopScrolling() {
    // Stop scrolling when the long press ends
    if (_scrollTimer != null) {
      _scrollTimer!.cancel();
    }
  }

  @override
  void dispose() {
    // Clean up the timer when the widget is disposed
    _scrollTimer?.cancel();
    super.dispose();
  }
}
