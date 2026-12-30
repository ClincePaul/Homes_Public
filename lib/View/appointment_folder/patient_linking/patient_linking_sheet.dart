import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:homes/Controllers/Booking_Screen_Controllers/patient_linking_controllers/linking_save_ctrl.dart';
import 'package:homes/Controllers/Booking_Screen_Controllers/patient_linking_controllers/patient_search_ctrl.dart';
import 'package:homes/Global_Widgets/Boxshadow_Container.dart';
import 'package:homes/Global_Widgets/Buttons/Custom_Button.dart';
import 'package:homes/Global_Widgets/Cards/Patient_Card/Patient_BookingCard.dart';
import 'package:homes/Global_Widgets/CircularProgressindicators/Square_Shape_Bubble.dart';
import 'package:homes/Global_Widgets/CustomBottomsheet.dart';
import 'package:homes/Global_Widgets/keyboard_Listeners/escape_listener.dart';
import 'package:homes/Global_Widgets/notifications/FlushBar.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/Models/Patient_Card_Model.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:homes/Services/Http_Service.dart' show HTTPService;
import 'package:homes/View/appointment_folder/patient_linking/hospital_From_container.dart';
import 'package:homes/View/appointment_folder/patient_linking/hospital_to_container.dart';
import 'package:homes/config/hospital_config.dart';
import 'package:homes/constants/color_consts.dart';
import 'package:provider/provider.dart';

