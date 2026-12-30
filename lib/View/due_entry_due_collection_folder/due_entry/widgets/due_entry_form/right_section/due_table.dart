import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Global_Widgets/notifications/FlushBar.dart';
import 'package:homes/constants/color_consts.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/Models/Due_Models/Due_Search_Model.dart';
import 'package:homes/theme/base/app_fontsize.dart';
import 'package:pluto_grid/pluto_grid.dart';

class DueDetailsPlutoTable extends StatefulWidget {
  final List<DueDetail> dueDetails;
  final Function(DueDetail data) getbillrefno;

  const DueDetailsPlutoTable(
      {super.key, required this.dueDetails, required this.getbillrefno});

  @override
  DueDetailsPlutoTableState createState() => DueDetailsPlutoTableState();
}

class DueDetailsPlutoTableState extends State<DueDetailsPlutoTable> {
  late final List<PlutoColumn> _columns;
  late final List<PlutoRow> _rows;
  late final PlutoGridStateManager stateManager;

  @override
  void initState() {
    super.initState();

    _columns = [
      PlutoColumn(
        frozen: PlutoColumnFrozen.start,
        minWidth: 130,
        titlePadding: const EdgeInsets.all(0),
        title: 'Bill Date',
        field: 'billDate',
        type: PlutoColumnType.text(),
        enableContextMenu: false, // hides menu for that column only
        readOnly: true,
        titleTextAlign: PlutoColumnTextAlign.center,
        textAlign: PlutoColumnTextAlign.center,
        enableRowDrag: false,
      ),
      PlutoColumn(
        title: 'Bill Type', minWidth: 120,
        enableContextMenu: false, // hides menu for that column only
        field: 'billType',
        type: PlutoColumnType.text(),
        titleTextAlign: PlutoColumnTextAlign.left,
        textAlign: PlutoColumnTextAlign.left,
        readOnly: true,
      ),
      PlutoColumn(
        title: 'Bill No', minWidth: 90,
        field: 'billNo',
        enableContextMenu: false, // hides menu for that column only
        type: PlutoColumnType.text(),
        titleTextAlign: PlutoColumnTextAlign.right,
        textAlign: PlutoColumnTextAlign.right,
        readOnly: true,
        renderer: (rendererContext) {
          final cellValue = rendererContext.cell.value;
          if (cellValue == null || cellValue.toString().isEmpty) {
            return const SizedBox.shrink(); // Empty widget, no text shown
          }

          final billNo = cellValue;
          final matched = widget.dueDetails.firstWhere(
            (d) => d.billNo == billNo,
            orElse: () => DueDetail(
              billNo: 0,
              billType: '',
              billDate:
                  DateTime.tryParse(CoreConsts.currentdate) ?? DateTime.now(),
              sort: 0,
              hocoduedetails: 0,
              color: '#000000',
            ),
          );

          final colorHex =
              matched.color?.isNotEmpty == true ? matched.color! : '#000000';
          final color = ColorConstants().hexToColor(colorHex, context);

          return Align(
            alignment: Alignment.centerRight,
            child: Text(
              cellValue.toString(),
              style: TextStyle(color: color, fontWeight: FontWeight.bold),
            ),
          );
        },
      ),
      PlutoColumn(
        title: 'Total Amount', minWidth: 120,
        enableContextMenu: false, // hides menu for that column only
        field: 'totalAmount',
        type: PlutoColumnType.number(),
        titleTextAlign: PlutoColumnTextAlign.right,
        textAlign: PlutoColumnTextAlign.right,
        readOnly: true,
        renderer: (rendererContext) {
          final cellValue = rendererContext.cell.value;
          if (cellValue == null ||
              cellValue.toString().isEmpty ||
              cellValue == 0) {
            return const SizedBox.shrink(); // Empty widget, no text shown
          }

          final billNo = cellValue;
          final matched = widget.dueDetails.firstWhere(
            (d) => d.totalAmount == billNo,
            orElse: () => DueDetail(
              billNo: 0,
              billType: '',
              billDate:
                  DateTime.tryParse(CoreConsts.currentdate) ?? DateTime.now(),
              sort: 0,
              hocoduedetails: 0,
              color: '#000000',
            ),
          );

          final colorHex =
              matched.color?.isNotEmpty == true ? matched.color! : '#000000';
          final color = ColorConstants().hexToColor(colorHex, context);

          return Align(
            alignment: Alignment.centerRight,
            child: Text(
              cellValue.toString(),
              style: TextStyle(
                  color: color,
                  fontWeight: FontWeight.bold,
                  fontSize: FontSizes.subHeading(context)),
            ),
          );
        },
      ),
      PlutoColumn(
        title: 'Receipt Amount', minWidth: 120,
        enableContextMenu: false, // hides menu for that column only
        field: 'receiptAmount',
        type: PlutoColumnType.number(),
        titleTextAlign: PlutoColumnTextAlign.right,
        textAlign: PlutoColumnTextAlign.right,
        readOnly: true,
        renderer: (rendererContext) {
          final cellValue = rendererContext.cell.value;
          if (cellValue == null ||
              cellValue.toString().isEmpty ||
              cellValue == 0) {
            return const SizedBox.shrink(); // Empty widget, no text shown
          }
          final billNo = cellValue;
          final matched = widget.dueDetails.firstWhere(
            (d) => d.receiptAmount == billNo,
            orElse: () => DueDetail(
              billNo: 0,
              billType: '',
              billDate:DateTime.tryParse(CoreConsts.currentdate) ?? DateTime.now(),
              sort: 0,
              hocoduedetails: 0,
              color: '#000000',
            ),
          );

          final colorHex =
              matched.color?.isNotEmpty == true ? matched.color! : '#000000';
          final color = ColorConstants().hexToColor(colorHex, context);

          return Align(
            alignment: Alignment.centerRight,
            child: Text(
              cellValue.toString(),
              style: TextStyle(color: color, fontWeight: FontWeight.bold),
            ),
          );
        },
      ),
    ];

    _rows = widget.dueDetails.map((d) {
      final dateStr = d.billDate.toIso8601String().split('T')[0];
      return PlutoRow(cells: {
        'billDate': PlutoCell(value: dateStr),
        'billType': PlutoCell(value: d.billtypename),
        'billNo': PlutoCell(value: d.billNo),
        'totalAmount': PlutoCell(
          value: d.totalAmount,
        ),
        'receiptAmount': PlutoCell(value: d.receiptAmount),
      });
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return IconButtonTheme(
      data: IconButtonThemeData(
        style: IconButton.styleFrom(
          minimumSize: const Size(0, 0), // Smaller clickable area
          padding: EdgeInsets.zero, // Remove default padding
          tapTargetSize: MaterialTapTargetSize.shrinkWrap, // Avoid extra space
        ),
      ),
      child: PlutoGrid(
          columns: _columns,
          rows: _rows,
          mode: PlutoGridMode.selectWithOneTap,
          onLoaded: (PlutoGridOnLoadedEvent e) {
            stateManager = e.stateManager;
            stateManager.setRowGroup(
              PlutoRowGroupByColumnDelegate(
                columns: [_columns[0], _columns[1]], // billDate, billType
                showFirstExpandableIcon: false,
              ),
            );
          },
          onSelected: (PlutoGridOnSelectedEvent event) {
            PlutoRow? row = event.row;
            final PlutoCell cell = event.cell!;
            final PlutoColumn column = cell.column;
            if (row!.type.isGroup &&
                (column.field == 'billDate' || column.field == 'billType')) {
              stateManager.toggleExpandedRowGroup(rowGroup: row);
            }
            if (['billNo', 'totalAmount', 'receiptAmount']
                .contains(column.field)) {
              final billNo = row.cells['billNo']?.value;
              final matched = widget.dueDetails.firstWhere(
                (d) => d.billNo == billNo,
                orElse: () => DueDetail(
                  billNo: 0,
                  billType: '',
                  billDate: DateTime.tryParse(CoreConsts.currentdate) ??DateTime.now(),
                  sort: 0,
                  hocoduedetails: 0,
                ),
              );
              if (matched.paidStatus != "Y") {
                widget.getbillrefno(matched);
                Navigator.pop(context);
                debugLog('Bill Reference No: ${matched.billReferenceNo}');
              } else {
                CoreConsts().showFlushBarNotification(
                    context: context,
                    borderColor: Colors.red,
                    message: "This bill is settled",
                    subMessage: 'Payment for this bill has been completed.',
                    color: Colors.red);
              }
            }
          },
          // configuration: const PlutoGridConfiguration(
          //   style: PlutoGridStyleConfig(
          //     iconSize: 0,
          //     iconColor: Colors.transparent, // makes the icons invisible
          //     cellColorGroupedRow: Color(0xFFEFEFEF),

          //   ),

          //   columnSize: PlutoGridColumnSizeConfig(
          //     autoSizeMode: PlutoAutoSizeMode.equal,
          //   ),
          // ),

          configuration: PlutoGridConfiguration(
            style: PlutoGridStyleConfig(
              iconSize: 0,
              iconColor: Colors.transparent,
              cellColorGroupedRow: Colors.grey.shade50,
              columnTextStyle: TextStyle(
                fontSize: FontSizes.body(context),
                fontWeight: FontWeight.w500,
                color: Colors.blueGrey.shade700,
              ),
              cellTextStyle: TextStyle(
                fontSize: FontSizes.heading(context),
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
              columnHeight: 30, // adjusts height of the header
              rowHeight: 45, // adjusts height of rows
              //enableColumnBorder: true,
              borderColor: Colors.grey.shade300,
              gridBorderColor: Colors.grey.shade200,
            ),
            columnSize: const PlutoGridColumnSizeConfig(
              autoSizeMode: PlutoAutoSizeMode.equal,
            ),
          )),
    );
  }
}
