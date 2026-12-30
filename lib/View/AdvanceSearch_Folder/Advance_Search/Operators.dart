
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

List<Map<String, dynamic>> getDropdownItems(String searchType) {
  switch (searchType) {
    case 'text':
    case 'mobile':
      return [
        {'label': 'Exact', 'icon': FontAwesomeIcons.equals},
        {'label': 'Like', 'icon': Icons.search},
        {'label': 'Middle', 'icon': FontAwesomeIcons.gripLinesVertical},
        {'label': 'Last', 'icon': FontAwesomeIcons.l},
      ];
    case 'number':
    case 'date':
      return [
        {'label': 'Exact', 'icon': FontAwesomeIcons.equals},
        {'label': 'Less Than', 'icon': FontAwesomeIcons.lessThan},
        {'label': 'Greater Than', 'icon': FontAwesomeIcons.greaterThan},
        {'label': 'Less Than Or Equal To', 'icon': FontAwesomeIcons.lessThanEqual},
        {'label': 'Greater Than Or Equal To', 'icon':  FontAwesomeIcons.greaterThanEqual},
        {'label': 'Between', 'icon': FontAwesomeIcons.usersBetweenLines},
      ];
    case 'select':
      return [
        {'label': 'Male', 'icon': FontAwesomeIcons.mars},
        {'label': 'Female', 'icon': FontAwesomeIcons.venus},
      ];
    default:
      return [
        {'label': 'Exact', 'icon': FontAwesomeIcons.equals},
        {'label': 'Less Than', 'icon': FontAwesomeIcons.lessThan},
        {'label': 'Greater Than', 'icon': FontAwesomeIcons.greaterThan},
        {'label': 'Between', 'icon': FontAwesomeIcons.usersBetweenLines},
      ];
  }
}






// for showing male and female inside the gender position ------------------------------------------------
    List<String> getDropdownItemss(String searchType) {
    switch (searchType) {
      case 'select':
        return ['Male', 'Female'];
      default:
        return [];
    }
  }
