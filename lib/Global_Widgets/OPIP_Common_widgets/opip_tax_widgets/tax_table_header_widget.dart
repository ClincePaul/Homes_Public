import 'package:flutter/material.dart';

class TaxTableheaderWidget extends StatelessWidget {
  final String mainText;
  final String cgstText;
  final String sgstText;
  final String igstText;
  final double fontSize;

  const TaxTableheaderWidget({
    super.key,
    required this.mainText,
    required this.cgstText,
    required this.sgstText,
    required this.igstText,
    required this.fontSize,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        /// Amount
        Align(
          alignment: Alignment.topRight,
          child: Padding(
            padding: const EdgeInsets.only(right: 2, top: 1),
            child: Text(
              mainText,
              style: TextStyle(
                fontSize: fontSize-2,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),

        const SizedBox(height: 2,),
        IntrinsicWidth(
          child: Table(
            border: TableBorder.all(
              color: Colors.grey.shade400,
              width: 1,
            ),
            defaultColumnWidth: const IntrinsicColumnWidth(),
            children: [
              TableRow(
                children: [
                  /// CGST
                  Container(
                    padding:
                        const EdgeInsets.symmetric(vertical: 0, horizontal: 3),
                    child: Center(
                      child: Text(
                        cgstText,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 10,
                          color: Colors.blue.shade900,
                        ),
                      ),
                    ),
                  ),
          
                  /// SGST
                  Container(
                    padding:
                        const EdgeInsets.symmetric(vertical: 0, horizontal: 3),
                    child: Center(
                      child: Text(
                        sgstText,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 10,
                          color: Colors.green.shade900,
                        ),
                      ),
                    ),
                  ),
          
                  /// IGST
                  Container(
                    padding:
                        const EdgeInsets.symmetric(vertical: 0, horizontal: 3),
                    child: Center(
                      child: Text(
                        igstText,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 10,
                          color: Colors.orange.shade800,
                        ),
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
