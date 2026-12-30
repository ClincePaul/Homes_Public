import 'package:flutter/material.dart';
import 'package:flutter_switch/flutter_switch.dart';
import 'package:homes/Global_Widgets/Custom_TextFields/Custom_Textfield.dart';
import 'package:homes/Global_Widgets/Date_Pickers/Custom_Datepicker.dart';
import 'package:homes/Global_Widgets/blink_any_widgets/blink_widget.dart';
import 'package:homes/utils/date_converters/Date_Converter.dart';
import 'package:homes/Global_Widgets/Dialogue_Boxes/Big_Dialoguebox.dart';
import 'package:homes/Models/Postpone/Postponding_Tokens_Model.dart';
import 'package:homes/Models/Postpone/Postpone_Table_Model.dart';
import 'package:homes/constants/color_consts.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';

class IndPostponeTable extends StatefulWidget {
  final List<PostponeTokenTableModel> tokens;
  final String appointmentDate;
  final int hosuconsultant;
  final String consultant;
  final String clinicalUnit;
  final Function(
      DateTime selectedDates,
      int index,
      String tokentype,
      String tokencolor,
      bool showdialogue,
      String appointmentDate)? onDateSelected;

  const IndPostponeTable(
      {super.key,
      required this.tokens,
      required this.appointmentDate,
      required this.hosuconsultant,
      required this.consultant,
      required this.clinicalUnit,
      required this.onDateSelected});

  @override
  State<IndPostponeTable> createState() => IndPostponTableState();
}

class IndPostponTableState extends State<IndPostponeTable> {
  List<TextEditingController> remarksControllers = [];
  late List<bool> _switchStates;
  late List<DateTime?> selectedDates;

  @override
  void initState() {
    super.initState();
    _switchStates = List.generate(widget.tokens.length, (index) => false);
    remarksControllers = List.generate(
      widget.tokens.length,
      (_) => TextEditingController(),
    );
    selectedDates = List<DateTime?>.filled(widget.tokens.length, null);
    _sanitizeInitialPassiveTokens();
  }


  void _sanitizeInitialPassiveTokens() {
  for (final token in widget.tokens) {
    final isDisabledPassive =
        token.passivetoken == 1 && token.passivetokenenable == 0;
    if (isDisabledPassive) {
      token.postponeToken = null;
    }
  }
}



