import 'package:flutter/material.dart';
import 'package:homes/Controllers/Block_Controllers/Block_History/block_history_controller.dart';
import 'package:homes/Global_Widgets/Appbars/CommonAppbar.dart';
import 'package:homes/Global_Widgets/Cards/Patient_Card/Patient_BookingCard.dart';
import 'package:homes/Global_Widgets/CircularProgressindicators/Square_Shape_Bubble.dart';
import 'package:homes/Global_Widgets/Screen_header.dart';
import 'package:homes/Global_Widgets/keyboard_Listeners/escape_listener.dart';
import 'package:homes/Models/Block_Models/block_history_model.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/constants/assets_image_constants.dart';
class BlockHistory extends StatefulWidget {
  final LoginModel user;
  final int hopapatient;
  final PatientCard patient;

  const BlockHistory({
    super.key,
    required this.user,
    required this.hopapatient,
    required this.patient,
  });

  @override
  State<BlockHistory> createState() => _BlockHistoryState();
}

class _BlockHistoryState extends State<BlockHistory> {
  final BlockHistoryController _controller = BlockHistoryController();

  BlockHistoryModel? blockHistory;
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    _loadBlockHistory();
  }

  Future<void> _loadBlockHistory() async {
    setState(() => isLoading = true);

    final result = await _controller.fetchBlockHistory(
      context,
      widget.hopapatient,
    );

    if (!mounted) return;

    setState(() {
      blockHistory = result;
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return EscBackHandler(
      child: Scaffold(
        appBar: CommonAppbar(
          user: widget.user,
          name: widget.user.data?.userdata.username ?? '',
          dept: widget.user.data?.userdata.department ?? '',
          showActions: true,
          showbaseButton: true,
          baseFunction: _performBackAction,
        ),
        body: WillPopScope(
          onWillPop: () async {
            _performBackAction();
            return false;
          },
          child: _buildBody(),
        ),
      ),
    );
  }

  Widget _buildBody() {
    if (isLoading) {
      return const Center(child: CustomProgressIndicator());
    }

    if (blockHistory == null || blockHistory!.data.allDoctorList.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 30),
            Image.asset(
              CommonImages.nomessagefound,
              height: 120,
              width: 180,
            ),
            const Text(
              'No block history available',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      );
    }

    return Column(
      children: [
        const ScreenHeader(
          screenname: 'Block History',
          icon:Icons.folder,
          iconSize: 18,
        ),
       
          Padding(
            padding: const EdgeInsets.only(left: 8,right: 8,top: 10,bottom: 10),
            child: PatientCard(
               borderColor: Colors.blueGrey.shade200,
                showendactionpane: false,
                showblockscreen: false,
                showunblockscreen: false,
                showPatientBlockScreen: false,
                user: widget.user,
                hopapatint: widget.patient.hopapatint,
                showstartaction: widget.patient.showstartaction,
                showpatienteditdetails: widget.patient.showpatienteditdetails,
                forbedscreensize: false,
                showpatintinfo: widget.patient.showpatintinfo,
                bookdoctorfromanotherscreen: false,
                showleftsideedgecolor: widget.patient.showleftsideedgecolor,
                enablebookingfrombottomsheet:
                    widget.patient.enablebookingfrombottomsheet,
                consultationcancellation: false,
                goToBookingNotPatientInfo: false,
                whichScreen: '',
                name: widget.patient.name,
                age: widget.patient.age,
                sex: widget.patient.sex,
                admissionData: widget.patient.admissionData,
                admittedate: widget.patient.admittedate,
                admittedconsultant: widget.patient.admittedconsultant,
                admittedstatus: widget.patient.admittedstatus,
                admittedstatuscolor: widget.patient.admittedstatuscolor,
                bednumber: widget.patient.bednumber,
                ward: widget.patient.ward,
                wardnumber: widget.patient.wardnumber,
                bookingData: widget.patient.bookingData,
                concession: widget.patient.concession,
                concessioncolor: widget.patient.concessioncolor,
                credit: widget.patient.credit,
                discardstatus: widget.patient.discardstatus,
                creditcolor: widget.patient.creditcolor,
                hosuconsultant: widget.patient.hosuconsultant,
                doctorname: widget.patient.doctorname,
                dateOfAdmission: widget.patient.dateOfAdmission,
                houseName: widget.patient.houseName,
                image: widget.patient.image,
                inpatientno: widget.patient.inpatientno,
                jsonData: widget.patient.jsonData,
                ippatientbill: widget.patient.ippatientbill,
                lastvisistconsultantname: widget.patient.lastvisistconsultantname,
                lastvisiteddate: widget.patient.lastvisiteddate,
                mlcstatus: widget.patient.mlcstatus,
                patienttype: widget.patient.patienttype,
                phone: widget.patient.phone,
                mlcstatuscolor: widget.patient.mlcstatuscolor,
                postoffice: widget.patient.postoffice,
                showedgecoloronrightside: widget.patient.showedgecoloronrightside,
                location: widget.patient.location,
                tokenstatus: widget.patient.tokenstatus,
                showBillingIndicator: false,
                showCreditIndicator: true,
                showpatientdetails: false,
                patientId: widget.patient.patientId,
                consultationname: widget.patient.consultationname,
                consultationcolor: widget.patient.consultationname,
                userId: widget.patient.userId,
                patientbill: widget.patient.patientbill,
                hopapatientblocking: widget.patient.hopapatientblocking,
                patientBlockDetails: widget.patient.patientBlockDetails,
              ),
          ),
            
        const SizedBox(height: 10,),
        
      
        Expanded(child: _buildBlockHistoryTable()),
      ],
    );
  }

  // ======================= TABLE =======================

  Widget _buildBlockHistoryTable() {
    final list = blockHistory!.data.allDoctorList;

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            // HEADER
            Table(
              border: TableBorder.all(color: Colors.grey),
              columnWidths: _columnWidths(),
              children: [_tableHeaderRow()],
            ),
            // BODY
            Expanded(
              child: SingleChildScrollView(
                child: Table(
                  border: TableBorder.all(color: Colors.grey),
                  columnWidths: _columnWidths(),
                  children: List.generate(
                    list.length,
                    (index) => _tableDataRow(list[index], index),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Map<int, TableColumnWidth> _columnWidths() {
    return const {
      0: FixedColumnWidth(50),
      1: FixedColumnWidth(95),
      2: FixedColumnWidth(70),
      3: FixedColumnWidth(145),
      4: FixedColumnWidth(185),
      5: FixedColumnWidth(150),
      6: FixedColumnWidth(145),
      7: FixedColumnWidth(185),
      8: FixedColumnWidth(150),
      9: FixedColumnWidth(145),
    };
  }

  TableRow _tableHeaderRow() {
    return const TableRow(
      decoration: BoxDecoration(color: Color.fromARGB(255, 243, 243, 242)),
      children: [
         _HeaderCell('Sl. No', textAlign: TextAlign.right),
         _HeaderCell('Block Category', textAlign: TextAlign.left),
         _HeaderCell('Block Type', textAlign: TextAlign.left),
         _HeaderCell('Block Upto', textAlign: TextAlign.center),
         _HeaderCell('Block Reason', textAlign: TextAlign.left),
         _HeaderCell('Blocked User', textAlign: TextAlign.left),
         _HeaderCell('Blocked Date', textAlign: TextAlign.center),
        _HeaderCell('Unblock Reason', textAlign: TextAlign.left),
        _HeaderCell('Unblock User', textAlign: TextAlign.left,),
        _HeaderCell('Unblock Date', textAlign: TextAlign.center),
      ],
    );
  }

  TableRow _tableDataRow(BlockHistoryItem item, int index) {
    return TableRow(
      children: [
        _DataCell('${index + 1}', textAlign: TextAlign.right),
        _DataCell(item.hosuBlockingNature.toString(), textAlign: TextAlign.left),
        _DataCell(item.blockType, textAlign: TextAlign.left),
        _DataCell(item.blockUpto ?? '-', textAlign: TextAlign.center),
        _DataCell(item.blockReason, textAlign: TextAlign.left),
        _DataCell(item.blockedUserName, textAlign: TextAlign.left),
        _DataCell(item.blockEntryDate, textAlign: TextAlign.center),
        _DataCell(item.unblockReason ?? '-', textAlign: TextAlign.left, bgColor: Colors.yellow[100]),
        _DataCell(item.unblockedUserName ?? '-', textAlign: TextAlign.left, bgColor: Colors.yellow[100]),
        _DataCell(item.unblockEntryDate ?? '-', textAlign: TextAlign.center, bgColor: Colors.yellow[100]),
      ],
    );
  }

  void _performBackAction() {
    Navigator.pop(context);
  }
}

// ======================= CELL WIDGETS =======================

class _HeaderCell extends StatelessWidget {
  final String text;
  final TextAlign textAlign;
  final Color? bgColor;
  const _HeaderCell(this.text, {this.textAlign = TextAlign.left, this.bgColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: bgColor,
      padding: const EdgeInsets.all(4),
      child: Text(
        text,
        textAlign: textAlign,
        style: const TextStyle(
          fontWeight: FontWeight.w500,
          fontSize: 11,
        ),
      ),
    );
  }
}

class _DataCell extends StatelessWidget {
  final String text;
  final TextAlign textAlign;
  final Color? bgColor;
  const _DataCell(this.text, {this.textAlign = TextAlign.left, this.bgColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: bgColor,
      padding: const EdgeInsets.only(left: 8, right: 8, top: 14, bottom: 14),
      child: Text(
        text,
        textAlign: textAlign,
        style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
      ),
    );
  }
}
