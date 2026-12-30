import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/Cards/Advance_Refund_Card/advance_refund_card.dart';
import 'package:homes/Global_Widgets/Nodata_image_showing_widget.dart';
import 'package:homes/Models/Advance_Models/adv_ref_table_model.dart';
import 'package:homes/Models/IP_Billing_Models/IP_Patient_Card_Model.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/Models/OP_BillScreen_Models/Patient_Bill_Card_Model.dart';
import 'package:homes/constants/assets_image_constants.dart';
import 'package:homes/constants/color_consts.dart';

class AdvanceRefundTable extends StatefulWidget {
  final List<AdvanceDetails> advanceTableDetails;
  final List<RefundDetails> refundTableDetails;
  final LoginModel user;
  final bool showrefundsave;
  final bool showrefundOption;
  final InpatientCardModel? ipPatientData;
  final PatientBillingCardModel? opPatientData;
  final String patientType;
  const AdvanceRefundTable({
    super.key,
    required this.advanceTableDetails,
    required this.refundTableDetails,
    required this.user,
    required this.showrefundsave,
    required this.showrefundOption,
    required this.ipPatientData,
    required this.opPatientData,
    required this.patientType,
  });

  @override
  State<AdvanceRefundTable> createState() => _AdvanceRefundTableState();
}

class _AdvanceRefundTableState extends State<AdvanceRefundTable> {
  @override
  Widget build(BuildContext context) {
    final totalAdvance = widget.advanceTableDetails
        .fold(0.0, (sum, item) => sum + item.advanceAmount);
    final totalRefund = widget.refundTableDetails
        .fold(0.0, (sum, item) => sum + item.refundAmount);
    final balanceamount = totalAdvance - totalRefund;
    const borderSide = BorderSide(color: Colors.black26, width: 1);

    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: SizedBox(
        child: Center(
          child: Container(
            width: double.infinity, // fixed table width
            decoration: BoxDecoration(
              border:
                  Border.all(color: Colors.black54, width: 1), // outer border
            ),
            child: Column(
              children: [
                // Header (fixed)
                Table(
                  border: const TableBorder(
                    horizontalInside: borderSide,
                    verticalInside: borderSide,
                  ),
                  columnWidths: const {
                    0: FlexColumnWidth(1),
                    1: FlexColumnWidth(1),
                  },
                  children: [
                    TableRow(
                      decoration: BoxDecoration(color: Colors.grey.shade100),
                      children: const [
                        Padding(
                          padding: EdgeInsets.all(6),
                          child: Text(
                            "Advance",
                            style: TextStyle(
                                fontWeight: FontWeight.w600, fontSize: 12),
                            textAlign: TextAlign.left,
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.all(6),
                          child: Text(
                            "Refund",
                            style: TextStyle(
                                fontWeight: FontWeight.w600, fontSize: 12),
                            textAlign: TextAlign.left,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),

                // Scrollable body
                SizedBox(
                  height: 300,
                  child: Row(
                    children: [
                      // Advance column
                      Expanded(
                        child: Container(
                          decoration: const BoxDecoration(
                            border: Border(
                              right: BorderSide(
                                  color: Color(0xFFB0BEC5),
                                  width: 1), // between Advance & Refund
                            ),
                          ),
                          child: widget.advanceTableDetails.isEmpty
                              ? Center(
                                  child: shownodataimageandmessage(
                                    context,
                                    CommonImages.nomessagefound,
                                    110,
                                    160,
                                    'Advance details is empty',
                                    false,
                                    '',
                                    Colors.grey,
                                  ),
                                )
                              : ListView.builder(
                                  itemCount: widget.advanceTableDetails.length,
                                  itemBuilder: (context, index) {
                                    return Padding(
                                        padding: const EdgeInsets.all(4.0),
                                        child: AdvanceRefundCard(
                                          showAdvanceCard: true,
                                          advanceDetails:
                                              widget.advanceTableDetails[index],
                                          refundDetails: null,
                                          user: widget.user,
                                          showRrfundSave: widget.showrefundsave,
                                          showrefundOption:
                                              widget.showrefundOption,
                                              ipPatientData: widget.ipPatientData,
                                              opPatientData: widget.opPatientData,
                                              patientType: widget.patientType,
                                        ));
                                  },
                                ),
                        ),
                      ),

                      // Refund column
                      Expanded(
                        child: SizedBox(
                          child: widget.refundTableDetails.isEmpty
                              ? Center(
                                  child: shownodataimageandmessage(
                                    context,
                                    CommonImages.nomessagefound,
                                    110,
                                    160,
                                    'Refund details is empty',
                                    false,
                                    '',
                                    Colors.grey,
                                  ),
                                )
                              : ListView.builder(
                                  itemCount: widget.refundTableDetails.length,
                                  itemBuilder: (context, index) {
                                    return Padding(
                                        padding: const EdgeInsets.all(4.0),
                                        child: AdvanceRefundCard(
                                          showAdvanceCard: false,
                                          refundDetails:
                                              widget.refundTableDetails[index],
                                          advanceDetails: null,
                                          user: widget.user,
                                          showRrfundSave: widget.showrefundsave,
                                          showrefundOption:
                                              widget.showrefundOption,
                                               ipPatientData: widget.ipPatientData,
                                              opPatientData: widget.opPatientData,
                                              patientType: widget.patientType,
                                        ));
                                  },
                                ),
                        ),
                      ),
                    ],
                  ),
                ),

                Table(
                  border: const TableBorder(
                    top: borderSide,
                    verticalInside: borderSide,
                  ),
                  columnWidths: const {
                    0: FlexColumnWidth(1),
                    1: FlexColumnWidth(1),
                  },
                  children: [
                    TableRow(
                      decoration: BoxDecoration(color: Colors.grey.shade200),
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(
                              right: 8, top: 8, bottom: 4),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              const Text(
                                "Total : ",
                                style: TextStyle(
                                    fontWeight: FontWeight.bold, fontSize: 12),
                              ),
                              const SizedBox(
                                width: 3,
                              ),
                              Text(
                                "₹${totalAdvance.round()}",
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Color.fromARGB(255, 3, 71, 6),
                                    fontSize: 16),
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(
                              right: 8, top: 8, bottom: 4),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              const Text(
                                "Total : ",
                                style: TextStyle(
                                    fontWeight: FontWeight.bold, fontSize: 12),
                              ),
                              const SizedBox(
                                width: 3,
                              ),
                              Text(
                                "₹${totalRefund.round()}",
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Color.fromARGB(255, 3, 71, 6),
                                    fontSize: 16),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),

                Container(
                  decoration: const BoxDecoration(
                    color: Color.fromARGB(255, 226, 237, 247),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.only(right: 8, top: 8, bottom: 4),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        const Text(
                          "Balance : ",
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 11.5),
                        ),
                        Text(
                          "₹${balanceamount.round()}",
                          style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: ColorConstants.brightRed,
                              fontSize: 18),
                        ),
                      ],
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
