import 'package:flutter/material.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/Models/OPIP_Common_Models/opip_common_reports/opip_common_report_table.dart';
import 'package:homes/View/op_ip_common_report_folder/opip_report_filterations/opip_primary_filter_options.dart';
import 'package:homes/View/op_ip_common_report_folder/opip_report_table/opip_table.dart';
import 'package:homes/View/op_ip_common_report_folder/opip_report_filterations/opip_secondry_filter_options.dart';
import 'package:homes/View/op_ip_common_report_folder/providers/expand_all_provider.dart';
import 'package:provider/provider.dart';

class OpipIpReportTab extends StatefulWidget {
  final List<PatientInvestigation>? tableModel;
  final Function(String selecetdCode) selectedPrimaryFilter;
  final Function(int selecetdCode) selectedSecondryFilter;
  final int selectedPrimaryIndex;
  final int selectedSecondaryIndex;
  final LoginModel user;
  final String tabCode;

  const OpipIpReportTab({
    super.key,
    this.tableModel,
    required this.selectedPrimaryFilter,
    required this.selectedSecondryFilter,
    required this.selectedPrimaryIndex,
    required this.selectedSecondaryIndex,
    required this.user,
    required this.tabCode,
  });

  @override
  State<OpipIpReportTab> createState() => _OpipIpReportTabState();
}

class _OpipIpReportTabState extends State<OpipIpReportTab>
    with AutomaticKeepAliveClientMixin {
  
  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);

    return ChangeNotifierProvider(
      create: (_) => ExpandAllProvider(),
      child: Column(
        children: [
          PrimaryFilterOptions(
            selectedTabIndex: widget.selectedPrimaryIndex,
            selectedPrimaryFilter: widget.selectedPrimaryFilter,
          ),
          SecondaryFilterWidget(
            selectedIndexFromParent: widget.selectedSecondaryIndex,
            selectedSecondryFilter: widget.selectedSecondryFilter,
          ),
          Expanded(child: OpipReportTable(
               tableModel: widget.tableModel,
               user: widget.user,
               tabCode: widget.tabCode,
          )),
        ],
      ),
    );
  }
}