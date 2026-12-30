import 'package:flutter/material.dart';

class AdvanceRefundStatus extends StatefulWidget {
  final Function(String? code) selectedStatus;

  const AdvanceRefundStatus({
    super.key,
    required this.selectedStatus,
  });

  @override
  State<AdvanceRefundStatus> createState() => _AdvanceRefundStatusState();
}

class _AdvanceRefundStatusState extends State<AdvanceRefundStatus> {
  String? selectedCode;

  Widget _statusBox({
    required Color color,
    required Widget icon,
  }) {
    return Container(
      height: 16,
      width: 16,
      decoration: BoxDecoration(
        color: color,
      ),
      child: Center(child: icon),
    );
  }

  Widget _buildStatusRow({
    required String code,
    required String text,
    required Color boxColor,
    required IconData icon,
  }) {
    final bool isSelected = selectedCode == code;

    return InkWell(
      onTap: () {
        setState(() {
          // If same row clicked again → unselect
          if (selectedCode == code) {
            selectedCode = null;
            widget.selectedStatus(null);
          } else {
            selectedCode = code;
            widget.selectedStatus(code);
          }
        });
      },
      child: Row(
        children: [
          _statusBox(
            color: boxColor,
            icon: Icon(
              icon,
              size: 14,
              color: Colors.white,
            ),
          ),
          const SizedBox(width: 5),
          Text(
            text,
            style: TextStyle(
              fontSize: 10.5,
              fontWeight: FontWeight.w500,
              color: isSelected ? Colors.blue : Colors.black,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // ✅ Completed
        _buildStatusRow(
          code: 'C',
          text: "Refund Completed",
          boxColor: Colors.green,
          icon: Icons.check,
        ),

        const SizedBox(width: 15),

        // ❌ Pending
        _buildStatusRow(
          code: 'P',
          text: "Refund Pending",
          boxColor: Colors.red,
          icon: Icons.remove,
        ),
      ],
    );
  }
}