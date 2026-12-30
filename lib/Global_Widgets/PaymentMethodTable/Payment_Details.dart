
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:intl/intl.dart';
// import 'package:number_to_words/number_to_words.dart'; // Correct package import


// double card = 0.0;
// double netBank = 0.0;
// double cheque = 0.0;
// double upi = 0.0;

// double finalAmount =0.0;

// class PaymentTable extends StatefulWidget {
//   final double totalAmount;

//   const PaymentTable({
//     super.key,
//     required this.totalAmount,
//   });

//   @override
//   State<PaymentTable> createState() => _PaymentTableState();
// }

// class _PaymentTableState extends State<PaymentTable> {
//   double cardAmount = 0.0;
//   double netBankingAmount = 0.0;
//   double chequeAmount = 0.0;
//   double upiAmount = 0.0;
//   double remainingAmount = 0.0;
//   bool hasUserInput = false;

//   final TextEditingController cardController = TextEditingController();
//   final TextEditingController netBankingController = TextEditingController();
//   final TextEditingController chequeController = TextEditingController();
//   final TextEditingController upiController = TextEditingController();
//   final NumberFormat currencyForm = NumberFormat('#,##,##0.00', 'en_IN');

//   @override
//   void initState() {
//     super.initState();
//     remainingAmount = widget.totalAmount;

//     // Add listeners to update values in real-time
//     cardController.addListener(_updateRemainingAmount);
//     netBankingController.addListener(_updateRemainingAmount);
//     chequeController.addListener(_updateRemainingAmount);
//     upiController.addListener(_updateRemainingAmount);
//   }

//   @override
//   void dispose() {
//     cardController.dispose();
//     netBankingController.dispose();
//     chequeController.dispose();
//     upiController.dispose();
//     super.dispose();
//   }



//   // Method to reset all fields and update remaining amount when totalAmount changes
//   void resetFields() {
//     setState(() {
//       cardController.clear();
//       netBankingController.clear();
//       chequeController.clear();
//       upiController.clear();
//       remainingAmount = widget.totalAmount;
//       hasUserInput = false;
//     });
//   }

//   // Override didUpdateWidget to detect changes in totalAmount
//   @override
//   void didUpdateWidget(covariant PaymentTable oldWidget) {
//     super.didUpdateWidget(oldWidget);

//     // Check if the totalAmount has changed
//     if (oldWidget.totalAmount != widget.totalAmount) {
//       resetFields(); // Reset fields when totalAmount changes
//     }
//   }





//   void _updateRemainingAmount() {
//     setState(() {
//       cardAmount = double.tryParse(cardController.text) ?? 0.0;
//       netBankingAmount = double.tryParse(netBankingController.text) ?? 0.0;
//       chequeAmount = double.tryParse(chequeController.text) ?? 0.0;
//       upiAmount = double.tryParse(upiController.text) ?? 0.0;

//       hasUserInput = cardController.text.isNotEmpty ||
//           netBankingController.text.isNotEmpty ||
//           chequeController.text.isNotEmpty ||
//           upiController.text.isNotEmpty;

//       // Calculate remaining amount
//       remainingAmount = widget.totalAmount -
//           (cardAmount + netBankingAmount + chequeAmount + upiAmount);
//       card = cardAmount;
//       netBank = netBankingAmount;
//       cheque = chequeAmount;
//       upi = upiAmount;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     // Get the screen width using MediaQuery
//     double screenWidth = MediaQuery.of(context).size.width;

//     // Dynamically adjust column width and font size based on screen width
//     double defaultColumnWidth = 265;
//     double scaledColumnWidth = defaultColumnWidth;

//     if (screenWidth < 600) {
//       // Reduce column width slightly on small screens, but not too much
//       scaledColumnWidth = defaultColumnWidth * 0.65; // 65% of the default width
//     } else if (screenWidth < 900) {
//       // Slightly smaller adjustment for medium screens (table still readable)
//       scaledColumnWidth = defaultColumnWidth * 0.95; // 95% of the default width
//     }

//     double fontSize = screenWidth < 600 ? 12 : 14; // Adjust font size based on screen width
//     double inputFontSize = screenWidth < 600 ? 12 : 14; // Adjust input font size for smaller screens