void openLinkingBottomsheet({
  required BuildContext context,
  required LoginModel user,
  required bool showPatientInfo,
  required bool showpatientHistory,
  required bool showBlockScreen,
  required bool showUnblockScreen,
  required int hosuHospital,
  String? patientID,
  required PatientCard widget,
}) {
  final TextEditingController searchGeneralIDController =
      TextEditingController();

  final FocusNode seachGeneralFocusnode = FocusNode();

  final LinkedPatientController patientController = LinkedPatientController();
  PatientCardModel? selectedPatient;

  WidgetsBinding.instance.addPostFrameCallback((_) {
    seachGeneralFocusnode.requestFocus();
  });

  final hospitalConfig = HospitalConfig.getConfig(
    HTTPService.linkedFromHospitalName,
  );


  CustomBottomSheet.show(
    context: context,
    gapbtheadbody: 6,
    backgroundColor: Colors.white,
    headerText: "Patient Link",
    headerIcon: Icons.add_link,
    height: MediaQuery.of(context).size.height * 0.9,
    headericonSize: 25,
    builder: (context, scrollController) {
      return StatefulBuilder(
        builder: (context, setState) {

          Future<void> searchPatients(String searchValue) async {
            if (searchValue.trim().isEmpty) return;

            showDialog(
              context: context,
              barrierDismissible: false,
              builder: (_) => const Center(
                child: CustomProgressIndicator(),
              ),
            );

            try {
              final patients = await patientController.fetchLinkedPatientSearch(
                searchValue: searchValue,
                context: context,
              );

              if (!context.mounted) return;
              Navigator.of(context, rootNavigator: true).pop();

              if (patients.isNotEmpty) {
                setState(() {
                  selectedPatient = patients.first;
                });
              } else {
                setState(() {
                  selectedPatient = null;
                });

                // Wait until the dialog is fully removed
                await Future.delayed(const Duration(milliseconds: 100));

                if (context.mounted) {
                  CoreConsts().showFlushBarNotification(
                    context: context,
                    leading: FontAwesomeIcons.circleCheck,
                    showCloseIcon: true,
                    borderColor: ColorConstants.brightOrange,
                    message: "Patient Not Found",
                    subMessage:"No data found with this ID ${searchGeneralIDController.text}",
                    color: ColorConstants.brightOrange,
                    duration: 2,
                  );
                }
              }
            } catch (e) {
              if (!context.mounted) return;

              if (Navigator.of(context, rootNavigator: true).canPop()) {
                Navigator.of(context, rootNavigator: true).pop();
              }

              setState(() {
                selectedPatient = null;
              });
            }
          }

          bool validateMatching() {
            final hospitalToDOB = selectedPatient?.age;
            final hospitalFromDOB = widget.age;

            final hospitalToPhoneNo = selectedPatient?.phoneNumber;
            final hospitalFromPhoneNo = widget.phone;

            if (hospitalToDOB == null ||
                hospitalToDOB.isEmpty ||
                hospitalFromDOB == null ||
                hospitalFromDOB.isEmpty ||
                hospitalToPhoneNo == null ||
                hospitalToPhoneNo.isEmpty ||
                hospitalFromPhoneNo == null ||
                hospitalFromPhoneNo.isEmpty) {
              return false;
            }

            if (hospitalFromDOB == hospitalToDOB &&
                hospitalFromPhoneNo == hospitalToPhoneNo) {
              return true;
            }

            return false;
          }

          return EscBackHandler(
            child: SafeArea(
              child: Padding(
                padding: EdgeInsets.only(
                  bottom: MediaQuery.of(context).viewInsets.bottom,
                ),
                child: Container(
                  padding: const EdgeInsets.all(3),
                  color: ColorConstants.dialogueboxcolor,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      HospitalFromContainer(
                        widget: widget,
                        hospitalConfig: hospitalConfig,
                      ),
                      const SizedBox(height: 10),
                      Center(
                        child: customContainerWithNeumorphism(
                            height: 30,
                            width: 30,
                            border: Border.all(width: 1, color: Colors.black26),
                            offsetX: 0,
                            offsetY: 0,
                            color: Colors.white,
                            blurRadius: 0,
                            child: const Icon(
                              Icons.sync,
                              size: 24,
                            )),
                      ),
                      const SizedBox(height: 10),
                      HospitalToContainer(
                        hospitalConfig: hospitalConfig,
                        onCancelPressed: () {   
                          setState(() {
                            selectedPatient = null;
                          });
                        },
                        onSearchPressed: (patientID) {
                          searchPatients(patientID ?? '');
                        },
                        searchGeneralFocusnod: seachGeneralFocusnode,
                        searchGeneralIdCtrl: searchGeneralIDController,
                        selectedPatient: selectedPatient,
                        showBlockScreen: showBlockScreen,
                        showPatientInfo: showPatientInfo,
                        showUnblockScreen: showUnblockScreen,
                        showpatientHistory: showpatientHistory,
                        user: user,
                      ),
                      const SizedBox(height: 15),
                      if (selectedPatient?.hoppid != null) ...[
                        const Spacer(),
                        Padding(
                          padding: const EdgeInsets.only(left: 2, right: 2),
                          child: SizedBox(
                            width: double.infinity,
                            child: CustomButton(
                              height: 48,
                              onPressed: () async {
                                final result = validateMatching();
            
                                if (result == true) {
                                  final patientLinkedDataSaveCtrl =
                                      PatientLinkedDataSveController();
            
                                  final result = await patientLinkedDataSaveCtrl
                                      .saveLinkedData(
                                          context: context,
                                          hosuhospital: hosuHospital,
                                          hospitalToHopapatient: int.tryParse(
                                                  selectedPatient?.hoppid ??
                                                      '') ??
                                              0,
                                          hospitalFromHopapatient:
                                              widget.hopapatint);
            
                                  if (result != null) {
                                    Navigator.pop(context);
                                    CoreConsts().showCustomSnackBar(
                                      leading: Icons.check_circle,
                                      context: context,
                                      showCloseIcon: true,
                                      borderColor: Colors.green,
                                      message: "Patient Linked Successfully",
                                      subMessage:
                                          "Patient linking completed successfully.",
                                      color: Colors.green,
                                      duration: 3,
                                    );
                                  } else {
                                    // API failed or save failed
                                    CoreConsts().showCustomSnackBar(
                                      leading: Icons.error,
                                      context: context,
                                      showCloseIcon: true,
                                      borderColor: Colors.red,
                                      message: "Patient Linking Failed",
                                      subMessage:
                                          "Unable to link patient. Please try again later.",
                                      color: Colors.red,
                                      duration: 3,
                                    );
                                  }
                                } else {
                                  if (context.mounted) {
                                    CoreConsts().showFlushBarNotification(
                                      context: context,
                                      leading: FontAwesomeIcons.circleCheck,
                                      showCloseIcon: true,
                                      borderColor: ColorConstants.brightOrange,
                                      message: "Patient Details Mismatch",
                                      subMessage:
                                          "Date of birth or phone number does not match. Please verify the patient details.",
                                      color: ColorConstants.brightOrange,
                                      duration: 4,
                                    );
                                  }
                                }
                              },
                              text: 'Link Patient',
                              backgroundColor: Provider.of<ColorNotifier>(context)
                                  .selectedColor,
                              fontSize: 12.5,
                              icon: Icons.add_link,
                              iconSize: 25,
                              showVertically: true,
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(5)),
                            ),
                          ),
                        )
                      ]
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      );
    },
  );
}
