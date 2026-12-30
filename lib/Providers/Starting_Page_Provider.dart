import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';

class startingpageprovider extends ChangeNotifier{

  int? selectedsection;
  int? selectedfinancialyear;
  String? selectedsectionname;
  String? selectedfinanacialyearname;
  //bool? isenter = false;

  String? imageUrl;
  String? address;

  void getvaluefromselection(
    {
     required int selectionvalue , 
     required int finanacialyearvalue,
     required String sectionname,
     required String finanacialyeaname,
    // required bool isenter,
    String? imageurl,
    String? addressdata
    } ){
    selectedsection = selectionvalue ;
    selectedfinancialyear =finanacialyearvalue;
    selectedsectionname = sectionname;
    selectedfinanacialyearname = finanacialyeaname;
     // isenter = isenter;
   imageUrl = imageurl;
   address = addressdata;
       debugLog('selected section is  == $selectedsection');
       debugLog('selected financialyear is  == $selectedfinancialyear');
       debugLog('selected sectioncontroller is  == $selectedsectionname');
       debugLog('selected financialyearcontroller is  == $selectedfinanacialyearname');

    notifyListeners();
  }

}