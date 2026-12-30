import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:homes/Global_Widgets/Cards/Patient_Card/Patient_BookingCard.dart';
import 'package:homes/Global_Widgets/Cards/Patient_Card/patient_card_helpers/patient_card_text_widgets.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:homes/constants/color_consts.dart';
import 'package:homes/theme/base/app_fontsize.dart';
import 'package:provider/provider.dart';

Widget patientCardBasicInfo({
  required PatientCard widget,
  required BuildContext context,
  required int blockCount,
  required List<Map<String, dynamic>>? blockDetails,
}) {
  return Expanded(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.name?.isNotEmpty == true)
          PatientInfoRow(
            width: 600,
            toppadding: !widget.forbedscreensize ? 2 : 1,
            showfirsttext: (widget.name?.isNotEmpty == true),
            firsttext: widget.name ?? '',
            firsttextfontsize: !widget.forbedscreensize
                ? FontSizes.PatientCard(context)
                : FontSizes.PatientCard(context) - 1.5,
          ),
        if (widget.age != null || widget.sex != null)
          PatientInfoRow(
              width: 600,
              showfirsttext: widget.age != null || widget.sex != null,
              firsttext: '${widget.age} , ${widget.sex ?? ''}',
              firstTextcolor: Colors.blueGrey.shade700,
              firsttextfontsize: !widget.forbedscreensize
                  ? FontSizes.PatientCard(context) - 1.5
                  : FontSizes.PatientCard(context) - 2,
              toppadding: !widget.forbedscreensize ? 6 : 2),

        if ((widget.lastvisiteddate?.isNotEmpty ?? false) ||
            (widget.lastvisistconsultantname?.isNotEmpty ?? false))
          PatientInfoRow(
            width: 600,
            toppadding: !widget.forbedscreensize ? 4 : 1,
            margin: !widget.forbedscreensize ? 5 : 1,
            showfirsttext: (widget.lastvisistconsultantname != null &&
                widget.lastvisistconsultantname?.isNotEmpty == true),
            firsttexticondata: FontAwesomeIcons.userDoctor,
            firsttexticonsize: !widget.forbedscreensize ? 13 : 12,
            firsttexticoncolor:
                Provider.of<ColorNotifier>(context).selectedColor,
            firsttext: widget.lastvisistconsultantname,
            firsttextfontweight: FontWeight.w600,
            firsttextfontsize: !widget.forbedscreensize
                ? FontSizes.PatientCard(context) - 2
                : FontSizes.PatientCard(context) - 3,
            showsecondtext: (widget.lastvisiteddate?.isNotEmpty ?? false),
            showdivider: false,
            secondtexticondata: Icons.calendar_month,
            secondtexticonsize: !widget.forbedscreensize ? 13 : 12,
            secondtexticoncolor:
                Provider.of<ColorNotifier>(context).selectedColor,
            secondtext: widget.lastvisiteddate ?? '',
            secondtextfontsize: !widget.forbedscreensize
                ? FontSizes.PatientCard(context) - 2
                : FontSizes.PatientCard(context) - 3,
            secondTextcolor: Colors.black,
            secondtextfontweight: FontWeight.w600,
          ),
        if ((widget.houseName?.isNotEmpty ?? false) ||
            (widget.postoffice?.isNotEmpty ?? false) ||
            (widget.phone?.isNotEmpty ?? false))
          PatientInfoRow(
            width: 600,
            toppadding: !widget.forbedscreensize ? 4 : 1,
            margin: !widget.forbedscreensize ? 5 : 1,
            showfirsttext: (widget.houseName?.isNotEmpty == true),
            firsttexticondata: Icons.house,
            firsttexticonsize: !widget.forbedscreensize ? 15 : 14,
            firsttexticoncolor:
                Provider.of<ColorNotifier>(context).selectedColor,
            firsttext: widget.houseName ?? '',
            firsttextfontweight: FontWeight.w600,
            firsttextfontsize: !widget.forbedscreensize
                ? FontSizes.PatientCard(context) - 2
                : FontSizes.PatientCard(context) - 3,
            showdivider: false,
            showsecondtext: (widget.postoffice?.isNotEmpty == true),
            secondtexticondata: Icons.post_add,
            secondtexticonsize: !widget.forbedscreensize ? 15 : 14,
            secondtexticoncolor:
                Provider.of<ColorNotifier>(context).selectedColor,
            secondtext: widget.postoffice,
            secondtextfontsize: !widget.forbedscreensize
                ? FontSizes.PatientCard(context) - 2
                : FontSizes.PatientCard(context) - 3,
            secondTextcolor: Colors.black,
            secondtextfontweight: FontWeight.w600,
            showthirdtext: (widget.phone?.isNotEmpty == true),
            thirdtexticondata: Icons.phone,
            thirdtexticonsize: !widget.forbedscreensize ? 15 : 14,
            thirdtexticoncolor:
                Provider.of<ColorNotifier>(context).selectedColor,
            thirdtext: widget.phone,
            thirdtextfontsize: !widget.forbedscreensize
                ? FontSizes.PatientCard(context) - 1
                : FontSizes.PatientCard(context) - 2,
            thirdTextcolor: Colors.black,
            thirdtextfontweight: FontWeight.w600,
          ),

        if (((widget.wardnumber?.isNotEmpty ?? false) ||
                (widget.bednumber?.isNotEmpty ?? false) ||
                (widget.admittedate?.isNotEmpty ?? false) ||
                (widget.bedCategory?.isNotEmpty ?? false) ||
                (widget.billCategory?.isNotEmpty ?? false) ||
                (widget.admittedconsultant?.isNotEmpty ?? false)) &&
            ((widget.admittedstatus ?? 0) != 0))
          PatientInfoRow(
            toppadding: !widget.forbedscreensize ? 6 : 2,
            width: 800,

            showfirsttext: ((widget.admittedstatus ?? 0) != 0),
            firsttext:
                'IP : ${widget.inpatientno?.toString()}', // <-- note the ()
            firstTextcolor: ColorConstants()
                .hexToColor(widget.admittedstatuscolor!, context),
            firsttextfontsize: !widget.forbedscreensize
                ? FontSizes.PatientCard(context) - 1
                : FontSizes.PatientCard(context) - 2,
            showdivider: false,

            showsecondtext: (widget.wardnumber?.isNotEmpty ?? false),
            secondtexticondata: FontAwesomeIcons.hospitalUser,
            secondtexticonsize: !widget.forbedscreensize ? 13 : 12,
            secondtexticoncolor:
                Provider.of<ColorNotifier>(context).selectedColor,
            secondtext: widget.wardnumber ?? '',
            secondtextfontsize: !widget.forbedscreensize
                ? FontSizes.PatientCard(context) - 3
                : FontSizes.PatientCard(context) - 4,
            secondTextcolor: ColorConstants()
                .hexToColor(widget.admittedstatuscolor!, context),

            showthirdtext: (widget.bednumber?.isNotEmpty ?? false),
            thirdtexticondata: FontAwesomeIcons.bed,
            thirdtexticonsize: !widget.forbedscreensize ? 13 : 12,
            thirdtexticoncolor:
                Provider.of<ColorNotifier>(context).selectedColor,
            thirdtext: widget.bednumber ?? '',
            thirdtextfontsize: !widget.forbedscreensize
                ? FontSizes.PatientCard(context) - 2
                : FontSizes.PatientCard(context) - 3,
            thirdTextcolor: ColorConstants()
                .hexToColor(widget.admittedstatuscolor!, context),

            showfourthtext: (widget.admittedate?.isNotEmpty ?? false),
            fourthtexticondata: Icons.calendar_month,
            fourthtexticonsize: !widget.forbedscreensize ? 13 : 12,
            fourthtexticoncolor:
                Provider.of<ColorNotifier>(context).selectedColor,
            fourthtext: widget.admittedate ?? '',
            fourthtextfontsize: !widget.forbedscreensize
                ? FontSizes.PatientCard(context) - 2
                : FontSizes.PatientCard(context) - 3,
            fourthTextcolor: ColorConstants()
                .hexToColor(widget.admittedstatuscolor!, context),

            showfifthtext: (widget.admittedconsultant?.isNotEmpty ?? false),
            fifthtexticondata: FontAwesomeIcons.userDoctor,
            fifthtexticonsize: !widget.forbedscreensize ? 13 : 12,
            fifthtexticoncolor:
                Provider.of<ColorNotifier>(context).selectedColor,
            fifthtext: widget.admittedconsultant ?? '',
            fifthtextfontsize: !widget.forbedscreensize
                ? FontSizes.PatientCard(context) - 2
                : FontSizes.PatientCard(context) - 3,
            fifthTextcolor: ColorConstants()
                .hexToColor(widget.admittedstatuscolor!, context),

            showsixthtext: (widget.bedCategory?.isNotEmpty ?? false),
            sixthtexticondata: Icons.bedroom_baby,
            sixthtexticonsize: !widget.forbedscreensize ? 13 : 12,
            sixthtexticoncolor:
                Provider.of<ColorNotifier>(context).selectedColor,
            sixthtext: widget.bedCategory ?? '',
            sixthtextfontsize: !widget.forbedscreensize
                ? FontSizes.PatientCard(context) - 2
                : FontSizes.PatientCard(context) - 3,
            sixthTextcolor: ColorConstants()
                .hexToColor(widget.admittedstatuscolor!, context),

            showseventhtext: (widget.billCategory?.isNotEmpty ?? false),
            seventhtexticondata: Icons.receipt,
            seventhtexticonsize: !widget.forbedscreensize ? 13 : 12,
            seventhtexticoncolor:
                Provider.of<ColorNotifier>(context).selectedColor,
            seventhtext: widget.billCategory ?? '',
            seventhtextfontsize: !widget.forbedscreensize
                ? FontSizes.PatientCard(context) - 2
                : FontSizes.PatientCard(context) - 3,
            seventhTextcolor: ColorConstants()
                .hexToColor(widget.admittedstatuscolor!, context),
          ),

//---------------------------------------------------------------------------
        if (widget.bookedby?.isNotEmpty == true ||
            widget.bookingremarks?.isNotEmpty == true)
          PatientInfoRow(
            toppadding: !widget.forbedscreensize ? 6 : 2,
            width: 800,

            showfirsttext: widget.bookedby?.isNotEmpty == true,
            firsttext: widget.bookedby, // <-- note the ()
            //firstTextcolor: ,
            firsttexticondata: Icons.mobile_friendly,
            firsttexticonsize: !widget.forbedscreensize ? 12 : 12,
            firsttexticoncolor:
                Provider.of<ColorNotifier>(context).selectedColor,
            firsttextfontsize: !widget.forbedscreensize
                ? FontSizes.PatientCard(context) - 1
                : FontSizes.PatientCard(context) - 2,
            showdivider: false,

            showsecondtext: widget.bookingremarks?.isNotEmpty == true,
            secondtexticondata: Icons.message,
            secondtexticonsize: !widget.forbedscreensize ? 12 : 12,
            secondtexticoncolor:
                Provider.of<ColorNotifier>(context).selectedColor,
            secondtext: widget.bookingremarks,
            secondtextfontsize: !widget.forbedscreensize
                ? FontSizes.PatientCard(context) - 3
                : FontSizes.PatientCard(context) - 4,
            //secondTextcolor:,
          ),

        if (blockCount > 0 && blockDetails != null && blockDetails.isNotEmpty)
          PatientInfoRow(
            width: 500,
            toppadding: !widget.forbedscreensize ? 4 : 1,
            margin: !widget.forbedscreensize ? 5 : 1,
            showfirsttext: (blockDetails[0]['blockingnaturename'] != null),
            firsttexticondata: Icons.type_specimen,
            firsttexticonsize: !widget.forbedscreensize ? 16 : 12,
            firsttexticoncolor: const Color(0xFFE57373),
            firstTextcolor: const Color.fromARGB(255, 160, 46, 46),
            firsttext: blockDetails[0]['blockingnaturename'],
            firsttextfontweight: FontWeight.w600,
            firsttextfontsize: !widget.forbedscreensize
                ? FontSizes.PatientCard(context) - 2
                : FontSizes.PatientCard(context) - 3,
            showdivider: false,
            showsecondtext: (blockDetails[0]['blockreason'] != null),
            secondtexticondata: Icons.message,
            secondtexticonsize: !widget.forbedscreensize ? 13 : 12,
            secondtexticoncolor: const Color(0xFFE57373),
            secondtext: blockDetails[0]['blockreason'],
            secondtextfontsize: !widget.forbedscreensize
                ? FontSizes.PatientCard(context) - 2
                : FontSizes.PatientCard(context) - 3,
            secondTextcolor: const Color.fromARGB(255, 160, 46, 46),
            secondtextfontweight: FontWeight.w600,
            showthirdtext: (blockDetails[0]['blockentryuseridname'] != null),
            thirdtexticondata: Icons.no_accounts,
            thirdtexticonsize: !widget.forbedscreensize ? 16 : 12,
            thirdtexticoncolor: const Color(0xFFE57373),
            thirdTextcolor: const Color.fromARGB(255, 160, 46, 46),
            thirdtext: blockDetails[0]['blockentryuseridname'].toString(),
            thirdtextfontweight: FontWeight.w600,
            thirdtextfontsize: !widget.forbedscreensize
                ? FontSizes.PatientCard(context) - 2
                : FontSizes.PatientCard(context) - 3,
          ),
      ],
    ),
  );
}
