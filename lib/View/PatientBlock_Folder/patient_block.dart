import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/Appbars/CommonAppbar.dart';
import 'package:homes/Global_Widgets/Cards/Patient_Card/Patient_BookingCard.dart';
import 'package:homes/Global_Widgets/Buttons/floating_action_button/Common_Floatingactionbutton.dart';
import 'package:homes/Global_Widgets/Custom_Footers/Custom_Footer.dart';
import 'package:homes/Global_Widgets/keyboard_Listeners/escape_listener.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/View/PatientBlock_Folder/block_Patient_View.dart';
import 'package:homes/View/PatientBlock_Folder/block_history.dart';
import 'package:homes/View/PatientBlock_Folder/release_Patient_View.dart';
import 'package:homes/constants/footer_codes.dart';

class PatientBlockScreen extends StatefulWidget {
  final LoginModel user;
  final PatientCard patient;
  final bool showblockscreen;
  final bool showunblockscreen; 
  const PatientBlockScreen(
      {super.key,
      required this.user,
      required this.patient,
      required this.showblockscreen,
      required this.showunblockscreen});

  @override
  State<PatientBlockScreen> createState() => _PatientBlockScreenState();
}

class _PatientBlockScreenState extends State<PatientBlockScreen>
    with SingleTickerProviderStateMixin {
  // late TabController _blocktabController;
  int initalindexofblocktab = 0;
  bool showBlockScreen = true;
  bool showBlockRelease = true;

  // final List<Tab> tabs = [];
  // final List<Widget> tabViews = [];
  List<realavailableoptiondetails> availableRights = [];
  final GlobalKey<BlockPatientViewState> blockPatientkey = GlobalKey();
  final GlobalKey<ReleaseBlockViewState> unBlockPatient = GlobalKey();

  @override
  void initState() {
    super.initState();
    for (var option in widget.user.data?.optionsavailables ?? []) {
      if (option.type == ScreenCodes.patientBlock) {
        for (var detail in option.availableoptionss ?? []) {
          if (widget.showblockscreen &&
              !widget.showunblockscreen &&
              detail.type == 51171) {
            availableRights.addAll(detail.availableoptiondetails ?? []);
          } else if (widget.showunblockscreen &&
              !widget.showblockscreen &&
              detail.type == 51172) {
            availableRights.addAll(detail.availableoptiondetails ?? []);
          }
        }
      }
    }
  }

  @override
  void dispose() {
    //_blocktabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;
         _performbackaction();
      },
      child: Scaffold(
        appBar: CommonAppbar(
          user: widget.user,
          name: widget.user.data?.userdata.username ?? '',
          dept: widget.user.data?.userdata.department ?? '',
          showActions: true,
          showbaseButton: true,
          optionCode:ScreenCodes.patientBlock ,
          baseFunction: () {
            _performbackaction();
          },
        ),
        body: SafeArea(
            child: Padding(
          padding:
              const EdgeInsets.only(left: 8, right: 8, top: 10, bottom: 10),
          child: Column(
            children: [
              PatientCard(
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
                lastvisistconsultantname:
                    widget.patient.lastvisistconsultantname,
                lastvisiteddate: widget.patient.lastvisiteddate,
                mlcstatus: widget.patient.mlcstatus,
                patienttype: widget.patient.patienttype,
                phone: widget.patient.phone,
                mlcstatuscolor: widget.patient.mlcstatuscolor,
                postoffice: widget.patient.postoffice,
                showedgecoloronrightside:
                    widget.patient.showedgecoloronrightside,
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
              const SizedBox(
                height: 12,
              ),
              if (widget.showblockscreen == true &&
                  widget.showunblockscreen == false)
                BlockPatientView(
                  key: blockPatientkey,
                  user: widget.user,
                  patient: widget.patient,
                ),
              if (widget.showunblockscreen == true &&
                  widget.showblockscreen == false)
                ReleaseBlockView(
                  key: unBlockPatient,
                  patient: widget.patient,
                  user: widget.user,
                )
            ],
          ),
        )),
        bottomNavigationBar: CustomFooter(
          currentType: "${ScreenCodes.patientBlock}",
          availableRights: availableRights,
          availableOptions: const [],
          user: widget.user,
          showRights: true,
          onAvailableRightSelected: _handleAvailableRightAction,
        ),
        floatingActionButton: commonFloatingActionButton(
          context: context,
          height: 38,
          width: 80,
          herotag: 'Bed_search',
          topicon: Icons.folder,
          topiconsize: 24,
          SizedBoxheight_between_topicon_and_text: 1,
          buttonname: 'Block History',
          buttonTextFontSize: 12,
          onPressed: () {
            Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => BlockHistory(
                          user: widget.user,
                          hopapatient: widget.patient.hopapatint,
                          patient: widget.patient,
                        )));
          },
        ),
      ),
    );
  }

  void _handleAvailableRightAction(
      String selectedRight, String rightstype, BuildContext context) {
    // Based on the rightstype, perform actions
    switch (rightstype) {
      case "1":
        performSaveAction();
        break;
      default:
        break;
    }
  }

  void performSaveAction() {
    if (widget.showblockscreen && !widget.showunblockscreen) {
      blockPatientkey.currentState?.saveBlockPatientData();
    }
    if (widget.showunblockscreen && !widget.showblockscreen) {
      unBlockPatient.currentState?.saveUnBlockPatientData();
    }
  }

  void _performbackaction() {
    if (widget.showblockscreen && !widget.showunblockscreen) {
      blockPatientkey.currentState?.performBlockbackaction();
    }
    if (widget.showunblockscreen && !widget.showblockscreen) {
      unBlockPatient.currentState?.performUnBlockbackaction();
    }
  }
}
