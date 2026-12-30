import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:homes/constants/assets_image_constants.dart';
import 'package:flutter_material_design_icons/flutter_material_design_icons.dart';
import 'package:provider/provider.dart';

class ConsultationCard extends StatefulWidget {
  final String? refNo;
  final String? recNo;
  final String? consultationDate;
  final String? renewalDate;
  final String? consultant;
  final String? clinicalUnit;
  final String? nature;
  final String? doctorImageUrl;
  final String? cancelStatus;
  final VoidCallback onPrintpressd;
  final VoidCallback onCancelPressd;
  final VoidCallback oncardTap;
  final bool showCancelButton;
  final String? renewalDays;
  final String? hosuhospitalname;

  const ConsultationCard({
    super.key,
    this.refNo,
    this.recNo,
    this.consultationDate,
    this.renewalDate,
    this.consultant,
    this.clinicalUnit,
    this.nature,
    this.doctorImageUrl,
    this.cancelStatus,
    required this.onPrintpressd,
    required this.onCancelPressd,
    required this.oncardTap,
    required this.showCancelButton,
    this.renewalDays,
    this.hosuhospitalname,
  });

  @override
  State<ConsultationCard> createState() => _ConsultationCardState();
}

class _ConsultationCardState extends State<ConsultationCard> {
  bool showInfoBox = false;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        widget.oncardTap();
      },
      child: Card(
        elevation: 0,
        color: widget.cancelStatus == 'Y'
            ? Colors.grey.shade400
            : const Color.fromARGB(255, 255, 251, 246),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(0),
          side: BorderSide(
            color: Colors.blueGrey.shade200,
            width: 1,
          ),
        ),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 3, right: 0, bottom: 2),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Left: Doctor Image
                  Column(
                    children: [
                      InkWell(
                        onTap: () {
                          setState(() {
                            showInfoBox = !showInfoBox;
                          });
                        },
                        child: Padding(
                            padding: const EdgeInsets.only(top: 2),
                            child: Container(
                              width: 60,
                              height: 50,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(0),
                                color: widget.cancelStatus == 'Y'
                                    ? Colors.red.shade400
                                    : Colors.grey[300],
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
                            )),
                      ),
                      const SizedBox(
                        height: 2,
                      ),
                      Container(
                        color: (widget.cancelStatus == 'Y')
                            ? Colors.grey.shade300
                            : Colors.white,
                        width: 60,
                        child: SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Text(
                            '${widget.nature}',
                            style: TextStyle(
                              fontSize: 8,
                              color: (widget.cancelStatus == 'Y')
                                  ? Colors.grey.shade500
                                  : Colors.blue.shade800,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      )
                    ],
                  ),

                  Padding(
                    padding: const EdgeInsets.only(left: 1),
                    child: SizedBox(
                      height: 68,
                      width: 10,
                      child: VerticalDivider(
                        color: widget.cancelStatus == 'Y'
                            ? Colors.red.shade300
                            : Colors.blueGrey.shade200,
                      ),
                    ),
                  ),

                  // Right: Doctor & Consultation Details
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            // Consultant name scrollable
                            Expanded(
                              child: SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: Text(
                                  widget.consultant ?? '',
                                  style: TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                    color: widget.cancelStatus == 'Y'
                                        ? Colors.red
                                        : Colors.black,
                                  ),
                                ),
                              ),
                            ),

                            const SizedBox(
                                width: 4), // spacing between name and box

                            // Yellow renewalDays box
                            if (widget.renewalDays?.isNotEmpty ?? false)
                              Container(
                                width: 42,
                                height: 18,
                                decoration: BoxDecoration(
                                  color: widget.cancelStatus == 'Y'
                                      ? Colors.grey.shade400
                                      : const Color.fromARGB(255, 3, 79, 85),
                                  borderRadius: BorderRadius.circular(1),
                                ),
                                alignment: Alignment.center,
                                child: RichText(
                                  text: TextSpan(
                                    children: [
                                      WidgetSpan(
                                          alignment:
                                              PlaceholderAlignment.middle,
                                          child: Icon(
                                            Icons.schedule_outlined,
                                            size: 14,
                                            color: widget.cancelStatus == 'Y'
                                                ? Colors.red
                                                : Colors.white,
                                          )),
                                      const WidgetSpan(
                                          child: SizedBox(
                                        width: 3,
                                      )),
                                      TextSpan(
                                        text: widget.renewalDays ?? '',
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize:
                                              13, // bigger font for number
                                          color: widget.cancelStatus == 'Y'
                                              ? Colors.red
                                              : Colors.white,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              )
                          ],
                        ),

                        const SizedBox(height: 1),

                        // Clinical Unit (scrollable if overflow)
                        SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Text(
                            widget.clinicalUnit ?? '',
                            style: TextStyle(
                              fontSize: 8.5,
                              fontWeight: FontWeight.bold,
                              color: widget.cancelStatus == 'Y'
                                  ? Colors.red.shade400
                                  : Colors.blueGrey.shade700,
                            ),
                          ),
                        ),
                        const SizedBox(height: 2),
                        if (widget.hosuhospitalname?.isNotEmpty ?? false)
                          SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              children: [
                                Padding(
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 1, horizontal: 2),
                                    child: Icon(
                                      MdiIcons.hospitalMarker,
                                      size: 17,
                                      color: widget.cancelStatus == 'Y'
                                          ? Colors.red.shade400
                                          : Colors.blueGrey.shade600,
                                    )),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 1, horizontal: 1),
                                  child: Text(
                                    widget.hosuhospitalname ?? '',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: widget.cancelStatus == 'Y'
                                          ? Colors.red.shade400
                                          : Colors.black,
                                      fontSize: 11,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),

                        // Renewal Date & Consultation Date (scrollable individually if overflow)
                        Row(
                          children: [
                            Padding(
                                padding: const EdgeInsets.symmetric(
                                    vertical: 1, horizontal: 4),
                                child: FaIcon(
                                  FontAwesomeIcons.stethoscope,
                                  size: 11,
                                  color: widget.cancelStatus == 'Y'
                                      ? Colors.red.shade400
                                      : Colors.blueGrey.shade500,
                                )),
                            SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                    vertical: 1, horizontal: 1),
                                child: Text(
                                  widget.consultationDate ?? '',
                                  style: TextStyle(
                                    fontWeight: FontWeight.w600,
                                    color: widget.cancelStatus == 'Y'
                                        ? Colors.red.shade400
                                        : Colors.black,
                                    fontSize: 10,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 2),

                        Row(
                          children: [
                            Padding(
                                padding: const EdgeInsets.symmetric(
                                    vertical: 1, horizontal: 4),
                                child: Icon(
                                  Icons.calendar_month,
                                  size: 14,
                                  color: widget.cancelStatus == 'Y'
                                      ? Colors.red.shade400
                                      : Colors.blueGrey.shade600,
                                )),
                            SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                    vertical: 1, horizontal: 1),
                                child: Text(
                                  widget.renewalDate ?? '',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: widget.cancelStatus == 'Y'
                                        ? Colors.red.shade400
                                        : Colors.black,
                                    fontSize: 11,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 2),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            if (showInfoBox)
              Positioned(
                left: 70,
                top: 0, // adjust based on card size
                child: Container(
                  width: 150,
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: widget.cancelStatus == 'Y'
                        ? Colors.grey.shade400
                        : Colors.white, // same as card
                    borderRadius: BorderRadius.circular(2),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black26,
                        blurRadius: 4,
                        offset: Offset(2, 2),
                      ),
                    ],
                    border: Border.all(color: Colors.blueGrey.shade200),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Consultant Name (scrollable if too long)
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

                      // Table for Ref# and Rec#
                      Table(
                        border: TableBorder.all(
                            color: Colors.blueGrey.shade300, width: 1),
                        columnWidths: const {
                          0: FlexColumnWidth(),
                          1: FlexColumnWidth(),
                        },
                        children: [
                          TableRow(
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(2),
                                child: Text(
                                  'Ref#No',
                                  style: TextStyle(
                                      fontSize: 9,
                                      fontWeight: FontWeight.w500,
                                      color: Colors.blueGrey.shade800),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(4.0),
                                child: Text(widget.refNo ?? '',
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
                                padding: const EdgeInsets.all(4.0),
                                child: Text(
                                  'Rec#No',
                                  style: TextStyle(
                                      fontSize: 9,
                                      fontWeight: FontWeight.w500,
                                      color: Colors.blueGrey.shade800),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(4.0),
                                child: Text(widget.recNo ?? '',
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
            if (widget.showCancelButton == true)
              Positioned(
                right: 2,
                bottom: 3,
                child: SizedBox(
                   width: 36,
                height: 34,
                  child: ElevatedButton(
                    onPressed: () {
                      widget.onCancelPressd();
                    },
                    style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.zero,
                      backgroundColor: widget.cancelStatus != 'Y'
                          ? Colors.red
                          : Colors.grey.shade600,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                            3), // square with slight round
                      ),
                      elevation: 0,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      visualDensity: VisualDensity.compact,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        if (widget.cancelStatus != 'Y') ...[
                          const Icon(
                            Icons.cancel, // printer icon
                            size: 17,
                            color: Colors.white,
                          ),
                          const SizedBox(height: 1),
                          const Text(
                            "Cancel",
                            style: TextStyle(
                              fontSize: 11,
                              color: Colors.white,
                              height: 1,
                            ),
                          ),
                        ] else ...[
                          const Icon(
                            Icons.info_outline, // printer icon
                            size: 17,
                            color: Colors.white,
                          ),
                          const SizedBox(height: 1),
                          const Text(
                            "Info",
                            style: TextStyle(
                              fontSize: 11,
                              color: Colors.white,
                              height: 1,
                            ),
                          ),
                        ]
                      ],
                    ),
                  ),
                ),
              ),
           
            if (widget.cancelStatus == 'Y')
              Positioned(
                right: 90,
                top: 8,
                child: Transform.rotate(
                  angle: 0, // Slight tilt for watermark effect
                  child: Text(
                    'Cancelled',
                    style: TextStyle(
                      color: const Color.fromARGB(255, 247, 40, 25)
                          .withOpacity(0.3), // Light watermark tone
                      fontSize: 16, // Bigger text like watermark
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            Positioned(
              right: widget.showCancelButton == true ? 42 : 3,
              bottom: 3,
              child: SizedBox(
                width: 34,
                height: 33,
                child: ElevatedButton(
                  onPressed: () {
                    widget.onPrintpressd();
                  },
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.zero,
                    backgroundColor:
                        Provider.of<ColorNotifier>(context, listen: false)
                            .selectedColor,
                    shape: RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(3), // square with slight round
                    ),
                    elevation: 0,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    visualDensity: VisualDensity.compact,
                  ),
                  child: const Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.print, // printer icon
                        size: 16,
                        color: Colors.white,
                      ),
                      SizedBox(height: 1),
                      Text(
                        "Print",
                        style: TextStyle(
                          fontSize: 11.5,
                          color: Colors.white,
                          height: 1,
                        ),
                      ),
                    ],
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
