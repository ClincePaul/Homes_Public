import 'package:flutter/material.dart';
import 'package:homes/Controllers/OPIP_Common_Controllers/opip_common_reports/opip_advance_refund_report_table.dart';
import 'package:homes/Controllers/OPIP_Common_Controllers/opip_common_reports/opip_common_all_report_table.dart';
import 'package:homes/Controllers/OPIP_Common_Controllers/opip_common_reports/opip_common_report_table.dart';
import 'package:homes/Global_Widgets/Cards/Patient_Card/Patient_BookingCard.dart';
import 'package:homes/Global_Widgets/Tab_bar_widget.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/Models/OPIP_Common_Models/opip_common_reports/opip_common_advance_refund_model.dart';
import 'package:homes/Models/OPIP_Common_Models/opip_common_reports/opip_common_all_report_model.dart';
import 'package:homes/Models/OPIP_Common_Models/opip_common_reports/opip_common_report_table.dart';
import 'package:homes/View/op_ip_common_report_folder/opip_report_filterations/opip_advance_refund_filter_options.dart';
import 'package:homes/View/op_ip_common_report_folder/opip_report_filterations/opip_primary_filter_options.dart';
import 'package:homes/View/op_ip_common_report_folder/opip_report_filterations/opip_secondry_filter_options.dart';
import 'package:homes/View/op_ip_common_report_folder/opip_tabs/opip_advance_refund_tab.dart';
import 'package:homes/View/op_ip_common_report_folder/opip_tabs/opip_all_report/opip_all_report_tab.dart';
import 'package:homes/View/op_ip_common_report_folder/opip_tabs/opip_ip_report_tab.dart';
import 'package:homes/View/op_ip_common_report_folder/opip_tabs/opip_op_report_tab.dart';
import 'package:flutter_material_design_icons/flutter_material_design_icons.dart';

class OpipCommonReportTabview extends StatefulWidget {
  final PatientCard patient;
  final String tabCode;
  final LoginModel user;
  const OpipCommonReportTabview({
    super.key,
    required this.patient,
    required this.tabCode,
    required this.user,
  });

  @override
  State<OpipCommonReportTabview> createState() =>
      _OpipCommonReportTabviewState();
}

