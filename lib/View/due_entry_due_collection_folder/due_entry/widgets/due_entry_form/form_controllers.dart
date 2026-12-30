import 'package:flutter/material.dart';

class DueEntryFormControllers {
  final TextEditingController recNoController;
  final TextEditingController amountController;
  final TextEditingController dueController;
  final TextEditingController dateController;
  final TextEditingController typeController;
  final TextEditingController personController;
  final TextEditingController phoneController;
  final TextEditingController remarksController;
  int typeDataValue;
  final ValueNotifier<String> selectedBillType;
 final ValueNotifier<String> dueAmountInWords;

  DueEntryFormControllers({
    required this.recNoController,
    required this.amountController,
    required this.dueController,
    required this.dateController,
    required this.typeController,
    required this.personController,
    required this.phoneController,
    required this.remarksController,
    required this.typeDataValue,
    required this.selectedBillType,
    required this.dueAmountInWords,
  });

    void clearAll() {
    recNoController.clear();
    amountController.clear();
    dueController.clear();
    dateController.clear();
    typeController.clear();
    personController.clear();
    phoneController.clear();
    remarksController.clear();
    typeDataValue = 0;
     selectedBillType.value = '';
     dueAmountInWords.value = '';
  }

    void disposeAll() {
    recNoController.dispose();
    amountController.dispose();
    dueController.dispose();
    dateController.dispose();
    typeController.dispose();
    personController.dispose();
    phoneController.dispose();
    remarksController.dispose();
    selectedBillType.dispose();
    dueAmountInWords.dispose();
  }
}