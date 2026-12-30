import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:homes/Global_Widgets/CircularProgressindicators/Square_Shape_Bubble.dart';
import 'package:homes/Global_Widgets/Buttons/Custom_Button.dart';
import 'package:homes/Global_Widgets/Custom_TextFields/Custom_Textfield.dart';
import 'package:homes/Global_Widgets/Dialogue_Boxes/Big_Dialoguebox.dart';
import 'package:homes/Global_Widgets/No_to_WordConverter.dart';
import 'package:homes/Global_Widgets/PaymentMethodTable/paymentmethodTableStore.dart';
import 'package:homes/Global_Widgets/keyboard_Listeners/escape_listener.dart';
import 'package:homes/Models/Payment_Methode_Table_Model.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:homes/constants/color_consts.dart';
import 'package:homes/theme/base/app_fontsize.dart';
import 'package:provider/provider.dart';

class PaymentmethodeTable extends StatefulWidget {
  final double totalAmount;
  final Function(PaymentMethodTableModel) onPaymentMethodCreated;
  final bool? button1;
  final bool? button2;
  final String? buttontext1name;
  final String? buttontext2name;
  final bool? text;
  final VoidCallback? onCancelPressed;
  final VoidCallback? onConfirmPressed;
  final Color? buttontextOneColor;
  final Color? butontexttwoColor;
  final bool? isCreditBill;
  final Color? isCreditColor;
  final String? creditOrCash;

  const PaymentmethodeTable({
    super.key,
    required this.totalAmount,
    required this.onPaymentMethodCreated,
    this.text = true,
    this.onCancelPressed,
    this.onConfirmPressed,
    this.button1 = true,
    this.button2 = true,
    this.buttontext1name,
    this.buttontext2name,
    this.buttontextOneColor,
    this.butontexttwoColor,
    this.isCreditBill,
    this.isCreditColor,
    this.creditOrCash,
  });

  @override
  State<PaymentmethodeTable> createState() => _PaymentmethodeTableState();
}

class _PaymentmethodeTableState extends State<PaymentmethodeTable> {
  TextEditingController upiController = TextEditingController();
  TextEditingController cardController = TextEditingController();
  TextEditingController netBankingController = TextEditingController();

  FocusNode transactionIdFocusNode = FocusNode();
  FocusNode bankFocusNode = FocusNode();
  FocusNode remarksFocusNode = FocusNode();
  FocusNode amountFocusNode = FocusNode();

  String selectedPaymentMethod = '';
  bool isChecked = false;
  static bool isLoading = false;

  Map<String, double> enteredAmounts = {};
  Map<String, bool> checkedStates = {};
  Map<String, bool> textFieldVisibility = {};
  Map<String, TextEditingController> transactionController = {};
  Map<String, TextEditingController> remarksControllers = {};
  Map<String, TextEditingController> bankControllers = {};
  Map<String, FocusNode> amountFocusNodes = {};

  final store = PaymentMethodStore();
  double finalAmount = 0.0;

  double totalAmount = 0.0;
  double get remainingAmount {
    double upiAmount = double.tryParse(upiController.text) ?? 0.0;
    double cardAmount = double.tryParse(cardController.text) ?? 0.0;
    double netBankingAmount = double.tryParse(netBankingController.text) ?? 0.0;
    double totalAmounts = widget.totalAmount;
    finalAmount = totalAmounts - (upiAmount + cardAmount + netBankingAmount);
    return totalAmounts - (upiAmount + cardAmount + netBankingAmount);
  }

