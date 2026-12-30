import 'package:flutter/material.dart';
import 'package:homes/Controllers/AdvanceSearch_Controllers/Advance_Searche_controllers/AdvanceSearch_Controller.dart';
import 'package:homes/Models/AdvanceSearch_Models/AdvanceSearch_Model.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/View/AdvanceSearch_Folder/Advance_Search/AdvanceSearch_Screen.dart';

Future<PatientSearchModel>? futureData;

void showDoctorSearch(BuildContext context, LoginModel user) async {  
  final data =
      await PatientSearchController().fetchPatientSearchData(8, context);
  if (data != null) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => SearchResultsScreen(
          currentType: 51072,
          searchItems: data.data.search,
          user: user,
          search_type: "doctor search",
          neednavigate: false,
          passingPoint: "Doctor",
        ),
      ),
    );
  }
}


// void showinvestigationsearch(BuildContext context, LoginModel user) {
  
//   futureData = PatientSearchController().fetchPatientSearchData(5, context);

//   futureData?.then((data) {
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (context) => SearchResultsScreen(
//           searchItems: data.data.search,
//           currentType: 51073,
//           user: user,
//           search_type: "investigation search",
//           neednavigate: false,
//         ),
//       ),
//     );
//   });
// }

Future<int?> showinvestigationsearch(BuildContext context, LoginModel user) async {
  final data = await PatientSearchController().fetchPatientSearchData(5, context);
  
  if (!context.mounted) return null;
  
  final result = await Navigator.push<int?>(
    context,
    MaterialPageRoute(
      builder: (context) => SearchResultsScreen(
        searchItems: data.data.search,
        currentType: 51073,
        user: user,
        search_type: "investigation search",
        neednavigate: false,
      ),
    ),
  );
  
  return result; // this will be the selected InvestigationsModel or null
}


void showpatientsearch({
  required BuildContext context,
  required LoginModel user,
  required bool neednavigation,
  required bool searchfromopbillingscreen,
  required bool searchfromipbillingscreeen,
  required bool searchfrombookingscreen,
  bool? showPhoneTokensInsteadOfAllTokens,
  required bool postponeAvailable,
  required bool searchFromIpConsultation,
}) {
  futureData = PatientSearchController().fetchPatientSearchData(1, context);
  futureData?.then((data) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => SearchResultsScreen(
          searchItems: data.data.search,
          user: user,
          opbill: searchfromopbillingscreen,
          currentType: 51071,
          ipbill: searchfromipbillingscreeen,
          search_type: "patient search",
          searchonbooking: searchfrombookingscreen,
          neednavigate: neednavigation,
          showPhoneTokensInsteadOfAllTokens: showPhoneTokensInsteadOfAllTokens,
          showPostponeOptionInAppointmentCard: postponeAvailable,
          searchFromIpConsultation: searchFromIpConsultation,
        ),
      ),
    );
  });
}
