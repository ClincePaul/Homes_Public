import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:homes/constants/assets_image_constants.dart';
import 'package:flutter_material_design_icons/flutter_material_design_icons.dart';

class AdmissionCard extends StatefulWidget {
  final String? refNo;
  final String? admittedate;
  final String? dischargeDate;
  final String? consultant;
  final String? bednumber;
  final String? ward;
  final String? clinicalUnit;
  final String? entryUserID;
  final String? doctorImageUrl;
  final String? admitteddays;
  final VoidCallback oncardTap;
  final String? ipNumber;
  final String? hosuhospitalname;

  const AdmissionCard({
    super.key,
    this.refNo,
    this.admittedate,
    this.dischargeDate,
    this.consultant,
    this.bednumber,
    this.ward,
    this.clinicalUnit,
    this.entryUserID,
    this.doctorImageUrl,
    this.admitteddays,
    this.ipNumber,
    required this.oncardTap,
    this.hosuhospitalname,
  });

  @override
  State<AdmissionCard> createState() => _AdmissionCardState();
}

class _AdmissionCardState extends State<AdmissionCard> {
  bool showInfoBox = false;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => widget.oncardTap(),
      child: Card(
        elevation: 0,
        color: const Color(0xFFE3F2FD),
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
              padding: const EdgeInsets.only(left: 3, right: 5, bottom: 2),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Doctor Image
                  InkWell(
                    onTap: () {
                      setState(() {
                        showInfoBox = !showInfoBox;
                      });
                    },
                    child: Container(
                      width: 60,
                      height: 75,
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
                                placeholder: (context, url) => Image.asset(
                                    CommonImages.doctorimage,
                                    fit: BoxFit.cover),
                                errorWidget: (context, url, error) =>
                                    Image.asset(CommonImages.doctorimage,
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
                    height: 80,
                    width: 10,
                    child: VerticalDivider(color: Colors.blueGrey.shade200),
                  ),

                  // Doctor & Consultation Details
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // SingleChildScrollView(
                        //   scrollDirection: Axis.horizontal,
                        //   child: Text(
                        //     widget.consultant ?? '',
                        //     style: const TextStyle(
                        //       fontSize: 10,
                        //       fontWeight: FontWeight.bold,
                        //       color: Colors.black,
                        //     ),
                        //   ),
                        // ),

                        Row(
                          children: [
                            // Consultant name scrollable
                            Expanded(
                              child: SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: Text(
                                  widget.consultant ?? '',
                                  style: const TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black,
                                  ),
                                ),
                              ),
                            ),

                            const SizedBox(
                                width: 4), // spacing between name and box

                            // Yellow renewalDays box
                            if (widget.admitteddays?.isNotEmpty ?? false)
                              Container(
                                width: 52,
                                height: 21,
                                decoration: BoxDecoration(
                                  color:
                                      const Color.fromARGB(255, 186, 86, 248),
                                  borderRadius: BorderRadius.circular(1),
                                ),
                                alignment: Alignment.center,
                                child: RichText(
                                  text: TextSpan(
                                    children: [
                                      TextSpan(
                                        text: widget.admitteddays ?? '',
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize:
                                              13, // bigger font for number
                                          color: Colors.white,
                                        ),
                                      ),
                                      const TextSpan(
                                        text: ' Days',
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize:
                                              10, // smaller font for "Days"
                                          color: Colors.white,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              )
                          ],
                        ),

                        const SizedBox(height: 1),
                        SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Text(
                            widget.clinicalUnit ?? '',
                            style: TextStyle(
                              fontSize: 8.5,
                              fontWeight: FontWeight.bold,
                              color: Colors.blueGrey.shade700,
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
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 1),
                                  child: Icon(
                                    MdiIcons.hospitalMarker,
                                    size: 17,
                                    color: Colors.blueGrey.shade600,
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 1, horizontal: 1),
                                  child: Text(
                                    widget.hosuhospitalname ?? '',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black,
                                      fontSize: 11,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        const SizedBox(height: 2),
                        // Admission & Discharge Dates
                        if (widget.admittedate != null &&
                            widget.admittedate!.isNotEmpty)
                          Row(
                            children: [
                              const Padding(
                                  padding: EdgeInsets.symmetric(
                                      vertical: 1, horizontal: 2),
                                  child: FaIcon(FontAwesomeIcons.bedPulse,
                                      size: 13, color: Color(0xFF546E7A))),
                              const Padding(
                                padding: EdgeInsets.symmetric(
                                    vertical: 1, horizontal: 5),
                                child: Text(
                                  "📆",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 9,
                                  ),
                                ),
                              ),
                              SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 1, horizontal: 1),
                                  child: Text(
                                    widget.admittedate ?? '',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black,
                                      fontSize: 10,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),

                        const SizedBox(height: 2),

                        if (widget.dischargeDate != null &&
                            widget.dischargeDate!.isNotEmpty)
                          Row(
                            children: [
                              Padding(
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 1, horizontal: 2),
                                  child: Icon(MdiIcons.bedEmpty,
                                      size: 16,
                                      color: const Color(0xFF546E7A))),
                              const Padding(
                                padding: EdgeInsets.symmetric(
                                    vertical: 1, horizontal: 2),
                                child: Text(
                                  "📅",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black,
                                    fontSize: 9,
                                  ),
                                ),
                              ),
                              SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 1, horizontal: 4),
                                  child: Text(
                                    widget.dischargeDate ?? '',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black,
                                      fontSize: 11,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),

                        if ((widget.ipNumber?.isNotEmpty ?? false) ||
                            (widget.bednumber?.isNotEmpty ?? false) ||
                            (widget.ward?.isNotEmpty ?? false))
                          Row(
                            children: [
                              /// IP NUMBER
                              if (widget.ipNumber?.isNotEmpty ?? false) ...[
                                const Icon(Icons.person,
                                    size: 13, color: Colors.blueGrey),
                                const SizedBox(width: 3),
                                Text(
                                  widget.ipNumber!,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 9.5,
                                    color: Colors.blueGrey,
                                  ),
                                ),
                                const Text(" , ",
                                    style: TextStyle(fontSize: 9)),
                                const SizedBox(
                                  width: 2,
                                ),
                              ],

                              /// BED NUMBER
                              if (widget.bednumber?.isNotEmpty ?? false) ...[
                                const FaIcon(FontAwesomeIcons.bed,
                                    size: 12, color: Color(0xFF546E7A)),
                                const SizedBox(width: 8),
                                Text(
                                  widget.bednumber!,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 9.5,
                                    color: Colors.blueGrey,
                                  ),
                                ),
                                const Text(" , ",
                                    style: TextStyle(fontSize: 9)),
                                const SizedBox(
                                  width: 2,
                                ),
                              ],

                              /// WARD
                              if (widget.ward?.isNotEmpty ?? false) ...[
                                const Icon(Icons.local_hospital,
                                    size: 13, color: Colors.blueGrey),
                                const SizedBox(width: 3),
                                Flexible(
                                  child: Text(
                                    widget.ward!,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 9.5,
                                      color: Colors.blueGrey,
                                    ),
                                  ),
                                ),
                              ],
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
                  padding: const EdgeInsets.all(4),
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
                        ],
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
