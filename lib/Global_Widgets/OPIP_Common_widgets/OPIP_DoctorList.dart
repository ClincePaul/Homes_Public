import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:homes/Global_Widgets/CustomBottomsheet.dart';
import 'package:homes/Global_Widgets/Nodata_image_showing_widget.dart';
import 'package:homes/Global_Widgets/Search_bars/Filter_SearchBar.dart';
import 'package:homes/Global_Widgets/keyboard_Listeners/escape_listener.dart';
import 'package:homes/Models/Booking_Screen_Models/Doctor_List_Model.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:homes/constants/assets_image_constants.dart';
import 'package:homes/utils/platform_checker/platform_utils.dart';
import 'package:provider/provider.dart';

/// ------------------------
/// Highlight Helper
/// ------------------------
Widget highlightText(
  String text,
  String query, {
  required TextStyle style,
}) {
  if (query.trim().isEmpty) {
    return Text(text, style: style);
  }

  final lowerText = text.toLowerCase();
  final lowerQuery = query.toLowerCase();

  final start = lowerText.indexOf(lowerQuery);

  if (start == -1) {
    return Text(text, style: style);
  }

  final end = start + query.length;

  return RichText(
    text: TextSpan(
      style: style,
      children: [
        TextSpan(text: text.substring(0, start)),
        TextSpan(
          text: text.substring(start, end),
          style: style.copyWith(
            backgroundColor: Colors.yellow,
            color: Colors.black,
          ),
        ),
        TextSpan(text: text.substring(end)),
      ],
    ),
  );
}

