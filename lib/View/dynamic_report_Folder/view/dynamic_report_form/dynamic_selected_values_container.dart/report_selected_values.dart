import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/Buttons/Custom_Button.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:homes/View/dynamic_report_Folder/providers/dynamic_for_save_data_method.dart';
import 'package:homes/View/dynamic_report_Folder/view/dynamic_report_form/dynamic_selected_values_container.dart/selected_values_table.dart';
import 'package:provider/provider.dart';

class FullReportSelectedvalues extends StatefulWidget {
  final VoidCallback fetchReportPressed;
  const FullReportSelectedvalues({
    super.key , 
  required this.fetchReportPressed});

  @override
  State<FullReportSelectedvalues> createState() =>
      _FullReportSelectedvaluesState();
}

class _FullReportSelectedvaluesState extends State<FullReportSelectedvalues> {

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      width: double.infinity,
      child: Row(
        children: [
          Expanded(
            child: Consumer<DynamicFormMethod>(
              builder: (context, formProvider, child) {
                final details = [...formProvider.details];

                details.sort((a, b) {
                  final aIsDisplay =
                      (a['sectionName'] ?? '').toString().toLowerCase() ==
                          'display order';

                  final bIsDisplay =
                      (b['sectionName'] ?? '').toString().toLowerCase() ==
                          'display order';

                  if (aIsDisplay && !bIsDisplay) return -1;
                  if (!aIsDisplay && bIsDisplay) return 1;

                  return 0;
                });

                return ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: details.length,
                  itemBuilder: (context, index) {
                    final section = details[index];
                    return DynamicSelectedValuesTable(
                      sectionData: section,
                    );
                  },
                );
              },
            ),
          ),
          const SizedBox(
            width: 10,
          ),
          CustomButton(
            onPressed: () {
              widget.fetchReportPressed();
},
            text: 'Report',
            icon: Icons.file_copy,
            backgroundColor: Provider.of<ColorNotifier>(context, listen: false)
                .selectedColor,
            fontSize: 12,
          )
        ],
      ),
    );
  }

// void validateStepperDuplicates(List<Map<String, dynamic>> details) {
//   final Map<int, List<String>> stepperMap = {};

//   for (final section in details) {
//     final sectionName = section['sectionName'] ?? '';

//     section.forEach((key, value) {
//       if (key == 'sectionName') return;

//       /// ONLY STEP KEY ENTRIES
//       if (!key.toString().startsWith('stepper_')) return;

//       final stepper = int.tryParse(value.toString());
//       if (stepper == null) return;

//       stepperMap.putIfAbsent(stepper, () => []);
//       stepperMap[stepper]!.add("$sectionName → $key");
//     });
//   }

//   final duplicates = stepperMap.entries
//       .where((e) => e.value.length > 1)
//       .toList();

//   if (duplicates.isNotEmpty) {
//     debugPrint("❌ DUPLICATES FOUND:");
//     // for (final d in duplicates) {
//     // //  debugPrint("Step ${d.key} used in: ${d.value}");
//     // message ="Step ${d.key} used in: ${d.value}";
//     // }
//       CoreConsts().showCustomSnackBar(
//                   leading: FontAwesomeIcons.arrowUpRightFromSquare,
//                   context: context,
//                   showCloseIcon: true,
//                   borderColor: ColorConstants.brightOrange2,
//                   message: "Duplicates Found",
//                   subMessage: "Please Step ",
//                   color: Colors.orangeAccent.shade700,
//                   duration: 4,
//                 );
//   } else {
//     debugPrint("✅ No duplicates found");
//   }
// }
}
