
// import 'dart:async';
// import 'package:flutter/material.dart';

// class TimerService with ChangeNotifier {
//   int _elapsedTime = 0;
//   late Timer _timer;

//   bool _isRunning = false; // Track if the timer is running

//   TimerService() {
//     // Optionally, we could start the timer in the constructor,
//     // but the check for `_isRunning` ensures it's only started once.
//     startTimer();
//   }

//   int get elapsedTime => _elapsedTime;

//   String get formattedTime {
//     int hours = _elapsedTime ~/ 3600;
//     int minutes = (_elapsedTime % 3600) ~/ 60;
//     int seconds = _elapsedTime % 60;
//     return '${hours.toString().padLeft(2, '0')}:${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
//   }

//   // Start the timer only if it's not already running
//   void startTimer() {
//     if (!_isRunning) {
//       _isRunning = true;
//       _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
//        
//         _elapsedTime++;
//         notifyListeners(); // Notify listeners when elapsed time changes
//       });
//     }
//   }

//   void stopTimer() {
//     _timer.cancel();
//     _isRunning = false;
//    
//     notifyListeners();
//   }

//   void resetTimer() {
//     _elapsedTime = 0;
//     notifyListeners();
//   }

//   @override
//   void dispose() {
//     _timer.cancel(); // Stop the timer when the service is disposed
//     super.dispose();
//   }
// }