void openConsultant(
  BuildContext context,
  LoginModel user,
  DoctorsList doctorslist,
  String headertext,
  Function(Doctor) onDoctorSelected,
) {
  final TextEditingController searchController = TextEditingController();
  String searchQuery = '';
  final FocusNode searchFocusNode = FocusNode();

  CustomBottomSheet.show(
    backgroundColor: Colors.white,
    context: context,
    headerIcon: FontAwesomeIcons.userDoctor,
    headerText: headertext,
    builder: (BuildContext context, ScrollController scrollController) {
      return StatefulBuilder(
        builder: (context, setModalState) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (PlatformUtils.isComputer() &&
                searchFocusNode.canRequestFocus &&
                !searchFocusNode.hasFocus) {
              searchFocusNode.requestFocus();
            }
          });

          final query = searchQuery.toLowerCase().trim();

          final List<Doctor> filteredDoctors =
              doctorslist.data.allDoctorList.where((doctor) {
            final name = doctor.username.toLowerCase();
            final hosu = doctor.hosuconsultant.toString().toLowerCase();
            final clinical = doctor.clinicalunit.toLowerCase();

            return query.isEmpty ||
                name.contains(query) ||
                hosu == query || // Exact match only
                clinical.contains(query);
          }).toList()
                ..sort((a, b) {
                  int score(Doctor d) {
                    final name = d.username.toLowerCase();
                    final hosu = d.hosuconsultant.toString().toLowerCase();
                    final clinical = d.clinicalunit.toLowerCase();

                    if (name.startsWith(query)) return 0;
                    if (clinical.startsWith(query)) return 1;
                    if (hosu == query) return 2; // Exact match only

                    if (name.contains(query)) return 3;
                    if (clinical.contains(query)) return 4;

                    return 5;
                  }

                  return score(a).compareTo(score(b));
                });

          return EscBackHandler(
            child: Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewInsets.bottom,
                left: 6,
                right: 6,
              ),
              child: Column(
                children: [
                  SearchBarWidget(
                    width: double.infinity,
                    hintText: "Consultants / Code / Clinical Unit...",
                    hintStyle: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.normal,
                        color: Colors.grey.shade600),
                    onTapOutside: (p0) => FocusScope.of(context).unfocus(),
                    popUpMenu: () => null,
                    needPopUp: false,
                    needOnChanged: true,
                    needController: false,
                    externalController: searchController,
                    externalfocusnode: searchFocusNode,
                    onChanged: (value) {
                      setModalState(() {
                        searchQuery = value;
                      });
                    },
                    onSubmitted: (value) {
                      final query = value.trim().toLowerCase();
                      if (query.isEmpty) return;
                      final matches = doctorslist.data.allDoctorList.where(
                        (doctor) {
                          return doctor.username
                                  .toLowerCase()
                                  .startsWith(query) ||
                              doctor.hosuconsultant.toString().toLowerCase() ==
                                  query ||
                              doctor.clinicalunit.toLowerCase().startsWith(query);
                        },
                      ).toList();
                      if (matches.isEmpty) return;
                      onDoctorSelected(matches.first);
                      Navigator.pop(context);
                    },
                  ),
                  const SizedBox(height: 2),
                  Align(
                    alignment: Alignment.centerRight,
                    child: Padding(
                      padding: const EdgeInsets.only(right: 8.0, bottom: 4),
                      child: Text(
                        "Total consultants: ${filteredDoctors.length}",
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 11,
                          color: Colors.grey.shade800,
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: filteredDoctors.isEmpty
                        ?  Center(
                                child: shownodataimageandmessage(
                                  context,
                                  CommonImages.nomessagefound,
                                  120,
                                  170,
                                  'No data found !!',
                                  false,
                                  '',
                                  Colors.grey,
                                ),
                              )
                        : ListView.builder(
                            controller: scrollController,
                            itemCount: filteredDoctors.length,
                            itemBuilder: (context, index) {
                              final doctor = filteredDoctors[index];
            
                              return GestureDetector(
                                onTap: () {
                                  onDoctorSelected(doctor);
                                  Navigator.pop(context);
                                },
                                child: Container(
                                  margin: const EdgeInsets.all(4),
                                  padding: const EdgeInsets.all(6),
                                  decoration: BoxDecoration(
                                    color:
                                        const Color.fromARGB(255, 249, 250, 252),
                                    border: Border.all(
                                      width: 1,
                                      color: Colors.black26,
                                    ),
                                  ),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      /// Doctor Name + Consultant Code
                                      Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                            mainAxisAlignment: MainAxisAlignment.start,
                                        children: [
                                          FaIcon(
                                            FontAwesomeIcons.userDoctor,
                                            size: 15,
                                            color: Provider.of<ColorNotifier>(
                                                    context)
                                                .selectedColor,
                                          ),
                                          const SizedBox(width: 5),
                                          Expanded(
                                            child: Wrap(
                                              crossAxisAlignment:
                                                  WrapCrossAlignment.center,
                                              children: [
                                                highlightText(
                                                  doctor.username,
                                                  searchQuery,
                                                  style: const TextStyle(
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: 11.5,
                                                    color: Colors.black87,
                                                  ),
                                                ),
                                                const SizedBox(width: 3),
                                                highlightText(
                                                  " (${doctor.hosuconsultant})",
                                                  searchQuery,
                                                  style: const TextStyle(
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: 12,
                                                    color: Color.fromARGB(
                                                        255, 8, 73, 126),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
            
                                      const SizedBox(height: 6),
            
                                      /// Clinical Unit
                                      Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                            mainAxisAlignment: MainAxisAlignment.start,
                                        children: [
                                          Icon(
                                            Icons.add_home_work,
                                            size: 11,
                                            color: Provider.of<ColorNotifier>(
                                                    context)
                                                .selectedColor,
                                          ),
                                          const SizedBox(width: 6),
                                          Expanded(
                                            child: highlightText(
                                              doctor.clinicalunit,
                                              searchQuery,
                                              style: const TextStyle(
                                                fontSize: 11,
                                                fontWeight: FontWeight.w500,
                                                color: Colors.black87,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                  ),
                ],
              ),
            ),
          );
        },
      );
    },
  );
}
