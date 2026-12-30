
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Models/IP_Billing_Models/IP_Patient_Card_Model.dart';
import 'package:homes/Models/IP_Billing_Models/Ip_SelectedItem.dart';
import 'package:homes/Models/IP_Billing_Models/ip_maintable_model.dart';

class IpPatientBillingPreviewController {
 
  int parseAmount(String amount) => int.tryParse(amount) ?? 0;

  /// Generate preview data for the bill
  Future<Map<String, dynamic>> generatePreviewData(
      IpMainTableModel ipScreenmodel,
      double concessionAmount,
      InpatientCardModel patient,
      List<IPSelectedItem> billitems,
      String creditDueCash,
      int finanacialyeardata,
      int sectiondata,

      ) async {
    // Prepare data for preview
    final previewData = {
      "option": "floutpatient1",
      "data": {
        "patientno": "${patient.patientno}",
        "patientname": patient.patientname.toString(),
        "housename": patient.housename.toString(),
        "age": patient.ageyear,
        "sex": patient.sex.toString(),
        "mobileno": patient.mobileno.toString(),
        "hosudoctor": patient.hosudoctor,
        "hosuconcession": patient.hosuconcession,
        "hosuauthorisor": patient.hosuauthorisor,
        "creditduecash":creditDueCash,
        "transactionno":  0,
        "totalamount":ipScreenmodel.ipreceiptamount,
        "receiptamount": ipScreenmodel.iptotalamount,
        "concessionamount": concessionAmount,
        "investigationprocedure": patient.investigationprocedure.toString(),
        "hosuhospital":sectiondata,
        "hosufinancialyear": finanacialyeardata,
        "entryuserid": patient.entryuserid,
        "agemonth": patient.agemonth,
        "ageday": patient.ageday,
        "permanentconcession": patient.permanentconcession.toString(),
        "concession_fromdate": patient.concessionfromdate!.toIso8601String(),
        "concession_todate": patient.concessiontodate!.toIso8601String(),
        "concessionnature": patient.concessionnature.toString(),
        "hopaconcession": patient.hopaconcession,
        "hopacredit": patient.hopacredit,
       // "concession_departmentwise": patient.concessionDepartmentWise.toString(),
//     "packageactivated": patient.packageActivated.toString(),
        "hopapatient": patient.concession?[0].hopapatient ?? 0,
        "detail": billitems
      }
    };
 
     debugLog('IP billing Bill preview datas ====  $billitems');

    return previewData;
  }
}
