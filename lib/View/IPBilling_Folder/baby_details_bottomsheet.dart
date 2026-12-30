import 'package:flutter/material.dart';
import 'package:homes/Controllers/IP_Billing_Controllers/baby_details_controller.dart';
import 'package:homes/Global_Widgets/Buttons/Custom_Button.dart';
import 'package:homes/Global_Widgets/CustomBottomsheet.dart';
import 'package:homes/Global_Widgets/Custom_TextFields/Advance_Refund_Textfield.dart';
import 'package:homes/Global_Widgets/Nodata_image_showing_widget.dart';
import 'package:homes/Global_Widgets/Search_bars/Searchbar_with_button.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:homes/constants/assets_image_constants.dart';
import 'package:homes/utils/input_formaters/no_entry_formater.dart';
import 'package:flutter_material_design_icons/flutter_material_design_icons.dart';
import 'package:provider/provider.dart';

void babyDetails({
  required BuildContext context,
  required double screenWidth,
  required TextEditingController babySearchCtrl,
  required TextEditingController babyNameController,
  required TextEditingController babySexController,
  required TextEditingController babyAgeController,
  required TextEditingController babyConsultantController,
  required Function(int babyHopapatient) onSaved,
  required VoidCallback onClose,
}) async {
  const TextStyle labelStyle = TextStyle(
      fontSize: 10.3, color: Color(0xFF455A64), fontWeight: FontWeight.w500);

  const TextStyle hintStyle = TextStyle(
      fontSize: 10.3, color: Color(0xFF455A64), fontWeight: FontWeight.w500);

  const TextStyle textStyle = TextStyle(
    fontSize: 12, // Customize text font size inside the TextField
    color: Colors.black, // Customize color
    fontWeight: FontWeight.bold, // Customize text weight
  );
  final Color borderColor = Colors.grey.shade500;
  int babyHopapatient = 0;
  String babayDisplaymessage = '';
  final BabyDetailsController controller = BabyDetailsController();

  Future<void> getBabyDetails(StateSetter setState) async {
    if (babySearchCtrl.text.isEmpty) return;

    try {
      final result = await controller.fetchBabyDetails(
          context: context, babyID: babySearchCtrl.text.trim());

      final data = result.data;
       setState(() {
      babyNameController.text = data.patientName ?? '';
      babySexController.text = data.gender == 'F'
          ? 'Female'
          : data.gender == 'M'
              ? 'Male'
              : 'Other';
      babyAgeController.text = data.age.toString();
      babyConsultantController.text = data.admittedConsultantName ?? '';
      babayDisplaymessage = data.displayMessage ?? '';
      babyHopapatient = data.hopaPatient;
    });

    } catch (e) {
      //
    }
  }

  CustomBottomSheet.show(
    context: context,
    headerIcon: MdiIcons.humanFemaleBoy,
    headerText: 'Baby Details',
    onClose: () {
      onClose.call();
      babayDisplaymessage = '';
      Navigator.pop(context);
    },
    builder: (context, scrollController) {
      return StatefulBuilder(
        builder: (BuildContext context, StateSetter setState) {
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                SearchBarWithButton(
                  searchValue: babySearchCtrl,
                  onPressed: () {
                    getBabyDetails(setState);
                  },
                  onSubmitted: (_) {
                    getBabyDetails(setState);
                  },
                  onCancelPressed: () {
                    babyNameController.clear();
                    babySexController.clear();
                    babyAgeController.clear();
                    babyConsultantController.clear();
                  },
                  hintText: 'Baby ID...',
                  width: double.infinity,
                ),
                const SizedBox(
                  height: 12,
                ),
                if (babayDisplaymessage.isEmpty) ...[
                  SizedBox(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        RefNumberTextField(
                          isEditable: true,
                          hintText: 'Name', // Pass custom hint text
                          controller: babyNameController,
                          labelText: 'Name:',
                          labelStyle: labelStyle,
                          textStyle: textStyle,
                          hintStyle: hintStyle,
                          borderColor: borderColor,
                          inputFormatters: [NoInputFormatter()],
                        ),
                        RefNumberTextField(
                          isEditable: true,
                          hintText: 'Sex', // Pass custom hint text
                          controller: babySexController,
                          labelText: 'Sex:',
                          labelStyle: labelStyle,
                          textStyle: textStyle,
                          hintStyle: hintStyle,
                          borderColor: borderColor,
                          inputFormatters: [NoInputFormatter()],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(
                    height: 12,
                  ),
                  SizedBox(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        RefNumberTextField(
                          isEditable: true,
                          hintText: 'Age', // Pass custom hint text
                          controller: babyAgeController,
                          labelText: 'Age:',
                          labelStyle: labelStyle,
                          textStyle: textStyle,
                          hintStyle: hintStyle,
                          borderColor: borderColor,
                          inputFormatters: [NoInputFormatter()],
                        ),
                        RefNumberTextField(
                          isEditable: true,
                          hintText: 'Consultant', // Pass custom hint text
                          controller: babyConsultantController,
                          labelText: 'Consultant:',
                          labelStyle: labelStyle,
                          textStyle: textStyle,
                          hintStyle: hintStyle,
                          borderColor: borderColor,
                          inputFormatters: [NoInputFormatter()],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(
                    height: 30,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 8),
                    child: CustomButton(
                      onPressed: () {
                        onSaved.call(babyHopapatient);
                        Navigator.pop(context);
                      },
                      icon: Icons.save,
                      text: 'Save',
                      backgroundColor:
                          Provider.of<ColorNotifier>(context).selectedColor,
                    ),
                  )
                ] else...[
                  const SizedBox(height: 50),
                  shownodataimageandmessage(
                    context,
                    CommonImages.nomessagefound,
                    120,
                    170,
                    babayDisplaymessage,
                    false,
                    '',
                    Colors.grey,
                  )
                ]
              ],
            ),
          );
        },
      );
    },
  );
}