  void handleAmountInput(String text, String paymentMethodLabel) {
    TextEditingController controller = _getController(paymentMethodLabel);

    // Parse the new entered value (or 0 if empty)
    double enteredAmount = double.tryParse(text) ?? 0.0;

    // 🚫 Prevent negative values
    if (enteredAmount < 0) {
      enteredAmount = 0;
    }

    // Get the current values of all fields
    double upiAmount = double.tryParse(upiController.text) ?? 0.0;
    double cardAmount = double.tryParse(cardController.text) ?? 0.0;
    double netBankingAmount = double.tryParse(netBankingController.text) ?? 0.0;

    // Replace the value being edited with the new entered value
    if (paymentMethodLabel == 'UPI') upiAmount = enteredAmount;
    if (paymentMethodLabel == 'Card') cardAmount = enteredAmount;
    if (paymentMethodLabel == 'Net Banking') netBankingAmount = enteredAmount;

    // Calculate total entered so far
    double totalEntered = upiAmount + cardAmount + netBankingAmount;

    // 🚫 If total entered exceeds total allowed, limit the current field
    if (totalEntered > widget.totalAmount) {
      double allowed = widget.totalAmount -
          ((upiAmount + cardAmount + netBankingAmount) - enteredAmount);

      // Remaining amount that can be entered in this field
      double remainingForThisField = widget.totalAmount -
          ((upiAmount + cardAmount + netBankingAmount) - enteredAmount);

      if (remainingForThisField < 0) remainingForThisField = 0;

      enteredAmount = remainingForThisField;
    }

    // Update the text controller safely
    String formattedValue = enteredAmount == 0 && text.isEmpty
        ? ''
        : enteredAmount.toStringAsFixed(0);

    if (controller.text != formattedValue) {
      // Save cursor position
      TextSelection currentSelection = controller.selection;

      controller.text = formattedValue;
      int cursorPosition = currentSelection.baseOffset > controller.text.length
          ? controller.text.length
          : currentSelection.baseOffset;
      controller.selection = TextSelection.collapsed(offset: cursorPosition);
    }

    // Recalculate the "cash" (remaining) amount automatically
    double remainingAmountLocal =
        widget.totalAmount - (upiAmount + cardAmount + netBankingAmount);
    if (remainingAmountLocal < 0) remainingAmountLocal = 0;

  

    setState(() {
      store.update(
        PaymentMethodTableModel(
          cashamount: remainingAmountLocal,
          upiamount: upiAmount,
          upitransactionid: transactionController["UPI"]?.text ?? '',
          upibankname: bankControllers["UPI"]?.text ?? '',
          upiremarks: remarksControllers["UPI"]?.text ?? '',
          cardamount: cardAmount,
          cardtransactionid: transactionController["Card"]?.text ?? '',
          cardbankname: bankControllers["Card"]?.text ?? '',
          cardremarks: remarksControllers["Card"]?.text ?? '',
          netbankingamount: netBankingAmount,
          netbankingtransactionid:
              transactionController["Net Banking"]?.text ?? '',
          netbankingbankname: bankControllers["Net Banking"]?.text ?? '',
          netbankingremarks: remarksControllers["Net Banking"]?.text ?? '',
        ),
      );
    });
  }

  TextEditingController _getController(String paymentMethodLabel) {
    if (paymentMethodLabel == 'UPI') {
      return upiController;
    } else if (paymentMethodLabel == 'Card') {
      return cardController;
    } else if (paymentMethodLabel == 'Net Banking') {
      return netBankingController;
    }
    return upiController; // Default to UPI controller if none matched
  }

  List<Map<String, dynamic>> paymentMethods = [
    {'icon': 'assets/imgs/UPI.png', 'label': 'UPI'},
    {'icon': FontAwesomeIcons.creditCard, 'label': 'Card'},
    {'icon': FontAwesomeIcons.buildingColumns, 'label': 'Net Banking'},
  ];

  void _initializeController() {
    for (var method in paymentMethods) {
      transactionController[method['label']!] =
          TextEditingController(); // Controller for Transaction ID
      remarksControllers[method['label']!] =
          TextEditingController(); // Controller for Remarks
      bankControllers[method['label']!] =
          TextEditingController(); // Controller for Bank
    }
  }

  @override
  void initState() {
    super.initState();

    // Set "Cash" as the default selected method

    PaymentMethodStore().update(PaymentMethodTableModel(
      cashamount: widget.totalAmount,
      upiamount: 0,
      cardamount: 0,
      netbankingamount: 0,
      upitransactionid: '',
      upibankname: '',
      upiremarks: '',
      cardtransactionid: '',
      cardbankname: '',
      cardremarks: '',
      netbankingtransactionid: '',
      netbankingbankname: '',
      netbankingremarks: '',
    ));

    checkedStates['Cash'] = true;

    textFieldVisibility['UPI'] = false;
    textFieldVisibility['Card'] = false;
    textFieldVisibility['Net Banking'] = false;
    // textFieldVisibility['Cash'] = true;

    _initializeController();
    for (var method in paymentMethods) {
      final label = method['label']!;
      transactionController[method['label']!] = TextEditingController();
      remarksControllers[method['label']!] = TextEditingController();
      bankControllers[method['label']!] = TextEditingController();
      enteredAmounts[method['label']] = 0;
      amountFocusNodes[label] = FocusNode();
    }

    totalAmount = 50;
  }

