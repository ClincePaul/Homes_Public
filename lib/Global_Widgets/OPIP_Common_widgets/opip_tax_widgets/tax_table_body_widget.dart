import 'package:flutter/material.dart';

class TaxTableWidget extends StatelessWidget {
  final String amount;
  final String cgst;
  final String sgst;
  final String igst;
  final double fontSize;

  const TaxTableWidget({
    super.key,
    required this.amount,
    required this.cgst,
    required this.sgst,
    required this.igst,
    required this.fontSize,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end, // ← align all children to right
      children: [
        /// Amount
        Padding(
          padding: const EdgeInsets.only(right: 2, top: 1),
          child: Text(
            amount,
            maxLines: 1,
            softWrap: false,
            overflow: TextOverflow.visible,
            style: TextStyle(
              fontSize: fontSize + 1,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const SizedBox(height: 3),

        /// Tax table — shrink-wraps to content width and stays right-aligned
        IntrinsicWidth( // ← key fix
          child: Table(
            border: TableBorder.all(
              color: Colors.grey.shade400,
              width: 1,
            ),
            defaultColumnWidth: const IntrinsicColumnWidth(), // ← columns fit their content
            children: [
              TableRow(
                children: [
                  /// CGST
                  Container(
                    padding: const EdgeInsets.symmetric(vertical: 2, horizontal: 4),
                    child: Text(
                      cgst,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 10,
                        color: Colors.blue.shade900,
                      ),
                    ),
                  ),

                  /// SGST
                  Container(
                    padding: const EdgeInsets.symmetric(vertical: 2, horizontal: 4),
                    child: Text(
                      sgst,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 10,
                        color: Colors.green.shade900,
                      ),
                    ),
                  ),

                  /// IGST
                  Container(
                    padding: const EdgeInsets.symmetric(vertical: 2, horizontal: 4),
                    child: Text(
                      igst,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 10,
                        color: Colors.orange.shade800,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}