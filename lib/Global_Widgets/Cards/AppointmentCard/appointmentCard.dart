import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:homes/Global_Widgets/Cards/AppointmentCard/appointment_card_helpers/appt_card_endactionpane.dart';
import 'package:homes/Global_Widgets/Cards/AppointmentCard/appointment_card_helpers/appt_card_openpdf.dart';
import 'package:homes/Global_Widgets/Cards/AppointmentCard/appointment_card_helpers/appt_card_startactionpane.dart';
import 'package:homes/Global_Widgets/Cards/Patient_Card/patient_card_helpers/PatientCard_Badge.dart';
import 'package:homes/Global_Widgets/Cards/Patient_Card/Patient_BookingCard.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/constants/assets_image_constants.dart';
import 'package:intl/intl.dart';
import 'package:flutter_material_design_icons/flutter_material_design_icons.dart';
import 'package:provider/provider.dart';

class Appointmentcard extends StatefulWidget {
  final LoginModel user;
  final String? recNo;
  final String? receiptdate;
  final String? appointmentdate;
  final String? consultant;
  final String? clinicalUnit;
  final String? appointmentusername;
  final String? entryUserID;
  final VoidCallback oncardTap;
  final String? doctorImageUrl;
  final int? hosuconsultant;
  final PatientCard? patient;
  final String? bookingType;
  final String? bookingTypename;
  final String? bookingTypeColor;
  final String screenName;
  final int? hocobooking;
  final int? hocoRegistration;
  final String? postponeduser;
  final String? postponereason;
  final String? previousbookingdate;
  final int postponeabilitystatus;
  final bool showPostponeOption;
  final String? hosuhospitalname;
  final int? onlineCancelStatus;

  const Appointmentcard({
    super.key,
    required this.user,
    this.recNo,
    this.receiptdate,
    this.appointmentdate,
    this.consultant,
    this.clinicalUnit,
    this.appointmentusername,
    this.entryUserID,
    this.doctorImageUrl,
    this.patient,
    required this.oncardTap,
    this.hosuconsultant,
    this.bookingType,
    this.bookingTypename,
    this.bookingTypeColor,
    required this.screenName,
    this.hocobooking,
    this.hocoRegistration,
    this.postponeduser,
    this.postponereason,
    this.previousbookingdate,
    required this.postponeabilitystatus,
    required this.showPostponeOption,
    this.hosuhospitalname,
    this.onlineCancelStatus, // 1 => cancelled , 0 => not cancelled
  });

  @override
  State<Appointmentcard> createState() => _AdmissionCardState();
}

class _AdmissionCardState extends State<Appointmentcard> {
  bool showInfoBox = false;

