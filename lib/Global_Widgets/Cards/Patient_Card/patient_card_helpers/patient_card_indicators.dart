import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/Cards/Patient_Card/Patient_BookingCard.dart';
import 'package:homes/Global_Widgets/Cards/Patient_Card/patient_card_helpers/PatientCard_Badge.dart';

Widget patientCardIndicators({
  required PatientCard widget,
}) {
  return Row(
    children: [
      if (widget.credit?.isNotEmpty == true) ...[
        InwardNotchContainer(
          colorHex: widget.creditcolor,
          text: widget.credit,
          textcolor: Colors.black,
          width: 85,
        ),
      ],
      if (widget.concession?.isNotEmpty == true) ...[
        InwardNotchContainer(
          colorHex: widget.concessioncolor,
          text: widget.concession,
          textcolor: Colors.black,
          width: 85,
        ),
      ],
      const Spacer(),
      if ((widget.discardstatus?.trim().isNotEmpty ?? false))
        Padding(
          padding: const EdgeInsets.only(left: 2),
          child: InwardNotchContainer(
              colorHex: '#A9A9A9',
              text: widget.discardstatus,
              textcolor: Colors.white,
              width: 75),
        ),
      if ((widget.mlcstatus ?? 0) != 0)
        Padding(
          padding: const EdgeInsets.only(left: 2),
          child: InwardNotchContainer(
              colorHex: widget.mlcstatuscolor,
              text: 'M L C',
              textcolor: Colors.white,
              width: 50),
        ),
    ],
  );
}