  @override
  void dispose() {
    for (final controller in remarksControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  void updateFetchedTokens(
    List<PostpondingToken> fetchedTokens,
    String tokencolor,
    int tokenIndex,
    bool showDialogue,
  ) {
    if (fetchedTokens.isNotEmpty) {
      if (showDialogue) {
        bool hasValidFetchedToken =
            fetchedTokens.any((token) => token.tokenNo != 0);

        if (hasValidFetchedToken) {
          _showFetchedTokensDialog(
              context, fetchedTokens, tokencolor, tokenIndex);
        } else {
          coreconst(context, "No Tokens Found",
              "Please select another date to continue.");
        }
      } else {
        // Automatically assign the first token from fetched tokens

        // final initialToken = fetchedTokens.first;

        // setState(() {
        //   widget.tokens[tokenIndex].postponeToken = initialToken.tokenNo;
        //   widget.tokens[tokenIndex].postponeDate = initialToken.postponeDate;
        //   widget.tokens[tokenIndex].postponeConsultationTime =
        //       initialToken.postponeConsultationTime;
        //   widget.tokens[tokenIndex].leavemessage = initialToken.leavemessage;
        //   widget.tokens[tokenIndex].resgistartioninvestigation =
        //       initialToken.resgistartioninvestigation ?? 0;
        // });

        // Automatically assign the first eligible token
        final eligibleTokens = fetchedTokens.where((token) {
          // Passive token + passive not enabled → don't assign
          if (token.passivetoken == 1 && token.passivetokenenable == 0) {
           
            setState(() {
              widget.tokens[tokenIndex].postponeToken = null;
            });
            return false;
          }

          // All other tokens are eligible
          return true;
        }).toList();

        if (eligibleTokens.isNotEmpty) {
          final initialToken = eligibleTokens.first;
          setState(() {
            widget.tokens[tokenIndex].postponeToken = initialToken.tokenNo;
            widget.tokens[tokenIndex].postponeDate = initialToken.postponeDate;
            widget.tokens[tokenIndex].postponeConsultationTime =
                initialToken.postponeConsultationTime;
            widget.tokens[tokenIndex].leavemessage = initialToken.leavemessage;
            widget.tokens[tokenIndex].resgistartioninvestigation =
                initialToken.resgistartioninvestigation ?? 0;
          });
        } else {
          coreconst(
            context,
            "No Tokens Found",
            "Please select another date to continue.",
          );
        }
      }
    } else {
      setState(() {
        widget.tokens[tokenIndex].postponeToken = null;
      });
    }
  }

  void _showFetchedTokensDialog(
    BuildContext context,
    List<PostpondingToken> postpondingtokens,
    String tokencolor,
    int tokenIndex, // index of the token row in the table
  ) {
    final color = Color(int.parse(tokencolor.replaceFirst('#', '0xff')));
    final double dialogHeight = MediaQuery.of(context).size.height * 0.7;

    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (context) => SlideUpDialog(
        width: 500,
        height: dialogHeight,
        backgroundcolor: Colors.white,
        borderColor: color,
        borderWidth: 2,
        children: [
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Available Tokens',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                Divider(thickness: 1, color: Colors.blueGrey.shade200),
                SizedBox(
                  height: dialogHeight - 60,
                  child: SingleChildScrollView(
                    child: Column(
                      children: postpondingtokens.map((postpondingtoken) {
                        final Color passiveTokenColor = ColorConstants()
                            .hexToColor(
                                postpondingtoken.passivetokencolor ?? "#000000",
                                context);
                        final colorToken = (postpondingtoken.passivetoken ==
                                    1 &&
                                postpondingtoken.passivetokenenable == 1)
                            ? passiveTokenColor
                            : (postpondingtoken.passivetoken == 1 &&
                                    postpondingtoken.passivetokenenable == 0)
                                ? passiveTokenColor.withValues(alpha: 0.6)
                                : color;

                        final sideContainerBgColor =
                            (postpondingtoken.passivetoken == 1 &&
                                    postpondingtoken.passivetokenenable == 1)
                                ? const Color.fromARGB(255, 8, 182, 13)
                                : (postpondingtoken.passivetoken == 1 &&
                                        postpondingtoken.passivetokenenable ==
                                            0)
                                    ? passiveTokenColor.withValues(alpha: 0.6)
                                    : null;

                        return InkWell(
                          onTap: () {
                            if (postpondingtoken.passivetoken == 1 &&
                                postpondingtoken.passivetokenenable == 0) {
                            } else if (postpondingtoken.passivetoken == 1 &&
                                postpondingtoken.passivetokenenable == 1) {
                              setState(() {
                                widget.tokens[tokenIndex].postponeToken =
                                    postpondingtoken.tokenNo;
                                widget.tokens[tokenIndex].postponeDate =
                                    postpondingtoken.postponeDate;
                                widget.tokens[tokenIndex]
                                        .postponeConsultationTime =
                                    postpondingtoken.postponeConsultationTime;
                                widget.tokens[tokenIndex]
                                        .resgistartioninvestigation =
                                    postpondingtoken
                                            .resgistartioninvestigation ??
                                        0;
                              });

                              Navigator.of(context).pop();
                            } else {
                              setState(() {
                                widget.tokens[tokenIndex].postponeToken =
                                    postpondingtoken.tokenNo;
                                widget.tokens[tokenIndex].postponeDate =
                                    postpondingtoken.postponeDate;
                                widget.tokens[tokenIndex]
                                        .postponeConsultationTime =
                                    postpondingtoken.postponeConsultationTime;
                                widget.tokens[tokenIndex]
                                        .resgistartioninvestigation =
                                    postpondingtoken
                                            .resgistartioninvestigation ??
                                        0;
                              });

                              Navigator.of(context).pop();
                            }
                          },
                          child: Container(
                            width: double.infinity,
                            margin: const EdgeInsets.symmetric(vertical: 6),
                            padding: postpondingtoken.passivetoken == 1
                                ? EdgeInsets.zero
                                : const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: Colors.grey.shade100,
                              borderRadius: BorderRadius.circular(0),
                              border: Border.all(color: color, width: 1),
                            ),
                            child: SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  if (postpondingtoken.passivetoken == 1)
                                    Container(
                                      width: 15,
                                      height: 55,
                                      alignment: Alignment.center,
                                      decoration: BoxDecoration(
                                          color: sideContainerBgColor),
                                      child: RotatedBox(
                                          quarterTurns: 3,
                                          child: (postpondingtoken
                                                          .passivetoken ==
                                                      1 &&
                                                  postpondingtoken
                                                          .passivetokenenable ==
                                                      1)
                                              ? const BlinkingWidget(
                                                  child: Text(
                                                    "PASSIVE",
                                                    style: TextStyle(
                                                      color: Colors.white,
                                                      fontSize: 11,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                    ),
                                                  ),
                                                )
                                              : const Text(
                                                  "PASSIVE",
                                                  style: TextStyle(
                                                    color: Colors.white,
                                                    fontSize: 11,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                )),
                                    ),
                                  if (postpondingtoken.passivetoken == 1)
                                    const SizedBox(width: 8),
                                  Container(
                                    width: 42, // fixed width
                                    height: 30, // fixed height
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                      color: colorToken,
                                      borderRadius: BorderRadius.circular(0),
                                    ),
                                    child: FittedBox(
                                      fit: BoxFit
                                          .scaleDown, // scales text down if it's too big
                                      child: Text(
                                        postpondingtoken.tokenNo.toString(),
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 18, // max font size
                                          color: Colors.white,
                                        ),
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 15),
                                  Icon(Icons.calendar_month,
                                      color: color, size: 15),
                                  const SizedBox(width: 3),
                                  Text(
                                    DateTime.tryParse(postpondingtoken
                                                .postponeDate) !=
                                            null
                                        ? formatDateToDDMMYYYY(DateTime.parse(
                                            postpondingtoken.postponeDate))
                                        : '',
                                    style: const TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    postpondingtoken.postponeConsultationTime,
                                    style: const TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  List<Map<String, dynamic>> getPostponeData() {
    List<Map<String, dynamic>> dataList = [];

    for (int i = 0; i < widget.tokens.length; i++) {
      final token = widget.tokens[i];

      // only include rows where switch is ON (enabled)
      if (_switchStates[i]) {
        final DateTime selected =
            selectedDates[i] ?? DateTime.parse(token.postponeDate);

        dataList.add({
          "code": token.code,
          "tokenno": token.tokenNo,
          "bookingtypes": token.bookingTypes,
          "morningoreveng": token.morningOrEvening,
          "disabledtoken": token.disabledToken,
          "bookedstatus": token.bookedStatus,
          "bookingdate": token.bookingDate,
          "reportingto": token.reportingTo,
          "reportingtime": token.reportingTime,
          "duration": token.duration,
          "bookingtypename": token.bookingTypeName,
          "patientname": token.patientName,
          "totalamount": token.totalAmount,
          "canceltokenno": token.cancelTokenNo,
          "paidstatus": token.paidStatus,
          "hopapatient": token.hopaPatient,
          "patientid": token.patientId,
          "color": token.color,
          "patientaddress": token.patientAddress,
          "postponedate": selected.toIso8601String().split('T')[0],
          "postponetoken": token.postponeToken,
          "postponeconsultationtime": token.postponeConsultationTime,
          "postponereportingtime": token.postponeReportingTime ?? "",
          "editstatus": token.editStatus ?? "N", // default N if not changed
          "remarks": remarksControllers[i].text.trim(),
          "resgistartioninvestigation": token.resgistartioninvestigation,
          "consultationtype": token.consultationtype,
        });
      }
    }

    return dataList;
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      final screenWidth = constraints.maxWidth;
      final tableWidth = screenWidth * 0.99;
      final isSmallScreen = screenWidth < 600;

      Widget tableContent = SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: ConstrainedBox(
          constraints: BoxConstraints(minWidth: tableWidth),
          child: DataTable(
            headingRowHeight: 20,
            dataRowHeight: 73,
            horizontalMargin: 8,
            columnSpacing: 12,
            headingRowColor: MaterialStateProperty.all(Colors.grey.shade100),
            border: TableBorder.all(color: Colors.grey.shade500, width: 1),
            columns: const [
              // NEW Column: Postpon
              DataColumn(
                label: SizedBox(
                  width: 130,
                  child: Center(
                    child: Text(
                      'Appointment Details',
                      style: TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 11,
                          color: Colors.black54),
                    ),
                  ),
                ),
              ),
              // Postponed Date
              DataColumn(
                label: SizedBox(
                  width: 100,
                  child: Center(
                    child: Text(
                      'Postponed Date',
                      style: TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 11,
                          color: Colors.black54),
                    ),
                  ),
                ),
              ),
              // Postponed Token + Remarks
              DataColumn(
                label: SizedBox(
                  width: 110,
                  child: Center(
                    child: Text(
                      'Postponed Token',
                      style: TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 11,
                          color: Colors.black54),
                    ),
                  ),
                ),
              ),
              // Enabled Switch
              DataColumn(
                label: SizedBox(
                  width: 60,
                  child: Center(
                    child: Text(
                      'Enabled',
                      style: TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 11,
                          color: Colors.black54),
                    ),
                  ),
                ),
              ),
            ],
            rows: widget.tokens.map((token) {
              final index = widget.tokens.indexOf(token);
              final rowColor = _switchStates[index]
                  ? const Color.fromARGB(255, 255, 241, 180)
                  : Colors.white;

              return DataRow(
                color: MaterialStateProperty.all(rowColor),
                cells: [
                  // NEW Column Body: "hllow"
                  DataCell(
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Padding(
                        padding: const EdgeInsets.only(top: 8),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  width: 25,
                                  height: 23,
                                  decoration: BoxDecoration(
                                    color: ColorConstants()
                                        .hexToColor(token.color, context),
                                    borderRadius: BorderRadius.circular(3),
                                    border: Border.all(
                                        color: ColorConstants()
                                            .hexToColor(token.color, context),
                                        width: 1),
                                  ),
                                  child: Center(
                                    child: Text(
                                      '${token.tokenNo}',
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 12,
                                        color: Colors.white,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 5),
                                Text(
                                  ' ${token.bookingDate.isNotEmpty ? formatDateToDDMMYYYY(DateTime.tryParse(token.bookingDate)!) : ''}  ${token.reportingTime}',
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 11),
                                )
                              ],
                            ),
                            const SizedBox(
                              height: 5,
                            ),
                            Flexible(
                              child: Text(
                                '${widget.consultant} , ( ${widget.hosuconsultant} )',
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold, fontSize: 11),
                              ),
                            ),
                            const SizedBox(
                              height: 2,
                            ),
                            Flexible(
                              child: Text(
                                widget.clinicalUnit,
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold, fontSize: 9),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  // Postponed Date

                  // Postponed Date
                  DataCell(
                    InkWell(
                      onTap: () async {
                        // Current date (today)
                        final currentDate =
                            DateTime.parse(CoreConsts.currentdate);

                        // First date = today
                        final firstDate = DateTime(
                          currentDate.year,
                          currentDate.month,
                          currentDate.day,
                        );

                        // Last date = 200 years from today
                        final lastDate = DateTime(
                          currentDate.year + 200,
                          currentDate.month,
                          currentDate.day,
                        );

                        // Show custom date picker
                        final picked = await showCustomDatePicker(
                          context,
                          initialDate: selectedDates[index] ??
                              DateTime.parse(token.postponeDate),
                          firstDate: firstDate,
                          lastDate: lastDate,
                        );

                        if (picked != null) {
                          setState(() {
                            selectedDates[index] = picked;

                            widget.onDateSelected!(
                                selectedDates[index]!,
                                index,
                                token.bookingTypes,
                                token.color,
                                false,
                                convertDDMMYYYYToISO(widget.appointmentDate));
                          });

                          // ✅ Notify parent widget
                        }
                      },
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: SizedBox(
                          width: 90,
                          child: Align(
                            alignment: Alignment.centerLeft,
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Icon(Icons.calendar_month_outlined,
                                    size: 16,
                                    color: ColorConstants()
                                        .hexToColor(token.color, context)),
                                const SizedBox(width: 3),
                                Text(
                                  token.postponeDate.isNotEmpty
                                      ? formatDateToDDMMYYYY(selectedDates[
                                              index] ??
                                          DateTime.parse(token.postponeDate))
                                      : '',
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 12),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),

                  DataCell(
                    Padding(
                      padding: const EdgeInsets.only(
                          left: 8, right: 4, top: 4, bottom: 4),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          InkWell(
                              onTap: () {
                                final pickedDate = selectedDates[index];

                                widget.onDateSelected!(
                                    pickedDate ??
                                        DateTime.parse(token.postponeDate),
                                    index,
                                    token.bookingTypes,
                                    token.color,
                                    true,
                                    convertDDMMYYYYToISO(
                                        widget.appointmentDate));
                              },
                              child: (token.postponeToken != null &&
                                      token.postponeToken != 0)
                                  ? Row(
                                      children: [
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 6),
                                          decoration: BoxDecoration(
                                            color: ColorConstants().hexToColor(
                                                token.color, context),
                                            border: Border.all(
                                                color: Colors.white, width: 2),
                                            borderRadius:
                                                BorderRadius.circular(4),
                                          ),
                                          child: Text(
                                            '${token.postponeToken}',
                                            style: const TextStyle(
                                                fontWeight: FontWeight.w600,
                                                fontSize: 14,
                                                color: Colors.white),
                                            textAlign: TextAlign.center,
                                          ),
                                        ),
                                        const SizedBox(width: 5),
                                        Text(
                                          '${formatDateToDDMMYYYY(selectedDates[index] ?? DateTime.parse(token.postponeDate))}  ${token.postponeConsultationTime}',
                                          style: const TextStyle(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 11),
                                        ),
                                      ],
                                    )
                                  : const SizedBox.shrink()),
                          const SizedBox(
                            height: 3,
                          ),
                          if (token.postponeToken != null &&
                              token.postponeToken != 0) ...[
                            SizedBox(
                              height: 35,
                              width: 250,
                              child: CustomTextField(
                                label: 'Enter remarks',
                                prefixIcon: Icons.message,
                                controller: remarksControllers[index],
                                maxLines: 1,
                              ),
                            )
                          ] else ...[
                            InkWell(
                              onTap: () {
                                final pickedDate = selectedDates[index];

                                widget.onDateSelected!(
                                    pickedDate ??
                                        DateTime.parse(token.postponeDate),
                                    index,
                                    token.bookingTypes,
                                    token.color,
                                    true,
                                    convertDDMMYYYYToISO(
                                        widget.appointmentDate));
                              },
                              child: Padding(
                                padding: const EdgeInsets.only(
                                    left: 0, right: 12, top: 18, bottom: 2),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.info,
                                      size: 20,
                                      color: (token.leavemessage != null &&
                                              token.leavemessage?.isNotEmpty ==
                                                  true)
                                          ? Colors.red
                                          : Colors.grey,
                                    ),
                                    const SizedBox(
                                      width: 3,
                                    ),
                                    Text(
                                      (token.leavemessage != null &&
                                              token.leavemessage?.isNotEmpty ==
                                                  true)
                                          ? token.leavemessage ?? ''
                                          : 'Select token',
                                      style: TextStyle(
                                          fontWeight:
                                              (token.leavemessage != null &&
                                                      token.leavemessage
                                                              ?.isNotEmpty ==
                                                          true)
                                                  ? FontWeight.w500
                                                  : FontWeight.bold,
                                          color: (token.leavemessage != null &&
                                                  token.leavemessage
                                                          ?.isNotEmpty ==
                                                      true)
                                              ? Colors.red
                                              : Colors.grey),
                                    )
                                  ],
                                ),
                              ),
                            )
                          ]
                        ],
                      ),
                    ),
                  ),

                  DataCell(
                    SizedBox(
                      width: 70,
                      child: Center(
                        child: FlutterSwitch(
                          width: 48,
                          height: 22,
                          toggleSize: 15,
                          value: _switchStates[index],
                          activeColor: Colors.green,
                          inactiveColor: Colors.grey.shade400,
                          borderRadius: 12,
                          padding: 2,
                          showOnOff: true,
                          activeText: 'ON',
                          inactiveText: 'OFF',
                          valueFontSize: 12,
                          onToggle: (val) {
                            setState(() {
                              _switchStates[index] = val;
                              widget.tokens[index].editStatus = val ? "Y" : "N";
                            });
                          },
                        ),
                      ),
                    ),
                  ),
                ],
              );
            }).toList(),
          ),
        ),
      );

      return isSmallScreen
          ? SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: tableContent,
            )
          : tableContent;
    });
  }
}
