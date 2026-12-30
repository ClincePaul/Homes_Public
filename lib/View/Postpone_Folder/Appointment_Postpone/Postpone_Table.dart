import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:homes/Global_Widgets/Buttons/Custom_Icon_Button.dart';
import 'package:homes/Global_Widgets/Custom_TextFields/Custom_Textfield.dart';
import 'package:homes/Global_Widgets/Date_Pickers/Custom_Datepicker.dart';
import 'package:homes/utils/date_converters/Date_Converter.dart';
import 'package:homes/Global_Widgets/Dialogue_Boxes/Big_Dialoguebox.dart';
import 'package:homes/Global_Widgets/Cards/Patient_Card/Patient_BookingCard.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/Models/Postpone/Postponding_Tokens_Model.dart';
import 'package:homes/Models/Postpone/Postpone_Table_Model.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:homes/constants/color_consts.dart';
import 'package:flutter_switch/flutter_switch.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/View/Postpone_Folder/Appointment_Postpone/postpone_Reason_Dialoguebox.dart';
import 'package:provider/provider.dart';

class PostponeTokenTable extends StatefulWidget {
  final List<PostponeTokenTableModel> tokens;
  final Function(PostponeTokenTableModel) onButtonPressed;
  final Function(DateTime selectedDates, int index, String tokentype,
      String tokencolor, bool showdialogue)? onDateSelected;
  final LoginModel user;
  final DateTime? globalPostponedDate;
  final bool showpatientinfo;
  final bool showpatienthistory;

  const PostponeTokenTable({
    Key? key,
    required this.tokens,
    required this.onButtonPressed,
    required this.user,
    this.onDateSelected,
    this.globalPostponedDate,
    required this.showpatienthistory,
    required this.showpatientinfo,
  }) : super(key: key);

  @override
  State<PostponeTokenTable> createState() => PostponeTokenTableState();
}

class PostponeTokenTableState extends State<PostponeTokenTable> {
  late List<bool> _switchStates;
  late List<DateTime?> selectedDates;
  List<TextEditingController> remarksControllers = [];
  List<PostpondingToken> _fetchedTokens = [];
  bool _globalSwitch = false;


  @override
  void initState() {
    super.initState();
    _switchStates = List.generate(widget.tokens.length, (index) => false);
    remarksControllers = List.generate(
      widget.tokens.length,
      (_) => TextEditingController(),
    );
    selectedDates = List<DateTime?>.filled(widget.tokens.length, null);
  }

  @override
  void didUpdateWidget(covariant PostponeTokenTable oldWidget) {
    super.didUpdateWidget(oldWidget);

    // Update switch states if token list changes
    if (oldWidget.tokens.length != widget.tokens.length) {
      final newStates = List<bool>.filled(widget.tokens.length, false);
      for (int i = 0; i < newStates.length && i < _switchStates.length; i++) {
        newStates[i] = _switchStates[i];
      }
      _switchStates = newStates;

      // Update TextEditingControllers
      final newControllers = List<TextEditingController>.generate(
        widget.tokens.length,
        (i) => i < remarksControllers.length
            ? remarksControllers[i]
            : TextEditingController(),
      );
      remarksControllers = newControllers;
    }

    final newDates = List<DateTime?>.filled(widget.tokens.length, null);
    for (int i = 0; i < newDates.length && i < selectedDates.length; i++) {
      newDates[i] = selectedDates[i];
    }
    selectedDates = newDates;

//for globally changing the date ok
    if (oldWidget.globalPostponedDate != widget.globalPostponedDate) {
      setState(() {
        for (int i = 0; i < selectedDates.length; i++) {
          selectedDates[i] = widget.globalPostponedDate;
        }
      });
    }
  }

  // @override
  // void dispose() {
  //   // Dispose all controllers to avoid memory leaks
  //   for (final controller in remarksControllers) {
  //     controller.dispose();
  //   }
  //   super.dispose();
  // }
  @override
void dispose() {
  for (final controller in remarksControllers) {
    controller.dispose();
  }
  remarksControllers.clear();
  _switchStates.clear();
  selectedDates.clear();

  super.dispose();
}

  void clearAll() {
    setState(() {
      _switchStates = List.generate(widget.tokens.length, (index) => false);
      for (var controller in remarksControllers) {
        controller.clear();
      }
      selectedDates = List<DateTime?>.filled(widget.tokens.length, null);
      _fetchedTokens = [];
    });
  }

 
 
