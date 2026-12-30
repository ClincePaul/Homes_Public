import 'dart:io';
import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/Buttons/Custom_Button.dart';
import 'package:homes/constants/assets_image_constants.dart';
import 'package:homes/View/login_folder/Login_Screen.dart';

class ConnectionLost extends StatefulWidget {

 const ConnectionLost({super.key});
 
  @override
  _ConnectionLostState createState() => _ConnectionLostState();
}

class _ConnectionLostState extends State<ConnectionLost> {
  // Function to check network status
  Future<void> _checkNetworkStatus() async {
    try {
      // Try connecting to a known host (Google DNS server)
      final result = await InternetAddress.lookup('google.com');
      if (result.isNotEmpty && result[0].rawAddress.isNotEmpty) {
         if (mounted) {  // Check if the widget is still mounted
        Navigator.pop(context);
      }
      }
    } on SocketException catch (_) {}
  }

  @override
  void initState() {
    super.initState();
    _checkNetworkStatus(); // Check connectivity when the widget is first built
  }

  // Function to handle logout (you can add your logout logic here)
  Future<void> _logout() async {
    Navigator.push(
      context,
      MaterialPageRoute(
          builder: (context) => const LoginPage(
                section: false,
              )), // Replace LoginScreen() with your login screen widget
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        backgroundColor: Colors.grey.shade100,
        automaticallyImplyLeading: false,
        actions: [
          // Add the Logout button in the top right corner
          TextButton(
            onPressed: _logout,
            child: const Text(
              'Log out ?',
              style: TextStyle(
                color: Color.fromARGB(255, 2, 39, 77),
                fontSize: 14,
                decoration: TextDecoration.underline,
              ),
            ),
          ),
        ],
      ),
      body: WillPopScope(
        onWillPop: () async {
          // Prevent the back button from working (don't pop the current screen)
          return false;
        },
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Image.asset(
                CommonImages.connectionlost, // Replace with your image path
                height: MediaQuery.of(context).size.height * 0.35,
                width: MediaQuery.of(context).size.width * 0.75,
              ),
              SizedBox(
                width: MediaQuery.of(context).size.width * 0.55,
                child: const Text(
                  "It appears you're not connected to the internet. Please check your connection and try again.",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.grey,
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              CustomButton(
                buttonSize:const Size(100,  30),
                onPressed: _checkNetworkStatus,
                text: 'Retry',
                backgroundColor: Colors.grey,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(0)),
                fontSize: 13,
                padding: const EdgeInsets.only(
                    left: 20, right: 20, top: 4, bottom: 4),
                icon: Icons.replay,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