//     return SingleChildScrollView(
//       scrollDirection: Axis.horizontal, // Enables horizontal scrolling
//       child: SizedBox(
//         child: Table(
//           border: TableBorder.all(color: Colors.grey[300]!, width: 1),
//           columnWidths: {
//             0: FixedColumnWidth(scaledColumnWidth),
//             1: FixedColumnWidth(scaledColumnWidth),
//             2: FixedColumnWidth(scaledColumnWidth),
//             3: FixedColumnWidth(scaledColumnWidth),
//             4: FixedColumnWidth(scaledColumnWidth),
//           },
//           children: [
//             TableRow(
//               decoration: BoxDecoration(
//                 color: Colors.blueGrey[50],
//               ),
//               children: [
//                 _buildTableHeader('Card Amount', fontSize),
//                 _buildTableHeader('Net Banking Amount', fontSize),
//                 _buildTableHeader('Cheque Amount', fontSize),
//                 _buildTableHeader('UPI Amount', fontSize),
//                 _buildTableHeader('Remaining Amount', fontSize),
//               ],
//             ),
//             TableRow(
//               children: [
//                 _buildTextField(cardController, 'Enter Card Amount', inputFontSize),
//                 _buildTextField(netBankingController, 'Enter Net Banking Amount', inputFontSize),
//                 _buildTextField(chequeController, 'Enter Cheque Amount', inputFontSize),
//                 _buildTextField(upiController, 'Enter UPI Amount', inputFontSize),
//                 _buildRemainingAmount(remainingAmount, fontSize),
//               ],
//             ),
//             // Second row displaying formatted values in words
//             TableRow(
//               children: [
//                    Padding(
//       padding: const EdgeInsets.all(12.0),  // Add padding around the first column
//       child: _buildFormattedWords(cardAmount, fontSize, Colors.blueGrey[800]!),
//     ),
//     Padding(
//       padding: const EdgeInsets.all(12.0),  // Add padding around the second column
//       child: _buildFormattedWords(netBankingAmount, fontSize, Colors.blueGrey[800]!),
//     ),
//     Padding(
//       padding: const EdgeInsets.all(12.0),  // Add padding around the third column
//       child: _buildFormattedWords(chequeAmount, fontSize, Colors.blueGrey[800]!),
//     ),
//     Padding(
//       padding: const EdgeInsets.all(12.0),  // Add padding around the fourth column
//       child: _buildFormattedWords(upiAmount, fontSize, Colors.blueGrey[800]!),
//     ),
//     Padding(
//       padding: const EdgeInsets.all(12.0),  // Add padding around the fifth column (remaining amount)
//       child: _buildFormattedWords(remainingAmount, fontSize, Colors.blueGrey[800]!, isRemainingAmount: true, fontWeight: FontWeight.bold),
//     ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildTableHeader(String text, double fontSize) {
//     return Container(
//       padding: const EdgeInsets.symmetric(vertical: 12.0,horizontal: 30),
//       alignment: Alignment.centerLeft,
//       child: Text(
//         text,
//         style: TextStyle(
//           fontSize: fontSize, // Adjust font size based on screen width
//           fontWeight: FontWeight.w700,
//          // color: Colors.blueGrey[800],
//            color: remainingAmount < 0 ? const Color.fromARGB(255, 209, 35, 23) : Colors.blueGrey, 
//         ),
//       ),
//     );
//   }

//   Widget _buildTextField(TextEditingController controller, String hint, double fontSize) {
//     return Padding(
//       padding: const EdgeInsets.all(8.0),
//       child: TextField(
//         textAlign: TextAlign.right,
//         controller: controller,
//           inputFormatters: [FilteringTextInputFormatter.digitsOnly],
//         keyboardType: const TextInputType.numberWithOptions(decimal: true),
//         decoration: InputDecoration(
//           hintText: hint,
//           hintStyle: TextStyle(color: Colors.grey, fontSize: fontSize), // Adjust font size for hint text
//           border: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(12.0),
//             borderSide: BorderSide(color: Colors.grey[300]!, width: 1),
//           ),
//           focusedBorder: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(12.0),
//             borderSide:const BorderSide(color: Colors.blue, width: 1.5),
//           ),
//           filled: true,
//           fillColor: Colors.grey[100],
//           contentPadding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 10.0),
//         ),
//         style: TextStyle(fontSize: fontSize, fontWeight: FontWeight.bold), // Adjust font size for input text
//       ),
//     );
//   }

//   Widget _buildRemainingAmount(double remainingAmount, double fontSize) {
    
//     finalAmount=remainingAmount;
//     Color textColor = remainingAmount < 0 ? const Color.fromARGB(255, 209, 35, 23) : const Color.fromARGB(255, 13, 107, 21);

//     return Container(
//       alignment: Alignment.centerRight,
//       padding: const EdgeInsets.symmetric(vertical: 8.0 , horizontal: 30),
//       child: Text(
//         // Show remaining amount only if user has provided input
//         hasUserInput
//             ? currencyForm.format(remainingAmount)
//             : currencyForm.format(widget.totalAmount),
//         style: TextStyle(
//           fontWeight: FontWeight.bold,
//           fontSize: 18,
//           color: hasUserInput ? textColor :const Color.fromARGB(255, 13, 107, 21),
//         ),
//       ),
//     );
//   }

// Widget _buildFormattedWords(
//   double amount, 
//   double fontSize, 
//   Color textColor, 
//   {bool isRemainingAmount = false, FontWeight? fontWeight}
// ) {
//   // Set color for the remaining amount only
//   Color wordColor = isRemainingAmount
//       ? (amount < 0 ? const Color.fromARGB(255, 209, 35, 23) : const Color.fromARGB(255, 13, 107, 21)) // Apply color only for remaining amount
//       : textColor; // Default color for other amounts

//   // Set font weight for remaining amount, otherwise default to normal weight
//   FontWeight finalFontWeight = isRemainingAmount
//       ? (fontWeight ?? FontWeight.bold) // Apply bold weight for remaining amount or custom weight
//       : FontWeight.normal; // Default font weight for other amounts

//   if (amount == 0) {
//     return Container(
//       padding: const EdgeInsets.symmetric(vertical: 8.0 , horizontal: 20),
//       alignment: Alignment.centerLeft,
//       child: Text(
//         'Zero', // Default word for zero
//         style: TextStyle(
//           fontSize: fontSize, // Use the passed font size
//           fontWeight: finalFontWeight, // Apply the final font weight
//           color: wordColor, // Apply the dynamic color
//         ),
//       ),
//     );
//   }

//   // Convert amount to words
//   String amountInWords = 'Invalid Amount';
//   try {
//     amountInWords = NumberToWord().convert('en-in', amount.toInt());
//   } catch (e) {
//     // Handle the exception in case of invalid input
//     amountInWords = 'Invalid Amount';
//   }

//   return Container(
//     padding: const EdgeInsets.symmetric(vertical: 8.0 , horizontal: 20),
//     alignment: Alignment.centerLeft,
//     child: Text(
//       amountInWords,
//       style: TextStyle(
//         fontSize: fontSize, // Use the passed font size
//       fontWeight: finalFontWeight, // Apply the final font weight
//         color: wordColor, // Apply the dynamic color
        
//       ),
//     ),
//   );
// }
// }
