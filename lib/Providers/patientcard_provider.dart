import 'package:flutter/material.dart';

class PatientcardProvider extends ChangeNotifier {
  List<Map<String, dynamic>> consultationDetails = [];
  List<Map<String, dynamic>> admissionDetails = [];
  List<Map<String, dynamic>> bookingDetails = [];

  void getvaluefromcard(
    List<Map<String, dynamic>> consultationList,
    List<Map<String, dynamic>> admissionList,
    List<Map<String, dynamic>> bookingList,
  ) {
    consultationDetails = consultationList;
    admissionDetails = admissionList;
    bookingDetails = bookingList;
    notifyListeners();
  }

  void clear() {
    consultationDetails = [];
    admissionDetails = [];
    bookingDetails = [];
    notifyListeners();
  }
}
