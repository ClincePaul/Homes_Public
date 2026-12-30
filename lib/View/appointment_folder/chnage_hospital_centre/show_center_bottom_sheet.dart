import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/CustomBottomsheet.dart';
import 'package:homes/Models/Booking_Screen_Models/chnage_hospital_centre_models/chnage_centre_model.dart';
import 'package:homes/View/appointment_folder/chnage_hospital_centre/change_centre_widget.dart';

void showHospitalCentreSheet({
  required BuildContext context,
  required List<HospitalCentreModel> hospitals,
  required int sectionData,
  required Function(HospitalCentreModel selectedHospital) onselected,
  int? previouslySelectedCode, // 🔥 ADD THIS
}) {
  CustomBottomSheet.show(
    context: context,
    headerText: 'Select Hospital Centre',
    headerIcon: Icons.local_hospital,
    isDismissible: true,
    enableDrag: true,
    child: StatefulBuilder(
      builder: (context, setState) {
        int selectedCode = previouslySelectedCode ?? sectionData;

        void selectHospital(HospitalCentreModel hospital) {
          setState(() {
            selectedCode = hospital.code;
          });

          onselected(hospital);
          Navigator.pop(context);
        }

        return Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: hospitals.length,
                itemBuilder: (context, index) {
                  final hospital = hospitals[index];

                  final isSelected = selectedCode == hospital.code;

                  return Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 3,
                    ),
                    child: InkWell(
                      onTap: () {
                        selectHospital(hospital);
                      },
                      child: ChangeCenterWidget(
                        hospitalName: hospital.hospitalName,
                        address: hospital.address,
                        imageUrl: hospital.hospitalLogo,
                        showChooseOption: true,
                        isSelected: isSelected,
                        onSelectRadio: () {
                          selectHospital(hospital);
                        },
                        changeCentrePressed: () {},
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        );
      },
    ),
  );
}
