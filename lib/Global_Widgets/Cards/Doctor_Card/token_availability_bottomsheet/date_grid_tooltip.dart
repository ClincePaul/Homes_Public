
import 'package:flutter/material.dart';

Widget buildTokenWidget({
  required int tokenCount,
  required int totalCount,
  required String tokenColor,
  required bool isSelected,
  required int tokenAmount,
  required String tokentypealiasname,
}) {
  final Color bgColor = tokenCount > 0
      ? Color(int.parse(tokenColor.replaceFirst('#', '0xFF')))
      : Colors.grey.shade50;

  Widget content = Container(
    decoration: BoxDecoration(
      color: bgColor,
      borderRadius: BorderRadius.circular(2),
      border: Border.all(
        color: isSelected ? Colors.white.withOpacity(0.6) : Colors.grey.shade400,
        width: 0.5,
      ),
    ),
    child: 
    tokenCount > 0
        ? 
        Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      tokenCount.toString(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        height: 1.0,
                      ),
                    ),
                    const SizedBox(width: 1),
                    if (totalCount > 0)
                      Padding(
                        padding: const EdgeInsets.only(top: 2),
                        child: Text(
                          '[${totalCount.toString()}]',
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.9),
                            fontSize: 9,
                            fontWeight: FontWeight.w600,
                            height: 1.0,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 5),
                child: Text(
                  '₹${tokenAmount.round()}',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.9),
                    fontSize: 11.5,
                    fontWeight: FontWeight.bold,
                    height: 1.0,
                  ),
                ),
              )
            ],
          )
        : const SizedBox(),
  );

  // ✅ ONLY WRAP TOOLTIP IF tokenCount > 0
  if (tokenCount <= 0) {
    return content;
  }

  return Tooltip(
    preferBelow: false,
    decoration: BoxDecoration(
      color: bgColor,
      borderRadius: BorderRadius.circular(0),
    ),
    richMessage: TextSpan(
      children: [
        const TextSpan(
          text: 'Token: ',
          style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w500),
        ),
        TextSpan(
          text: '$tokenCount\n', // ✅ line break
          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
        ),
        const TextSpan(
          text: 'Total: ',
          style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w500),
        ),
        TextSpan(
          text: '$totalCount\n', // ✅ line break
          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
        ),
        const TextSpan(
          text: 'Amt: ',
          style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w500),
        ),
        TextSpan(
          text: '${tokenAmount.round()}\n', // last line
          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
        ),

         const TextSpan(
          text: 'Name: ',
          style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w500),
        ),
        TextSpan(
          text: tokentypealiasname, // last line
          style: const TextStyle(fontSize: 9, fontWeight: FontWeight.bold),
        ),
      ],
    ),
    child: content,
  );
}
