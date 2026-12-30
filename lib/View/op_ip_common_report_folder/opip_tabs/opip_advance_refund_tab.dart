import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/Nodata_image_showing_widget.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/Models/OPIP_Common_Models/opip_common_reports/opip_common_advance_refund_model.dart';
import 'package:homes/View/op_ip_common_report_folder/opip_helpers/opip_advance_refund_info.dart';
import 'package:homes/View/op_ip_common_report_folder/opip_helpers/opip_report_table_cell.dart';
import 'package:homes/View/op_ip_common_report_folder/opip_helpers/opip_report_table_total_amt.dart';
import 'package:homes/View/op_ip_common_report_folder/opip_report_filterations/opip_advance_refund_filter_options.dart';
import 'package:homes/constants/assets_image_constants.dart';
import 'package:homes/constants/color_consts.dart';
import 'package:homes/utils/date_converters/Date_Converter.dart';

class OpipAdvanceRefundTab extends StatefulWidget {
  final AdvanceRefundReportModel? advanceRefundModel;
  final Function(String advanceRefundfilterCode, String advanceRefundStatus)
      onFilterPressed;
  final LoginModel user;
  const OpipAdvanceRefundTab({
    this.advanceRefundModel,
    super.key,
    required this.onFilterPressed,
    required this.user,
  });

  @override
  State<OpipAdvanceRefundTab> createState() => _OpipAdvanceRefundTabState();
}

