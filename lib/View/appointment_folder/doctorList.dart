import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:homes/Controllers/Booking_Screen_Controllers/Doctor_List_Controllers.dart';
import 'package:homes/Global_Widgets/Cards/Doctor_Card/Doctortile.dart';
import 'package:homes/Global_Widgets/CircularProgressindicators/Square_Shape_Bubble.dart';
import 'package:homes/Global_Widgets/CustomBottomsheet.dart';
import 'package:homes/Global_Widgets/Search_bars/Filter_SearchBar.dart';
import 'package:homes/Global_Widgets/keyboard_listeners/escape_listener.dart';
import 'package:homes/Models/Booking_Screen_Models/Doctor_List_Model.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/constants/assets_image_constants.dart';
import 'package:homes/constants/color_consts.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/utils/platform_checker/platform_utils.dart';

final doctorlistcontroller = DoctorListController();
bool guardDoctorsListNearSearchBar = false;

Future<void> loadDoctorListForBookingScreen({
  required BuildContext context,
  required LoginModel user,
  required bool forPhoneBooking,
  required int hospitalCentreCode,
}) async {
  if (guardDoctorsListNearSearchBar) return;

  guardDoctorsListNearSearchBar = true;

  try {
    // SHOW LOADING
    showDialog(
      context: context,
      barrierDismissible: false,
      useRootNavigator: true,
      builder: (_) => const Center(child: CustomProgressIndicator()),
    );

    final result = await doctorlistcontroller.doctorCards();

    // CLOSE LOADING FIRST
    if (Navigator.of(context, rootNavigator: true).canPop()) {
      Navigator.of(context, rootNavigator: true).pop();
    }

    if (result != null && result.data.allDoctorList.isNotEmpty) {
      OpendoctorsbottomsheetForBooking(
          result, context, user, forPhoneBooking, hospitalCentreCode);
    } else {
      CoreConsts().showCustomSnackBar(
        leading: FontAwesomeIcons.arrowUpRightFromSquare,
        context: context,
        showCloseIcon: true,
        borderColor: ColorConstants.brightOrange2,
        message: "Consultants Unavailable",
        subMessage: "No consultants found",
        color: Colors.orangeAccent.shade700,
        duration: 4,
      );
    }
  } catch (e) {
    // CLOSE LOADING IF ERROR
    if (Navigator.of(context, rootNavigator: true).canPop()) {
      Navigator.of(context, rootNavigator: true).pop();
    }

    CoreConsts().showCustomSnackBar(
      leading: FontAwesomeIcons.arrowUpRightFromSquare,
      context: context,
      showCloseIcon: true,
      borderColor: ColorConstants.brightOrange2,
      message: "Consultants Unavailable",
      subMessage: "An error occurred while retrieving the consultant list",
      color: Colors.orangeAccent.shade700,
      duration: 4,
    );
  } finally {
    guardDoctorsListNearSearchBar = false;
  }
}

void OpendoctorsbottomsheetForBooking(
    DoctorsList doctorslist,
    BuildContext context,
    LoginModel user,
    bool forPhoneBooking,
    int hospitalCentreCode) {
  final TextEditingController searchController = TextEditingController();
  String searchQuery = '';
  final FocusNode searchFocusNode = FocusNode();

  if (PlatformUtils.isComputer()) {
    SchedulerBinding.instance.addPostFrameCallback((_) {
      if (searchFocusNode.canRequestFocus) {
        searchFocusNode.requestFocus();
      }
    });
  }

  CustomBottomSheet.show(
    backgroundColor: Colors.white,
    context: context,
    headerIcon: FontAwesomeIcons.userDoctor,
    headerText: 'Consultant List',
    builder: (BuildContext context, ScrollController scrollController) {
      return StatefulBuilder(
        builder: (context, setModalState) {
          final String query = searchQuery.toLowerCase().trim();
          final List<Doctor> allDoctors = doctorslist.data.allDoctorList;

            final List<Doctor> filteredDoctors = allDoctors.where((doctor) {
            final name = doctor.username.toLowerCase();
            final hosuconsultant = doctor.hosuconsultant.toString();
            return name.contains(query) || hosuconsultant == query;
          }).toList();

          return EscBackHandler(
            child: Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewInsets.bottom,
                left: 6,
                right: 6,
                top: 0,
              ),
              child: Column(
                children: [
                  // Search bar
                  SearchBarWidget(
                    width: double.infinity,
                    hintText: "Search doctor...",
                    onTapOutside: (_) => FocusScope.of(context).unfocus(),
                    externalfocusnode: searchFocusNode,
                    popUpMenu: () => null,
                    needPopUp: false,
                    needOnChanged: true,
                    needController: false,
                    externalController: searchController,
                    onChanged: (value) {
                      setModalState(() {
                        searchQuery = value; // update search query
                      });
                    },
                  ),
                  const SizedBox(height: 8),

                  // Doctor list
                  Expanded(
                    child: filteredDoctors.isEmpty
                        ? Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Image.asset(
                                CommonImages.nomessagefound,
                                height: 100,
                                width: 180,
                              ),
                              const Text(
                                'No Results Found !!',
                                style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.grey),
                              ),
                            ],
                          )
                        : ListView.builder(
                            itemCount: filteredDoctors.length,
                            itemBuilder: (context, index) {
                              final doctor = filteredDoctors[index];

                              return DoctorTile(
                                ShowTokenhistory: true,
                                needEndSliding: false,
                                showPhoneTokensInsteadOfAllTokens:
                                    forPhoneBooking,
                                fromadvancesearch: false,
                                showinvestigationimage: false,
                                offtheswipe: false,
                                experience: doctor.experience ?? '',
                                displayenglish: doctor.displayenglish,
                                consultationremarks: doctor.consultationremarks,
                                hosuconsultant: doctor.hosuconsultant,
                                //patient: _selectedPatient,
                                user: user,
                                rating: doctor.reviewstar.toDouble().toString(),
                                imageUrl: doctor.imageurl,
                                opDays:
                                    doctor.opdays.map((d) => d.day).toList(),
                                consultationdays: doctor.consultationdays
                                    .map((d) => d.day)
                                    .toList(),
                                patientName: '',
                                //date: datePassed?.toIso8601String() ?? '',
                                name: doctor.username,
                                clinicalUnit: doctor.clinicalunit,
                                currenttoken: doctor.currenttoken,
                                qualification: doctor.qualification,
                                //doctor: doctor,
                                //hopId: int.tryParse(_selectedPatient?.hoppid ?? '0') ?? 0,
                                leavemessage: doctor.leavemessage ?? '',
                                leavestatus: doctor.leavestatus ?? false,
                                recentlyvisited: doctor.recentlyvisited,
                                //availablDaysBottomSheetPressed: _handleProviderDate,
                                //autoExpandCardandShowTokens: cardExpandedforTokenHistory,
                                autoExpandCardandShowTokens: false,
                                tokenHistoryTokenTypes: '',
                                gendergroupname: doctor.gendergroupname ?? '',
                                agecategory: doctor.agecategory ?? '',
                                currentTokenColor:
                                    doctor.currentTokenColor ?? '',
                                currenttokenStatus:
                                    doctor.currentTokenStatus ?? '',
                                showAppChartInDoctorCradsStackPosition: true,
                                hospitalcentrecode: hospitalCentreCode ?? 0,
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
