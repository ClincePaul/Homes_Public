import 'package:flutter/material.dart';

class TaxTooltip extends StatelessWidget {
  final double cgst;
  final double sgst;
  final double igst;

  const TaxTooltip({
    super.key,
    required this.cgst,
    required this.sgst,
    required this.igst,
  });

  TextSpan _buildRow(String label, double value, Color color) {
    return TextSpan(
      children: [
        TextSpan(
          text: "$label = ",
          style: const TextStyle(
            fontSize: 10,
            color: Colors.black87,
          ),
        ),
        TextSpan(
          text: "${value.toStringAsFixed(1)}%\n",
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return RichTooltipContent(
      cgst: cgst,
      sgst: sgst,
      igst: igst,
    );
  }
}

/// Helper widget used in Tooltip.richMessage
class RichTooltipContent extends StatelessWidget {
  final double cgst;
  final double sgst;
  final double igst;

  const RichTooltipContent({
    super.key,
    required this.cgst,
    required this.sgst,
    required this.igst,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: RichText(
        text: TextSpan(
          children: [
            TextSpan(
              text: "CGST = ",
              style: const TextStyle(
                fontSize: 10,
                color: Colors.black87,
              ),
            ),
            TextSpan(
              text: "${cgst.toStringAsFixed(1)}%\n",
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Colors.blue.shade700,
              ),
            ),

            TextSpan(
              text: "SGST = ",
              style: const TextStyle(
                fontSize: 10,
                color: Colors.black87,
              ),
            ),
            TextSpan(
              text: "${sgst.toStringAsFixed(1)}%\n",
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Colors.green.shade700,
              ),
            ),

            TextSpan(
              text: "IGST = ",
              style: const TextStyle(
                fontSize: 10,
                color: Colors.black87,
              ),
            ),
            TextSpan(
              text: "${igst.toStringAsFixed(1)}%",
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Colors.orange.shade700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}