import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/Cards/investigations_card/investigation_image.dart';

class InvestigationSearchCard extends StatelessWidget {
  final String investigationName;
  final String departmentName;
  final String subDepartmentName;
  final String investigationId;
  final String amount;
  final String? imagePath;
  final bool selected;
  final Color amountColor;

  const InvestigationSearchCard({
    super.key,
    required this.investigationName,
    required this.departmentName,
    required this.subDepartmentName,
    required this.investigationId,
    required this.amount,
    this.imagePath,
    this.selected = false,
    this.amountColor = Colors.green,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(2),
      child: Card(
        elevation: 0,
        margin: EdgeInsets.zero,
        color: selected
            ? Theme.of(context).primaryColor
            : Colors.blue.shade50.withValues(alpha: 0.3),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(2),
          side: BorderSide(
            color: Colors.grey.shade400,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(6),
          child: Row(
            children: [
             
              showInvestigationImage(imageUrl: imagePath),
      
              const SizedBox(width: 10),
      
              /// DETAILS
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    RichText(
                      text: TextSpan(
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                        children: [
                          const WidgetSpan(
                            alignment: PlaceholderAlignment.middle,
                            child: Icon(
                              Icons.opacity,
                              size: 15,
                              color: Colors.black87,
                            ),
                          ),
                          const WidgetSpan(
                            child: SizedBox(width: 4),
                          ),
                          TextSpan(
                            text: investigationName,
                          ),
                          TextSpan(
                            text: '  [$investigationId]',
                            style: TextStyle(
                              color: Colors.blue.shade800,
                            ),
                          ),
                        ],
                      ),
                    ),
      
                    const SizedBox(height: 6),
      
                    Row(
                      children: [
                        Icon(
                          Icons.apartment,
                          size: 14,
                          color: Colors.grey.shade600,
                        ),
                        const SizedBox(width: 5),
                        Expanded(
                          child: Text(
                            departmentName,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                              color: Colors.grey.shade700,
                            ),
                          ),
                        ),
                      ],
                    ),
      
                    if (subDepartmentName.isNotEmpty)...[
                      const SizedBox(height: 6),
                        Row(
                      children: [
                        Icon(
                          Icons.apartment,
                          size: 11,
                          color: Colors.grey.shade600,
                        ),
                        const SizedBox(width: 5),
                        Expanded(
                          child: Text(
                            subDepartmentName,
                            overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                            fontSize: 9,
                            color: Colors.grey.shade600,
                          ),
                        
                          ),
                        ),
                      ],
                    ),
                    ]
                  ],
                ),
              ),
      
              /// AMOUNT
              Text(
                amount,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: amountColor,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}