class _OpipAdvanceRefundTabState extends State<OpipAdvanceRefundTab>
    with AutomaticKeepAliveClientMixin {
  final ScrollController _verticalController = ScrollController();
  final ScrollController _horizontalController = ScrollController();
  int? selectedRowIndex;
  String advanceRefundStatus = '';
  String advanceRefundfilterCode = '';

  @override
  bool get wantKeepAlive => true;

  @override
  void dispose() {
    _verticalController.dispose();
    _horizontalController.dispose();
    super.dispose();
  }

  final List<double> columnWidths = const [
    60, // 0 - Complete/Not (NEW)
    96, // 1 - Advance Date
    100, // 2 - InPatient No
    100, // 3 - Advance Ref No
    45, // 4 - Type
    220, // 5 - Investigation Name
    100, // 6 - Advance Amt
    140, // 7 - Advance Entry User
    60, // 8 - Receipt (Advance)
    30, // 9 - GAP
    100, // 10 - Refund Date
    100, // 11 - Refund Ref No
    120, // 12 - Refund Entry User
    60, // 13 - Receipt (Refund)
  ];

  Widget gapWidget() {
    return const SizedBox(width: 20);
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    final data = widget.advanceRefundModel?.data?.data ?? [];
    final totaldataset = widget.advanceRefundModel?.data;

    if (data.isEmpty) {
      return Center(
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
      );
    }

    return Padding(
      padding: const EdgeInsets.all(8),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 52,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        width: 230,
                        child: AdvanceRefundFilterWidget(
                          selectedCodeFromParent: 'A',
                          selectedSecondryFilter: (code) {
                            advanceRefundStatus = advanceRefundStatus;
                            advanceRefundfilterCode = code;
                            widget.onFilterPressed(
                              advanceRefundfilterCode,
                              advanceRefundStatus,
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 10),
                      AdvanceRefundStatus(
                        selectedStatus: (code) {
                          advanceRefundStatus = code ?? '';
                          advanceRefundfilterCode = advanceRefundfilterCode;
                          widget.onFilterPressed(
                            advanceRefundfilterCode,
                            advanceRefundStatus,
                          );
                        },
                      )
                    ],
                  ),
                  const SizedBox(width: 15),
                  SizedBox(
                    width: 300,
                    child: RefundTable(
                      totalAdvanceAmount: totaldataset?.totaladvanceamount
                              ?.round()
                              .toString() ??
                          '',
                      totalRefundAmount:
                          totaldataset?.totalrefundamount?.round().toString() ??
                              '',
                      totalRefundableAmount:
                          totaldataset?.refundableamount?.round().toString() ??
                              '',
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 10),
          Expanded(
            child: Scrollbar(
              controller: _horizontalController,
              thumbVisibility: true,
              child: SingleChildScrollView(
                controller: _horizontalController,
                scrollDirection: Axis.horizontal,
                child: SizedBox(
                  width: columnWidths.reduce((a, b) => a + b),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          buildOpIpReportTableCell('Ref/Not',
                              isHeader: true,
                              alignment: Alignment.center,
                              width: columnWidths[0]),
                          buildOpIpReportTableCell('Advance Date',
                              isHeader: true,
                              alignment: Alignment.center,
                              width: columnWidths[1]),
                          buildOpIpReportTableCell('InPatient No',
                              isHeader: true,
                              alignment: Alignment.centerRight,
                              width: columnWidths[2]),
                          buildOpIpReportTableCell('Advance Ref No',
                              isHeader: true,
                              alignment: Alignment.centerRight,
                              width: columnWidths[3]),
                          buildOpIpReportTableCell('Type',
                              isHeader: true, width: columnWidths[4]),
                          buildOpIpReportTableCell('Investigation Name',
                              isHeader: true, width: columnWidths[5]),
                          buildOpIpReportTableCell('Advance Amt',
                              isHeader: true,
                              alignment: Alignment.centerRight,
                              width: columnWidths[6]),
                          buildOpIpReportTableCell('Advance Entry User',
                              isHeader: true,
                              alignment: Alignment.centerLeft,
                              width: columnWidths[7]),
                          buildOpIpReportTableCell('Receipt',
                              isHeader: true, width: columnWidths[8]),
                          gapWidget(),
                          buildOpIpReportTableCell('Refund Date',
                              isHeader: true,
                              alignment: Alignment.center,
                              width: columnWidths[10]),
                          buildOpIpReportTableCell('Refund Ref No',
                              isHeader: true,
                              alignment: Alignment.centerRight,
                              width: columnWidths[11]),
                          buildOpIpReportTableCell('Refund Entry User',
                              isHeader: true,
                              alignment: Alignment.centerLeft,
                              width: columnWidths[12]),
                          buildOpIpReportTableCell('Receipt',
                              isHeader: true, width: columnWidths[13]),
                        ],
                      ),
                      Expanded(
                        child: Scrollbar(
                          controller: _verticalController,
                          thumbVisibility: true,
                          child: SingleChildScrollView(
                            controller: _verticalController,
                            child: Column(
                              children: [
                                for (int i = 0; i < data.length; i += 5) ...[
                                  Column(
                                    children: data
                                        .sublist(
                                      i,
                                      (i + 5 > data.length)
                                          ? data.length
                                          : i + 5,
                                    )
                                        .map((item) {
                                      final parsedAdvanceDate =
                                          DateTime.tryParse(
                                        item.advancedate ?? '',
                                      );

                                      final parsedRefundDate =
                                          DateTime.tryParse(
                                        item.refunddate ?? '',
                                      );

                                      // Color rowColor;

                                      // if (item.advancetype == 'IP') {
                                      //   rowColor = Colors.amber.shade50;
                                      // } else if (item.advancetype == 'OP') {
                                      //   rowColor = Colors.blue.shade50;
                                      // } else {
                                      //   rowColor = Colors.white;
                                      // }
                                      final currentRowIndex = i +
                                          data
                                              .sublist(
                                                i,
                                                (i + 5 > data.length)
                                                    ? data.length
                                                    : i + 5,
                                              )
                                              .indexOf(item);

                                      Color rowColor;

                                      if (selectedRowIndex == currentRowIndex) {
                                        rowColor = Colors.green.shade200;
                                      } else if (item.advancetype == 'IP') {
                                        rowColor = Colors.amber.shade50;
                                      } else if (item.advancetype == 'OP') {
                                        rowColor = Colors.blue.shade50;
                                      } else {
                                        rowColor = Colors.white;
                                      }

                                      return GestureDetector(
                                        onTap: () {
                                          setState(() {
                                            if (selectedRowIndex ==
                                                i +
                                                    data
                                                        .sublist(
                                                          i,
                                                          (i + 5 > data.length)
                                                              ? data.length
                                                              : i + 5,
                                                        )
                                                        .indexOf(item)) {
                                              // unselect if same row clicked again
                                              selectedRowIndex = null;
                                            } else {
                                              selectedRowIndex = i +
                                                  data
                                                      .sublist(
                                                        i,
                                                        (i + 5 > data.length)
                                                            ? data.length
                                                            : i + 5,
                                                      )
                                                      .indexOf(item);
                                            }
                                          });
                                        },
                                        child: Row(
                                          children: [
                                            // Column 0: Complete/Not
                                            buildCheckboxCell(
                                              bgColor: rowColor,
                                              isChecked:
                                                  item.refundstatus == 'Y'
                                                      ? true
                                                      : false,
                                              width: columnWidths[0],
                                            ),
                                            // Column 1: Advance Date
                                            buildOpIpReportTableCell(
                                              parsedAdvanceDate != null
                                                  ? formatDateToDDMMYYYY(
                                                      parsedAdvanceDate)
                                                  : '-',
                                              width: columnWidths[1], // was [0]
                                              alignment: Alignment.center,
                                              bgColor: rowColor,
                                            ),
                                            // Column 2: InPatient No
                                            buildOpIpReportTableCell(
                                              item.inpatientno != null
                                                  ? item.inpatientno.toString()
                                                  : '-',
                                              width: columnWidths[2], // was [1]
                                              alignment: Alignment.centerRight,
                                              bgColor: rowColor,
                                            ),
                                            // Column 3: Advance Ref No
                                            buildOpIpReportTableCell(
                                              item.advrefno != null
                                                  ? item.advrefno.toString()
                                                  : '-',
                                              width: columnWidths[3], // was [2]
                                              alignment: Alignment.centerRight,
                                              bgColor: rowColor,
                                            ),
                                            // Column 4: Type
                                            buildOpIpReportTableCell(
                                              item.advancetype != null
                                                  ? item.advancetype.toString()
                                                  : '-',
                                              width: columnWidths[4], // was [3]
                                              bgColor: rowColor,
                                            ),
                                            // Column 5: Investigation Name
                                            buildOpIpReportTableCell(
                                              item.investigationname != null
                                                  ? item.investigationname
                                                      .toString()
                                                  : '-',
                                              width: columnWidths[5], // was [4]
                                              bgColor: rowColor,
                                            ),
                                            // Column 6: Advance Amt
                                            buildOpIpReportTableCell(
                                                item.advanceamount != null
                                                    ? item.advanceamount
                                                            ?.round()
                                                            .toString() ??
                                                        '_'
                                                    : '-',
                                                width:
                                                    columnWidths[6], // was [5]
                                                alignment:
                                                    Alignment.centerRight,
                                                bgColor: rowColor,
                                                textColor: item.refundstatus ==
                                                        'Y'
                                                    ? const Color.fromARGB(
                                                        255, 13, 83, 15)
                                                    : ColorConstants.brightRed),
                                            // Column 7: Advance Entry User
                                            buildOpIpReportTableCell(
                                              item.advanceentryusername != null
                                                  ? item.advanceentryusername
                                                      .toString()
                                                  : '-',
                                              width: columnWidths[7], // was [6]
                                              bgColor: rowColor,
                                            ),

                                            buildPrintCell(
                                                bgColor: rowColor,
                                                width: columnWidths[8],
                                                showbutton:item.advrefno != null,
                                                printCode: item.advrefno ?? 0,
                                                user: widget.user,
                                                parentcontext: context,
                                                printforadvance: true,
                                                ),

                                            gapWidget(),
                                            // Column 10: Refund Date
                                            buildOpIpReportTableCell(
                                              parsedRefundDate != null
                                                  ? formatDateToDDMMYYYY(
                                                      parsedRefundDate)
                                                  : '-',
                                              width:
                                                  columnWidths[10], // was [0]
                                              alignment: Alignment.center,
                                              bgColor: rowColor,
                                            ),
                                            // Column 11: Refund Ref No
                                            buildOpIpReportTableCell(
                                              item.refundrefno != null
                                                  ? item.refundrefno.toString()
                                                  : '-',
                                              width:
                                                  columnWidths[11], // was [2]
                                              alignment: Alignment.centerRight,
                                              bgColor: rowColor,
                                            ),
                                            // Column 12: Refund Entry User
                                            buildOpIpReportTableCell(
                                              item.refundentryusername != null
                                                  ? item.refundentryusername
                                                      .toString()
                                                  : '-',
                                              width:
                                                  columnWidths[12], // was [6]
                                              bgColor: rowColor,
                                            ),
                                            // Column 13: Receipt (Refund)
                                            buildPrintCell(
                                              bgColor: rowColor,
                                              width: columnWidths[13],
                                              showbutton:
                                                  (item.refundstatus == 'Y'&&
                                                   item.refundrefno != null),
                                               printCode:  item.refundrefno ?? 0,
                                               user: widget.user,
                                               parentcontext: context,
                                               printforadvance: false,
                                                
                                            ),
                                          ],
                                        ),
                                      );
                                    }).toList(),
                                  ),
                                  if (i + 5 < data.length)
                                    const SizedBox(height: 30),
                                ],
                                const SizedBox(
                                  height: 30,
                                )
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
