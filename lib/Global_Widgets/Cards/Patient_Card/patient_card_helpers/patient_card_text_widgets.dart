import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class PatientInfoRow extends StatelessWidget {
  final double? toppadding;
  final bool? showdivider;
  final int? margin;
  final Color? backgroundColor;

  final double width;
  final String? firsttext;
  final FontWeight? firsttextfontweight;
  final Color? firstTextcolor;
  final double? firsttextfontsize;
  //final IconData? firsttexticondata;
   final Object? firsttexticondata;
  final double? firsttexticonsize;
  final Color? firsttexticoncolor;
  final bool? showfirsttext;

  final String? secondtext;
  final FontWeight? secondtextfontweight;
  final Color? secondTextcolor;
  final double? secondtextfontsize;
  // final IconData? secondtexticondata;
  final Object? secondtexticondata;
  final double? secondtexticonsize;
  final Color? secondtexticoncolor;
  final bool? showsecondtext;

  final String? thirdtext;
  final FontWeight? thirdtextfontweight;
  final Color? thirdTextcolor;
  final double? thirdtextfontsize;
  // final IconData? thirdtexticondata;
  final Object? thirdtexticondata;
  final double? thirdtexticonsize;
  final Color? thirdtexticoncolor;
  final bool? showthirdtext;

  final String? fourthtext;
  final FontWeight? fourthtextfontweight;
  final Color? fourthTextcolor;
  final double? fourthtextfontsize;
  // final IconData? fourthtexticondata;
  final Object? fourthtexticondata;
  final double? fourthtexticonsize;
  final Color? fourthtexticoncolor;
  final bool? showfourthtext;

  final String? fifthtext;
  final FontWeight? fifthtextfontweight;
  final Color? fifthTextcolor;
  final double? fifthtextfontsize;
  // final IconData? fifthtexticondata;
  final Object? fifthtexticondata;
  final double? fifthtexticonsize;
  final Color? fifthtexticoncolor;
  final bool? showfifthtext;

  final String? sixthtext;
  final FontWeight? sixthtextfontweight;
  final Color? sixthTextcolor;
  final double? sixthtextfontsize;
  // final IconData? sixthtexticondata;
   final Object? sixthtexticondata;
  final double? sixthtexticonsize;
  final Color? sixthtexticoncolor;
  final bool? showsixthtext;

  final String? seventhtext;
  final FontWeight? seventhtextfontweight;
  final Color? seventhTextcolor;
  final double? seventhtextfontsize;
  // final IconData? seventhtexticondata;
  final Object? seventhtexticondata;
  final double? seventhtexticonsize;
  final Color? seventhtexticoncolor;
  final bool? showseventhtext;

  const PatientInfoRow({
    super.key,
    required this.width,
    this.showdivider,
    this.toppadding,
    this.margin,
    this.backgroundColor,
    this.firsttext,
    this.firsttextfontweight,
    this.firstTextcolor,
    this.firsttextfontsize,
    this.firsttexticondata,
    this.firsttexticonsize,
    this.firsttexticoncolor,
    this.showfirsttext,
    this.secondtext,
    this.secondtextfontweight,
    this.secondTextcolor,
    this.secondtextfontsize,
    this.secondtexticondata,
    this.secondtexticonsize,
    this.secondtexticoncolor,
    this.showsecondtext,
    this.thirdtext,
    this.thirdtextfontweight,
    this.thirdTextcolor,
    this.thirdtextfontsize,
    this.thirdtexticondata,
    this.thirdtexticonsize,
    this.thirdtexticoncolor,
    this.showthirdtext,
    this.fourthtext,
    this.fourthtextfontweight,
    this.fourthTextcolor,
    this.fourthtextfontsize,
    this.fourthtexticondata,
    this.fourthtexticonsize,
    this.fourthtexticoncolor,
    this.showfourthtext,
    this.fifthtext,
    this.fifthtextfontweight,
    this.fifthTextcolor,
    this.fifthtextfontsize,
    this.fifthtexticondata,
    this.fifthtexticonsize,
    this.fifthtexticoncolor,
    this.showfifthtext,
    this.sixthtext,
    this.sixthtextfontweight,
    this.sixthTextcolor,
    this.sixthtextfontsize,
    this.sixthtexticondata,
    this.sixthtexticonsize,
    this.sixthtexticoncolor,
    this.showsixthtext,
    this.seventhtext,
    this.seventhtextfontweight,
    this.seventhTextcolor,
    this.seventhtextfontsize,
    this.seventhtexticondata,
    this.seventhtexticonsize,
    this.seventhtexticoncolor,
    this.showseventhtext,
  });

    Widget _icon(Object? icon, double? size, Color? color) => switch (icon) {
        FaIconData fa => FaIcon(fa, size: size, color: color),
        IconData data => Icon(data, size: size, color: color),
        _ => const SizedBox.shrink(),
      };

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: toppadding ?? 0.0),
      child: Container(
        margin: EdgeInsets.only(left: (margin ?? 0).toDouble()),
        color: backgroundColor,
        width: width,
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              if (showfirsttext == true) ...[
                if (firsttexticondata != null)
                  // Icon(
                  //   firsttexticondata,
                  //   size: firsttexticonsize,
                  //   color: firsttexticoncolor,
                  // ),
                  _icon(firsttexticondata, firsttexticonsize, firsttexticoncolor),
                const SizedBox(
                  width: 4,
                ),
                Text(
                  firsttext ?? '',
                  style: TextStyle(
                    fontWeight: firsttextfontweight ?? FontWeight.bold,
                    color: firstTextcolor ?? Colors.black,
                    fontSize: firsttextfontsize,
                  ),
                ),
              ],
            
              if (showdivider == true) ...[
                const SizedBox(
                  width: 3,
                ),
                Text(
                  '/',
                  style: TextStyle(
                    fontWeight: secondtextfontweight ?? FontWeight.bold,
                    color: secondTextcolor ?? Colors.black,
                    fontSize: secondtextfontsize
                  ),
                ),
                const SizedBox(
                  width: 3,
                ),
              ],
             
              if (showsecondtext == true) ...[
                SizedBox(width: !(showdivider ?? true) ? 8 : 3),
                if (secondtexticondata != null)
                  // Icon(
                  //   secondtexticondata,
                  //   size: secondtexticonsize,
                  //   color: secondtexticoncolor,
                  // ),
                  _icon(secondtexticondata, secondtexticonsize, secondtexticoncolor),
                const SizedBox(
                  width: 4,
                ),
                Text(
                  secondtext ?? '',
                  style: TextStyle(
                    fontWeight: secondtextfontweight ?? FontWeight.bold,
                    color: secondTextcolor ?? Colors.black,
                    fontSize: secondtextfontsize,
                  ),
                ),
              ],
             
              if (showthirdtext == true) ...[
                const SizedBox(width: 8),
                if (thirdtexticondata != null)
                  // Icon(
                  //   thirdtexticondata,
                  //   size: thirdtexticonsize,
                  //   color: thirdtexticoncolor,
                  // ),
                  _icon(thirdtexticondata, thirdtexticonsize, thirdtexticoncolor),
                const SizedBox(width: 6),
                Text(
                  thirdtext ?? '',
                  style: TextStyle(
                    fontWeight: thirdtextfontweight ?? FontWeight.bold,
                    color: thirdTextcolor ?? Colors.black,
                    fontSize: thirdtextfontsize
                  ),
                ),
              ],
             
              if (showfourthtext == true) ...[
                const SizedBox(width: 8),
                if (fourthtexticondata != null)
                  // Icon(
                  //   fourthtexticondata,
                  //   size: fourthtexticonsize,
                  //   color: fourthtexticoncolor,
                  // ),
                  _icon(fourthtexticondata, fourthtexticonsize, fourthtexticoncolor),
                const SizedBox(width: 6),
                Text(
                  '$fourthtext',
                  style: TextStyle(
                    fontWeight: fourthtextfontweight ?? FontWeight.bold,
                    color: fourthTextcolor ?? Colors.black,
                    fontSize: fourthtextfontsize
                  ),
                ),
              ],
             
              if (showfifthtext == true) ...[
                const SizedBox(width: 8),
                if (fifthtexticondata != null)
                  // Icon(
                  //   fifthtexticondata,
                  //   size: fifthtexticonsize,
                  //   color: fifthtexticoncolor,
                  // ),
                  _icon(fifthtexticondata, fifthtexticonsize, fifthtexticoncolor),
                const SizedBox(width: 6),
                Text(
                  '$fifthtext',
                  style: TextStyle(
                    fontWeight: fifthtextfontweight ?? FontWeight.bold,
                    color: fifthTextcolor ?? Colors.black,
                    fontSize: fifthtextfontsize
                  ),
                ),
              ],
             
              if (showsixthtext == true) ...[
                const SizedBox(width: 8),
                if (sixthtexticondata != null)
                  // Icon(
                  //   sixthtexticondata,
                  //   size: sixthtexticonsize,
                  //   color: sixthtexticoncolor,
                  // ),
                  _icon(sixthtexticondata, sixthtexticonsize, sixthtexticoncolor),
                const SizedBox(width: 6),
                Text(
                  '$sixthtext',
                  style: TextStyle(
                    fontWeight: sixthtextfontweight ?? FontWeight.bold,
                    color: sixthTextcolor ?? Colors.black,
                    fontSize: sixthtextfontsize
                  ),
                ),
              ],
             
              if (showseventhtext == true) ...[
                const SizedBox(width: 8),
                if (seventhtexticondata != null)
                  // Icon(
                  //   seventhtexticondata,
                  //   size: seventhtexticonsize,
                  //   color: seventhtexticoncolor,
                  // ),
                  _icon(seventhtexticondata, seventhtexticonsize, seventhtexticoncolor),
                const SizedBox(width: 6),
                Text(
                  '$seventhtext',
                  style: TextStyle(
                    fontWeight: seventhtextfontweight ?? FontWeight.bold,
                    color: seventhTextcolor ?? Colors.black,
                    fontSize: seventhtextfontsize
                  ),
                ),
              ]
          
            ],
          ),
        ),
      ),
    );
  }
}
