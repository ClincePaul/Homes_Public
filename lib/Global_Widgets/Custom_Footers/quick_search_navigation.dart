import 'package:flutter/material.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/View/AdvanceSearch_Folder/Quick_Search/quick_search_screen.dart';

void quickSearchNavigator({
  required BuildContext context,
  required LoginModel user,
  required bool neednavigation,
  required bool searchfromopbillingscreen,
  required bool searchfromipbillingscreeen,
  required bool searchfrombookingscreen,
  required bool phoneBookingScreen,
  required bool showeditDetails,
  required bool searchFromIPConsultation,
}) {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => QuickSearch(
        user: user,
        neednavigation: neednavigation,
        phoneBookingScreen: phoneBookingScreen,
        searchfrombookingscreen: searchfrombookingscreen,
        searchfromipbillingscreeen: searchfromipbillingscreeen,
        searchfromopbillingscreen: searchfromopbillingscreen,
        showeditDetails: showeditDetails,
        searchFromIPConsultation: searchFromIPConsultation,
      ),
    ),
  );
}
