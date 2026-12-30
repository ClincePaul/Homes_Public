import 'package:flutter/material.dart';
import 'package:homes/constants/color_consts.dart';

class RefundTable extends StatelessWidget {
  final String totalRefundAmount;
  final String totalAdvanceAmount;
  final String totalRefundableAmount;
  const RefundTable({
    super.key,
    required this.totalAdvanceAmount,
    required this.totalRefundAmount,
    required this.totalRefundableAmount,
    });

  @override
  Widget build(BuildContext context) {
    return DataTable(
      border: TableBorder.all(
        color: Colors.blueGrey.shade200,
        width: 0.7,
      ),
      dataRowMinHeight: 20,
      dataRowMaxHeight: 25,
      headingRowHeight: 20,
      columnSpacing: 0,
      horizontalMargin: 0,
      columns: const [
        DataColumn(
          label: SizedBox(
            width: 90,
            child: Align(
              alignment: Alignment.centerRight,
              child: Text(
                'Total Advance',
                style: TextStyle(
                  fontSize: 10.5,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
        ),
        DataColumn(
          label: SizedBox(
            width: 90,
            child: Align(
              alignment: Alignment.centerRight,
              child: Text(
                'Total Refund',
                style: TextStyle(
                  fontSize: 10.5,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
        ),
        DataColumn(
          label: SizedBox(
            width: 90,
            child: Align(
              alignment: Alignment.centerRight,
              child: Text(
                'Refundable',
                style: TextStyle(
                  fontSize: 10.5,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
        ),
      ],

      rows:  [
        DataRow(
          cells: [
            DataCell(
              SizedBox(
                width: 90,
                child: Align(
                  alignment: Alignment.centerRight,
                  child: Text(totalAdvanceAmount, style: const TextStyle(fontSize: 13 , fontWeight: FontWeight.bold  ,color:Color.fromARGB(255, 33, 167, 38))),
                ),
              ),
            ),
            DataCell(                                                 
              SizedBox(
                width: 90,
                child: Align(
                    alignment: Alignment.centerRight,
                  child: Text(totalRefundAmount, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold , color: ColorConstants.brightRed)),
                ),
              ),
            ),
            DataCell(
              SizedBox(
                width: 90,
                child: Align(
                   alignment: Alignment.centerRight,
                  child: Text(totalRefundableAmount, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold, )),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}