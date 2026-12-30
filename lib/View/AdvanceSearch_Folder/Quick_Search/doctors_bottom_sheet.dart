import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:homes/Global_Widgets/Cards/Doctor_Card/Doctortile.dart';
import 'package:homes/Global_Widgets/CustomBottomsheet.dart';
import 'package:homes/Global_Widgets/Search_bars/Filter_SearchBar.dart';
import 'package:homes/Global_Widgets/Selection_Containers_insidelist.dart';
import 'package:homes/Models/Booking_Screen_Models/Doctor_List_Model.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/utils/platform_checker/platform_utils.dart';

void openDoctorsBottomSheet({
  required BuildContext context,
  required List<Doctor> doctors,
  required LoginModel user,
  Function(String doctorName, int hosuDoctor)? onSelected,
  required bool showConsultants,
}) {
  final TextEditingController filtersearchcontroller =
      TextEditingController();
  final FocusNode filterDoctorsFocusNode = FocusNode();

  /// 👨‍⚕️ Doctors (full list)
  List<Doctor> filteredDoctors = List.from(doctors);

  /// 🏥 Unique Clinical Units
  final List<String> uniqueClinicalUnits =
      doctors.map((d) => d.clinicalunit).toSet().toList();
      
      
  final List<int> uniquehosuClinicalUnits =
      doctors.map((d) => d.hosuclinicalunit).toSet().toList();

  List<String> filteredClinicalUnits = List.from(uniqueClinicalUnits);
  List<int> filteredhosuClinicalUnits = List.from(uniquehosuClinicalUnits);
 if(PlatformUtils.isComputer()){
   filterDoctorsFocusNode.requestFocus();
  }
  CustomBottomSheet.show(
    context: context,
    headerIcon: Icons.person,
    headerText: 'Select Consultant',
    backgroundColor: Colors.white,
    builder: (context, scrollController) {
      return StatefulBuilder(
        builder: (context, setModalState) {
          /// 🔍 FILTER FUNCTION
          void filterDoctors(String value) {
            final query = value.toLowerCase().trim();

            setModalState(() {
              if (showConsultants) {
                /// 👨‍⚕️ Filter doctors
                if (query.isEmpty) {
                  filteredDoctors = List.from(doctors);
                } else {
                  filteredDoctors = doctors.where((doctor) {
                    return doctor.username
                            .toLowerCase()
                            .contains(query) ||
                        doctor.hosuconsultant
                            .toString() == query;
                  }).toList();
                }
              } else {
                /// 🏥 Filter UNIQUE clinical units
                if (query.isEmpty) {
                  filteredClinicalUnits =
                      List.from(uniqueClinicalUnits);
                } else {
                  filteredClinicalUnits = uniqueClinicalUnits
                      .where(
                        (unit) =>
                            unit.toLowerCase().contains(query),
                      )
                      .toList();
                }
              }
            });
          }

          return SizedBox(
            height: MediaQuery.of(context).size.height * 0.8,
            child: Column(
              children: [
                /// 🔎 SEARCH BAR
                Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 8, vertical: 3),
                  child: SearchBarWidget(
                    width:double.infinity,
                    hintText: showConsultants
                        ? "Search Consultants..."
                        : "Search Department...",
                    needController: false,
                    externalController: filtersearchcontroller,
                    externalfocusnode: filterDoctorsFocusNode,
                    needOnChanged: true,
                    needonclear: true,
                    needPopUp: false,
                    popUpMenu: () => null,
                    onTapOutside: (_) =>
                        FocusScope.of(context).unfocus(),
                    onChanged: filterDoctors,
                    onCleared: () {
                      filtersearchcontroller.clear();
                      filterDoctors('');
                      filterDoctorsFocusNode.requestFocus();
                    },
                    cancelpressfunction: true,
                    onCancelPressed: () {
                      filtersearchcontroller.clear();
                      filterDoctors('');
                      filterDoctorsFocusNode.requestFocus();
                    },
                  ),
                ),

                const SizedBox(height: 6),

                /// 📋 LIST
                Expanded(
                  child: showConsultants
                      ? ListView.builder(
                          itemCount: filteredDoctors.length,
                          itemBuilder: (context, index) {
                            final doctor =
                                filteredDoctors[index];

                            return DoctorTile(
                              ShowTokenhistory: false,
                              needEndSliding: false,
                              showPhoneTokensInsteadOfAllTokens:
                                  false,
                              fromadvancesearch: false,
                              showinvestigationimage: false,
                              offtheswipe: false,
                              experience:
                                  doctor.experience ?? '',
                              displayenglish:
                                  doctor.displayenglish,
                              consultationremarks:
                                  doctor.consultationremarks,
                              hosuconsultant:
                                  doctor.hosuconsultant,
                              user: user,
                              rating: doctor.reviewstar
                                  .toDouble()
                                  .toString(),
                              imageUrl: doctor.imageurl,
                              opDays: doctor.opdays
                                  .map((d) => d.day)
                                  .toList(),
                              consultationdays: doctor
                                  .consultationdays
                                  .map((d) => d.day)
                                  .toList(),
                              patientName: '',
                              name: doctor.username,
                              clinicalUnit:
                                  doctor.clinicalunit,
                              currenttoken:
                                  doctor.currenttoken,
                              qualification:
                                  doctor.qualification,
                              leavemessage:
                                  doctor.leavemessage ?? '',
                              leavestatus:
                                  doctor.leavestatus ?? false,
                              recentlyvisited:
                                  doctor.recentlyvisited,
                              autoExpandCardandShowTokens:
                                  false,
                              tokenHistoryTokenTypes: '',
                              gendergroupname:
                                  doctor.gendergroupname ??
                                      '',
                              agecategory:
                                  doctor.agecategory ?? '',
                              currentTokenColor:
                                  doctor.currentTokenColor ??
                                      '',
                              currenttokenStatus:
                                  doctor.currentTokenStatus ??
                                      '',
                              onTap: onSelected != null
                                  ? () {
                                      onSelected(
                                        doctor.username,
                                        doctor.hosuconsultant,
                                      );
                                      Navigator.pop(context);
                                    }
                                  : null,
                            );
                          },
                        )
                      : ListView.builder(
                          itemCount:
                              filteredClinicalUnits.length,
                          itemBuilder: (context, index) {
                            final unitName =
                                filteredClinicalUnits[index];
                             final hosuclinicalUnit = filteredhosuClinicalUnits[index]; 

                            return GestureDetector(
                              onTap: onSelected != null
                                  ? () {
                                      onSelected(unitName,hosuclinicalUnit);
                                      Navigator.pop(context);
                                    }
                                  : null,
                              child: selectioncontainer(
                                context,
                                unitName,
                                FontAwesomeIcons.userDoctor,
                                Icons.arrow_outward,
                                null,
                                null,
                              ),
                            );
                          },
                        ),
                ),
              ],
            ),
          );
        },
      );
    },
  );
}