  bool isAppointmentAfterToday() {
    // Today's date
    DateTime today = DateTime.parse(CoreConsts.currentdate);
    DateTime todayOnly = DateTime(today.year, today.month, today.day);

    // Default to yesterday if appointment date is missing
    DateTime yesterday = todayOnly.subtract(const Duration(days: 1));

    // Parse appointment date safely
    DateTime appointmentDate;
    if (widget.appointmentdate != null && widget.appointmentdate!.isNotEmpty) {
      try {
        // Try parsing with date + time
        appointmentDate =
            DateFormat("dd/MM/yyyy h:mm a").parse(widget.appointmentdate!);
      } catch (_) {
        try {
          appointmentDate =
              DateFormat("dd/MM/yyyy").parse(widget.appointmentdate!);
        } catch (_) {
          appointmentDate = yesterday;
        }
      }
    } else {
      appointmentDate = yesterday;
    }

    // Strip time for comparison
    DateTime appointmentOnly = DateTime(
        appointmentDate.year, appointmentDate.month, appointmentDate.day);

    // Compare only the date
    return appointmentOnly.isAfter(todayOnly);
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => widget.oncardTap(),
      child: Slidable(
        startActionPane: (widget.screenName == 'Booking_Screen' ||
                widget.screenName == 'Phone_Booking')
            ? buildApptCardStartActionPane(
                callPrintFunction: () {
                  loadAndOpenPdf(context, widget.hocoRegistration!,
                      widget.hocobooking!, widget.user);
                },
                context: context,
                widget: widget)
            : null,
        endActionPane: ((widget.screenName == 'Booking_Screen' ||
                    widget.screenName == 'Phone_Booking') &&
                widget.showPostponeOption &&
                isAppointmentAfterToday() && widget.onlineCancelStatus == 0 &&
                widget.hosuconsultant != null)
            ? buildApptCardEndActionPane(context: context, widget: widget)
            : null,
        child: Stack(
          children: [
            Card(
              elevation: 0,
              color:  widget.onlineCancelStatus == 1 ? Colors.grey.shade400 : const Color.fromARGB(255, 255, 255, 247),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(0),
                side: BorderSide(
                  color: widget.onlineCancelStatus == 1
                      ? Colors.red
                      : Colors.blueGrey.shade200,
                  width: 1,
                ),
              ),
              child: Container(
                decoration: BoxDecoration(
                  border: Border(
                    left: (widget.screenName == 'Booking_Screen' ||
                            widget.screenName == 'Phone_Booking')
                        ? BorderSide(
                            color: Provider.of<ColorNotifier>(context,
                                    listen: false)
                                .selectedColor,
                            width: 3.3,
                          )
                        : BorderSide.none,
                    right: ((widget.screenName == 'Booking_Screen' ||
                                widget.screenName == 'Phone_Booking') &&
                            widget.showPostponeOption &&
                            isAppointmentAfterToday() &&
                            widget.hosuconsultant != null)
                        ? BorderSide(
                            color: Provider.of<ColorNotifier>(context,
                                    listen: false)
                                .selectedColor,
                            width: 3,
                          )
                        : BorderSide.none,
                  ),
                ),
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Padding(
                      padding:
                          const EdgeInsets.only(left: 3, right: 5, bottom: 2),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          InkWell(
                            onTap: () {
                              setState(() {
                                showInfoBox = !showInfoBox;
                              });
                            },
                            child: Container(
                              width: 55,
                              height: 60,
                              margin: const EdgeInsets.only(top: 2),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(0),
                                color: Colors.grey[300],
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(0),
                                child: (widget.doctorImageUrl != null &&
                                        widget.doctorImageUrl!.isNotEmpty &&
                                        widget.doctorImageUrl != "null")
                                    ? CachedNetworkImage(
                                        imageUrl: widget.doctorImageUrl!,
                                        placeholder: (context, url) =>
                                            Image.asset(
                                                CommonImages.doctorimage,
                                                fit: BoxFit.cover),
                                        errorWidget: (context, url, error) =>
                                            Image.asset(
                                                CommonImages.doctorimage,
                                                fit: BoxFit.cover),
                                        fit: BoxFit.cover,
                                      )
                                    : Image.asset(CommonImages.doctorimage,
                                        fit: BoxFit.cover),
                              ),
                            ),
                          ),

                          const SizedBox(width: 2),
                          SizedBox(
                            height: 64,
                            width: 10,
                            child: VerticalDivider(
                                color: Colors.blueGrey.shade200),
                          ),

                          // Doctor & Consultation Details
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                if ((widget.consultant ?? '')
                                            .trim()
                                            .toLowerCase() !=
                                        'null' &&
                                    (widget.consultant ?? '').trim().isNotEmpty)
                                  SingleChildScrollView(
                                    scrollDirection: Axis.horizontal,
                                    child: Text(
                                      widget.consultant ?? '',
                                      style: TextStyle(
                                        fontSize: 10,
                                        fontWeight: FontWeight.bold,
                                        color: widget.onlineCancelStatus == 1
                                            ? Colors.red
                                            : Colors.black,
                                      ),
                                    ),
                                  ),

                                const SizedBox(height: 1),
                                if ((widget.clinicalUnit ?? '')
                                            .trim()
                                            .toLowerCase() !=
                                        'null' &&
                                    (widget.clinicalUnit ?? '')
                                        .trim()
                                        .isNotEmpty)
                                  SingleChildScrollView(
                                    scrollDirection: Axis.horizontal,
                                    child: Text(
                                      widget.clinicalUnit ?? '',
                                      style: TextStyle(
                                        fontSize: 8.5,
                                        fontWeight: FontWeight.bold,
                                        color: widget.onlineCancelStatus == 1
                                            ? Colors.red
                                            : Colors.blueGrey.shade700,
                                      ),
                                    ),
                                  ),

                                const SizedBox(height: 2),
                                if (widget.hosuhospitalname?.isNotEmpty ??
                                    false)
                                  SingleChildScrollView(
                                    scrollDirection: Axis.horizontal,
                                    child: Row(
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 1),
                                          child: Icon(
                                            MdiIcons.hospitalMarker,
                                            size: 17,
                                            color:
                                                widget.onlineCancelStatus == 1
                                                    ? Colors.red
                                                    : Colors.blueGrey.shade600,
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 1, horizontal: 1),
                                          child: Text(
                                            widget.hosuhospitalname ?? '',
                                            style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                              color:
                                                  widget.onlineCancelStatus == 1
                                                      ? Colors.red
                                                      : Colors.black,
                                              fontSize: 11,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),

                                // Admission & Discharge Dates
                                Table(
                                  border: TableBorder.all(
                                    color: Colors.blueGrey.shade200,
                                    width: 1,
                                  ),
                                  columnWidths: const {
                                    0: IntrinsicColumnWidth(),
                                    1: FlexColumnWidth(),
                                  },
                                  defaultVerticalAlignment:
                                      TableCellVerticalAlignment.middle,
                                  children: [
                                    TableRow(
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 1, horizontal: 6),
                                          child: Text(
                                            "Appointment Date",
                                            style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                              color:
                                                  widget.onlineCancelStatus == 1
                                                      ? Colors.red
                                                      : Colors.black,
                                              fontSize: 10,
                                            ),
                                          ),
                                        ),
                                        SingleChildScrollView(
                                          scrollDirection: Axis.horizontal,
                                          child: Padding(
                                            padding: const EdgeInsets.symmetric(
                                                vertical: 1, horizontal: 6),
                                            child: Text(
                                              widget.appointmentdate ?? '',
                                              style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                color:
                                                    widget.onlineCancelStatus ==
                                                            1
                                                        ? Colors.red
                                                        : Colors.black,
                                                fontSize: 11,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    TableRow(
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 1, horizontal: 6),
                                          child: Text(
                                            "Entry User (ID/Name)",
                                            style: TextStyle(
                                              fontWeight: FontWeight.w500,
                                              color:
                                                  widget.onlineCancelStatus == 1
                                                      ? Colors.red
                                                      : Colors.black,
                                              fontSize: 9,
                                            ),
                                          ),
                                        ),
                                        SingleChildScrollView(
                                          scrollDirection: Axis.horizontal,
                                          child: Padding(
                                            padding: const EdgeInsets.symmetric(
                                                vertical: 1, horizontal: 6),
                                            child: Text(
                                              '${widget.entryUserID ?? ''} / ${widget.appointmentusername ?? ''}',
                                              style: TextStyle(
                                                fontWeight: FontWeight.w500,
                                                color:
                                                    widget.onlineCancelStatus ==
                                                            1
                                                        ? Colors.red
                                                        : Colors.black,
                                                fontSize: 9,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),

                                    //if postpone is tru then oly show this  row

                                    if ((widget.postponeduser?.isNotEmpty ??
                                            false) &&
                                        (widget.previousbookingdate
                                                ?.isNotEmpty ??
                                            false)) ...[
                                      TableRow(
                                        children: [
                                          Padding(
                                            padding: const EdgeInsets.symmetric(
                                                vertical: 1, horizontal: 6),
                                            child: Text(
                                              "Postpone User",
                                              style: TextStyle(
                                                fontWeight: FontWeight.w500,
                                                color:
                                                    widget.onlineCancelStatus ==
                                                            1
                                                        ? Colors.red
                                                        : Colors.black,
                                                fontSize: 9,
                                              ),
                                            ),
                                          ),
                                          SingleChildScrollView(
                                            scrollDirection: Axis.horizontal,
                                            child: Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      vertical: 1,
                                                      horizontal: 6),
                                              child: Text(
                                                '${widget.postponeduser}',
                                                style: TextStyle(
                                                  fontWeight: FontWeight.w500,
                                                  color:
                                                      widget.onlineCancelStatus ==
                                                              1
                                                          ? Colors.red
                                                          : Colors.black,
                                                  fontSize: 9,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      TableRow(
                                        children: [
                                          Padding(
                                            padding: const EdgeInsets.symmetric(
                                                vertical: 1, horizontal: 6),
                                            child: Text(
                                              "Previous Booking Date",
                                              style: TextStyle(
                                                fontWeight: FontWeight.w500,
                                                color:
                                                    widget.onlineCancelStatus ==
                                                            1
                                                        ? Colors.red
                                                        : Colors.black,
                                                fontSize: 9,
                                              ),
                                            ),
                                          ),
                                          SingleChildScrollView(
                                            scrollDirection: Axis.horizontal,
                                            child: Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      vertical: 1,
                                                      horizontal: 6),
                                              child: Text(
                                                '${widget.previousbookingdate}',
                                                style: TextStyle(
                                                  fontWeight: FontWeight.bold,
                                                  color:
                                                      widget.onlineCancelStatus ==
                                                              1
                                                          ? Colors.red
                                                          : Colors.black,
                                                  fontSize: 10,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      if (widget.postponereason?.isNotEmpty ??
                                          false)
                                        TableRow(
                                          children: [
                                            Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      vertical: 1,
                                                      horizontal: 6),
                                              child: Text(
                                                "Postpone Reason",
                                                style: TextStyle(
                                                  fontWeight: FontWeight.w500,
                                                  color:
                                                      widget.onlineCancelStatus ==
                                                              1
                                                          ? Colors.red
                                                          : Colors.black,
                                                  fontSize: 9,
                                                ),
                                              ),
                                            ),
                                            SingleChildScrollView(
                                              scrollDirection: Axis.horizontal,
                                              child: Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        vertical: 1,
                                                        horizontal: 6),
                                                child: Text(
                                                  '${widget.postponereason}',
                                                  style: TextStyle(
                                                    fontWeight: FontWeight.w500,
                                                    color:
                                                        widget.onlineCancelStatus ==
                                                                1
                                                            ? Colors.red
                                                            : Colors.black,
                                                    fontSize: 9,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                    ]
                                  ],
                                )
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Info Box
                    if (showInfoBox)
                      Positioned(
                        left: 70,
                        top: 0,
                        child: Container(
                          width: 150,
                          padding: const EdgeInsets.all(3),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(2),
                            boxShadow: const [
                              BoxShadow(
                                  color: Colors.black26,
                                  blurRadius: 4,
                                  offset: Offset(2, 2))
                            ],
                            border: Border.all(color: Colors.blueGrey.shade200),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: Text(
                                  widget.consultant ?? '',
                                  style: const TextStyle(
                                      fontSize: 9,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black),
                                ),
                              ),
                              const SizedBox(height: 2),
                              Table(
                                border: TableBorder.all(
                                    color: Colors.blueGrey.shade300, width: 1),
                                columnWidths: const {
                                  0: FlexColumnWidth(),
                                  1: FlexColumnWidth()
                                },
                                children: [
                                  TableRow(
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.all(2),
                                        child: Text(
                                          'Rec#No',
                                          style: TextStyle(
                                              fontSize: 9,
                                              fontWeight: FontWeight.w500,
                                              color: Colors.blueGrey.shade800),
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.all(2),
                                        child: Text(widget.recNo ?? '',
                                            style: const TextStyle(
                                                fontSize: 10,
                                                fontWeight: FontWeight.bold,
                                                color: Colors.black)),
                                      ),
                                    ],
                                  ),
                                  TableRow(
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.all(2),
                                        child: Text(
                                          'Receipt Date',
                                          style: TextStyle(
                                              fontSize: 9,
                                              fontWeight: FontWeight.w500,
                                              color: Colors.blueGrey.shade800),
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.all(2),
                                        child: Text(widget.receiptdate ?? '',
                                            style: const TextStyle(
                                                fontSize: 10,
                                                fontWeight: FontWeight.bold,
                                                color: Colors.black)),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
            if ((widget.postponeduser?.isNotEmpty ?? false) &&
                (widget.previousbookingdate?.isNotEmpty ?? false))
              const Positioned(
                  top: 5,
                  right: 6,
                  child: InwardNotchContainer(
                      width: 95,
                      colorHex: '#FF570A',
                      text: 'Token Postponed',
                      textfontSize: 9,
                      textcolor: Colors.white)),
           if (widget.onlineCancelStatus == 1)
              Positioned(
                right: 90,
                top: 20,
                child: Transform.rotate(
                  angle: 0, // Slight tilt for watermark effect
                  child: Text(
                    'Online Cancelled',
                    style: TextStyle(
                      color: const Color.fromARGB(255, 247, 40, 25)
                          .withOpacity(0.3), // Light watermark tone
                      fontSize: 16, // Bigger text like watermark
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
