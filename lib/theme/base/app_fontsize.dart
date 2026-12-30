

//for adjusting the fontsize of all the texts inside the screen ---------------------

import 'package:flutter/material.dart';

class FontSizes {
  // Private internal logic for width-based size decision
  static double _getResponsiveSize(
      BuildContext context, double desktop, double tablet, double mobile) {
    double width = MediaQuery.of(context).size.width;

    if (width >= 1024) {
      return desktop;
    } else if (width >= 600) {
      return tablet;
    } else {
      return mobile;
    }
  }

  // Heading font size
  static double heading(BuildContext context) {
    return _getResponsiveSize(context, 14, 13, 13.5); //give [fontSize: FontSizes.heading(context),] this  for headings
  }

  // Subheading font size
  static double subHeading(BuildContext context) {
    return _getResponsiveSize(context, 14, 13, 13); //give [fontSize: FontSizes.subHeading(context),] this  for headings 
  }

  // Body text font size
  static double body(BuildContext context) {
    return _getResponsiveSize(context, 12, 12, 11.5); //give [fontSize: FontSizes.body(context),] this  for headings
  }

   static double PatientCard(BuildContext context) {
    return _getResponsiveSize(context, 13, 12, 12); //give [fontSize: FontSizes.body(context),] this  for headings
  }
}





// height that used for jasper sheets------------------------------------------
class ResponsiveHeights {
  static double getHeightFactor(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;

    if (width >= 1200) {
      // Desktop
      return 0.88;
    } else if (width >= 600) {    //================> use  ResponsiveHeights.height(context),
      // Tablet
      return 0.89;
    } else {
      // Mobile
      return 0.65;
    }
  }

  static double height(BuildContext context) {
    return MediaQuery.of(context).size.height * getHeightFactor(context);
  }
}
