import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/Nodata_image_showing_widget.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/Models/OPIP_Common_Models/opip_common_reports/opip_common_report_table.dart';
import 'package:homes/View/op_ip_common_report_folder/opip_report_table/expansion_one.dart';
import 'package:homes/constants/assets_image_constants.dart';
class OpipReportTable extends StatelessWidget {
  final List<PatientInvestigation>? tableModel;
  final LoginModel user;
  final String tabCode;

  const OpipReportTable({super.key, this.tableModel , required this.user , required this.tabCode ,});
  final TextStyle headerStyle = const TextStyle(
    fontSize: 12,
    color: Colors.black,
    fontWeight: FontWeight.bold
  );

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 8,right: 8,top: 12,bottom: 8),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Container(
          width: 920,
          decoration: BoxDecoration(
            border: Border.all(width: 1, color: Colors.black26)
          ),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start, // Changed to stretch
              children: [

                Flexible(  // Changed from Expanded to Flexible
                  child: tableModel == null || tableModel!.isEmpty
                      ? Center(
                          child: shownodataimageandmessage(
                            context,
                            CommonImages.nomessagefound,
                            120,
                            170,
                            'No data found !!',
                            false,
                            '',
                            Colors.grey,
                          ),
                        )
                      : ListView.separated(
                          padding: const EdgeInsets.only(bottom: 10), // Add bottom padding
                          itemCount: tableModel!.length,
                          shrinkWrap: true, // Add shrinkWrap to prevent overflow
                          physics: const ClampingScrollPhysics(), // Smooth scrolling
                          separatorBuilder: (context, index) =>
                              const SizedBox(height: 12),
                          itemBuilder: (context, index) {
                            final patient = tableModel![index];
                            return SimplePatientTable(patient: patient , user: user, tabCode: tabCode, isInitiallyExpanded: index == 0,key: ValueKey('${tabCode}_$index'),);
                          },
                        ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}