  void _resetPaymentMethod() {
    setState(() {
      // Reset all checkedStates
      checkedStates['Cash'] = true;
      checkedStates['UPI'] = false;
      checkedStates['Card'] = false;
      checkedStates['Net Banking'] = false;

      // Reset visibility of text fields
      textFieldVisibility['UPI'] = false;
      textFieldVisibility['Card'] = false;
      textFieldVisibility['Net Banking'] = false;
      netBankingController.clear();

      upiController.clear();
      cardController.clear();
    });
  }

  @override
  void didUpdateWidget(covariant PaymentmethodeTable oldWidget) {
    super.didUpdateWidget(oldWidget);

    // Reset payment method states if the totalAmount changes
    if (widget.totalAmount != oldWidget.totalAmount) {
      _resetPaymentMethod();
      PaymentMethodStore().update(PaymentMethodTableModel(
        cashamount: widget.totalAmount,
        upiamount: 0,
        cardamount: 0,
        netbankingamount: 0,
        upitransactionid: '',
        upibankname: '',
        upiremarks: '',
        cardtransactionid: '',
        cardbankname: '',
        cardremarks: '',
        netbankingtransactionid: '',
        netbankingbankname: '',
        netbankingremarks: '',
      ));
    }
  }

  // @override
  // void dispose() {
  //   for (var node in amountFocusNodes.values) {
  //     node.dispose();
  //   }
  //   super.dispose();
  // }

  @override
  void dispose() {
    upiController.dispose();
    cardController.dispose();
    netBankingController.dispose();
    transactionIdFocusNode.dispose();
    bankFocusNode.dispose();
    remarksFocusNode.dispose();
    amountFocusNode.dispose();
    for (var controller in transactionController.values) {
      controller.dispose();
    }
    for (var controller in remarksControllers.values) {
      controller.dispose();
    }
    for (var controller in bankControllers.values) {
      controller.dispose();
    }
    for (var node in amountFocusNodes.values) {
      node.dispose();
    }
    super.dispose();
  }

