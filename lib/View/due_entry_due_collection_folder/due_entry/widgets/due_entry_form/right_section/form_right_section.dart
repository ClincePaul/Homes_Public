import 'package:flutter/material.dart';
import 'package:homes/Models/Due_Models/Due_Search_Model.dart';
import 'package:homes/View/due_entry_due_collection_folder/due_entry/widgets/due_entry_form/form_controllers.dart';
import 'package:homes/View/due_entry_due_collection_folder/due_entry/widgets/due_entry_form/right_section/pay_by_details.dart';
import 'package:homes/View/due_entry_due_collection_folder/due_entry/widgets/due_entry_form/right_section/receipt_details.dart';

class FormRightSection extends StatelessWidget {
  final DueEntryFormControllers controllers;
  final PatientDetail? patientSearchedDetails;
  const FormRightSection({super.key , required this.controllers , required this.patientSearchedDetails});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 285,
      child: Column(
        children: [
          Padding(
            padding:
                const EdgeInsets.only(left: 6, right: 6, top: 8, bottom: 5),
            child: Container(
              height: 83,
              decoration: BoxDecoration(
                  border: Border.all(width: 1, color: Colors.black26)),
              child: ReceiptDetails(
                controllers: controllers,
                patientSearchedDetails: patientSearchedDetails,
              ),
            ),
          ),
         
          Padding(
            padding:
                const EdgeInsets.only(left: 6, right: 6, top: 12, bottom: 5),
            child: Container(
              height: 170,
              decoration: BoxDecoration(
                  border: Border.all(width: 1, color: Colors.black26)),
              child: PayByDetails(
                controllers: controllers,
              ),
            ),
          )
        ],
      ),
    );
  }
}
