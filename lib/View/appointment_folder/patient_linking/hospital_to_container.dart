import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:homes/Global_Widgets/Cards/Patient_Card/patient_card_mini/patient_card_helper_general.dart';
import 'package:homes/Global_Widgets/Emptywidget.dart';
import 'package:homes/Global_Widgets/Search_bars/Searchbar_with_button.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/Models/Patient_Card_Model.dart';

class HospitalToContainer extends StatelessWidget {
  final TextEditingController searchGeneralIdCtrl;
  final FocusNode searchGeneralFocusnod;
  final Function(String? patientID) onSearchPressed;
  final VoidCallback onCancelPressed;
  final PatientCardModel? selectedPatient;
  final LoginModel user;
  final bool showPatientInfo;
  final bool showpatientHistory;
  final bool showBlockScreen;
  final bool showUnblockScreen;
  final Map<String, dynamic> hospitalConfig;

  const HospitalToContainer(
      {super.key,
      required this.searchGeneralFocusnod,
      required this.searchGeneralIdCtrl,
      required this.onSearchPressed,
      required this.onCancelPressed,
      required this.selectedPatient,
      required this.user,
      required this.showPatientInfo,
      required this.showpatientHistory,
      required this.showBlockScreen,
      required this.showUnblockScreen,
      required this.hospitalConfig});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(3),
      child: Container(
        padding: const EdgeInsets.all(5),
        decoration: BoxDecoration(
          border: Border.all(
            width: 2,
            color:
                hospitalConfig["Linked_To_border_Color"] ?? Colors.pinkAccent,
          ),
          color: hospitalConfig["Linked_To_bg_Color"] ?? Colors.red.shade50,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 5),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(
                    Icons.person,
                    size: 18,
                  ),
                  const SizedBox(
                    width: 5,
                  ),
                  Text(
                    hospitalConfig["Linked_To_Headline_Text"] ??
                        "Search Patient ID",
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            SearchBarWithButton(
              width: double.infinity,
              searchValue: searchGeneralIdCtrl,
              focusNode: searchGeneralFocusnod,
              hintText: 'Search Patient ID',
              onPressed: () {
                onSearchPressed(searchGeneralIdCtrl.text);
              },
              onSubmitted: (_) {
                onSearchPressed(searchGeneralIdCtrl.text);
              },
              onCancelPressed: () {
                onCancelPressed();
              },
            ),
            const SizedBox(height: 6),
            if (selectedPatient != null) ...[
              showPatientCardGeneral(
                  clearAfterBlock: () {},
                  patientData: selectedPatient!,
                  showBedScreenSize: false,
                  user: user,
                  whichScreen: 'Registration_Screen',
                  gotoScreens: () {},
                  message: '',
                  navigatetoscreens: false,
                  showPatientInfo: false,
                  showpatientHistory: false, //in order to work uncmd the  patientdetails of patient card inside booking screens
                  showBlockScreen: false,
                  showUnblockScreen: false),
            ] else ...[
              const Center(
                child: Padding(
                  padding: EdgeInsets.all(8.0),
                  child: EmptyWidget(
                    message: 'Search for a Patient to start',
                    messageTextColor: Colors.grey,
                    color: Color.fromARGB(255, 82, 94, 119),
                    main: 'Search Patient ID',
                    mainTextColor: Color.fromARGB(255, 82, 94, 119),
                    icon: FontAwesomeIcons.userTie,
                    iconsize: 28,
                  ),
                ),
              ),
            ]
          ],
        ),
      ),
    );
  }
}
