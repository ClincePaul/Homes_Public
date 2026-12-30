import 'package:flutter/material.dart';
import 'package:homes/Services/Http_Service.dart';
import 'dart:async';
import 'package:homes/View/login_folder/Login_Screen.dart';
import 'package:homes/constants/network_image_constants.dart';
import 'package:homes/utils/image_error_builder/img_error_builder.dart';

class SplashScreen extends StatefulWidget {
  final Map<String, dynamic> config;
  const SplashScreen({super.key, required this.config});

  @override
  PopUpSplashScreenState createState() => PopUpSplashScreenState();
}

class PopUpSplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late Animation<double> _bombAnimationTopLeft;
  late Animation<double> _bombAnimationTopRight;
  late Animation<double> _bombAnimationBottomLeft;
  late Animation<double> _bombAnimationBottomRight;

  @override
  void initState() {
    super.initState();

    // Initialize the animation controller with a longer duration (4 seconds)
    _controller = AnimationController(
      duration:
          const Duration(seconds: 4), // Increased duration for slower animation
      vsync: this,
    )..forward();

    // Define the scale animation for the logo
    _scaleAnimation = Tween<double>(begin: 0.5, end: 1.2).animate(
      CurvedAnimation(parent: _controller, curve: Curves.elasticOut),
    );

    // Bomb animations for each corner
    _bombAnimationTopLeft = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _controller, curve: Curves.elasticOut),
    );
    _bombAnimationTopRight = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _controller, curve: Curves.elasticOut),
    );
    _bombAnimationBottomLeft = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _controller, curve: Curves.elasticOut),
    );
    _bombAnimationBottomRight = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _controller, curve: Curves.elasticOut),
    );

    // Navigate to the home screen after the animation ends (4 seconds)
    Timer(const Duration(seconds: 3), () async {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
            builder: (context) => const LoginPage(
                  section: false,
                )),
      );
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (HTTPService.generateConfigFile) {
      HTTPService().applyConfig(widget.config);
    }

    return Scaffold(
      body: Stack(
        children: [
          // Background gradient
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Colors.blue.shade100, Colors.grey.shade200],
              ),
            ),
          ),

          // Logo with scaling animation
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ScaleTransition(
                  scale: _scaleAnimation,
                  child: Image.network(
                    NetworkImageConstants.hospitalLogo,
                    width: 150,
                    height: 110,
                    errorBuilder:ImageHelpers.errorBuilder,
                  ),
                ),

                // Circular progress indicator below the logo
                // Circular progress indicator below the logo with reduced size
                const Padding(
                  padding: EdgeInsets.only(top: 0),
                  child: SizedBox(
                    width: 25, // Adjust the width
                    height: 25, // Adjust the height
                    child: CircularProgressIndicator(
                      valueColor: AlwaysStoppedAnimation<Color>(
                          Color.fromARGB(255, 157, 207, 248)),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Paint bomb effect at top-left corner
          AnimatedPositioned(
            left: -30,
            top: -30,
            duration: const Duration(seconds: 4),
            child: AnimatedBuilder(
              animation: _bombAnimationTopLeft,
              builder: (context, child) {
                return Transform.scale(
                  scale: _bombAnimationTopLeft.value,
                  child: Container(
                    width: 100 * _bombAnimationTopLeft.value,
                    height: 100 * _bombAnimationTopLeft.value,
                    decoration: const BoxDecoration(
                      color: Color.fromARGB(255, 157, 207, 248),
                      shape: BoxShape.circle,
                    ),
                  ),
                );
              },
            ),
          ),

          // Paint bomb effect at top-right corner
          AnimatedPositioned(
            right: -30,
            top: -30,
            duration: const Duration(seconds: 4),
            child: AnimatedBuilder(
              animation: _bombAnimationTopRight,
              builder: (context, child) {
                return Transform.scale(
                  scale: _bombAnimationTopRight.value,
                  child: Container(
                    width: 100 * _bombAnimationTopRight.value,
                    height: 100 * _bombAnimationTopRight.value,
                    decoration: const BoxDecoration(
                      color: Color.fromARGB(255, 157, 207, 248),
                      shape: BoxShape.circle,
                    ),
                  ),
                );
              },
            ),
          ),

          // Paint bomb effect at bottom-left corner
          AnimatedPositioned(
            left: -30,
            bottom: -30,
            duration: const Duration(seconds: 4),
            child: AnimatedBuilder(
              animation: _bombAnimationBottomLeft,
              builder: (context, child) {
                return Transform.scale(
                  scale: _bombAnimationBottomLeft.value,
                  child: Container(
                    width: 100 * _bombAnimationBottomLeft.value,
                    height: 100 * _bombAnimationBottomLeft.value,
                    decoration: const BoxDecoration(
                      color: Color.fromARGB(255, 157, 207, 248),
                      shape: BoxShape.circle,
                    ),
                  ),
                );
              },
            ),
          ),

          // Paint bomb effect at bottom-right corner
          AnimatedPositioned(
            right: -30,
            bottom: -30,
            duration: const Duration(seconds: 4),
            child: AnimatedBuilder(
              animation: _bombAnimationBottomRight,
              builder: (context, child) {
                return Transform.scale(
                  scale: _bombAnimationBottomRight.value,
                  child: Container(
                    width: 100 * _bombAnimationBottomRight.value,
                    height: 100 * _bombAnimationBottomRight.value,
                    decoration: const BoxDecoration(
                      color: Color.fromARGB(255, 157, 207, 248),
                      shape: BoxShape.circle,
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
