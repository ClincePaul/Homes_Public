import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:homes/Controllers/BedScreen_Controllers/emergency_pass_jasper_ctrl.dart';
import 'package:homes/Controllers/BedScreen_Controllers/emergency_pass_save_controller.dart';
import 'package:homes/Global_Widgets/Buttons/Custom_Button.dart';
import 'package:homes/Global_Widgets/Cards/Patient_Card/Patient_BookingCard.dart';
import 'package:homes/Global_Widgets/CircularProgressindicators/Square_Shape_Bubble.dart';
import 'package:homes/Global_Widgets/Custom_TextFields/Custom_Textfield.dart';
import 'package:homes/Global_Widgets/Dialogue_Boxes/Big_Dialoguebox.dart';
import 'package:homes/Global_Widgets/PaymentMethodTable/Payment_Methode_Table.dart';
import 'package:homes/Global_Widgets/PaymentMethodTable/paymentmethodTableStore.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:homes/Global_Widgets/notifications/FlushBar.dart';
import 'package:homes/constants/color_consts.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/Services/Http_Service.dart' show HTTPService;
import 'package:homes/Controllers/printer_controllers/common_printing_function.dart';
import 'package:provider/provider.dart';

void openEntryPassDialogue({
  required BuildContext context,
  required double screenWidth,
  required List<Map<String, dynamic>> fetchedDataList,
  required PatientCard patient,
  required LoginModel user,
  required int sectiondata,
  required int finanacialyeardata,
}) {
  final TextEditingController countController = TextEditingController();
  final FocusNode countFocusNode = FocusNode();
  final screenheight = MediaQuery.of(context).size.height;
  bool guardSaveBtn = false;

  TextStyle headingRowStyle = TextStyle(
      fontWeight: FontWeight.w500,
      fontSize: screenWidth > 550 ? 11 : 10,
      color: Colors.black87);
  TextStyle bodyRowStyle = TextStyle(
    fontWeight: FontWeight.bold,
    fontSize: screenWidth > 550 ? 16 : 13,
  );

  final detaillist = fetchedDataList[0];
  final double rate = (detaillist['investigationrate'] as num).toDouble();
  int paymentResetKey = 0;

  showDialog(
    barrierDismissible: false,
    context: context,
    builder: (dialogContext) {
      double totalAmt = 0.0;

      return StatefulBuilder(
        builder: (context, setState) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (!countFocusNode.hasFocus) {
              countFocusNode.requestFocus();
            }
          });
          return SlideUpDialog(
            width: 500,
            height: screenheight * 0.9,
            children: [
              Expanded(
                  child: SingleChildScrollView(
                child: Column(
                  children: [
                    const Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Row(
                        children: [
                          FaIcon(FontAwesomeIcons.personBooth,
                              size: 16, color: Color(0xFF455A64)),
                          SizedBox(width: 10),
                          Text(
                            'EMERGENCY PASS',
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 12.5,
                                color: Colors.black87),
                          ),
                        ],
                      ),
                    ),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Padding(
                        padding: const EdgeInsets.all(3),
                        child: Table(
                          border: TableBorder.all(
                              color: Colors.black54, width: 0.5),
                          columnWidths: {
                            0: FixedColumnWidth(screenWidth > 550 ? 170 : 100),
                            1: FixedColumnWidth(screenWidth > 550 ? 70 : 60),
                            2: FixedColumnWidth(screenWidth > 550 ? 220 : 170),
                          },
                          children: [
                            TableRow(
                              decoration:
                                  BoxDecoration(color: Colors.grey.shade100),
                              children: [
                                Padding(
                                  padding: const EdgeInsets.all(3),
                                  child: Text(
                                    'Name',
                                    style: headingRowStyle,
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(3),
                                  child: Align(
                                    alignment: Alignment.centerRight,
                                    child: Text(
                                      'Rate',
                                      style: headingRowStyle,
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(3),
                                  child: Text('Count', style: headingRowStyle),
                                ),
                              ],
                            ),
                            TableRow(
                              children: [
                                SizedBox(
                                  height: screenWidth > 550 ? 45 : 40,
                                  child: Padding(
                                    padding: EdgeInsets.only(
                                        left: 6,
                                        right: 6,
                                        top: screenWidth > 550 ? 12 : 6),
                                    child: Text(
                                      '${detaillist['investigationname']}',
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: screenWidth > 550 ? 13 : 11,
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  height: screenWidth > 550 ? 45 : 40,
                                  child: Padding(
                                    padding: const EdgeInsets.all(6),
                                    child: Align(
                                      alignment: Alignment.centerRight,
                                      child: Text(
                                        '₹${rate.round()}',
                                        style: bodyRowStyle,
                                      ),
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(5),
                                  child: CustomTextField(
                                    height: 42,
                                    label:
                                        'Enter Count (max ${detaillist['passcount']})',
                                    prefixIcon: Icons.format_list_numbered,
                                    controller: countController,
                                    textFontWeight: FontWeight.bold,
                                    textfontsize: 14,
                                    isRequired: true,
                                    focusNode: countFocusNode,
                                    prefixiconcolor: ColorConstants.brightRed,
                                    inputFormatters: [
                                      FilteringTextInputFormatter.digitsOnly
                                    ],
                                    onChanged: (value) {
                                      int count = int.tryParse(value) ?? 0;

                                      if (count > detaillist['passcount']) {
                                        count = detaillist['passcount'];
                                        countController.text =
                                            "${detaillist['passcount']}";
                                        countController.selection =
                                            const TextSelection.collapsed(
                                                offset: 2);
                                      }

                                      setState(() {
                                        totalAmt = rate * count;
                                      });
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(
                          right: screenWidth > 550 ? 18 : 10, top: 10),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          const Text(
                            "Total: ",
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                                color: Color(0xFF455A64)),
                          ),
                          Text(
                            "₹${totalAmt.round()}",
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Color.fromARGB(255, 7, 105, 10),
                              fontSize: 22,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(12),
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          border:
                              Border.all(width: 1, color: Colors.grey.shade500),
                          color: Colors.grey.shade100,
                        ),
                        child: Column(
                          children: [
                            const Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Icon(
                                  Icons.hotel,
                                  size: 17,
                                  color: Color(0xFF455A64),
                                ),
                                SizedBox(
                                  width: 5,
                                ),
                                Text(
                                  "Bed Info",
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 12,
                                      color: Color(0xFF455A64)),
                                ),
                              ],
                            ),
                            const Divider(
                              thickness: 1,
                              color: Colors.black54,
                            ),
                            Row(
                              children: [
                                const Icon(Icons.hotel,
                                    size: 22, color: Color(0xFF455A64)),
                                const SizedBox(width: 6),
                                Expanded(
                                  child: SingleChildScrollView(
                                    scrollDirection: Axis.horizontal,
                                    child: Text(
                                      patient.bednumber.toString(),
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: screenWidth > 550 ? 15 : 13,
                                        color: ColorConstants.brightRed,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(
                              height: 5,
                            ),
                            Row(
                              children: [
                                const Icon(Icons.meeting_room,
                                    size: 17, color: Color(0xFF455A64)),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: SingleChildScrollView(
                                    scrollDirection: Axis.horizontal,
                                    child: Text(
                                      patient.wardnumber.toString(),
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: screenWidth > 550 ? 13 : 12,
                                        color: ColorConstants.brightRed,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(
                              height: 5,
                            ),
                            Row(
                              children: [
                                const Icon(Icons.category,
                                    size: 17, color: Color(0xFF455A64)),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: SingleChildScrollView(
                                    scrollDirection: Axis.horizontal,
                                    child: Text(
                                      patient.bedCategory.toString(),
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: screenWidth > 550 ? 13 : 12,
                                        color: ColorConstants.brightRed,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Center(
                          child: PaymentmethodeTable(
                        key: ValueKey(paymentResetKey),
                        totalAmount: totalAmt,
                        onPaymentMethodCreated: (dynamic) {},
                        text: false,
                        button1: false,
                        button2: false,
                        creditOrCash: 'Cash',
                        isCreditBill: false,
                      )),
                    ),
                    Padding(
                      padding: const EdgeInsetsGeometry.all(8),
                      child: Align(
                        alignment: Alignment.bottomRight,
                        child: SizedBox(
                          height: 38,
                          child: CustomButton(
                            onPressed: (countController.text.isEmpty ||
                                    guardSaveBtn)
                                ? () {}
                                : () async {
                                    if (guardSaveBtn) return;

                                    setState(() {
                                      guardSaveBtn = true;
                                    });

                                    // 🔵 Show loader
                                    showDialog(
                                      context: context,
                                      barrierDismissible: false,
                                      builder: (_) => const Center(
                                          child: CustomProgressIndicator()),
                                    );

                                    try {
                                      final paymentStore = PaymentMethodStore();
                                      final paymentData = paymentStore.data;
                                      final entrypassSaveController =EntryPassSaveController();
   
                                      double finalCashAmount;

                                      if (paymentData.upiamount == 0 &&
                                          paymentData.cardamount == 0 &&
                                          paymentData.netbankingamount == 0) {
                                        finalCashAmount = totalAmt;
                                      } else {
                                        finalCashAmount =
                                            paymentData.cashamount;
                                      }

                                      final savedata = {
                                        "group": {
                                          "option": 'flhocobookingforpass1',
                                          "hosuhospital": sectiondata,
                                          "hosufinancialyear":
                                              finanacialyeardata,
                                          "hopapatient": patient.hopapatint,
                                          "bookingtype": "L",
                                          "patientname": patient.name,
                                          "patientdetails": patient.houseName,
                                          "age": patient.age,
                                          "sex": patient.sex,
                                          "totalamount": totalAmt.round(),
                                          "entryuserid":
                                              user.data?.userdata.suuser,
                                          "hosudepartment":
                                              detaillist['hosudepartment'],
                                          "hosusubdepartment":
                                              detaillist['hosusubdepartment'],
                                          "hosuinvestigation":
                                              detaillist['hosuinvestigation'],
                                          "investigationrate":
                                              detaillist['investigationrate'],
                                          "noofinvestigation":
                                              countController.text,
                                          "hocobooking": 0,
                                          "passcount": detaillist['passcount'],

                                          // ✅ Payment Method Flags
                                          "cashpaymentmethod":
                                              finalCashAmount > 0 ? "C" : "",
                                          "upipaymentmethod":
                                              paymentData.upiamount > 0
                                                  ? "U"
                                                  : "",
                                          "cardpaymentmethod":
                                              paymentData.cardamount > 0
                                                  ? "D"
                                                  : "",
                                          "netbankingpaymentmethod":
                                              paymentData.netbankingamount > 0
                                                  ? "N"
                                                  : "",

                                          // ✅ Payment Details
                                          "upitransactionid":
                                              paymentData.upitransactionid,
                                          "upibankname":
                                              paymentData.upibankname,
                                          "upiremarks": paymentData.upiremarks,
                                          "cardtransactionid":
                                              paymentData.cardtransactionid,
                                          "cardbankname":
                                              paymentData.cardbankname,
                                          "cardremarks":
                                              paymentData.cardremarks,
                                          "netbankingtransactionid": paymentData
                                              .netbankingtransactionid,
                                          "netbankingbankname":
                                              paymentData.netbankingbankname,
                                          "netbankingremarks":
                                              paymentData.netbankingremarks,

                                          // ✅ Payment Amounts
                                          "cardamount": paymentData.cardamount,
                                          "upiamount": paymentData.upiamount,
                                          "netbankingamount":
                                              paymentData.netbankingamount,
                                          "cashamount": finalCashAmount,
                                        }
                                      };

                                      final responsedata =
                                          await entrypassSaveController
                                              .saveEntryPass(context, savedata,
                                                  paymentData);

                                      if (!context.mounted) return;

                                      // 🔴 Close loader
                                      Navigator.of(context, rootNavigator: true)
                                          .pop();

                                      if (responsedata != null) {
                                        setState(() {
                                          totalAmt = 0;
                                          countController.clear();
                                          paymentStore.clear();
                                          paymentResetKey++;
                                        });

                                        final code =
                                            responsedata['data']['code'];

                                        if (code != null) {
                                          final jasperCtrl =
                                              OPIPCommonJasperController();

                                          final resultjasperData =
                                              await jasperCtrl
                                                  .commonJasperReport(
                                                      code, context, 1);

                                          if (!context.mounted ||
                                              resultjasperData == null) {
                                            return;
                                          }

                                          printallPdf(
                                            pdfData: resultjasperData,
                                            context: context,
                                            targetPrinterName:
                                                HTTPService.defaultprinter,
                                            mobilePrinter:
                                                HTTPService.mobilePrinter,
                                          );
                                        }
                                      Navigator.of(context).pop();
                                        // ✅ Close your SAVE dialog
                                        if (context.mounted) {
                                          CoreConsts().showFlushBarNotification(
                                            context: context,
                                            showCloseIcon: true,
                                            borderColor:
                                                ColorConstants.successColor,
                                            message:
                                                "Emergency Pass Saved Successfully",
                                            subMessage:
                                                "The emergency pass has been saved Successfully.",
                                            color: ColorConstants.successColor,
                                            duration: 3,
                                          );

                                         
                                        }
                                      }
                                    } catch (e) {
                                      if (context.mounted) {
                                        Navigator.of(context,
                                                rootNavigator: true)
                                            .pop();
                                      }   
                                    } finally {
                                      if (context.mounted) {
                                        setState(() {
                                          guardSaveBtn = false;
                                        });
                                      }
                                    }
                                  },
                            text: 'Save',
                            icon: Icons.save,
                            showVertically: false,
                            iconSize: 20,
                            fontSize: 14,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadiusGeometry.circular(4)),
                            backgroundColor: (countController.text.isEmpty)
                                ? Colors.grey
                                : Provider.of<ColorNotifier>(context,
                                        listen: false)
                                    .selectedColor,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ))
            ],
          );
        },
      );
    },
  );
}
