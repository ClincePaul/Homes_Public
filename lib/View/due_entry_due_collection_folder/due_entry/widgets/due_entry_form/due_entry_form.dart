import 'package:flutter/material.dart';
import 'package:homes/Models/Due_Models/Due_Search_Model.dart';
import 'package:homes/View/due_entry_due_collection_folder/due_entry/widgets/due_entry_form/form_controllers.dart';
import 'package:homes/View/due_entry_due_collection_folder/due_entry/widgets/due_entry_form/left_section/form_left_section.dart';
import 'package:homes/View/due_entry_due_collection_folder/due_entry/widgets/due_entry_form/right_section/form_right_section.dart';

class DueEntryForm extends StatefulWidget {
  final double screenWidth;
  final DueEntryFormControllers controllers;
  final PatientDetail? patientSearchedDetails;
  const DueEntryForm({super.key, required this.screenWidth , required this.controllers , required this.patientSearchedDetails});

  @override
  State<DueEntryForm> createState() => _DueEntryFormState();
}

class _DueEntryFormState extends State<DueEntryForm> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 6, left: 6, bottom: 8, top: 2),
      child: Container(
          width: double.infinity,
          decoration: BoxDecoration(
              border: Border.all(width: 1, color: Colors.blueGrey.shade200)),
          child: widget.screenWidth > 600
              ? Row(
                  children: [
                    FormLeftSection(
                      screenwidth:widget.screenWidth,
                      controllers:widget.controllers,
                    ),
                    Expanded(
                      child: FormRightSection(
                        controllers: widget.controllers,
                        patientSearchedDetails:widget.patientSearchedDetails,
                      ),
                    ),
                  ],
                )
              : Column(
                  children: [
                    FormLeftSection(
                      screenwidth:widget.screenWidth,
                      controllers: widget.controllers,
                    ),
                   FormRightSection(
                    controllers: widget.controllers,
                    patientSearchedDetails:widget.patientSearchedDetails,
                   )],
                )),
    );
  }
}
