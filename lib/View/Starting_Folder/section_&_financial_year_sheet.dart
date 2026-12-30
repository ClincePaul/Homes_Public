import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/CustomBottomsheet.dart';
import 'package:homes/Global_Widgets/Selection_Containers_insidelist.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/View/appointment_folder/chnage_hospital_centre/change_centre_widget.dart';

void sectionAndFinancialYearSheet({
  required BuildContext context,
  required List<Section> sectionList,
  required List<Financialyear> financialyearList,
  required String heading,
  required IconData headingIcon,
  required Function({
    Section? section,
    Financialyear? financialyear,
  }) selecteddata,
  required Color headerIconColor,
  required int? selectedSectionId,
  required int? selectedFinancialYearId,
}) {
  CustomBottomSheet.show(
    context: context,
    backgroundColor: Colors.white,
    headerText: heading,
    headerIcon: headingIcon,
    headerIconColor: headerIconColor,
    gapbtheadbody: 6,
    builder: (context, scrollController) {
      return StatefulBuilder(
        builder: (context, setState) {
          final bool isSectionMode = sectionList.isNotEmpty;

          return Column(
            children: [
              Expanded(
                child: ListView.builder(
                  itemCount: isSectionMode
                      ? sectionList.length
                      : financialyearList.length,
                  itemBuilder: (context, index) {
                    // ================= SECTION =================
                    if (isSectionMode) {
                      final item = sectionList[index];

                      final bool isSelected =
                          item.sucompany == selectedSectionId;

                      return Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 2,
                        ),
                        child: InkWell(
                          onTap: (){
                             selecteddata(section: item);
                              Navigator.pop(context);
                          },
                          child: ChangeCenterWidget(
                            address: item.address ?? '',
                            hospitalName: item.sectionname,
                            imageUrl: item.imageUrl ?? '',
                            isSelected: isSelected,
                            onSelectRadio: () {
                              selecteddata(section: item);
                              Navigator.pop(context);
                            },
                            showChooseOption: true,
                          ),
                        ),
                      );
                    }

                    // ================= FINANCIAL YEAR =================
                    final item = financialyearList[index];

                    final bool isSelected =
                        item.Sufinancialyear == selectedFinancialYearId;

                    return InkWell(
                      onTap: () {
                        selecteddata(financialyear: item);
                        Navigator.pop(context);
                      },
                      child: selectioncontainer(
                        context,
                        item.Finanacialyearname,
                        Icons.calendar_month,
                        isSelected
                            ? Icons.check_circle
                            : Icons.arrow_outward_rounded,
                        isSelected ? Colors.blue.shade100 : null,
                        null,
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        },
      );
    },
  );
}