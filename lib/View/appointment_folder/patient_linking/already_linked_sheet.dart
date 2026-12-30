import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/Cards/Patient_Card/patient_card_mini/patient_card_helper_general.dart';
import 'package:homes/Global_Widgets/CustomBottomsheet.dart';
import 'package:homes/Global_Widgets/blink_any_widgets/blink_widget.dart';
import 'package:homes/Global_Widgets/keyboard_Listeners/escape_listener.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/Models/Patient_Card_Model.dart';
import 'package:flutter_material_design_icons/flutter_material_design_icons.dart';

void openAlreadyLinkingBottomsheet({
  required BuildContext context,
  required LoginModel user,
  required bool showPatientInfo,
  required bool showpatientHistory,
  required bool showBlockScreen,
  required bool showUnblockScreen,
  required PatientCardModel? patientData,
}) {
  CustomBottomSheet.show(
    context: context,
    gapbtheadbody: 6,
    backgroundColor: Colors.white,
    headerText: "Patient Link",
    headerIcon: Icons.add_link,
    height: MediaQuery.of(context).size.height * 0.7,
    headericonSize: 25,
    builder: (context, scrollController) {
      return StatefulBuilder(
        builder: (context, setState) {
          return EscBackHandler(
            child: Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewInsets.bottom,
                top: 6,left: 6,right: 6
              ),
              child: SingleChildScrollView(
                controller: scrollController,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const SizedBox(
                      height: 10,
                    ),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 10),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(5),
                        color: const Color.fromARGB(255, 38, 124, 44),
                        border: Border.all(
                          color: Colors.grey.shade400,
                          width: 1,
                        ),
                      ),
                      child: BlinkingWidget(
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(top: 2),
                              child: Icon(
                                MdiIcons.handPointingRight, // 👉 pointing right hand
                                color: Colors.white,
                                size: 24,
                              ),
                            ),
                            const SizedBox(width: 5),
                            Text(
                              patientData?.patientAlreadyLinkedMessage ?? '',
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 15,
                    ),
                    showPatientCardGeneral(
                      clearAfterBlock: () {},
                      patientData: patientData!,
                      showBedScreenSize: false,
                      user: user,
                      whichScreen: 'Registration_Screen',
                      gotoScreens: () {},
                      message: '',
                      navigatetoscreens: false,
                      showPatientInfo: false,
                      showpatientHistory: showpatientHistory,
                      showBlockScreen: false,
                      showUnblockScreen: false,
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      );
      
    },
  );
}