class _OpipCommonReportTabviewState extends State<OpipCommonReportTabview>
    with SingleTickerProviderStateMixin {
  final TextStyle tabHeadingStyle =
      const TextStyle(fontWeight: FontWeight.bold, fontSize: 12);

  final PatientInvestigationController tableController =
      PatientInvestigationController();
  final OpipCommonAllReportTable allReportTableCtrl =
      OpipCommonAllReportTable();
  final OpipAdvanceRefundReportTable advanceRefundTableCtrl =
      OpipAdvanceRefundReportTable();

  List<PatientInvestigation>? tableModel;
  List<InvestigationItem>? allReportTableModel;
  AdvanceRefundReportModel? advanceRefundModel;
  late TabController _tabController;

  // ✅ CURRENT FILTERS (only for the active tab)
  String currentPrimaryFilter = filterOptions[0]['value']; // 'A' = All
  int currentSecondaryFilter =
      secondryFilterOptions[0]['code']; // 3 = Requisition Date
  String currentAdvanceRefundFilter = advanceRefundFilterOptions[0]['code'];

  @override
  void initState() {
    super.initState();

    _tabController = TabController(length: 4, vsync: this);

    // Initial API call
    WidgetsBinding.instance.addPostFrameCallback((_) {
      fetchTableData(
        tabviewCode: widget.tabCode,
        firstFilter: currentPrimaryFilter,
        secondFilter: currentSecondaryFilter,
        advanceRefundFilterCode: currentAdvanceRefundFilter,
        advanceRefundStatuscode: '',
      );
    });

    // Listen for tab changes → reset filters
    // _tabController.addListener(() {
    //   if (_tabController.indexIsChanging) return;

    //   setState(() {
    //     currentPrimaryFilter = filterOptions[0]['value'];
    //     currentSecondaryFilter = secondryFilterOptions[0]['code'];
    //    currentAdvanceRefundFilter = advanceRefundFilterOptions[0]['code'];
    //   });

    //   WidgetsBinding.instance.addPostFrameCallback((_) {
    //     fetchTableData(
    //       tabviewCode: getTabCode(_tabController.index),
    //       firstFilter: currentPrimaryFilter,
    //       secondFilter: currentSecondaryFilter,
    //       advanceRefundFilterCode: currentAdvanceRefundFilter,
    //     );
    //   });
    // });

    _tabController.addListener(() {
      if (!_tabController.indexIsChanging) return;

      final index = _tabController.index;
      final tabCode = getTabCode(index);

      setState(() {
        currentPrimaryFilter = filterOptions[0]['value'];
        currentSecondaryFilter = secondryFilterOptions[0]['code'];
      });

      fetchTableData(
        tabviewCode: tabCode,
        firstFilter: currentPrimaryFilter,
        secondFilter: currentSecondaryFilter,
        advanceRefundFilterCode: currentAdvanceRefundFilter,
        advanceRefundStatuscode: '',
      );
    });
  }

  String getTabCode(int index) {
    switch (index) {
      case 0:
        return "A";
      case 1:
        return "O";
      case 2:
        return "I";
      case 3:
        return "R"; //refund
      default:
        return widget.tabCode;
    }
  }

  void fetchTableData({
    required String tabviewCode,
    required String firstFilter,
    required int secondFilter,
    required String advanceRefundFilterCode,
    required String advanceRefundStatuscode,
  }) async {
    if (tabviewCode == 'A') {
      final result = await allReportTableCtrl.fetchOpIpAllReports(
          widget.patient.hopapatint, tabviewCode, context);
      if (result != null) {
        setState(() {
          allReportTableModel = result.data.data
              .expand((report) =>
                  report.data ?? []) // ensure report.data is not null
              .whereType<InvestigationItem>() // keep only InvestigationItem
              .toList();
        });
      }
    } else if (tabviewCode == 'R') {
      final result = await advanceRefundTableCtrl.fetchadvanceRefundReportData(
        context: context,
        hopapatint: widget.patient.hopapatint,
        selectedFilterCode: advanceRefundFilterCode,
        advanceRefundStatus: advanceRefundStatuscode,
      );
      if (result != null) {
        setState(() {
          advanceRefundModel = result;
        });
      }
    } else {
      final result = await tableController.fetchPatientInvestigation(
          widget.patient.hopapatint,
          tabviewCode,
          firstFilter,
          secondFilter,
          context);

      if (result != null) {
        setState(() {
          tableModel = result.data;
        });
      }
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Get the indexes for reset filters
    int primaryIndex =
        filterOptions.indexWhere((e) => e['value'] == currentPrimaryFilter);
    int secondaryIndex = secondryFilterOptions
        .indexWhere((e) => e['code'] == currentSecondaryFilter);

    return Column(
      children: [
        TabBarWidget(
          tabColors: const [
            Colors.green,
            Colors.blue, // OP Reports
            Colors.red, // IP Reports
            Colors.purple, // Advance / Refund
          ],
          tabTextIconColors: const [
            Colors.white,
            Colors.white,
            Colors.white,
            Colors.white,
          ],
          tabController: _tabController,
          tabHeight: 40,
          onTap: (index) {
            setState(() {});
          },
          tabs: [
            Column(
              children: [
                Icon(MdiIcons.apps, size: 20),
                const SizedBox(height: 1),
                Text("ALL Reports",
                    overflow: TextOverflow.ellipsis, style: tabHeadingStyle),
              ],
            ),
            Column(
              children: [
                Icon(MdiIcons.receiptTextEditOutline, size: 20),
                const SizedBox(height: 1),
                Text("OP Reports",
                    overflow: TextOverflow.ellipsis, style: tabHeadingStyle),
              ],
            ),
            Column(
              children: [
                Icon(MdiIcons.ipNetwork, size: 20),
                const SizedBox(height: 1),
                Text("IP Reports",
                    overflow: TextOverflow.ellipsis, style: tabHeadingStyle),
              ],
            ),
            Column(
              children: [
                Icon(MdiIcons.handCoin, size: 20),
                const SizedBox(height: 1),
                Text("Advance / Refund",
                    overflow: TextOverflow.ellipsis, style: tabHeadingStyle),
              ],
            ),
          ],
        ),
        Expanded(
          child: TabBarView(
            controller: _tabController,
            physics: const NeverScrollableScrollPhysics(),
            children: [
              OpipAllReportTab(
                allReportTableModel: allReportTableModel,
              ),
              OpipOpReportTab(
                tabCode: getTabCode(_tabController.index),
                user: widget.user,
                tableModel: tableModel,
                selectedPrimaryFilter: (code) {
                  setState(() => currentPrimaryFilter = code);
                  fetchTableData(
                    tabviewCode: getTabCode(_tabController.index),
                    firstFilter: currentPrimaryFilter,
                    secondFilter: currentSecondaryFilter,
                    advanceRefundFilterCode:
                        '', //this one dosent require thsi filter it will never used here
                    advanceRefundStatuscode: '',
                  );
                },
                selectedSecondryFilter: (code) {
                  setState(() => currentSecondaryFilter = code);
                  fetchTableData(
                    tabviewCode: getTabCode(_tabController.index),
                    firstFilter: currentPrimaryFilter,
                    secondFilter: currentSecondaryFilter,
                    advanceRefundFilterCode:
                        '', //this one dosent require thsi filter it will never used here
                    advanceRefundStatuscode: '',
                  );
                },
                selectedPrimaryIndex: primaryIndex,
                selectedSecondaryIndex: secondaryIndex,
              ),
              OpipIpReportTab(
                tabCode: getTabCode(_tabController.index),
                user: widget.user,
                tableModel: tableModel,
                selectedPrimaryFilter: (code) {
                  setState(() => currentPrimaryFilter = code);
                  fetchTableData(
                    tabviewCode: getTabCode(_tabController.index),
                    firstFilter: currentPrimaryFilter,
                    secondFilter: currentSecondaryFilter,
                    advanceRefundFilterCode:
                        '', //this one dosent require thsi filter it will never used here
                    advanceRefundStatuscode: '',
                  );
                },
                selectedSecondryFilter: (code) {
                  setState(() => currentSecondaryFilter = code);
                  fetchTableData(
                    tabviewCode: getTabCode(_tabController.index),
                    firstFilter: currentPrimaryFilter,
                    secondFilter: currentSecondaryFilter,
                    advanceRefundFilterCode:
                        '', //this one dosent require thsi filter it will never used here
                    advanceRefundStatuscode: '',
                  );
                },
                selectedPrimaryIndex: primaryIndex,
                selectedSecondaryIndex: secondaryIndex,
              ),
              OpipAdvanceRefundTab(
                key: ValueKey(_tabController.index),
                advanceRefundModel: advanceRefundModel,
                user: widget.user,
                onFilterPressed:
                    (advanceRefundfilterCode, advanceRefundStatus) {
                  fetchTableData(
                    tabviewCode: getTabCode(_tabController.index),
                    firstFilter: currentPrimaryFilter,
                    secondFilter: currentSecondaryFilter,
                    advanceRefundFilterCode:
                        advanceRefundfilterCode, //this one dosent require thsi filter it will never used here
                    advanceRefundStatuscode: advanceRefundStatus,
                  );
                },
              ),
            ],
          ),
        ),
      ],
    );
  }
}
