import 'package:flutter/material.dart';
import 'package:homes/Controllers/Registration_Screen_Controllers/registration_screen_controller.dart';
import 'package:homes/Global_Widgets/CustomBottomsheet.dart';
import 'package:homes/Global_Widgets/Selection_Containers_insidelist.dart';
import 'package:homes/Models/Registration_Screen_Models/blood_group_model.dart';
import 'package:homes/constants/color_consts.dart';

void showBloodGroupBottomSheet({
required BuildContext context,
 required List<BloodGroup> bloodGroups,
 required PatientRegistrationController controller,
}
) {
  CustomBottomSheet.show(
    context: context,
    backgroundColor: Colors.white,
    headerText: "Select Blood Group",
    headerIcon: Icons.bloodtype,
    builder: (context, scrollController) {
      return bloodGroups.isNotEmpty
          ? Container(
              padding: const EdgeInsets.all(5),
              color: ColorConstants.dialogueboxcolor,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Divider(
                    thickness: 1,
                    color: Colors.blueGrey.shade200,
                  ),
                  Expanded(
                    child: ListView.builder(
                      controller: scrollController,
                      itemCount: bloodGroups.length,
                      itemBuilder: (context, index) {
                        final bloodGroup = bloodGroups[index];

                        return Padding(
                          padding:
                              const EdgeInsets.only(bottom: 8),
                          child: GestureDetector(
                            onTap: () {
                              controller.bloodGroupController.text = bloodGroup.displayvalue;

                            

                              Navigator.pop(context);
                            },
                            child: selectioncontainer(
                              context,
                              bloodGroup.displayvalue,
                              Icons.bloodtype,
                              null,
                              null,
                              null,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            )
          : Center(
              child: Column(
                mainAxisAlignment:
                    MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.bloodtype,
                    size: 80,
                    color: Colors.red.shade200,
                  ),
                  const SizedBox(height: 5),
                  const Text(
                    "No blood groups available",
                    style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.grey,
                        fontSize: 14),
                  ),
                ],
              ),
            );
    },
  );
}