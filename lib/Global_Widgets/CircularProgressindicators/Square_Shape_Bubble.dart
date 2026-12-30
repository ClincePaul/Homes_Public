import 'package:flutter/material.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:provider/provider.dart';


class CustomProgressIndicator extends StatelessWidget {
  const CustomProgressIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    return const _AnimatedBalls();
  }
}

// ------------------------------------------------------
// Internal widget that handles animation (Stateful)
// ------------------------------------------------------
class _AnimatedBalls extends StatefulWidget {
  const _AnimatedBalls({super.key});

  @override
  State<_AnimatedBalls> createState() => _AnimatedBallsState();
}

class _AnimatedBallsState extends State<_AnimatedBalls>
    with SingleTickerProviderStateMixin {
  
  late final AnimationController _controller;
  late final Animation<double> _rotationAnimation;
  late final Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat();

    _rotationAnimation = Tween<double>(begin: 0, end: 2 * 3.14159)
        .animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.linear,
    ));

    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.5)
        .animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    ));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: AnimatedBuilder(
        animation: _controller,
        builder: (_, __) {
          return Transform.rotate(
            angle: _rotationAnimation.value,
            child: SizedBox(
              width: 25,
              height: 25,
              child: Stack(
                children: [
                  _pos(0, 0),
                  _pos(0, null, right: 0),
                  _pos(null, 0, bottom: 0),
                  _pos(null, null, bottom: 0, right: 0),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _pos(double? top, double? left, {double? bottom, double? right}) {
    return Positioned(
      top: top,
      left: left,
      bottom: bottom,
      right: right,
      child: Transform.scale(
        scale: _scaleAnimation.value,
        child: _buildBall(),
      ),
    );
  }

  Widget _buildBall() {
    return Container(
      width: 10,
      height: 10,
      decoration: BoxDecoration(
        color: Provider.of<ColorNotifier>(context).selectedColor,
        shape: BoxShape.circle,
      ),
    );
  }
}
