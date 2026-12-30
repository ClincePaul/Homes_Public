import 'package:flutter/material.dart';

class HospitalConfig {
  static Map<String, dynamic> getConfig(String hospitalName) {
    switch (hospitalName.toLowerCase()) {
      case "amala general":
        return {
          "Linked_From_Headline_Text": "Amala General Patient Profile",
          "Linked_To_Headline_Text": "Amala Ayurveda Patient Profile",
          "Linked_From_border_Color": Colors.pinkAccent,
          "Linked_From_bg_Color": Colors.red.shade50,
          "Linked_To_border_Color": Colors.green,
          "Linked_To_bg_Color": Colors.green.shade50,
        };

      case "amala ayurveda":
        return {
          "Linked_From_Headline_Text": "Amala Ayurveda Patient Profile",
          "Linked_To_Headline_Text": "Amala General Patient Profile",
          "Linked_From_border_Color": Colors.green,
          "Linked_From_bg_Color": Colors.green.shade50,
          "Linked_To_border_Color": Colors.pinkAccent,
          "Linked_To_bg_Color": Colors.red.shade50,
        };

      case "amala general test":
        return {
          "Linked_From_Headline_Text": "Amala General Test Patient Profile",
          "Linked_To_Headline_Text": "Amala Ayurveda Patient Profile",
          "Linked_From_border_Color": Colors.pinkAccent,
          "Linked_From_bg_Color": Colors.red.shade50,
          "Linked_To_border_Color": Colors.green,
          "Linked_To_bg_Color": Colors.green.shade50,
        };

      case "mmt hospital":
        return {
          "Linked_From_Headline_Text": "MMT Patient Profile",
          "Linked_To_Headline_Text": "No Hospital Assigned",
          "Linked_From_border_Color": Colors.pinkAccent,
          "Linked_From_bg_Color": Colors.red.shade50,
          "Linked_To_border_Color": Colors.green,
          "Linked_To_bg_Color": Colors.green.shade50,
        };

      case "devamatha test":
        return {
          "Linked_From_Headline_Text": "Devamatha Test Patient Profile",
          "Linked_To_Headline_Text": "No Hospital Assigned",
          "Linked_From_border_Color": Colors.pinkAccent,
          "Linked_From_bg_Color": Colors.red.shade50,
          "Linked_To_border_Color": Colors.green,
          "Linked_To_bg_Color": Colors.green.shade50,
        };

      case "devamatha live":
        return {
          "Linked_From_Headline_Text": "Devamatha Live Patient Profile",
          "Linked_To_Headline_Text": "No Hospital Assigned",
          "Linked_From_border_Color": Colors.pinkAccent,
          "Linked_From_bg_Color": Colors.red.shade50,
          "Linked_To_border_Color": Colors.green,
          "Linked_To_bg_Color": Colors.green.shade50,
        };

      case "Jescon":
        return {
          "Linked_From_Headline_Text": "Jescon Patient Profile",
          "Linked_To_Headline_Text": "No Hospital Assigned",
          "Linked_From_border_Color": Colors.pinkAccent,
          "Linked_From_bg_Color": Colors.red.shade50,
          "Linked_To_border_Color": Colors.green,
          "Linked_To_bg_Color": Colors.green.shade50,
        };

      default:
        return {
          "Linked_From_Headline_Text": "Jescon Patient Profile",
          "Linked_To_Headline_Text": "No Hospital Assigned",
          "Linked_From_border_Color": Colors.pinkAccent,
          "Linked_From_bg_Color": Colors.red.shade50,
          "Linked_To_border_Color": Colors.green,
          "Linked_To_bg_Color": Colors.green.shade50,
        };
    }
  }
}
