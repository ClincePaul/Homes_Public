import 'package:flutter/material.dart';

class ColorNotifier with ChangeNotifier {
  // Default color and index
  Color _selectedColor = const Color.fromARGB(255, 104, 119, 150); // Blue Grey default
  int _selectedIndex = 0; // Default index for Blue Grey

  Color get selectedColor => _selectedColor;
  int get selectedIndex => _selectedIndex;

  // Set the color and index, and notify listeners
  void setSelectedColor(int index, Color color) {
    _selectedIndex = index;
    _selectedColor = color;
    notifyListeners();
  }
}
