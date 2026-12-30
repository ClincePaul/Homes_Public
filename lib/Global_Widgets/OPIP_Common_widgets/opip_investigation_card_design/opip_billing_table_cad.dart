import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/OPIP_Common_widgets/opip_investigation_card_design/investigation_type_map.dart';
import 'package:homes/Global_Widgets/OPIP_Common_widgets/opip_investigation_card_design/opip_filteration_highlight.dart';
import 'package:homes/Models/OP_BillScreen_Models/Patient_request_Model.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:provider/provider.dart';

Widget opipaddinvcarddesign({
  required BuildContext context,
  required bool alreadyExists,
  required InvestigationsModel requisition,
  required Color rateColor,
  required String searchQuery,
}) {
  final item = showIcon(requisition);
  return Card(
    elevation: 0,
    margin: EdgeInsets.zero,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(2),
      side: BorderSide(
        width: 1,
        color: alreadyExists ? Colors.white : Colors.grey.shade400,
      ),
    ),
    color: alreadyExists
        ? Provider.of<ColorNotifier>(context).selectedColor
        : item['color'].withOpacity(0.06),
    child: Padding(
      padding: const EdgeInsets.only(right: 20),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              width: 13,
              decoration: BoxDecoration(
                color: item['color'],
              ),
              child: Center(
                child: RotatedBox(
                  quarterTurns: 3, // Vertical text
                  child: Text(
                    item['name'],
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 4),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// Investigation Name + Code
                  Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: RichText(
                      text: TextSpan(
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          color: alreadyExists ? Colors.white : Colors.black,
                        ),
                        children: [
                          WidgetSpan(
                            alignment: PlaceholderAlignment.middle,
                            child: Tooltip(
                              message: item['name'],
                              preferBelow: false,
                              verticalOffset: 8,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 6,
                                vertical: 2,
                              ),
                              textStyle: const TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.black87,
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Container(
                                decoration: BoxDecoration(
                                    color: alreadyExists
                                        ? Provider.of<ColorNotifier>(context)
                                            .selectedColor
                                        : item['color'].withOpacity(0.3),
                                    borderRadius: BorderRadius.circular(3)),
                                child: Padding(
                                  padding: const EdgeInsets.all(2),
                                  child: Icon(
                                    item['icon'],
                                    size: 18,
                                    color: alreadyExists
                                        ? Colors.white
                                        : item['color'],
                                  ),
                                ),
                              ),
                            ),
                          ),
                          const WidgetSpan(
                            child: SizedBox(width: 3),
                          ),

                          /// Investigation Name
                          highlightText(
                            text: requisition.investigationname,
                            query: searchQuery,
                            normalStyle: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                              color:
                                  alreadyExists ? Colors.white : Colors.black,
                            ),
                            highlightStyle: const TextStyle(
                              backgroundColor: Colors.yellow,
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          TextSpan(
                            text: '  [',
                            style: TextStyle(
                              color: alreadyExists
                                  ? Colors.white
                                  : Colors.blue.shade800,
                              fontSize: 11,
                            ),
                          ),

                          /// Investigation Code
                          highlightText(
                            text: requisition.hosuinvestigation.toString(),
                            query: searchQuery,
                            normalStyle: TextStyle(
                              color: alreadyExists
                                  ? Colors.white
                                  : Colors.blue.shade800,
                              fontSize: 11.4,
                            ),
                            highlightStyle: const TextStyle(
                              backgroundColor: Colors.yellow,
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          TextSpan(
                            text: ']',
                            style: TextStyle(
                              color: alreadyExists
                                  ? Colors.white
                                  : Colors.blue.shade800,
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 6),

                  /// Department
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 6, bottom: 3),
                          child: Row(
                            children: [
                              Icon(
                                Icons.apartment,
                                size: 14,
                                color: alreadyExists
                                    ? Colors.white
                                    : Colors.grey.shade500,
                              ),
                              const SizedBox(width: 5),
                              RichText(
                                text: highlightText(
                                  text: requisition.departmentname,
                                  query: searchQuery,
                                  normalStyle: TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                    color: alreadyExists
                                        ? Colors.white70
                                        : Colors.grey.shade900,
                                  ),
                                  highlightStyle: TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                    color: alreadyExists
                                        ? Colors.white70
                                        : Colors.grey.shade700,
                                    backgroundColor: Colors.yellow,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(
                          width: 4,
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 6, bottom: 3),
                          child: Row(
                            children: [
                              Icon(
                              Icons.add_business_outlined,
                                size: 14,
                                color: alreadyExists
                                    ? Colors.white
                                    : Colors.grey.shade500,
                              ),
                              const SizedBox(width: 2),
                              RichText(
                                text: highlightText(
                                  text: requisition.subdepartmentname,
                                  query: searchQuery,
                                  normalStyle: TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w500,  
                                    color: alreadyExists
                                        ? Colors.white70
                                        : Colors.grey.shade800,
                                  ),
                                  highlightStyle: TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                    color: alreadyExists
                                        ? Colors.white70
                                        : Colors.grey.shade700,
                                    backgroundColor: Colors.yellow,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(width: 8),

            /// Amount
            Container(
              padding: const EdgeInsets.symmetric(
                vertical: 8,
              ),
              child: Text(
                '₹${requisition.investigationcharge}',
                style: TextStyle(
                  fontSize: 14.5,
                  fontWeight: FontWeight.bold,
                  color: alreadyExists ? Colors.white : rateColor,
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
