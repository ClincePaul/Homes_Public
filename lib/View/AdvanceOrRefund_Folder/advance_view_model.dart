import 'package:flutter/material.dart';
import 'package:homes/Controllers/IP_Billing_Controllers/Patient_Bill_Search_Controller.dart';
import 'package:homes/Controllers/OP_Billing_Controllers/PatientBill_Search_Controller.dart';
import 'package:homes/Models/IP_Billing_Models/IP_Patient_Card_Model.dart';
import 'package:homes/Models/OP_BillScreen_Models/Patient_Bill_Card_Model.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';

class PatientViewModel {
  final PatientInfoBillingController opPatientSearchController;
  final InPatientSearchController ipPatientSearchController;

  PatientViewModel(
      this.opPatientSearchController, this.ipPatientSearchController);

  Future<PatientBillingCardModel?> searchOpPatient(
      String patientId, BuildContext context) async {
    try {
      int pid = int.tryParse(patientId) ?? 0;
      final patientList =
          await opPatientSearchController.fetchPatientInfo(pid, context);

      if (patientList.isNotEmpty) {
        return patientList.first;
      } else {
        if (context.mounted) {
          coreconst(
            context,
            'No Outpatient found',
            "No outpatient data available. Try searching with a new patient ID.",
          );
        }

        return null;
      }
    } catch (e) {
      if (context.mounted) {
        coreconst(
          context,
          'No Outpatient found',
          "No outpatient data available. Try searching with a new patient ID.",
        );
      }
      return null;
    }
  }

  Future<InpatientCardModel?> searchIPPatient(
      String patientId, BuildContext context) async {
    try {
      int pid = int.tryParse(patientId) ?? 0;
      final patientList =
          await ipPatientSearchController.fetchInPatientInfo(pid, context);

      if (patientList.isNotEmpty) {
        return patientList.first;
      } else {
        if (context.mounted) {
          coreconst(
            context,
            'No Inpatient Found',
            "No inpatient data available. Try searching with a new patient ID.",
          );
        }

        return null;
      }
    } catch (e) {
      if (context.mounted) {
        coreconst(
          context,
          'No Inpatient Found',
          "No Inpatient data available. Try searching with a new patient ID.",
        );
      }
      return null;
    }
  }



}
