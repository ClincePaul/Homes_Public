import 'package:flutter/material.dart';
import 'package:homes/Controllers/IP_Consultation/ip_consultation_table.dart';
import 'package:homes/Global_Widgets/CircularProgressindicators/Square_Shape_Bubble.dart';
import 'package:homes/utils/date_converters/Date_Converter.dart';
import 'package:homes/Global_Widgets/No_to_WordConverter.dart';
import 'package:homes/Models/IP_Billing_Models/IP_Patient_Card_Model.dart';
import 'package:homes/Models/IP_Consultation/ip_consultation_table.dart';

class IpConsultationTable extends StatefulWidget {
  final int sectiondata;
  final int finanacialyeardata;
  final int hosuconsultant;
  final InpatientCardModel searchPatientData;
  final void Function(IpConsultModel data , bool showcreditColor)? onDataReady;
  final double screenwidth;

  const IpConsultationTable({
    super.key,
    required this.sectiondata,
    required this.finanacialyeardata,
    required this.hosuconsultant,
    required this.searchPatientData,
    this.onDataReady,
    required this.screenwidth,
  });

  @override
  State<IpConsultationTable> createState() => _IpConsultationTableState();
}

class _IpConsultationTableState extends State<IpConsultationTable> {
  IpConsultModel? ipTableModelConsultDetails;
  bool isLoading = true;
  bool hasError = false;
  bool showCreditColorBasedOnInvList = false;

  @override
  void initState() {
    super.initState();
    
    fetchIpConsultationTable();         

  }

  Future<void> fetchIpConsultationTable() async {
    try {
      final result =
          await IpConsultationTableController().fetchIpConsultTableData(
        sectiondata: widget.sectiondata,
        finanacialyeardata: widget.finanacialyeardata,
        hosuconsultant: widget.hosuconsultant,
        hopaPatient: widget.searchPatientData.hopapatient ?? 0,
        hosuCredit: widget.searchPatientData.hosucredit ?? 0,
        hosuconcession: widget.searchPatientData.hosuconcession ?? 0,
        ipNo: widget.searchPatientData.inpatientno ?? 0,
      );

      setState(() {
        ipTableModelConsultDetails = result;
        isLoading = false;

               //for credit checking----------------------------------------------------------------
// Fetch the first (and only) credit, or null if credit list is empty
final Credit? credit = widget.searchPatientData.credit?.isNotEmpty == true
    ? widget.searchPatientData.credit!.first
    : null;

if (credit != null) {
  
   final isDepartmentMatch =
            credit.departmentwise == 'Y' && credit.hosudepartment == ipTableModelConsultDetails!.data.hosudepartment;
        final isInvestigationEligible =
            credit.investigationlist.contains(ipTableModelConsultDetails!.data.hosuinvestigation);
        final isGlobal = credit.departmentwise == 'N';

if(isDepartmentMatch && isInvestigationEligible){
  showCreditColorBasedOnInvList = true;
}else if(isGlobal){
    showCreditColorBasedOnInvList =true;
}else{
  showCreditColorBasedOnInvList = false;
}
}


      });

      widget.onDataReady?.call(result , showCreditColorBasedOnInvList);
    } catch (e) {
      setState(() {
        hasError = true;
        isLoading = false;
      });
    }
  }

  final headingStyle =
      const TextStyle(fontWeight: FontWeight.normal, fontSize: 11);

  TextStyle totalstyle(double fontsize, Color color) {
    return TextStyle(
      fontWeight: FontWeight.bold,
      fontSize: fontsize,
      color: color,
    );
  }