  Future<void> _showPaymentDialog(String paymentMethod) async {
    if (paymentMethod == 'Cash') {
      setState(() {
        textFieldVisibility[paymentMethod] = true;
        checkedStates[paymentMethod] = true;
      });
      // Focus the corresponding amount field directly for Cash
      WidgetsBinding.instance.addPostFrameCallback((_) {
        amountFocusNodes[paymentMethod]?.requestFocus();
      });
      return;
    }

    // Show dialog for UPI, Card, Net Banking
    await showDialog<void>(
      context: context,
      builder: (BuildContext context) {
        // Set focus to the transaction ID when dialog is opened
        WidgetsBinding.instance.addPostFrameCallback((_) {
          transactionIdFocusNode.requestFocus();
        });

        return EscBackHandler(
          child: SlideUpDialog(
            height: 345,
            width: 360,
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 10, right: 10, top: 6),
                child: Align(
                  alignment: Alignment.topLeft,
                  child: Text(
                    ' $paymentMethod',
                    style: TextStyle(
                      fontSize: FontSizes.subHeading(context),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Divider(
                  thickness: 1,
                  color: Colors.blueGrey.shade200,
                ),
              ),
              SingleChildScrollView(
                scrollDirection: Axis.vertical,
                child: Padding(
                  padding: const EdgeInsets.all(8),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.indigo.shade50.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(0),
                      border: Border.all(
                        color: Colors.indigo.shade100,
                        width: 1.2,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.03),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 10),
                      child: Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8),
                            child: CustomTextField(
                              controller: transactionController[paymentMethod],
                              label: 'Transaction ID',
                              prefixIcon: Icons.attach_money,
                              focusNode: transactionIdFocusNode,
                              onSubmitted: (_) {
                                FocusScope.of(context)
                                    .requestFocus(bankFocusNode);
                              },
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8),
                            child: CustomTextField(
                              controller: bankControllers[paymentMethod],
                              label: 'Bank Name',
                              prefixIcon: Icons.assured_workload,
                              focusNode: bankFocusNode,
                              onSubmitted: (_) {
                                FocusScope.of(context)
                                    .requestFocus(remarksFocusNode);
                              },
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8),
                            child: CustomTextField(
                              controller: remarksControllers[paymentMethod],
                              label: "Remarks",
                              prefixIcon: Icons.message,
                              focusNode: remarksFocusNode,
                              maxLines: 3,
                              onSubmitted: (_) {
                                Navigator.of(context).pop();
                                // Set state and request focus to amount field after closing dialog
                                setState(() {
                                  textFieldVisibility[paymentMethod] = true;
                                  checkedStates[paymentMethod] = true;
                                });

                                // Delay focus after dialog closes
                                WidgetsBinding.instance
                                    .addPostFrameCallback((_) {
                                  // Unfocus all first
                                  for (var node in amountFocusNodes.values) {
                                    node.unfocus();
                                  }
                                  amountFocusNodes[paymentMethod]
                                      ?.requestFocus();
                                });
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CustomButton(
                      onPressed: () {
                        transactionController[paymentMethod]?.clear();
                        bankControllers[paymentMethod]?.clear();
                        remarksControllers[paymentMethod]?.clear();
                        Navigator.of(context).pop();
                      },
                      icon: Icons.reply,
                      text: 'Back',
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(0)),
                      backgroundColor: Colors.white,
                      textColor: Colors.black,
                      // Provider.of<ColorNotifier>(context).selectedColor,
                      fontSize: FontSizes.body(context),
                      borderWidth: 1,
                      height: 33,
                      borderColor: Provider.of<ColorNotifier>(context).selectedColor,
                    ),
                    CustomButton(
                      onPressed: () {
                        setState(() {
                          textFieldVisibility[paymentMethod] = true;
                          checkedStates[paymentMethod] = true;
                        });
                        Navigator.of(context).pop();

                        WidgetsBinding.instance.addPostFrameCallback((_) {
                          for (var node in amountFocusNodes.values) {
                            node.unfocus();
                          }
                          amountFocusNodes[paymentMethod]?.requestFocus();
                        });
                      },
                      prefixicon: Icons.save_as,
                      text: 'Submit',
                      height: 33,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(0)),
                      backgroundColor:
                          Provider.of<ColorNotifier>(context).selectedColor,
                      fontSize: FontSizes.body(context),
                      buttonSize: const Size(100, 10),
                      padding: const EdgeInsets.all(0),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    finalAmount == remainingAmount;

    return Container(
        decoration: BoxDecoration(
            border: Border.all(color: Colors.grey),
            color: Colors.white, // Light grey background for the container
            borderRadius: BorderRadius.circular(0)),
        child: Padding(
          padding: const EdgeInsets.all(3),
          child: Column(children: [
            Align(
              alignment: Alignment.topLeft,
              child: Padding(
                padding: const EdgeInsets.only(top: 5, left: 8),
                child: Text(
                  'Select Payment Method',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: widget.isCreditColor ?? Colors.blueGrey.shade800),
                ),
              ),
            ),
            const SizedBox(height: 10),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Table(
                border: TableBorder.all(color: Colors.grey),
                columnWidths: const {
                  0: FixedColumnWidth(170),
                  1: FixedColumnWidth(163),
                },
                children: [
                  TableRow(
                    decoration: BoxDecoration(
                      color:
                          Colors.grey[50], // Set yellow background color here
                    ),
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(10),
                        child: Text(
                          'Payment Method',
                          style: TextStyle(
                              fontWeight: FontWeight.w500,
                              fontSize: 12,
                              color: widget.isCreditColor ?? Colors.black),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          'Amount',
                          textAlign: TextAlign.end,
                          style: TextStyle(
                              fontWeight: FontWeight.w500,
                              fontSize: 12,
                              color: widget.isCreditColor ?? Colors.black),
                        ),
                      ),
                    ],
                  ),
                  ...paymentMethods.map((paymentMethod) {
                    // Check if this payment method has been selected
                    bool isChecked =
                        checkedStates[paymentMethod['label']] ?? false;
                    bool showTextField =
                        textFieldVisibility[paymentMethod['label']] ?? false;

                    // Set the color for the card if it is selected

                    Color cardColor = isChecked
                        ? Colors.blue.shade50
                        : (widget.isCreditBill == true)
                            ? const Color.fromARGB(255, 223, 222, 222)
                            : Colors.white;

                    return TableRow(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(
                              left: 5, right: 5, top: 7, bottom: 7),
                          child: Card(
                            color: cardColor, // Change card color when selected
                            elevation: widget.isCreditBill == true ? 0 : 3,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(2),
                              side: widget.isCreditBill == true
                                  ? BorderSide(
                                      color: Colors.grey
                                          .shade200, // Set the border color here if it's not null
                                      width: 1, // Set the border width here
                                    )
                                  : BorderSide.none,
                            ),
                            child: InkWell(
                              onTap: () {
                                if (!isChecked &&
                                    widget.isCreditBill == false) {
                                  _showPaymentDialog(paymentMethod['label']);
                                }
                              },
                              child: Padding(
                                padding: const EdgeInsets.only(
                                    left: 7, top: 5, bottom: 5),
                                child: Row(
                                  children: [
                                    // FaIcon(paymentMethod['icon'],
                                    //     size: 20 ,color: const Color.fromARGB(255, 21, 85, 145),),

                                    if (paymentMethod['label'] == 'UPI')
                                      Image.asset(
                                        paymentMethod['icon'],
                                        width: 30, // Adjust size if necessary
                                        height: 30, // Adjust size if necessary
                                      )
                                    else
                                      FaIcon(paymentMethod['icon'],
                                          size: 18,
                                          color: widget.isCreditBill == false
                                              ? Provider.of<ColorNotifier>(
                                                      context)
                                                  .selectedColor
                                              : Colors.grey.shade600),

                                    const SizedBox(width: 9),
                                    Text(
                                      paymentMethod['label'],
                                      style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: FontSizes.body(context),
                                          color: widget.isCreditBill == false
                                              ? Colors.blueGrey.shade800
                                              : Colors.grey.shade600),
                                    ),
                                    const Spacer(),

                                    Checkbox(
                                      value: isChecked,
                                      onChanged: widget.isCreditBill == false
                                          ? (bool? value) {
                                              setState(() {
                                                if (value == true) {
                                                  // If the checkbox is checked, show the dialog to enable the text field
                                                  _showPaymentDialog(
                                                      paymentMethod['label']);
                                                } else {
                                                  // If the checkbox is unchecked, hide the text field
                                                  textFieldVisibility[
                                                      paymentMethod[
                                                          'label']] = false;
                                                  checkedStates[paymentMethod[
                                                      'label']] = false;
                                                  enteredAmounts[paymentMethod[
                                                      'label']] = 0;
                                                  transactionController[
                                                          paymentMethod[
                                                              'label']]
                                                      ?.clear();
                                                  remarksControllers[
                                                          paymentMethod[
                                                              'label']]
                                                      ?.clear();
                                                  bankControllers[paymentMethod[
                                                          'label']]
                                                      ?.clear();

                                                  if (paymentMethod['label'] ==
                                                      'UPI') {
                                                    upiController
                                                        .clear(); // Reset UPI controller
                                                  } else if (paymentMethod[
                                                          'label'] ==
                                                      'Card') {
                                                    cardController
                                                        .clear(); // Reset Card controller
                                                  } else if (paymentMethod[
                                                          'label'] ==
                                                      'Net Banking') {
                                                    netBankingController
                                                        .clear(); // Reset Net Banking controller
                                                  }

                                                  final store =
                                                      PaymentMethodStore();
                                                  final current = store.data;

                                                  store.update(
                                                    PaymentMethodTableModel(
                                                      cashamount:
                                                          current.cashamount,
                                                      upiamount: paymentMethod[
                                                                  'label'] ==
                                                              'UPI'
                                                          ? 0
                                                          : current.upiamount,
                                                      upitransactionid:
                                                          paymentMethod[
                                                                      'label'] ==
                                                                  'UPI'
                                                              ? ''
                                                              : current
                                                                  .upitransactionid,
                                                      upibankname: paymentMethod[
                                                                  'label'] ==
                                                              'UPI'
                                                          ? ''
                                                          : current.upibankname,
                                                      upiremarks: paymentMethod[
                                                                  'label'] ==
                                                              'UPI'
                                                          ? ''
                                                          : current.upiremarks,
                                                      cardamount: paymentMethod[
                                                                  'label'] ==
                                                              'Card'
                                                          ? 0
                                                          : current.cardamount,
                                                      cardtransactionid:
                                                          paymentMethod[
                                                                      'label'] ==
                                                                  'Card'
                                                              ? ''
                                                              : current
                                                                  .cardtransactionid,
                                                      cardbankname:
                                                          paymentMethod[
                                                                      'label'] ==
                                                                  'Card'
                                                              ? ''
                                                              : current
                                                                  .cardbankname,
                                                      cardremarks: paymentMethod[
                                                                  'label'] ==
                                                              'Card'
                                                          ? ''
                                                          : current.cardremarks,
                                                      netbankingamount:
                                                          paymentMethod[
                                                                      'label'] ==
                                                                  'Net Banking'
                                                              ? 0
                                                              : current
                                                                  .netbankingamount,
                                                      netbankingtransactionid:
                                                          paymentMethod[
                                                                      'label'] ==
                                                                  'Net Banking'
                                                              ? ''
                                                              : current
                                                                  .netbankingtransactionid,
                                                      netbankingbankname:
                                                          paymentMethod[
                                                                      'label'] ==
                                                                  'Net Banking'
                                                              ? ''
                                                              : current
                                                                  .netbankingbankname,
                                                      netbankingremarks:
                                                          paymentMethod[
                                                                      'label'] ==
                                                                  'Net Banking'
                                                              ? ''
                                                              : current
                                                                  .netbankingremarks,
                                                    ),
                                                  );
                                                }
                                              });
                                              // Open the dialog when clicking the checkbox
                                            }
                                          : (_) {},
                                      activeColor: Colors.green,
                                      side: BorderSide(
                                          color: widget.isCreditBill == true
                                              ? Colors.grey
                                              : Colors.black,
                                          width: 1.3),
                                    ),
                                    // Add extra padding at the bottom
                                    //
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(
                            left: 8,
                            right: 8,
                            top: 10,
                            bottom: 10,
                          ),
                          child: (showTextField && widget.isCreditBill == false)
                              ? CustomTextField(
                                  height: 50,
                                  label: 'Enter Amount',
                                  labelfontsize:
                                      FontSizes.body(context).toInt(),
                                  prefixIcon:
                                      FontAwesomeIcons.handHoldingDollar,
                                  focusNode:
                                      amountFocusNodes[paymentMethod['label']],
                                  iconsize: 16,
                                  textColor: Colors.black,
                                  textFontWeight: FontWeight.bold,
                                  textAlign: TextAlign.right,
                                  textfontsize: 14,
                                  controller: paymentMethod['label'] == 'UPI'
                                      ? upiController
                                      : paymentMethod['label'] == 'Card'
                                          ? cardController
                                          : netBankingController,
                                  onChanged: (value) {
                                    handleAmountInput(
                                        value, paymentMethod['label']);
                                    setState(() {
                                      enteredAmounts[paymentMethod['label']] =
                                          double.tryParse(value) ?? 0;
                                    });
                                  },
                                  keyboardType: TextInputType.number,
                                )
                              : Center(
                                  // Center the "Select payment method first" text
                                  child: Padding(
                                      padding: const EdgeInsets.only(
                                          left: 20, right: 8, top: 16),
                                      child: Row(
                                        children: [
                                          const Icon(
                                            Icons.info,
                                            color: Colors.grey,
                                            size: 18,
                                          ), // Info icon
                                          const SizedBox(
                                              width:
                                                  5), // Adds some space between the icon and the text
                                          Text(
                                            (widget.isCreditBill == true)
                                                ? 'Not applicable'
                                                : 'Select Method',
                                            style: TextStyle(
                                              fontSize: FontSizes.body(context),
                                              // Italic style for the text
                                              color: Colors.grey, // Text color
                                              fontWeight:
                                                  FontWeight.bold, // Bold text
                                            ),
                                          ),
                                        ],
                                      )),
                                ), // Default message
                        ),
                      ],
                    );
                  }).toList(),
                  TableRow(
                    decoration: BoxDecoration(
                        color: widget.isCreditBill == false
                            ? ColorConstants.tintWhite
                            : widget
                                .isCreditColor // Set yellow background color here
                        ),
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(
                            left: 14, top: 10, bottom: 10),
                        child: Row(children: [
                          // Icon(
                          //     widget.isCreditBill == false
                          //         ? FontAwesomeIcons.moneyCheckDollar
                          //         : Icons
                          //             .credit_card, // Use the money check dollar icon
                          //     size: 21,
                          //     color: widget.isCreditBill == false
                          //         ? Provider.of<ColorNotifier>(context)
                          //             .selectedColor
                          //         : Colors.white
                          //     // Adjust the size of the icon
                          //     ),
                          widget.isCreditBill == false
    ? FaIcon(
        FontAwesomeIcons.moneyCheckDollar,
        size: 21,
        color: Provider.of<ColorNotifier>(context).selectedColor,
      )
    : const Icon(
        Icons.credit_card,
        size: 21,
        color: Colors.white,
      ),
                          const SizedBox(
                            width: 12,
                          ),
                          Text(
                            widget.creditOrCash ??
                                (widget.isCreditBill == false
                                    ? 'Cash'
                                    : 'Credit'),
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: FontSizes.subHeading(context),
                              color: widget.isCreditBill == false
                                  ? Colors.black
                                  : Colors.white,
                            ),
                            textAlign: TextAlign.left,
                          ),
                        ]),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          textAlign: TextAlign.end,
                          '\u20B9 ${remainingAmount.toStringAsFixed(0)}',
                          style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: widget.isCreditBill == false
                                  ? Colors.black
                                  : Colors.white,
                              fontSize: 17),
                        ),
                      ),
                    ],
                  ),
                  if (widget.text == true)
                    TableRow(
                      decoration: BoxDecoration(
                        color: Colors.grey[100],
                      ),
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8),
                          child: Text(
                            'Total Amount:',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: FontSizes.body(context) - 2,
                            ),
                          ), // Empty cell for payment method column
                        ),
                        Padding(
                          padding: const EdgeInsets.all(5),
                          child: Text(
                            convertToWords(
                              //remainingAmount.toInt()
                              widget.totalAmount.toInt(),
                            ), // Convert total amount to words
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: widget.isCreditColor ?? Colors.black,
                              fontSize: FontSizes.body(context) - 1,
                            ),
                            textAlign: TextAlign.left,
                          ),
                        ),
                      ],
                    ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 12, bottom: 8),
              child: Row(
                children: [
                  Padding(
                      padding: const EdgeInsets.only(left: 7),
                      child: Visibility(
                        visible: widget.button1 == true,
                        child: CustomButton(
                          backgroundColor: widget.buttontextOneColor ??
                              Provider.of<ColorNotifier>(context).selectedColor,
                          onPressed: () {
                            //Navigator.pop(context);
                            if (widget.onCancelPressed != null) {
                              widget.onCancelPressed!();
                              // Execute the function if it's provided
                            } else {
                              Navigator.pop(
                                  context); // Fallback to pop the context if no function is provided
                            }
                          },
                          icon: Icons.reply,
                          fontSize: FontSizes.body(context),
                          text: widget.buttontext1name ?? 'Back',
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(2)),
                        ),
                      )),
                  const Spacer(),
                  if (isLoading)
                    const Center(
                      child: CustomProgressIndicator(),
                    )
                  else
                    Padding(
                      padding: const EdgeInsets.only(right: 7),
                      child: Align(
                        alignment: Alignment.centerRight,
                        child: Visibility(
                          visible: widget.button2 == true,
                          child: CustomButton(
                            backgroundColor: widget.butontexttwoColor ??
                                Provider.of<ColorNotifier>(context)
                                    .selectedColor,
                            onPressed: () {
                              PaymentMethodTableModel paymentMethod =
                                  PaymentMethodTableModel(
                                cashamount: remainingAmount,
                                upiamount:
                                    double.tryParse(upiController.text) ?? 0.0,
                                upitransactionid:
                                    transactionController["UPI"]?.text ?? '',
                                upibankname: bankControllers["UPI"]?.text ?? '',
                                upiremarks:
                                    remarksControllers["UPI"]?.text ?? '',
                                cardamount:
                                    double.tryParse(cardController.text) ?? 0.0,
                                cardtransactionid:
                                    transactionController["Card"]?.text ?? '',
                                cardbankname:
                                    bankControllers["Card"]?.text ?? '',
                                cardremarks:
                                    remarksControllers["Card"]?.text ?? '',
                                netbankingamount: double.tryParse(
                                        netBankingController.text) ??
                                    0.0,
                                netbankingtransactionid:
                                    transactionController["Net Banking"]
                                            ?.text ??
                                        '',
                                netbankingbankname:
                                    bankControllers["Net Banking"]?.text ?? '',
                                netbankingremarks:
                                    remarksControllers["Net Banking"]?.text ??
                                        '',
                              );
                              widget.onPaymentMethodCreated(paymentMethod);
                              if (widget.onConfirmPressed != null) {
                                widget.onConfirmPressed!();
                              }
                            },
                            icon: Icons.save_as,
                            text: widget.buttontext2name ?? "Confirm",
                            fontSize: FontSizes.body(context),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(2)),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ]),
        ));
  }
}
