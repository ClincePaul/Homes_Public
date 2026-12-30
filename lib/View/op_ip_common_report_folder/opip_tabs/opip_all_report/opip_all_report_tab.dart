import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/Nodata_image_showing_widget.dart';
import 'package:homes/Models/OPIP_Common_Models/opip_common_reports/opip_common_all_report_model.dart';
import 'package:homes/View/op_ip_common_report_folder/opip_helpers/opip_report_table_cell.dart';
import 'package:homes/View/op_ip_common_report_folder/opip_tabs/opip_all_report/opip_all_report_searches.dart';
import 'package:homes/constants/assets_image_constants.dart';
import 'package:homes/utils/date_converters/Date_Converter.dart';

class OpipAllReportTab extends StatefulWidget {
  final List<InvestigationItem>? allReportTableModel;

  const OpipAllReportTab({
    this.allReportTableModel,
    super.key,
  });

  @override
  State<OpipAllReportTab> createState() => _OpipAllReportTabState();
}

class _OpipAllReportTabState extends State<OpipAllReportTab>
    with AutomaticKeepAliveClientMixin {
  final ScrollController _verticalController = ScrollController();
  final ScrollController _horizontalController = ScrollController();

  
List<InvestigationItem> filteredData = [];

String? selectedSection; // OP / IP / null

String investigationSearch = '';
String refNoSearch = '';
String reqNoSearch = '';
String amountSearch = '';

DateTime? selectedDate;


@override
void initState() {
  super.initState();
  filteredData = List.from(widget.allReportTableModel ?? []);
}

@override
void didUpdateWidget(covariant OpipAllReportTab oldWidget) {
  super.didUpdateWidget(oldWidget);

  if (oldWidget.allReportTableModel != widget.allReportTableModel) {
    applyFilters();
  }
}

void applyFilters() {
  final source = widget.allReportTableModel ?? [];

  setState(() {
    filteredData = source.where((item) {
      // OP/IP Filter
      if (selectedSection != null &&
          (item.sectionName ?? '').toUpperCase() != selectedSection) {
        return false;
      }

      // Investigation
      if (investigationSearch.isNotEmpty &&
          !(item.investigationName ?? '')
              .toLowerCase()
              .contains(investigationSearch.toLowerCase())) {
        return false;
      }

      // Ref No
      if (refNoSearch.isNotEmpty &&
          !(item.code?.toString() ?? '')
              .toLowerCase()
              .contains(refNoSearch.toLowerCase())) {
        return false;
      }

      // Req No
      if (reqNoSearch.isNotEmpty &&
          !(item.requisitionNo?.toString() ?? '')
              .toLowerCase()
              .contains(reqNoSearch.toLowerCase())) {
        return false;
      }

      // Amount
      if (amountSearch.isNotEmpty &&
          !(item.requisitionAmount?.toString() ?? '')
              .toLowerCase()
              .contains(amountSearch.toLowerCase())) {
        return false;
      }

      // Date
      if (selectedDate != null) {
        final itemDate = DateTime.tryParse(item.requisitionDate ?? '');

        if (itemDate == null ||
            itemDate.year != selectedDate!.year ||
            itemDate.month != selectedDate!.month ||
            itemDate.day != selectedDate!.day) {
          return false;
        }
      }

      return true;
    }).toList();
  });
}

  @override
  bool get wantKeepAlive => true;

  @override
  void dispose() {
    _verticalController.dispose();
    _horizontalController.dispose();
    super.dispose();
  }

  /// 🔹 COLUMN WIDTHS
  final List<double> columnWidths = const [
    70, // Section
    100, // Ref
    110, // Req
    140, // Date
    100, // IP ID
    220, // Investigation
    100, // Rate
    60, // No
    110, // Charge
    110, // Conc
    120, // Amount
  ];

  @override
  Widget build(BuildContext context) {
    super.build(context);

    //final data = widget.allReportTableModel ?? [];
    final data = filteredData;

    // if (data.isEmpty) {
    //   return Center(
    //     child: shownodataimageandmessage(
    //       context,
    //       CommonImages.nomessagefound,
    //       120,
    //       170,
    //       'No data found !!',
    //       false,
    //       '',
    //       Colors.grey,
    //     ),
    //   );
    // }

    return Scrollbar(
      controller: _horizontalController,
      thumbVisibility: true,
      child: SingleChildScrollView(
        controller: _horizontalController,
        scrollDirection: Axis.horizontal,
        child: Padding(
          padding: const EdgeInsets.only(left: 12,right: 12,top: 8,bottom: 12),
          child: SizedBox(
            width: columnWidths.reduce((a, b) => a + b),
            child: Column(
              children: [
                
               OpipAllReportSearches(
  onTypeChanged: (type) {
    selectedSection = type;
    applyFilters();
  },

  onDateSearch: (date) {
    selectedDate = date;
    applyFilters();
  },

  onInvestigationSearch: (text) {
    investigationSearch = text;
    applyFilters();
  },


  onRefNoSearch: (text) {
    refNoSearch = text;
    applyFilters();
  },

  onReqNoSearch: (text) {
    reqNoSearch = text;
    applyFilters();
  },

  onAmountSearch: (text) {
    amountSearch = text;
    applyFilters();
  },
),
                /// 🔹 HEADER (FIXED)
              
               if (data.isNotEmpty)...[
                Row(
                  children: [
                    buildOpIpReportTableCell('Section',
                        isHeader: true, width: columnWidths[7]),
                    buildOpIpReportTableCell('Ref#No',
                        isHeader: true,
                        alignment: Alignment.centerRight,
                        width: columnWidths[1]),
                    buildOpIpReportTableCell('Rec./Req.',
                        isHeader: true,
                        alignment: Alignment.centerRight,
                        width: columnWidths[2]),
                    buildOpIpReportTableCell('Date',
                        isHeader: true,
                        alignment: Alignment.center,
                        width: columnWidths[3]),
                    buildOpIpReportTableCell('I.P ID',
                        isHeader: true,
                        alignment: Alignment.centerRight,
                        width: columnWidths[4]),
                    buildOpIpReportTableCell('Investigation',
                        isHeader: true, width: columnWidths[5]),
                    buildOpIpReportTableCell('Rate',
                        isHeader: true,
                        alignment: Alignment.centerRight,
                        width: columnWidths[6]),
                    buildOpIpReportTableCell('No.',
                        isHeader: true,
                        alignment: Alignment.centerRight,
                        width: columnWidths[7]),
                    buildOpIpReportTableCell('Charge',
                        isHeader: true,
                        alignment: Alignment.centerRight,
                        width: columnWidths[8]),
                    buildOpIpReportTableCell('Conc.',
                        isHeader: true,
                        alignment: Alignment.centerRight,
                        width: columnWidths[9]),
                    buildOpIpReportTableCell('Amount',
                        isHeader: true,
                        alignment: Alignment.centerRight,
                        width: columnWidths[10]),
                  ],
                ),

                /// 🔹 BODY (SCROLLABLE)
                Expanded(
                  child: Scrollbar(
                    controller: _verticalController,
                    thumbVisibility: true,
                    child: SingleChildScrollView(
                        controller: _verticalController,
                        child: Column(
                          children: [
                            // Split data into chunks of 5
                            for (int i = 0; i < data.length; i += 5) ...[
                              Column(
                                children: data
                                    .sublist(
                                  i,
                                  (i + 5 > data.length) ? data.length : i + 5,
                                )
                                    .map((item) {
                                  final parsedDate =
                                      DateTime.tryParse(item.requisitionDate ?? '_');

                                  /// 🎨 ROW COLOR
                                  Color rowColor;
                                  if (item.sectionName == 'IP') {
                                    rowColor = Colors.amber.shade50;
                                  } else if (item.sectionName == 'OP') {
                                    rowColor = Colors.blue.shade50;
                                  } else {
                                    rowColor = Colors.white;
                                  }

                                  return Row(
                                    children: [
                                      buildOpIpReportTableCell(item.sectionName ?? '_',
                                          width: columnWidths[7],
                                          bgColor: rowColor),
                                      buildOpIpReportTableCell(item.code.toString(),
                                          alignment: Alignment.centerRight,
                                          width: columnWidths[1],
                                          bgColor: rowColor),
                                      buildOpIpReportTableCell(item.requisitionNo.toString(),
                                          alignment: Alignment.centerRight,
                                          width: columnWidths[2],
                                          bgColor: rowColor),
                                      buildOpIpReportTableCell(
                                        parsedDate != null
                                            ? formatDateTimeToDDMMYYYYHHMM12(
                                                parsedDate)
                                            : '-',
                                        alignment: Alignment.center,
                                        width: columnWidths[3],
                                        bgColor: rowColor,
                                      ),
                                      buildOpIpReportTableCell(item.inpatientNo.toString(),
                                          alignment: Alignment.centerRight,
                                          width: columnWidths[4],
                                          bgColor: rowColor),
                                      buildOpIpReportTableCell(item.investigationName ?? '_',
                                          width: columnWidths[5],
                                          bgColor: rowColor),
                                      buildOpIpReportTableCell(
                                          (item.investigationrate?.round() ?? 0).toString(),
                                          alignment: Alignment.centerRight,
                                          width: columnWidths[6],
                                          bgColor: rowColor),
                                      buildOpIpReportTableCell(item.noofinvestigation.toString(),
                                          alignment: Alignment.centerRight,
                                          width: columnWidths[7],
                                          bgColor: rowColor),
                                      buildOpIpReportTableCell(
                                          (item.totalAmount?.round() ?? 0).toString(),
                                          alignment: Alignment.centerRight,
                                          width: columnWidths[8],
                                          bgColor: rowColor),
                                      buildOpIpReportTableCell(
                                        (item.concessionAmount?.round() ?? 0).toString(),
                                          alignment: Alignment.centerRight,
                                          width: columnWidths[9],
                                          bgColor: rowColor),
                                      buildOpIpReportTableCell(
                                         (item.requisitionAmount?.round() ?? 0).toString(),
                                          alignment: Alignment.centerRight,
                                          width: columnWidths[10],
                                          bgColor: rowColor),
                                    ],
                                  );
                                }).toList(),
                              ),
                              // Add vertical gap between groups
                              if (i + 5 < data.length)
                                const SizedBox(height: 30),
                            ],
                          ],
                        )),
                  ),
                ),
               ]else
               
                Expanded(
                  child: Center(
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
                        ),
                )
               
              ],
            ),
          ),
        ),
      ),
    );
  }
}
