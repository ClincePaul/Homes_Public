import 'dart:io';

import 'package:flutter/material.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/Services/Http_Service.dart' show HTTPService;
import 'package:homes/View/Starting_Folder/printer_selection/printer_selection_sheet.dart';

class PrintersSelectionWidget extends StatefulWidget {
  final LoginModel user;
  final List<Map<String, dynamic>> cardPrintersList;
  final List<Map<String, dynamic>> labelPrintersList;
  final List<Map<String, dynamic>> defaultPrintersList;
  const PrintersSelectionWidget({
    super.key,
    required this.user,
    required this.cardPrintersList,
    required this.labelPrintersList,
    required this.defaultPrintersList,
  });

  @override
  State<PrintersSelectionWidget> createState() =>
      _PrintersSelectionWidgetState();
}

class _PrintersSelectionWidgetState extends State<PrintersSelectionWidget> {
  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topRight,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Container(
          decoration: BoxDecoration(
              border: Border.all(color: Colors.blueGrey.shade200)),
          child: Padding(
            padding:
                const EdgeInsets.only(left: 8, right: 8, top: 4, bottom: 4),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                InkWell(
                  onTap: () async {
                    showprintersList(
                      context: context,
                      printerList: widget.cardPrintersList,
                      printerheading: 'Choose Card Printer',
                      printericon: Icons.card_membership_outlined,
                      headerIconColor: Colors.deepOrange,
                      defaultPruter: HTTPService.cardPrinterCode ?? 0,
                      user: widget.user,
                      selectedPrinter: (printerName, printerCode) {
                        setState(() {
                          HTTPService.cardPrinter = printerName;
                          HTTPService.cardPrinterCode = printerCode;
                        });
                      },
                    );
                  },
                  child: RichText(
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    text: TextSpan(
                      children: [
                        const WidgetSpan(
                          alignment: PlaceholderAlignment.middle,
                          child: Icon(
                            Icons.card_membership_outlined,
                            size: 16,
                            color: Colors.deepOrange,
                          ),
                        ),
                        const WidgetSpan(
                          alignment: PlaceholderAlignment.middle,
                          child: SizedBox(
                              width: 6), // horizontal spacing, not vertical
                        ),
                        const TextSpan(
                          text: 'Card  : ',
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 11.5,
                            color: Colors
                                .black, // Important for TextSpan to be visible
                          ),
                        ),
                        const WidgetSpan(
                          alignment: PlaceholderAlignment.middle,
                          child: SizedBox(
                              width: 6), // horizontal spacing, not vertical
                        ),
                        TextSpan(
                          text: HTTPService.cardPrinter,
                          style: const TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 11.5,
                            color: Colors.black,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(
                  width: 200,
                  child: Divider(
                    color: Color(0xFFBDBDBD), // shade400 equivalent
                    thickness: 1,
                  ),
                ),
                InkWell(
                  onTap: () {
                    showprintersList(
                      context: context,
                      printerList: widget.labelPrintersList,
                      printerheading: 'Choose Label Printer',
                      printericon: Icons.label,
                      headerIconColor: Colors.blue,
                      defaultPruter: HTTPService.labelPrinterCode ?? 0,
                      user: widget.user,
                      selectedPrinter: (printerName, printerCode) {
                        setState(() {
                          HTTPService.labelPrinter = printerName;
                          HTTPService.labelPrinterCode = printerCode;
                        });
                      },
                    );
                  },
                  child: RichText(
                    text: TextSpan(
                      children: [
                        const WidgetSpan(
                          alignment: PlaceholderAlignment.middle,
                          child: Icon(
                            Icons.label,
                            size: 16,
                            color: Colors.blue,
                          ),
                        ),

                        const WidgetSpan(
                          alignment: PlaceholderAlignment.middle,
                          child: SizedBox(
                              width: 6), // horizontal spacing, not vertical
                        ),
                        const TextSpan(
                          text: 'Label : ',
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 11.5,
                            color: Colors
                                .black, // Important for TextSpan to be visible
                          ),
                        ),

                        // spacing
                        const WidgetSpan(
                          alignment: PlaceholderAlignment.middle,
                          child: SizedBox(
                              width: 6), // horizontal spacing, not vertical
                        ),

                        TextSpan(
                          text: HTTPService.labelPrinter,
                          style: const TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 11.5,
                            color: Colors
                                .black, // Important for TextSpan to be visible
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                if (Platform.isAndroid || Platform.isIOS) ...[
                  const SizedBox(
                    width: 200,
                    child: Divider(
                      color: Color(0xFFBDBDBD), // shade400 equivalent
                      thickness: 1,
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      showprintersList(
                        user: widget.user,
                        context: context,
                        printerList: widget.defaultPrintersList,
                        printerheading: 'Choose Receipt Printer',
                        printericon: Icons.print,
                        defaultPruter: HTTPService.mobilePriunterCode ?? 0,
                        headerIconColor: const Color.fromARGB(255, 3, 129, 7),
                        selectedPrinter: (printerName, printerCode) {
                          setState(() {
                            HTTPService.mobilePrinter = printerName;
                            HTTPService.mobilePriunterCode = printerCode;
                          });
                        },
                      );
                    },
                    child: RichText(
                      text: TextSpan(
                        children: [
                          const WidgetSpan(
                            alignment: PlaceholderAlignment.middle,
                            child: Icon(
                              Icons.print_outlined,
                              size: 16,
                              color: Color.fromARGB(255, 3, 129, 7),
                            ),
                          ),

                          const WidgetSpan(
                            alignment: PlaceholderAlignment.middle,
                            child: SizedBox(
                                width: 6), // horizontal spacing, not vertical
                          ),
                          const TextSpan(
                            text: 'Receipt  : ',
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 11.5,
                              color: Colors
                                  .black, // Important for TextSpan to be visible
                            ),
                          ),

                          // spacing
                          const WidgetSpan(
                            alignment: PlaceholderAlignment.middle,
                            child: SizedBox(
                                width: 6), // horizontal spacing, not vertical
                          ),

                          TextSpan(
                            text: HTTPService.mobilePrinter,
                            style: const TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 11.5,
                              color: Colors
                                  .black, // Important for TextSpan to be visible
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ]
              ],
            ),
          ),
        ),
      ),
    );
  }
}
