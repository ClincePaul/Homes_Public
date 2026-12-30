import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:homes/Global_Widgets/Cards/Patient_Card/patient_card_helpers/PatientCard_Badge.dart';
import 'package:homes/Global_Widgets/Common_Print/Advance_print_helper.dart';
import 'package:homes/Global_Widgets/CustomBottomsheet.dart';
import 'package:homes/utils/date_converters/Date_Converter.dart';
import 'package:homes/Models/Advance_Models/adv_ref_table_model.dart';
import 'package:homes/Models/IP_Billing_Models/IP_Patient_Card_Model.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/Models/OP_BillScreen_Models/Patient_Bill_Card_Model.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:homes/View/AdvanceOrRefund_Folder/Refund/refund_screen.dart';
import 'package:flutter_material_design_icons/flutter_material_design_icons.dart';
import 'package:provider/provider.dart';

class AdvanceRefundCard extends StatelessWidget {
  final bool showAdvanceCard;
  final AdvanceDetails? advanceDetails;
  final RefundDetails? refundDetails;
  final LoginModel user;
  final bool showRrfundSave;
  final bool showrefundOption;
  final InpatientCardModel? ipPatientData;
  final PatientBillingCardModel? opPatientData;
  final String patientType;

  const AdvanceRefundCard({
    super.key,
    required this.showAdvanceCard,
    this.advanceDetails,
    this.refundDetails,
    required this.user,
    required this.showRrfundSave,
    required this.showrefundOption,
    required this.ipPatientData,
    required this.opPatientData,
    required this.patientType,
  });

  @override
  Widget build(BuildContext context) {
 
    final screenWidth = MediaQuery.of(context).size.width;

    return Card(
      color: showAdvanceCard ? Colors.grey[50] : Colors.red[50],
      shape: RoundedRectangleBorder(
        side: const BorderSide(width: 1, color: Color(0xFFB0BEC5)),
        borderRadius: BorderRadius.circular(2),
      ),
      child: ClipRRect(
        child: Slidable(
          endActionPane: ActionPane(
            extentRatio: (screenWidth > 600) ? 0.4 : 0.9,
            motion: const ScrollMotion(),
            children: [
              CustomSlidableAction(
                backgroundColor: Provider.of<ColorNotifier>(context).selectedColor,
                onPressed: (_) {
                  final code = showAdvanceCard
                      ? advanceDetails?.hocoadvance ?? ''
                      : refundDetails?.hocorefund ?? '';
                  final codeInt = int.tryParse(code.toString()) ?? 0;
                  if (showAdvanceCard) {
                    commonCodeBasedJspPrinting(
                        location: '',
                        automaticprinting: false,
                        user: user,
                        context: context,
                        code: codeInt,
                        fromAdvance: true);
                  } else {
                    //refund printing
                    commonCodeBasedJspPrinting(
                        location: '',
                        automaticprinting: false,
                        user: user,
                        context: context,
                        code: codeInt,
                        fromAdvance: false);
                  }
                },
                child: const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.remove_red_eye, size: 18),
                    SizedBox(height: 5),
                    Text('view',
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 10.5)),
                  ],
                ),
              ),
              if (showAdvanceCard == true && showrefundOption && advanceDetails?.refundstatus == 0)
                CustomSlidableAction(
                  backgroundColor:
                      Provider.of<ColorNotifier>(context).selectedColor,
                  onPressed: (_) {
                    final details = advanceDetails;
                    if (details == null) return;
                    // Navigator.push(context, MaterialPageRoute(builder: (context) => RefundSubScreen(
                    // advanceDetails:advanceDetails,
                    // user:user,
                    // showRefundSave:showRrfundSave,
                    // ),));
                    CustomBottomSheet.show(
                      context: context,
                      headerText: 'Refund Receipt',
                      headerIcon: Icons.receipt_long, // or MdiIcons.cashRefund if you want
                      child: RefundSubScreen(
                        advanceDetails: advanceDetails,
                        user: user,
                        showRefundSave: showRrfundSave,
                        ipPatientData: ipPatientData,
                        opPatientData: opPatientData,
                        patientType: patientType,
                      ),
                    );
                  },
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(MdiIcons.cashRefund, size: 18),
                      const SizedBox(height: 5),
                      const Text('Refund',
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 10.5)),
                    ],
                  ),
                ),
            ],
          ),
          child: Container(
            decoration: BoxDecoration(
              border: Border(
                right: BorderSide(
                  color: Provider.of<ColorNotifier>(context).selectedColor,
                  width: 3,
                ),
              ),
            ),
            child: Padding(
              padding:
                  const EdgeInsets.only(left: 8, right: 8, top: 8, bottom: 3),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Row(
                          children: [
                            Icon(Icons.calendar_month,
                                size: screenWidth > 600 ? 15 : 13,
                                color: const Color(0xFF455A64)),
                            SizedBox(width: screenWidth > 600 ? 5 : 3),
                            Expanded(
                              child: Text(
                                showAdvanceCard
                                    ? (advanceDetails != null
                                        ? formatDateToDDMMYYYY(
                                            advanceDetails!.advanceDate)
                                        : '-')
                                    : (refundDetails != null
                                        ? formatDateToDDMMYYYY(
                                            refundDetails!.refundDate)
                                        : '-'),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black87,
                                  fontSize: screenWidth > 600 ? 12.5 : 11.3,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      /// Right side (amount stays fixed)
                      Text(
                        showAdvanceCard
                            ? "₹${advanceDetails?.advanceAmount.round() ?? 0}"
                            : "₹${refundDetails?.refundAmount.round() ?? 0}",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: showAdvanceCard
                              ? const Color.fromARGB(255, 6, 82, 8)
                              : Colors.red,
                          fontSize: screenWidth > 600 ? 14.5 : 13,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: Row(
                          children: [
                            Text(
                              showAdvanceCard
                                  ? (screenWidth < 600 ? 'Rec:' : 'Rec#No : ')
                                  : 'Voucher No : ',
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                color: const Color(0xFF455A64),
                                fontSize: screenWidth > 600 ? 11 : 10,
                              ),
                            ),
                            Expanded(
                              child: Text(
                                showAdvanceCard
                                    ? "${advanceDetails?.receiptno ?? ''}"
                                    : "${refundDetails?.voucherno ?? ''}",
                                style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: const Color(0xFF455A64),
                                    fontSize: screenWidth > 600 ? 12 : 11,
                                    overflow: TextOverflow.ellipsis),
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (showAdvanceCard == true &&
                          advanceDetails?.paymentplan == 'Y')
                        const InwardNotchContainer(
                          colorHex: "#2196F3",
                          icon: Icons.account_balance_wallet,
                          text: 'Plan',
                          textcolor: Colors.white,
                          width: 60,
                        ),
                    ],
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