  @override
  Widget build(BuildContext context) {
    /// 🔄 Loading
    if (isLoading) {
      return const Center(child: CustomProgressIndicator());
    }

    /// ❌ Error
    if (hasError) {
      return const Center(
        child: Text(
          'Something went wrong',
          style: TextStyle(color: Colors.red),
        ),
      );
    }

    /// 📭 No data
    if (ipTableModelConsultDetails == null ||
        ipTableModelConsultDetails!.success == false) {
      return const Center(
        child: Text('No consultation details available'),
      );
    }

    /// ✅ Data available
    final data = ipTableModelConsultDetails!.data;

    final receiptAmount = data.receiptamount; //250
    final balanceAmount =
        widget.searchPatientData.credit?.isNotEmpty == true //200
            ? (widget.searchPatientData.credit!.first.balancecreditamount)
            : 0;

    final bool hasPositiveCredit = receiptAmount > 0 &&
        balanceAmount > 0 &&
        receiptAmount <= balanceAmount;

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Padding(
        padding: const EdgeInsets.only(top: 12 , left: 7),
        child: IntrinsicWidth(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                height: 30,
                color: Colors.grey.shade300,
                child: Padding(
                  padding: const EdgeInsets.only(left: 4, right: 4),
                  child: Row(
                    children: [
                      Text('Req#No : ',
                          style: totalstyle(widget.screenwidth > 600 ? 11 : 10,
                              Colors.black87)),
                      Text(
                        '${data.receiptno}',
                        style: totalstyle(
                            widget.screenwidth > 600 ? 13 : 12, Colors.black),
                      ),
                      const Spacer(),
                      Text('Date : ',
                          style: totalstyle(widget.screenwidth > 600 ? 11 : 10,
                              Colors.black87)),
                      Text(
                        formatDateToDDMMYYYY(DateTime.parse(data.receiptdate)),
                        style: totalstyle(
                            widget.screenwidth > 600 ? 13 : 12, Colors.black),
                      ),
                    ],
                  ),
                ),
              ),
              DataTable(
                headingRowColor:
                    MaterialStateProperty.all(Colors.grey.shade100),
                headingTextStyle: const TextStyle(
                  fontWeight: FontWeight.normal,
                  color: Colors.black87,
                ),
                dataTextStyle: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
                columnSpacing: 0,
                horizontalMargin: 0,
                dividerThickness: 1.2,
                border: TableBorder.all(
                  color: Colors.grey.shade400,
                  width: 1,
                ),
                headingRowHeight: 25,
                dataRowHeight: 38,
                columns: [
                  DataColumn(
                    label: Padding(
                      padding: const EdgeInsets.only(left: 4),
                      child: SizedBox(
                        width: widget.screenwidth > 600 ? 300 : 200,
                        child: Text('Facility', style: headingStyle),
                      ),
                    ),
                  ),
                  DataColumn(
                    numeric: true,
                    label: Padding(
                      padding: const EdgeInsets.only(right: 4),
                      child: SizedBox(
                        width: widget.screenwidth > 600 ? 120 : 80,
                        child: Text('Charge',
                            style: headingStyle, textAlign: TextAlign.right),
                      ),
                    ),
                  ),
                  DataColumn(
                    numeric: true,
                    label: Padding(
                      padding: const EdgeInsets.only(right: 4),
                      child: SizedBox(
                        width: widget.screenwidth > 600 ? 120 : 80,
                        child: Text('Conc',
                            style: headingStyle, textAlign: TextAlign.right),
                      ),
                    ),
                  ),
                  DataColumn(
                    numeric: true,
                    label: Padding(
                      padding: const EdgeInsets.only(right: 4),
                      child: SizedBox(
                        width: widget.screenwidth > 600 ? 120 : 80,
                        child: Text('Receipt',
                            style: headingStyle, textAlign: TextAlign.right),
                      ),
                    ),
                  ),
                ],
                rows: [
                  /// 🔹 FIRST ROW (existing)
                  DataRow(
                    cells: [
                      DataCell(Container(
                        color: (hasPositiveCredit &&
                                showCreditColorBasedOnInvList)
                            ? const Color.fromARGB(255, 4, 17, 143)
                            : Colors.white,
                        height: double.infinity,
                        alignment: Alignment.centerLeft,
                        padding: const EdgeInsets.only(left: 4, right: 1),
                        width: widget.screenwidth > 600 ? 300 : 200,
                        child: Text(data.investigationname,
                            style: totalstyle(
                              widget.screenwidth > 600 ? 12 : 10.5,
                              (hasPositiveCredit &&
                                showCreditColorBasedOnInvList) ? Colors.white : Colors.black,
                            )),
                      )),
                      DataCell(Container(
                        width: double.infinity,
                        height: double.infinity,
                        alignment: Alignment.centerRight,
                        padding: const EdgeInsets.only(right: 4),
                        child: Text(
                          data.investigationrate.round().toString(),
                          style: totalstyle(
                              widget.screenwidth > 600 ? 15 : 13, Colors.black),
                        ),
                      )),
                      DataCell(Container(
                        width: double.infinity,
                        height: double.infinity,
                        alignment: Alignment.centerRight,
                        padding: const EdgeInsets.only(right: 4),
                        color: data.concessionamount > 0
                            ? const Color.fromARGB(255, 5, 133, 9)
                            : null,
                        child: Text(data.concessionamount.round().toString(),
                            style: totalstyle(
                              widget.screenwidth > 600 ? 15 : 13,
                              data.concessionamount > 0
                                  ? Colors.white
                                  : Colors.black,
                            )),
                      )),
                      DataCell(Container(
                        width: double.infinity,
                        height: double.infinity,
                        alignment: Alignment.centerRight,
                        padding: const EdgeInsets.only(right: 4),
                        child: Text(data.receiptamount.round().toString(),
                            style: totalstyle(
                                widget.screenwidth > 600 ? 15 : 13,
                                Colors.black)),
                      )),
                    ],
                  ),

                  DataRow(
                    cells: [
                      DataCell(Container()),
                      DataCell(Container()),
                      DataCell(Container()),
                      DataCell(Container()),
                    ],
                  ),

                  /// 🔹 SECOND ROW (TOTAL / WORDS)
                  DataRow(
                    cells: [
                      DataCell(Container(
                        color: Colors.grey.shade200,
                        height: double.infinity,
                        alignment: Alignment.centerLeft,
                        padding: const EdgeInsets.only(left: 4),
                        width: widget.screenwidth > 600 ? 300 : 200,
                        child: Text(
                          data.receiptamount.round() == 0
                              ? 'Free Receipt'
                              : convertToWords(data.receiptamount.round()),
                          style: totalstyle(
                              widget.screenwidth > 600 ? 11 : 10, Colors.black),
                        ),
                      )),
                      DataCell(Container(
                        color: Colors.grey.shade200,
                        alignment: Alignment.centerRight,
                        padding: const EdgeInsets.only(right: 4),
                        child: Text(
                          data.investigationrate.round().toString(),
                          style: totalstyle(
                              16,
                              (hasPositiveCredit &&
                                    showCreditColorBasedOnInvList)
                                  ? const Color.fromARGB(255, 4, 17, 143)
                                  : Colors.black),
                        ),
                      )),
                      DataCell(Container(
                        color: Colors.grey.shade200,
                        alignment: Alignment.centerRight,
                        padding: const EdgeInsets.only(right: 4),
                        child: Text(
                          data.concessionamount.round().toString(),
                          style: totalstyle(
                              16,
                              (hasPositiveCredit &&
                                      showCreditColorBasedOnInvList)
                                  ? const Color.fromARGB(255, 4, 17, 143)
                                  : Colors.black),
                        ),
                      )),
                      DataCell(Container(
                        color: Colors.grey.shade200,
                        alignment: Alignment.centerRight,
                        padding: const EdgeInsets.only(right: 4),
                        child: Text(
                          data.receiptamount.round().toString(),
                          style: totalstyle(
                              16,
                              (hasPositiveCredit &&
                                      showCreditColorBasedOnInvList)
                                  ? const Color.fromARGB(255, 4, 17, 143)
                                  : Colors.black),
                        ),
                      )),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

 
}
