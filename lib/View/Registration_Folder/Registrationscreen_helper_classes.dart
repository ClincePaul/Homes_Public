import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:homes/utils/textfield_validators/textfield_validator.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/theme/base/app_fontsize.dart'; // Replace with your actual FontSizes import
import 'package:homes/constants/color_consts.dart'; // Replace with your ColorConstants import

class GenderDropdown extends StatefulWidget {
  final String? selectedGender;
  final TextEditingController genderTextController;
  final TextEditingController bloodGroupController;
  final ValueChanged<String?> onChanged;
  final VoidCallback onLoadBloodGroups;

  const GenderDropdown({
    super.key,
    required this.selectedGender,
    required this.genderTextController,
    required this.bloodGroupController,
    required this.onChanged,
    required this.onLoadBloodGroups,
  });

  @override
  State<GenderDropdown> createState() => GenderDropdownState();
}

class GenderDropdownState extends State<GenderDropdown> {
  final GlobalKey _dropdownKey = GlobalKey();

  void openDropdown() {
    final RenderBox renderBox =
        _dropdownKey.currentContext!.findRenderObject() as RenderBox;
    final Offset offset = renderBox.localToGlobal(Offset.zero);
    final Size size = renderBox.size;

    showMenu<String>(
      context: context,
      color: Colors.white, // Background color of dropdown
      position: RelativeRect.fromLTRB(
        offset.dx,
        offset.dy + size.height,
        offset.dx + size.width,
        offset.dy,
      ),
      items: [
        const PopupMenuItem(
          value: 'M',
          child: SizedBox(
            width: 90, // Fixed width
            child: Text(
              'MALE',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 12,
                color: Colors.black,
              ),
            ),
          ),
        ),
        const PopupMenuItem(
          value: 'F',
          child: SizedBox(
            width: 90, // Same width
            child: Text(
              'FEMALE',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 12,
                color: Colors.black,
              ),
            ),
          ),
        ),
        const PopupMenuItem(
          value: 'O',
          child: SizedBox(
            width: 90, // Same width
            child: Text(
              'OTHER',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 12,
                color: Colors.black,
              ),
            ),
          ),
        ),
      ],
    ).then((value) {
      if (value != null) {
        widget.genderTextController.text = value == 'M'
            ? 'MALE'
            : value == 'F'
                ? 'FEMALE'
                : 'OTHER';

        widget.onChanged(value);

        if (value.isNotEmpty && widget.bloodGroupController.text.isEmpty) {
          Future.delayed(const Duration(milliseconds: 300), () {
            widget.onLoadBloodGroups();
          });
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: openDropdown,
        child: AbsorbPointer(
          child: TextFormField(
            key: _dropdownKey,
            controller: widget.genderTextController,
            readOnly: true,
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Please select gender';
              }
              return null;
            },
            autovalidateMode: AutovalidateMode.onUserInteraction,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: FontSizes.body(context),
              color: Colors.black,
            ),

//             decoration: InputDecoration(

//             label: PreferredSize(
//   preferredSize: const Size.fromHeight(20),
//   child: LayoutBuilder(
//     builder: (context, constraints) {
//       return SingleChildScrollView(
//         scrollDirection: Axis.horizontal,
//         child: Text.rich(
//           TextSpan(
//             children: [
//               TextSpan(
//                 text: 'Gender',
//                 style: TextStyle(
//                   fontWeight: FontWeight.bold,
//                   fontSize: FontSizes.body(context),
//                   color: Colors.blueGrey.shade800,
//                 ),
//               ),
//               const TextSpan(
//                 text: ' *',
//                 style: TextStyle(color: ColorConstants.brightRed),
//               ),
//             ],
//           ),
//           maxLines: 1,
//           softWrap: false,
//         ),
//       );
//     },
//   ),
// ),

//               prefixIcon: Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 8),
//                 child: Container(
//                   height: 25,
//                   decoration: BoxDecoration(
//                     border: Border(
//                       right: BorderSide(color: Colors.grey.shade300, width: 1),
//                     ),
//                   ),
//                   child: Padding(
//                     padding: const EdgeInsets.only(right: 5),
//                     child: Icon(
//                       Icons.wc,
//                       color: Provider.of<ColorNotifier>(context).selectedColor,
//                     ),
//                   ),
//                 ),
//               ),
//               //suffixIcon: const Icon(Icons.arrow_drop_down),
//               suffix: Icon(Icons.arrow_drop_down, size: 20),
//               enabledBorder: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(3),
//                 borderSide: const BorderSide(color: Colors.grey),
//               ),
//               focusedBorder: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(3),
//                 borderSide: const BorderSide(color: Color.fromARGB(255, 144, 162, 197)),
//               ),
//               errorBorder: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(3),
//                 borderSide: const BorderSide(color: ColorConstants.darkRed),
//               ),
//               focusedErrorBorder: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(3),
//                 borderSide: const BorderSide(color: ColorConstants.darkRed, width: 1),
//               ),
//             ),

            decoration: InputDecoration(
              label: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: 'Gender',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: FontSizes.body(context) - 1,
                          color: Colors.grey.shade500,
                        ),
                      ),
                      const TextSpan(
                        text: ' *',
                        style: TextStyle(color: ColorConstants.brightRed),
                      ),
                    ],
                  ),
                  softWrap: false,
                ),
              ),
              prefixIcon: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Container(
                  height: 25,
                  decoration: BoxDecoration(
                    border: Border(
                      right: BorderSide(
                          color: Colors.grey.shade300,
                          width: 1), // <--- vertical divider here
                    ),
                  ),
                  child: const Padding(
                    padding: EdgeInsets.only(right: 5),
                    child: Icon(
                      Icons.wc,
                      color: ColorConstants.brightRed,
                    ),
                  ),
                ),
              ),

              suffixIcon: Padding(
                padding: const EdgeInsets.only(left: 4, right: 8),
                child: Icon(
                  Icons.arrow_drop_down,
                  size: 24,
                  color: Colors.grey[700],
                ),
              ),
              isDense: true, // Makes the field more compact vertically
              contentPadding:
                  const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(3),
                borderSide: const BorderSide(color: Colors.grey),
              ),
              errorStyle: const TextStyle(
                color: Colors.red, // Your error text color
                fontSize: 8.5,
                height: 0, // Your error font size
                fontWeight: FontWeight.bold, // Optional bold style
              ),
              helperText: ' ',
              helperStyle: const TextStyle(fontSize: 8.5, height: 0),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(3),
                borderSide:
                    const BorderSide(color: Color.fromARGB(255, 144, 162, 197)),
              ),
              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(3),
                borderSide: const BorderSide(color: ColorConstants.darkRed),
              ),
              focusedErrorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(3),
                borderSide:
                    const BorderSide(color: ColorConstants.darkRed, width: 1),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

//
void handleAgeInputChange(String value, TextEditingController controller) {
  if (value.isNotEmpty) {
    final age = int.tryParse(value);
    if (age != null) {
      if (age < 1) {
        controller.text = '1';
        controller.selection = const TextSelection.collapsed(offset: 1);
      } else if (age > 150) {
        controller.text = '150';
        controller.selection = const TextSelection.collapsed(offset: 3);
      }
    }
  }
}

void handleAgeSubmit({
  required BuildContext context,
  required TextEditingController controller,
  required String? existingAge,
  required FocusNode nextFocusNode,
  required Function(String) onValidAgeChanged,
}) {
  final ageValue = controller.text.trim();

  final validationError = TextFieldValidator.validateAge(ageValue);

  if (validationError != null) {
    CoreConsts().showCustomSnackBar(
      context: context,
      message: "Invalid Age",
      subMessage: validationError,
      color: ColorConstants.errorColor,
    );
    return;
  }

  if (ageValue.isNotEmpty && ageValue != existingAge) {
    onValidAgeChanged(ageValue);
  }

  FocusScope.of(context).requestFocus(nextFocusNode);
}

//below formater is only used in firstname ok -------------------------------------------

//----------------------------------------------------------------------------------------