  void updateFetchedTokens(
    List<PostpondingToken> tokenss,
    String tokencolor,
    int tokenIndex,
    bool showDialogue,
  ) {
    setState(() {
      _fetchedTokens = tokenss;
    });

    if (tokenss.isNotEmpty) {
      if (showDialogue) {
        // Show the dialog for manual selection
        _showFetchedTokensDialog(context, tokenss, tokencolor, tokenIndex);
      } else {
        // Automatically assign the first token from fetched tokens
        final initialToken = tokenss.first;

        setState(() {
          widget.tokens[tokenIndex].postponeToken = initialToken.tokenNo;
          widget.tokens[tokenIndex].postponeDate = initialToken.postponeDate;
          widget.tokens[tokenIndex].postponeConsultationTime =
              initialToken.postponeConsultationTime;
        });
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
                        return InkWell(
                          onTap: () {
                            // Update the selected token and date in the table
                            setState(() {
                              widget.tokens[tokenIndex].postponeToken =
                                  postpondingtoken.tokenNo;
                              widget.tokens[tokenIndex].postponeDate =
                                  postpondingtoken.postponeDate;
                              widget.tokens[tokenIndex]
                                      .postponeConsultationTime =
                                  postpondingtoken.postponeConsultationTime;
                            });

                            // Close the dialog
                            Navigator.of(context).pop();
                          },
                          child: Container(
                            width: double.infinity,
                            margin: const EdgeInsets.symmetric(vertical: 6),
                            padding: const EdgeInsets.all(8),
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
                                  Container(
                                    width: 42, // fixed width
                                    height: 30, // fixed height
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                      color: color,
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

                            // Row(
                            //   mainAxisAlignment: MainAxisAlignment.start,
                            //   children: [
                            //     Container(
                            //       padding: const EdgeInsets.symmetric(
                            //           vertical: 5, horizontal: 12),
                            //       decoration: BoxDecoration(
                            //         color: color,
                            //         borderRadius: BorderRadius.circular(0),
                            //       ),
                            //       child: Text(
                            //         postpondingtoken.tokenNo.toString(),
                            //         style: const TextStyle(
                            //           fontWeight: FontWeight.bold,
                            //           fontSize: 20,
                            //           color: Colors.white,
                            //         ),
                            //       ),
                            //     ),
                            //     const SizedBox(width: 12),
                            //     Icon(Icons.calendar_month, color: color, size: 15),
                            //     const SizedBox(width: 3),
                            //     Text(
                            //       postpondingtoken.postponeDate,
                            //       style: const TextStyle(
                            //         fontSize: 13,
                            //         fontWeight: FontWeight.bold,
                            //       ),
                            //     ),
                            //     const SizedBox(width: 4),
                            //     Text(
                            //       postpondingtoken.postponeConsultationTime,
                            //       style: const TextStyle(
                            //         fontSize: 13,
                            //         fontWeight: FontWeight.bold,
                            //       ),
                            //     ),
                            //   ],
                            // ),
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
        });
      }
    }

    return dataList;
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      final screenWidth = constraints.maxWidth;
      final tableWidth = screenWidth * 0.98;
      final isSmallScreen = screenWidth < 600;

      Widget tableContent = SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Padding(
          padding: const EdgeInsetsGeometry.all(5),
          child: ConstrainedBox(
            constraints: BoxConstraints(minWidth: tableWidth),
            child: DataTable(
              headingRowHeight: 32,
              dataRowHeight: 98,
              horizontalMargin: 8,
              columnSpacing: 12,
              headingRowColor: MaterialStateProperty.all(Colors.grey.shade100),
              border: TableBorder.all(color: Colors.grey.shade500, width: 1),
              columns: [
                const DataColumn(
                  label: SizedBox(
                    width: 200,
                    child: Center(
                      child: Text(
                        'Token',
                        style: TextStyle(
                            fontWeight: FontWeight.w500,
                            fontSize: 11,
                            color: Colors.black54),
                      ),
                    ),
                  ),
                ),
                const DataColumn(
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
                DataColumn(
                  label: Padding(
                    padding: const EdgeInsets.only(left: 10),
                    child: SizedBox(
                      width: 170,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          const Text(
                            'Postponed Token',
                            style: TextStyle(
                                fontWeight: FontWeight.w500,
                                fontSize: 11,
                                color: Colors.black54),
                          ),
                          const SizedBox(
                            width: 5,
                          ),
                          CustomIconButton(
                            onTap: () {
                              
                              
                              postponeReasonDialoue(context , remarksControllers , widget.tokens);
                            },
                            icon: Icons.message,
                            iconColor: Provider.of<ColorNotifier>(context)
                                .selectedColor,
                          )
                        ],
                      ),
                    ),
                  ),
                ),
                DataColumn(
                  label: SizedBox(
                    width: 100,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          'Enabled',
                          style: TextStyle(
                              fontWeight: FontWeight.w500,
                              fontSize: 11,
                              color: Colors.black54),
                        ),
                        const SizedBox(
                          width: 5,
                        ),
                        FlutterSwitch(
                          width: 45,
                          height: 18,
                          toggleSize: 15,
                          value: _globalSwitch,
                          activeColor: Colors.green,
                          inactiveColor: Colors.grey.shade400,
                          borderRadius: 12,
                          padding: 2,
                          showOnOff: true, // must be true to show text
                          activeText: 'ON',
                          inactiveText: 'OFF',
                          valueFontSize: 11,
                          onToggle: (val) {
                            setState(() {
                              _globalSwitch = val;
                              // Update all row switches
                              for (int i = 0; i < _switchStates.length; i++) {
                                _switchStates[i] = val;
                                widget.tokens[i].editStatus = val ? "Y" : "N";
                              }
                            });
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ],
              rows: widget.tokens.map((token) {
                final index = widget.tokens.indexOf(token);
                // final rowColor =
                //     index % 2 == 0 ? Colors.white : Colors.grey.shade50;
                final rowColor = _switchStates[index]
                    ? const Color.fromARGB(
                        255, 255, 241, 180) // row color when switch is ON
                    : Colors.white;
                return DataRow(
                  color: MaterialStateProperty.all(rowColor),
                  cells: [
                    DataCell(
                      Padding(
                        padding: const EdgeInsets.all(4),
                        child: Stack(
                          clipBehavior: Clip.none,
                          children: [
                            // Expand PatientCard to fill the column width
                            Row(
                              children: [
                                Expanded(
                                  child: SizedBox(
                                    width: 130,
                                    child: PatientCard(
                                      showendactionpane: false,
                                      showblockscreen: false,
                                      showunblockscreen: false,
                                      showPatientBlockScreen: false,
                                     whichScreen: 'Postpone_Table',
                                      showpatientdetails: false,
                                      showpatintinfo: widget.showpatientinfo,

                                      goToBookingNotPatientInfo: false,
                                      user: widget.user,
                                      hopapatint: token.hopaPatient,
                                      needelevation: 0,
                                      borderColor: Colors.grey.shade500,
                                      showstartaction: false,
                                      showpatienteditdetails: false,
                                      forbedscreensize: true,
                                      bookdoctorfromanotherscreen: false,
                                      showleftsideedgecolor: false,
                                      enablebookingfrombottomsheet: false,
                                      consultationcancellation: false,
                                      patientId: token.patientId.toString(),
                                      name: token.patientName,
                                      age: token.age,
                                      sex: (token.sex == "M")
                                          ? "MALE"
                                          : "FEMALE",
                                      // image: token.photourl,
                                      postoffice: token.postoffice,
                                      lastvisistconsultantname:
                                          token.lastvisistconsultantname,
                                      lastvisiteddate: token.lastvisiteddate,
                                      phone: token.mobileno,
                                      houseName: token.housename,
                                    
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            // Token badge stays in the same place
                            Positioned(
                              top: -3,
                              left: -5,
                              child: Container(
                                width: 29, // fixed width
                                height: 29, // fixed height
                                alignment: Alignment.center, // center the text
                                decoration: BoxDecoration(
                                  color: ColorConstants()
                                      .hexToColor(token.color, context),
                                  shape: BoxShape.circle,
                                  border:
                                      Border.all(color: Colors.white, width: 2),
                                ),
                                child: FittedBox(
                                  fit: BoxFit
                                      .scaleDown, // scales text down to fit container
                                  child: Text(
                                    '${token.tokenNo}',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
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
                                DateTime.parse(token.postponeDate) ??
                                firstDate,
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
                                  false);
                            });

                            // ✅ Notify parent widget
                          }
                        },
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: SizedBox(
                            width: 90,
                            child: Center(
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.calendar_month_outlined,
                                      size: 16,
                                      color: ColorConstants()
                                          .hexToColor(token.color, context)),
                                  const SizedBox(width: 3),
                                  Text(
                                    formatDateToDDMMYYYY(selectedDates[index] ??
                                        DateTime.parse(token.postponeDate)),
                                    style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 11.5),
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
                        padding: const EdgeInsets.all(8.0),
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
                                      true);
                                },
                                child: (token.postponeToken != null)
                                    ? Row(
                                        children: [
                                          Container(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 6),
                                            decoration: BoxDecoration(
                                              color: ColorConstants()
                                                  .hexToColor(
                                                      token.color, context),
                                              border: Border.all(
                                                  color: Colors.white,
                                                  width: 2),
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
                              height: 5,
                            ),
                            if (token.postponeToken != null) ...[
                              Expanded(
                                child: SizedBox(
                                  width: 250,
                                  child: CustomTextField(
                                    label: 'Enter remarks',
                                    prefixIcon: Icons.message,
                                    controller: remarksControllers[index],
                                    maxLines: 1,
                                  ),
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
                                      true);
                                },
                                child: const Padding(
                                  padding: EdgeInsets.only(
                                      left: 8, right: 8, top: 12, bottom: 12),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Icon(
                                        Icons.info,
                                        size: 20,
                                        color: Colors.grey,
                                      ),
                                      SizedBox(
                                        width: 3,
                                      ),
                                      Text(
                                        'Select token',
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            color: Colors.grey),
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
                            showOnOff: true, // must be true to show text
                            activeText: 'ON',
                            inactiveText: 'OFF',
                            valueFontSize: 12,
                            onToggle: (val) {
                              setState(() {
                                _switchStates[index] = val;
                                widget.tokens[index].editStatus =
                                    val ? "Y" : "N";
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
