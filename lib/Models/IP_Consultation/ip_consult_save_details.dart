

import 'package:homes/Models/IP_Billing_Models/IP_Patient_Card_Model.dart';
import 'package:homes/Models/IP_Consultation/ip_consultation_table.dart';
import 'package:homes/Models/Login_Screen_Model.dart';

List<Map<String, dynamic>> detailsOfSave(
  IpConsultModel? consultationData,
  LoginModel user,
  InpatientCardModel? searchPatientData,
  String remarks,
  String creditDueCash,
) {
  final credit = (searchPatientData?.credit != null && searchPatientData!.credit!.isNotEmpty)
      ? searchPatientData.credit!.first
      : null;

  return [
    {
      "hoenrequisition": searchPatientData?.hoenrequisition ?? 0,
      "hopaprovisionalDetails": 0, // Future change
      "hosudoctor": consultationData?.data.hosudoctor ?? 0,
      "accountdate": consultationData?.data.receiptdate ?? '', // Use string as-is
      "requisitiondate": consultationData?.data.receiptdate ?? '',
      "hosudepartment": consultationData?.data.hosudepartment ?? 0,
      "hosusubdepartment": consultationData?.data.hosusubdepartment ?? 0,
      "hosuinvestigation": consultationData?.data.hosuinvestigation ?? 0,
      "hosuot": 0, // Future change
      "hosuconcession": searchPatientData?.hosuconcession ?? 0,
      "hosuauthorisor": searchPatientData?.hosuauthorisor ?? 0,
      "investigationrate": consultationData?.data.investigationrate ?? 0,
      "noofnvestigation": consultationData?.data.noofinvestigation ?? 0,
      "concessionamount": consultationData?.data.concessionamount.toInt() ?? 0,
      "entryuserid": user.data?.userdata.suuser ?? 0,
      "remarks": remarks,
      "hopacredit": searchPatientData?.hopacredit ?? 0,
      "additionalcreditamount": 0, // Future change
      "departmentcredit": creditDueCash == 'R' ? consultationData?.data.receiptamount : 0, // Future change
      "credittype": credit?.credittype ?? '',
      "creditpackagedivision": credit?.creditpackagedivision ?? '', //=<
      "departmentpackagedivision": credit?.departmentpackagedivision ?? '',
      "resctrictionnumber": credit?.restrictiononumber ?? '',
    }
  ];
}
