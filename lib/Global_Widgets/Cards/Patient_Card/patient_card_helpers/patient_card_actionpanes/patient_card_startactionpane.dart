import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:homes/Global_Widgets/Cards/card_helpers/card_slide_helper.dart';
import 'package:homes/Global_Widgets/Common_Print/Card_Print.dart';
import 'package:homes/Global_Widgets/Common_Print/Label_Print_Function.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:provider/provider.dart';

ActionPane? buildPatientStartActionPane({
  required BuildContext context,
  required bool fromDialog,
  required dynamic widget,
  required double screenWidth,
}) {
  if (!fromDialog && widget.showstartaction == true) {
    return ActionPane(
      extentRatio: screenWidth > 600 ? 0.75 : 0.85,
      motion: const ScrollMotion(),
      children: [
        //-----------------------------------------label printer--------------------------------------------
        CustomSlidableAction(
            autoClose: true,
            backgroundColor: Provider.of<ColorNotifier>(context, listen: false)
                .selectedColor,
            foregroundColor: Colors.white,
            onPressed: (BuildContext context) async {
              final navigatorContext1 =
                  Navigator.of(context, rootNavigator: true).context;

              await printRegistrationLabelszpl(
                context: navigatorContext1,
                hopapatient: widget.hopapatint,
              );
            },
            child: buildSlidableChild(
                Icons.label_important, 'Label\nPrinter', context)),

//--------------------------------------------label printer--------------------------------------------

//-----------------------------------------card printer--------------------------------------------
        CustomSlidableAction(
            autoClose: true,
            backgroundColor: Provider.of<ColorNotifier>(context, listen: false)
                .selectedColor,
            foregroundColor: Colors.white,
            onPressed: (BuildContext context) async {
              final navigatorContext =
                  Navigator.of(context, rootNavigator: true).context;
                  
              await printRegistrationCard(
                  context: navigatorContext, hopapatient: widget.hopapatint);
            },
            child: buildSlidableChild(
                Icons.card_membership_outlined, 'Card\nPrinter', context)),
//--------------------------------------------card printer--------------------------------------------
      ],
    );
  }
  return null;
}
