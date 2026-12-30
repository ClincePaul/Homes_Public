 import 'package:flutter/material.dart';

class ExpandAllProvider extends ChangeNotifier {
  bool expandAll = false;

  Set<int> expandedPatients = {};

  void toggle() {
    expandAll = !expandAll;

    if (!expandAll) {
      expandedPatients.clear();
    }

    notifyListeners();
  }

  void togglePatient(int id) {
    if (expandAll) {
      // if global expand is ON → allow collapse/expand manually
      expandedPatients.clear();
      expandAll = false;
    }

    if (expandedPatients.contains(id)) {
      expandedPatients.remove(id);
    } else {
      expandedPatients.add(id);
    }

    notifyListeners();
  }

  void setExpandAll(bool value) {
    expandAll = value;
    notifyListeners();
  }

void toggleAllFromButton(int totalCount, int currentExpandedCount) {
  // If all items are expanded → collapse all
  if (currentExpandedCount == totalCount && totalCount > 0) {
    expandAll = false;
    expandedPatients.clear();
  } 
  // If NOT all items are expanded → expand all
  else {
    expandAll = true;
    expandedPatients.clear();
  }
  notifyListeners();
}
}
