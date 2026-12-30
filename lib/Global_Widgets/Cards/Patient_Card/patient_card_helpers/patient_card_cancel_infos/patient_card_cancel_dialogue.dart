import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:homes/Controllers/Booking_Screen_Controllers/Consultation_Deletion_Controller.dart';
import 'package:homes/Global_Widgets/Buttons/Custom_Button.dart';
import 'package:homes/Global_Widgets/Custom_TextFields/Custom_Textfield.dart';
import 'package:homes/Global_Widgets/Dialogue_Boxes/Big_Dialoguebox.dart';
import 'package:homes/Global_Widgets/notifications/FlushBar.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/constants/color_consts.dart';
import 'package:homes/theme/base/app_fontsize.dart';

Future<void> showConsultationCancelDialog({
  required BuildContext context,
  required TextEditingController reasonController,
  required Map<String, dynamic> detail,
  required Function(Map<String, dynamic>)
      onCancelled, // Callback after successful cancellation
  required int finanacialYear,
  required dynamic sectiondata,
  required dynamic user,
}) async {
  bool guardCancelling = false;

  showDialog(
    context: context,
    builder: (BuildContext context) {
      return StatefulBuilder(
        builder: (context, setState) {
          return SlideUpDialog(
            cancelFunction: () {
              reasonController.clear(); // Clear first
              Navigator.of(context).pop();
            },
            height: 225,
            width: 350,
            children: [
              const SizedBox(height: 10),
              Align(
                alignment: Alignment.center,
                child: Text(
                  'Please confirm !!',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.blue,
                    fontSize: FontSizes.heading(context),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Reason for bill cancellation ?',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                      fontSize: FontSizes.subHeading(context) - 1,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.only(left: 12, right: 12, bottom: 3),
                child: CustomTextField(
                  label: 'Enter reason here...',
                  controller: reasonController,
                  maxLines: 3,
                  prefixIcon: Icons.contact_support,
                  iconsize: 28,
                  onChanged: (val) => setState(() {}),
                ),
              ),
              const SizedBox(height: 6),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    CustomButton(
                      onPressed: () async {
                        if (guardCancelling) return;
                        guardCancelling = true;

                        try {
                          final reason = reasonController.text.trim();
                          if (reason.isEmpty) return;

                          final hocoregistration = detail['hocoregistration'];
                          final hosuhospital = detail['hosuhospital'];
                          final hopadoctor = detail['hopadoctor'];
                          final hopapatient = detail['hopapatient'];
                          final canceluserid = user.data?.userdata.suuser;
                          final refundamount = double.tryParse(
                                  detail['asrefundamount']?.toString() ??
                                      "0.0") ??
                              0.0;
                          final hopacredit = detail['hopacredit'];

                          final result = await ConsultationDeletionController()
                              .removeconsultation(
                            context: context,
                            hocoregistration: hocoregistration,
                            hosuhospital: hosuhospital,
                            cancelStatus: "Y",
                            hosufinancialyear: finanacialYear,
                            sucompany: sectiondata,
                            hopadoctor: hopadoctor.toString(),
                            hopapatient: hopapatient,
                            cancelUserId: canceluserid,
                            refundamount: refundamount,
                            cancelReason: reason,
                            hopacredit: hopacredit,
                          );

                         // Navigator.of(context).pop();

                          if (result != null) {
                            // Call the callback to update parent
                            onCancelled(detail);

                            Future.microtask(() {
                              if (context.mounted) {
                                CoreConsts().showFlushBarNotification(
                                  context: context,
                                  leading: FontAwesomeIcons.circleCheck,
                                  showCloseIcon: true,
                                  borderColor: ColorConstants.successColor,
                                  message: "Cancellation successful",
                                  subMessage:
                                      "Consultation bill has been cancelled successfully.",
                                  color: ColorConstants.successColor,
                                  duration: 2,
                                );
                              }
                            });
                          } else {
                            Future.microtask(() {
                              if (context.mounted) {
                                CoreConsts().showFlushBarNotification(
                                  context: context,
                                  leading: FontAwesomeIcons.circleExclamation,
                                  showCloseIcon: true,
                                  borderColor: ColorConstants.errorColor,
                                  message: "Cancellation Failed",
                                  subMessage:
                                      "Failed to cancel the consultation bill.",
                                  color: ColorConstants.errorColor,
                                  duration: 2,
                                );
                              }
                            });
                          }

                          reasonController.clear();
                        } catch (e) {
                          Navigator.of(context).pop();
                          if (context.mounted) {
                            CoreConsts().showFlushBarNotification(
                              context: context,
                              leading: FontAwesomeIcons.circleExclamation,
                              showCloseIcon: true,
                              borderColor: ColorConstants.errorColor,
                              message: "Error",
                              subMessage:
                                  "Something went wrong. Please try again.",
                              color: ColorConstants.errorColor,
                              duration: 2,
                            );
                          }
                        } finally {
                          guardCancelling = false;
                        }
                      },
                      text: guardCancelling ? 'Wait...' : 'Cancel',
                      icon: guardCancelling ? null : Icons.block,
                      buttonSize: const Size(110, 30),
                      backgroundColor:
                          guardCancelling ? Colors.green : Colors.red,
                      textColor: Colors.white,
                      fontSize: FontSizes.body(context),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(0)),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      );
    },
  );
}
