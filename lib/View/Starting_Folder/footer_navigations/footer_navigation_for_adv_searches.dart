import 'package:flutter/material.dart';
import 'package:homes/Controllers/AdvanceSearch_Controllers/Advance_Searche_controllers/AdvanceSearch_Controller.dart';
import 'package:homes/Global_Widgets/CustomBottomsheet.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:homes/View/AdvanceSearch_Folder/Advance_Search/advancesearch_screen.dart';
import 'package:flutter_material_design_icons/flutter_material_design_icons.dart';
import 'package:homes/utils/icon_helper/mdi_lookup.dart';
import 'package:provider/provider.dart';

class AdvanceSearchBottomSheet {
  static void show({
    required BuildContext context,
    required List<realavailableoptions> realavailableoptionslist,
    required LoginModel user,
  }) {
    CustomBottomSheet.show(
      context: context,
      headerIcon: Icons.travel_explore,
      headerText: "Advance Searches",
      height: MediaQuery.of(context).size.height * 0.45,
      builder: (context, scrollController) {
        return Padding(
          padding: const EdgeInsets.all(8),
          child: ListView.builder(
            controller: scrollController,
            itemCount: realavailableoptionslist.length,
            itemBuilder: (context, index) {
              final section = realavailableoptionslist[index];
              final details = section.availableoptiondetails ?? [];
              final types = section.type;

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  GestureDetector(
                    onTap: () {
                      navigateToSearchScreens(
                        context: context,
                        details: details,
                        types: types!,
                        user: user,
                      );
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.grey.shade50,
                        border: Border.all(color: Colors.grey),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      margin: const EdgeInsets.symmetric(vertical: 5),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      child: Row(
                        children: [
                          section.icon != null &&
                                  section.icon!.isNotEmpty
                              ? Icon(
                                 mdiFromString(section.icon ?? "check-circle"),
                                  color:
                                      Provider.of<ColorNotifier>(
                                        context,
                                        listen: false,
                                      ).selectedColor,
                                )
                              : Icon(
                                  Icons.person_search,
                                  color:
                                      Provider.of<ColorNotifier>(
                                        context,
                                        listen: false,
                                      ).selectedColor,
                                ),

                          const Padding(
                            padding: EdgeInsets.only(
                              left: 5,
                              right: 8,
                            ),
                            child: SizedBox(
                              width: 1,
                              height: 24,
                              child: DecoratedBox(
                                decoration: BoxDecoration(
                                  color: Color(0xFFBDBDBD),
                                ),
                              ),
                            ),
                          ),

                          Expanded(
                            child: Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment.start,
                              children: [
                                Text(
                                  section.name.toString(),
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 10,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          Icon(
                            Icons.arrow_outward,
                            color:
                                Provider.of<ColorNotifier>(
                                  context,
                                  listen: false,
                                ).selectedColor,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        );
      },
    );
  }

  // SEARCH SCREEN NAVIGATION
  static void navigateToSearchScreens({
    required BuildContext context,
    required List details,
    required int types,
   required LoginModel user,
  }) {
    Future<dynamic>? futureData;

    if (types == 51071) {
      futureData =
          PatientSearchController()
              .fetchPatientSearchData(1, context);

      futureData.then((data) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => SearchResultsScreen(
              currentType: types,
              searchItems: data.data.search,
              user: user,
              opbill: false,
              ipbill: false,
              search_type: "patient search",
              neednavigate: false,
            ),
          ),
        );
      });
    }

    else if (types == 51072) {
      futureData =
          PatientSearchController()
              .fetchPatientSearchData(8, context);

      futureData.then((data) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => SearchResultsScreen(
              currentType: types,
              searchItems: data.data.search,
              user: user,
              opbill: false,
              ipbill: false,
              search_type: "doctor search",
              neednavigate: false,
            ),
          ),
        );
      });
    }

    else if (types == 51073) {
      futureData =
          PatientSearchController()
              .fetchPatientSearchData(5, context);

      futureData.then((data) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => SearchResultsScreen(
              currentType: types,
              searchItems: data.data.search,
              user: user,
              opbill: false,
              ipbill: false,
              search_type: "investigation search",
              neednavigate: false,
            ),
          ),
        );
      });
    }
  }
}