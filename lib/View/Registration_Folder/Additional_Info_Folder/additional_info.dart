import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:homes/Controllers/Registration_Screen_Controllers/registration_screen_controller.dart';
import 'package:homes/Controllers/Registration_Screen_Controllers/additional_info_dialoguebox.dart';
import 'package:homes/Global_Widgets/Buttons/Custom_Button.dart';
import 'package:homes/Global_Widgets/CustomBottomsheet.dart';
import 'package:homes/Global_Widgets/Custom_TextFields/Advance_Refund_Textfield.dart';
import 'package:homes/Global_Widgets/Search_bars/Filter_SearchBar.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Global_Widgets/keyboard_listeners/escape_listener.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:homes/constants/color_consts.dart';
import 'package:homes/View/Registration_Folder/Additional_Info_Folder/additional_info_dialoguebox.dart';
import 'package:homes/utils/input_formaters/backspace_inputformaters.dart';
import 'package:flutter_material_design_icons/flutter_material_design_icons.dart';
import 'package:provider/provider.dart';

void openAdditionalInfoBottomsheet({
  required BuildContext context,
  required PatientRegistrationController controller,
}) {
  const TextStyle labelStyle = TextStyle(
      fontSize: 11, color: Color(0xFF455A64), fontWeight: FontWeight.w500);

  const TextStyle textStyle = TextStyle(
    fontSize: 12, // Customize text font size inside the TextField
    color: Colors.black, // Customize color
    fontWeight: FontWeight.bold, // Customize text weight
  );

  const TextStyle hintStyle =
      TextStyle(fontSize: 12, color: Colors.grey, fontWeight: FontWeight.w400);
  Color borderColor = Colors.blueGrey.shade800;
  const double textfieldheight = 40;

  if (controller.membernameController.text.isEmpty) {
    controller.membernameController.text = controller.firstNameController.text;
  }

  if (controller.selectedAvailabilityValue.value.isEmpty) {
    controller.selectedAvailabilityValue.value = 'no';
  }

  if (controller.selectedHeadofFamilyValue.value.isEmpty) {
    controller.selectedHeadofFamilyValue.value = 'no';
  }
  void clearAllFields() {
    controller.fatherOrHusband.clear();
    controller.fathOrHusName.clear();
    controller.occupation.clear();
    controller.martialStatus.clear();
    controller.religion.clear();
    controller.parish.clear();
    controller.insurance.clear();
    controller.panchayatController.clear();
    controller.wardController.clear();
    controller.rationcardnoController.clear();
    controller.cardtypeController.clear();
    controller.membernameController.clear();
    controller.anualincomeController.clear();
    controller.panCardNOController.clear();

    controller.religionDataValue = '';
    controller.occupationDataValue = '';
    controller.martialStatusDataValue = '';
    controller.insuranceDataValue = '';
    controller.panchayatDataValue = '';
    controller.wardDataValue = '';
    controller.cardTypeDataValue = '';
    controller.selectedAvailabilityValue.value = '';
    controller.selectedHeadofFamilyValue.value = '';
  }

  /// Fetches API data and returns a List of items
  Future<List<Map<String, dynamic>>> fetchApiData(
      int callingCode, bool isWard) async {
    try {
      final result = await AdditionalInfoDialoguebox()
          .fetchAddInfos(context, callingCode, isWard);

      // result is already List<Map<String,dynamic>>
      if (result.isNotEmpty) {
        return result;
      } else {
        // Return empty list if no data found
        return [];
      }
    } catch (e) {
      debugLog('Error fetching API data: $e');
      return []; // Safe fallback
    }
  }

  final TextInputFormatter allowBackspaceOnlyFormatter =
      TextInputFormatter.withFunction(
    (oldValue, newValue) {
      // Allow only deletions (backspace)
      if (newValue.text.length < oldValue.text.length) {
        return newValue;
      }
      // Block everything else
      return oldValue;
    },
  );

  return CustomBottomSheet.show(
    context: context,
    gapbtheadbody: 8,
    backgroundColor: Colors.white,
    headerText: "Additional Information",
    headerIcon: Icons.person_add,
    builder: (context, scrollController) {
      final height = MediaQuery.of(context).size.height;
      return EscBackHandler(
        child: Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          child: Container(
            padding: const EdgeInsets.all(3),
            color: ColorConstants.dialogueboxcolor,
            child: SingleChildScrollView(
              scrollDirection: Axis.vertical,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  SizedBox(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        RefNumberTextField(
                          height: textfieldheight,
                          isEditable: true,
                          enableTap: true,
                          hintText: 'Father / Husband', // Pass custom hint text
                          hintStyle: hintStyle,
                          controller: controller.fatherOrHusband,
                          labelText: 'Father / Husband:',
                          labelStyle: labelStyle,
                          textStyle: textStyle,
                          prefixIcon: Icons.family_restroom,
                          suffixIcon: Icons.arrow_drop_down,
                          suffixiconSize: 26,
                          borderColor: borderColor,
                          inputFormatters: [allowBackspaceOnlyFormatter],
                          onTap: () async {
                            final dataList = [
                              {"displayvalue": "Father"},
                              {"displayvalue": "Husband"}
                            ];

                            // Now pass the real list to the dialog
                            showaddinfoDialogue(
                              showSearchBar: false,
                              context: context,
                              dataList: dataList,
                              icon: Icons.family_restroom,
                              heading: 'Father / Husband',
                              height: 350,
                              selectedValues: (displayValue, dataValue) {
                                controller.fatherOrHusband.text = displayValue;
                              },
                            );
                          },
                        ),
                        RefNumberTextField(
                          height: textfieldheight,
                          isEditable: true,
                          hintText: 'Enter Name', // Pass custom hint text
                          hintStyle: hintStyle,
                          controller: controller.fathOrHusName,
                          labelText: 'Name:',
                          labelStyle: labelStyle,
                          textStyle: textStyle,
                          prefixIcon: Icons.family_restroom,
                          borderColor: borderColor,
                          inputFormatters: [
                            UpperCaseTextFormatter(),
                            FilteringTextInputFormatter.allow(
                                RegExp(r'[^a-z0-9]')),
                          ],
                        ),
                        const SizedBox(
                          width: 8,
                        ),
                      ],
                    ),
                  ),
                  const Padding(
                    padding:
                        EdgeInsets.only(left: 8, right: 8, top: 22, bottom: 6),
                    child: Text(
                      'General Details',
                      style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: Color.fromARGB(255, 0, 33, 117)),
                    ),
                  ),
                  SizedBox(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        RefNumberTextField(
                          height: textfieldheight,
                          isEditable: true,
                          enableTap: true,
                          hintText: 'Religion', // Pass custom hint text
                          hintStyle: hintStyle,
                          controller: controller.religion,
                          labelText: 'Religion:',
                          labelStyle: labelStyle,
                          textStyle: textStyle,
                          prefixIcon: Icons.temple_hindu,
                          borderColor: borderColor,
                          suffixIcon: Icons.arrow_drop_down,
                          suffixiconSize: 26,
                          inputFormatters: [
                            BackspaceSyncFormatter(
                              onCleared: () {
                                controller.religion.text = '';
                                controller.religionDataValue = '';
                              },
                            ),
                          ],
                          onTap: () async {
                            final dataList = await fetchApiData(59, false);
                            showaddinfoDialogue(
                              context: context,
                              showSearchBar: false,
                              height: 350,
                              dataList: dataList,
                              icon: Icons.temple_hindu,
                              heading: 'Religion',
                              selectedValues: (displayValue, dataValue) {
                                controller.religion.text = displayValue;
                                controller.religionDataValue = dataValue ?? '';
                              },
                            );
                          },
                        ),
                        RefNumberTextField(
                          height: textfieldheight,
                          isEditable: true,
                          hintText: 'Parish', // Pass custom hint text
                          hintStyle: hintStyle,
                          controller: controller.parish,
                          labelText: 'Parish:',
                          labelStyle: labelStyle,
                          textStyle: textStyle,
                          prefixIcon: Icons.church,
                          borderColor: borderColor,
                          inputFormatters: [UpperCaseTextFormatter()],
                        ),
                        const SizedBox(
                          width: 8,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(
                    height: 6,
                  ),
                  SizedBox(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        RefNumberTextField(
                          height: textfieldheight,
                          isEditable: true,
                          enableTap: true,
                          hintText: 'Occupation', // Pass custom hint text
                          hintStyle: hintStyle,
                          controller: controller.occupation,
                          labelText: 'Occupation:',
                          labelStyle: labelStyle,
                          textStyle: textStyle,
                          prefixIcon: Icons.work,
                          borderColor: borderColor,
                          suffixIcon: Icons.arrow_drop_down,
                          suffixiconSize: 26,
                          inputFormatters: [
                            BackspaceSyncFormatter(
                              onCleared: () {
                                controller.occupation.text = '';
                                controller.occupationDataValue = '';
                              },
                            ),
                          ],
                          onTap: () async {
                            final dataList = await fetchApiData(60, false);
                            showaddinfoDialogue(
                              showSearchBar: false,
                              height: 350,
                              context: context,
                              dataList: dataList,
                              icon: Icons.work,
                              heading: 'Occupation',
                              selectedValues: (displayValue, dataValue) {
                                controller.occupation.text = displayValue;
                                controller.occupationDataValue =
                                    dataValue ?? '';
                              },
                            );
                          },
                        ),
                        RefNumberTextField(
                          height: textfieldheight,
                          isEditable: true,
                          enableTap: true,
                          hintText: 'Marital Status', // Pass custom hint text
                          hintStyle: hintStyle,
                          controller: controller.martialStatus,
                          labelText: 'Marital Status:',
                          labelStyle: labelStyle,
                          textStyle: textStyle,
                          prefixIcon: Icons.people,
                          suffixIcon: Icons.arrow_drop_down,
                          suffixiconSize: 26,
                          inputFormatters: [
                            BackspaceSyncFormatter(
                              onCleared: () {
                                controller.martialStatus.text = '';
                                controller.martialStatusDataValue = '';
                              },
                            ),
                          ],
                          borderColor: borderColor,
                          onTap: () async {
                            final dataList = await fetchApiData(61, false);
                            showaddinfoDialogue(
                              showSearchBar: false,
                              height: 350,
                              context: context,
                              dataList: dataList,
                              icon: Icons.people,
                              heading: 'Marital Status',
                              selectedValues: (displayValue, dataValue) {
                                controller.martialStatus.text = displayValue;
                                controller.martialStatusDataValue =
                                    dataValue ?? '';
                              },
                            );
                          },
                        ),
                        const SizedBox(
                          width: 8,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(
                    height: 6,
                  ),
                  SizedBox(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        RefNumberTextField(
                          height: textfieldheight,
                          isEditable: true,
                          enableTap: true,
                          hintText: 'Panchayat', // Pass custom hint text
                          hintStyle: hintStyle,
                          controller: controller.panchayatController,
                          labelText: 'Panchayat:',
                          labelStyle: labelStyle,
                          textStyle: textStyle,
                          prefixIcon: Icons.location_on,
                          borderColor: borderColor,
                          suffixIcon: Icons.arrow_drop_down,
                          suffixiconSize: 26,
                          inputFormatters: [
                            BackspaceSyncFormatter(
                              onCleared: () {
                                controller.panchayatController.text = '';
                                controller.panchayatDataValue = '';

                                controller.wardController.clear();
                                controller.wardDataValue = '';
                              },
                            ),
                          ],
                          onTap: () async {
                            final dataList = await fetchApiData(63, false);
                            showaddinfoDialogue(
                              context: context,
                              showSearchBar: true,
                              height: height * 0.8,
                              dataList: dataList,
                              icon: Icons.location_on,
                              heading: 'Panchayat',
                              selectedValues: (displayValue, dataValue) {
                                if (controller.panchayatDataValue !=
                                    dataValue) {
                                  controller.wardController.clear();
                                  controller.wardDataValue = '';
                                }

                                controller.panchayatController.text =
                                    displayValue;
                                controller.panchayatDataValue = dataValue ?? '';
                              },
                            );
                          },
                        ),
                        ValueListenableBuilder(
                          valueListenable: controller.panchayatController,
                          builder: (context, value, child) {
                            final isPanchayatFilled =
                                controller.panchayatController.text.isNotEmpty;

                            return RefNumberTextField(
                              height: textfieldheight,
                              isEditable: isPanchayatFilled,
                              enableTap: isPanchayatFilled,
                              hintText: 'Ward',
                              hintStyle: hintStyle,
                              controller: controller.wardController,
                              labelText: 'Ward:',
                              labelStyle: labelStyle,
                              textStyle: textStyle,
                              prefixIcon: Icons.domain_add,
                              suffixIcon: Icons.arrow_drop_down,
                              suffixiconSize: 26,
                              inputFormatters: [allowBackspaceOnlyFormatter],
                              borderColor: borderColor,
                              onTap: () async {
                                if (!isPanchayatFilled) return;

                                int wardCode = int.tryParse(
                                        controller.panchayatDataValue) ??
                                    0;

                                final dataList =
                                    await fetchApiData(wardCode, true);

                                showaddinfoDialogue(
                                  context: context,
                                  showSearchBar: true,
                                  height: height * 0.8,
                                  dataList: dataList,
                                  icon: Icons.domain_add,
                                  heading: 'Ward',
                                  selectedValues: (displayValue, dataValue) {
                                    controller.wardController.text =
                                        displayValue;
                                    controller.wardDataValue = dataValue ?? '';
                                  },
                                );
                              },
                            );
                          },
                        ),
                        const SizedBox(
                          width: 8,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(
                    height: 6,
                  ),
                  SizedBox(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        RefNumberTextField(
                          height: textfieldheight,
                          isEditable: true,
                          enableTap: true,
                          hintText: 'Insurance', // Pass custom hint text
                          hintStyle: hintStyle,
                          controller: controller.insurance,
                          labelText: 'Insurance:',
                          labelStyle: labelStyle,
                          textStyle: textStyle,
                          prefixIcon: Icons.health_and_safety,
                          borderColor: borderColor,
                          suffixIcon: Icons.arrow_drop_down,
                          suffixiconSize: 26,
                          inputFormatters: [
                            BackspaceSyncFormatter(
                              onCleared: () {
                                controller.insurance.text = '';
                                controller.insuranceDataValue = '';
                              },
                            ),
                          ],

                          onTap: () async {
                            final dataList = await fetchApiData(62, false);
                            showaddinfoDialogue(
                              context: context,
                              dataList: dataList,
                              icon: Icons.health_and_safety,
                              heading: 'Insurance',
                              height: height * 0.8,
                              showSearchBar: true,
                              selectedValues: (displayValue, dataValue) {
                                controller.insurance.text = displayValue;
                                controller.insuranceDataValue = dataValue ?? '';
                              },
                            );
                          },
                        ),
                        RefNumberTextField(
                          height: textfieldheight,
                          isEditable: true,
                          hintText: 'Pan Card No', // Pass custom hint text
                          hintStyle: hintStyle,
                          controller: controller.panCardNOController,
                          labelText: 'Pan Card No:',
                          labelStyle: labelStyle,
                          textStyle: textStyle,
                          prefixIcon: Icons.badge_outlined,
                          borderColor: borderColor,
                          inputFormatters: [UpperCaseTextFormatter()],
                        ),
                        const SizedBox(
                          width: 8,
                        )
                      ],
                    ),
                  ),
                  const Padding(
                    padding:
                        EdgeInsets.only(left: 8, right: 8, top: 22, bottom: 6),
                    child: Text(
                      'Ration Card Details',
                      style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: Color.fromARGB(255, 0, 33, 117)),
                    ),
                  ),
                  SizedBox(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        RefNumberTextField(
                          height: textfieldheight,
                          isEditable: true,
                          hintText: 'Ration Card No', // Pass custom hint text
                          hintStyle: hintStyle,
                          controller: controller.rationcardnoController,
                          labelText: 'Ration Card No :',
                          labelStyle: labelStyle,
                          textStyle: textStyle,
                          prefixIcon: MdiIcons.cardText,
                          borderColor: borderColor,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly
                          ],
                        ),
                        RefNumberTextField(
                          height: textfieldheight,
                          isEditable: true,
                          enableTap: true,
                          hintText: 'Card Type', // Pass custom hint text
                          hintStyle: hintStyle,
                          controller: controller.cardtypeController,
                          labelText: 'Card Type :',
                          labelStyle: labelStyle,
                          textStyle: textStyle,
                          prefixIcon: MdiIcons.cardText,
                          borderColor: borderColor,
                          suffixIcon: Icons.arrow_drop_down,
                          suffixiconSize: 26,
                          inputFormatters: [
                            BackspaceSyncFormatter(
                              onCleared: () {
                                controller.cardtypeController.text = '';
                                controller.cardTypeDataValue = '';
                              },
                            ),
                          ],
                          onTap: () async {
                            final dataList = await fetchApiData(65, false);
                            showaddinfoDialogue(
                              context: context,
                              showSearchBar: false,
                              height: 350,
                              dataList: dataList,
                              icon: MdiIcons.cardText,
                              heading: 'Ration Card Type',
                              selectedValues: (displayValue, dataValue) {
                                controller.cardtypeController.text =
                                    displayValue;
                                controller.cardTypeDataValue = dataValue ?? '';
                              },
                            );
                          },
                        ),
                        const SizedBox(
                          width: 8,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(
                    height: 6,
                  ),
                  SizedBox(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        RefNumberTextField(
                          height: textfieldheight,
                          isEditable: true,
                          hintText: 'Member Name', // Pass custom hint text
                          hintStyle: hintStyle,
                          controller: controller.membernameController,
                          labelText: 'Member Name :',
                          labelStyle: labelStyle,
                          textStyle: textStyle,
                          prefixIcon: MdiIcons.account,
                          borderColor: borderColor,
                          inputFormatters: [
                            UpperCaseTextFormatter(), // converts everything to uppercase
                            FilteringTextInputFormatter.allow(
                                RegExp(r'[^a-z0-9]')),
                          ],
                        ),
                        const SizedBox(width: 10),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Availability :',
                              style: labelStyle,
                            ),
                            const SizedBox(
                              height: 6,
                            ),
                            ValueListenableBuilder<String>(
                              valueListenable:
                                  controller.selectedAvailabilityValue,
                              builder: (context, value, _) {
                                return Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    CustomButton(
                                      onPressed: () {
                                        controller.selectedAvailabilityValue
                                            .value = 'yes';
                                      },
                                      text: 'Yes',
                                      fontSize: 12,
                                      icon: Icons.check_circle,
                                      iconSize: 20,
                                      backgroundColor: controller
                                                  .selectedAvailabilityValue
                                                  .value ==
                                              'yes'
                                          ? Colors.green
                                          : Colors.white,
                                      borderColor: controller
                                                  .selectedAvailabilityValue
                                                  .value ==
                                              'yes'
                                          ? Colors.green
                                          : Colors.blueGrey,
                                      textColor: controller
                                                  .selectedAvailabilityValue
                                                  .value ==
                                              'yes'
                                          ? Colors.white
                                          : Colors.blueGrey,
                                    ),
                                    const SizedBox(width: 8),
                                    CustomButton(
                                      onPressed: () {
                                        controller.selectedAvailabilityValue
                                            .value = 'no';
                                      },
                                      text: 'No',
                                      fontSize: 12,
                                      icon: Icons.cancel,
                                      iconSize: 20,
                                      backgroundColor: controller
                                                  .selectedAvailabilityValue
                                                  .value ==
                                              'no'
                                          ? Colors.red
                                          : Colors.white,
                                      borderColor: controller
                                                  .selectedAvailabilityValue
                                                  .value ==
                                              'no'
                                          ? Colors.red
                                          : Colors.blueGrey,
                                      textColor: controller
                                                  .selectedAvailabilityValue
                                                  .value ==
                                              'no'
                                          ? Colors.white
                                          : Colors.blueGrey,
                                    ),
                                  ],
                                );
                              },
                            ),
                          ],
                        ),
                        const SizedBox(
                          width: 8,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(
                    height: 6,
                  ),
                  SizedBox(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        RefNumberTextField(
                          height: 38,
                          isEditable: true,
                          hintText: 'Annual Income', // Pass custom hint text
                          hintStyle: hintStyle,
                          controller: controller.anualincomeController,
                          labelText: 'Annual Income :',
                          labelStyle: labelStyle,
                          textStyle: textStyle,

                          prefixIcon: Icons.account_balance_wallet,
                          borderColor: borderColor,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly
                          ],
                        ),
                        const SizedBox(width: 10),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Head of Family :',
                              style: labelStyle,
                            ),
                            const SizedBox(
                              height: 6,
                            ),
                            ValueListenableBuilder<String>(
                              valueListenable:
                                  controller.selectedHeadofFamilyValue,
                              builder: (context, value, _) {
                                return Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    CustomButton(
                                      onPressed: () {
                                        controller.selectedHeadofFamilyValue
                                            .value = 'yes';
                                      },
                                      text: 'Yes',
                                      fontSize: 12,
                                      icon: Icons.check_circle,
                                      iconSize: 20,
                                      backgroundColor: controller
                                                  .selectedHeadofFamilyValue
                                                  .value ==
                                              'yes'
                                          ? Colors.green
                                          : Colors.white,
                                      borderColor: controller
                                                  .selectedHeadofFamilyValue
                                                  .value ==
                                              'yes'
                                          ? Colors.green
                                          : Colors.blueGrey,
                                      textColor: controller
                                                  .selectedHeadofFamilyValue
                                                  .value ==
                                              'yes'
                                          ? Colors.white
                                          : Colors.blueGrey,
                                    ),
                                    const SizedBox(width: 8),
                                    CustomButton(
                                      onPressed: () {
                                        controller.selectedHeadofFamilyValue
                                            .value = 'no';
                                      },
                                      text: 'No',
                                      fontSize: 12,
                                      icon: Icons.cancel,
                                      iconSize: 20,
                                      backgroundColor: controller
                                                  .selectedHeadofFamilyValue
                                                  .value ==
                                              'no'
                                          ? Colors.red
                                          : Colors.white,
                                      borderColor: controller
                                                  .selectedHeadofFamilyValue
                                                  .value ==
                                              'no'
                                          ? Colors.red
                                          : Colors.blueGrey,
                                      textColor: controller
                                                  .selectedHeadofFamilyValue
                                                  .value ==
                                              'no'
                                          ? Colors.white
                                          : Colors.blueGrey,
                                    ),
                                  ],
                                );
                              },
                            ),
                          ],
                        ),
                        const SizedBox(
                          width: 8,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(
                    height: 18,
                  ),
                  Padding(
                    padding: const EdgeInsets.all(6),
                    child: SizedBox(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: CustomButton(
                              showVertically: false,
                              height: 34,
                              onPressed: () {
                                Navigator.pop(context);
                              },
                              text: 'Save',
                              icon: Icons.save,
                              iconSize: 20,
                              fontSize: 12,
                              backgroundColor: Provider.of<ColorNotifier>(
                                      context,
                                      listen: false)
                                  .selectedColor,
                              shape: RoundedRectangleBorder(
                                  borderRadius:
                                      BorderRadiusGeometry.circular(3)),
                            ),
                          ),
                          const SizedBox(
                            width: 10,
                          ),
                          Expanded(
                            child: CustomButton(
                              showVertically: false,
                              height: 34,
                              onPressed: () {
                                clearAllFields();
                                Navigator.pop(context);
                              },
                              text: 'Clear',
                              icon: Icons.delete,
                              iconSize: 20,
                              fontSize: 12,
                              backgroundColor: Colors.red,
                              shape: RoundedRectangleBorder(
                                  borderRadius:
                                      BorderRadiusGeometry.circular(3)),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 30,
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    },
  );
}
