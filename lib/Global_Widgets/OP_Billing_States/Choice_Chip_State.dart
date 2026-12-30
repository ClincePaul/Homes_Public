// import 'package:flutter/material.dart';

// class ChoiceChipProvider with ChangeNotifier {
//   int _selectedIndex = 0;
//   final List<String> _choices = [
//     'Today',
//     'Yesterday',
//     'Last Week',
//     'Last Month',
//     'All Time',
//     'Custom',
//   ];

//   int get selectedIndex => _selectedIndex;
//   List<String> get choices => _choices;

//   void selectIndex(int index) {
//     if (_selectedIndex != index) {
//       _selectedIndex = index;
//       notifyListeners();
//     }
//   }
// }



import 'package:flutter/material.dart';

class ChoiceChipProvider with ChangeNotifier {
  int _selectedIndex = 0;
  final List<String> _choices = [
    'Today',
    'Yesterday',
    'Last Week',
    'Last Month',
    'All Time',
    'Date',
  ];

  int get selectedIndex => _selectedIndex;
  List<String> get choices => _choices;

  void selectIndex(int index) {
    if (_selectedIndex != index) {
      _selectedIndex = index;
      notifyListeners();
    }
  }
}