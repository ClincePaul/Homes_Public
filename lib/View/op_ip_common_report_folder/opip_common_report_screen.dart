import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/Appbars/CommonAppbar.dart';
import 'package:homes/Global_Widgets/Buttons/floating_action_button/Common_Floatingactionbutton.dart';
import 'package:homes/Global_Widgets/Cards/Patient_Card/Patient_BookingCard.dart';
import 'package:homes/Global_Widgets/Screen_header.dart';
import 'package:homes/Global_Widgets/keyboard_Listeners/escape_listener.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:homes/View/op_ip_common_report_folder/opip_common_report_tabview.dart';
import 'package:homes/constants/footer_codes.dart';
import 'package:flutter_material_design_icons/flutter_material_design_icons.dart';
import 'package:provider/provider.dart';

class OpipCommonReportScreen extends StatefulWidget {
  final LoginModel user;
  final PatientCard patient;
  const OpipCommonReportScreen({
    super.key,
    required this.user,
    required this.patient,
  });

  @override
  State<OpipCommonReportScreen> createState() => _OpipCommonReportScreenState();
}

class _OpipCommonReportScreenState extends State<OpipCommonReportScreen> {
  final ScrollController _scrollController = ScrollController(
    keepScrollOffset: false,
  );
  bool _isHeaderHidden = false;

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final patientDetails = widget.patient;
    return EscBackHandler(
      child: Scaffold(
        appBar: CommonAppbar(
          user: widget.user,
          name: widget.user.data?.userdata.username ?? '',
          dept: widget.user.data?.userdata.department ?? '',
          showActions: true,
          showbaseButton: true,
          optionCode:ScreenCodes.opBilling,
          baseFunction: () {
            _performbackaction();
          },
        ),
        body: SafeArea(
          child: Stack(
            children: [
              CustomScrollView(
                controller: _scrollController,
                physics: const NeverScrollableScrollPhysics(),
                slivers: [
                  SliverToBoxAdapter(
                    child: Column(
                      children: [
                        ScreenHeader(
                          screenname: 'OP-Report',
                          icon: MdiIcons.fileChart,
                          iconSize: 16,
                        ),
                        Padding(
                          padding: const EdgeInsets.all(6),
                          child: PatientCard(
                            clearDataBeforeNavigatingtoBlock: () {},
                            //   showendactionpane: ( (patientDetails.showCreditIndicator ?? false)),
                            // showedgecoloronrightside: (
                            //     (patientDetails.showCreditIndicator ?? false)),
                            showendactionpane: false,
                            showedgecoloronrightside: false,
                            showblockscreen: false,
                            showunblockscreen: false,
                            showPatientBlockScreen: false,
                            showReportOption: false,
                            whichScreen: patientDetails.whichScreen,
                            goToBookingNotPatientInfo: false,
                            consultationcancellation: false,
                            bookdoctorfromanotherscreen: true,
                            showleftsideedgecolor: true,
                            forbedscreensize: false,
                            showCreditIndicator:
                                patientDetails.showCreditIndicator,
                            showstartaction: true,
                            admissionData: patientDetails.admissionData,
                            jsonData: patientDetails.jsonData,
                            bookingData: patientDetails.bookingData,
                            showpatintinfo: patientDetails.showpatintinfo,
                            patienttype: patientDetails.patienttype,
                            ippatientbill: patientDetails.ippatientbill,
                            patientbill: patientDetails.patientbill,
                            showpatienteditdetails: false,
                            image: patientDetails.image,
                            user: widget.user,
                            showrighticon: false,
                            name: patientDetails.name ?? '',
                            enablebookingfrombottomsheet: false,
                            age: patientDetails.age,
                            discardstatus: patientDetails.discardstatus ?? '',
                            // sex: _searchPatientData![0].sex ?? 'Not Provided',
                            sex: patientDetails.sex?.toLowerCase() == 'm'
                                ? 'Male'
                                : patientDetails.sex?.toLowerCase() == 'f'
                                    ? 'Female'
                                    : '',
                            phone: patientDetails.phone,
                            patientId: patientDetails.patientId.toString(),
                            hopapatint: patientDetails.hopapatint,
                            houseName: patientDetails.houseName ?? '',
                            userId: patientDetails.userId ?? 0,
                            postoffice: patientDetails.postoffice ?? '',
                            showBillingIndicator:
                                false, // patientDetails.showBillingIndicator, //enable this for show previous billing
                            lastvisiteddate: patientDetails.lastvisiteddate,
                            lastvisistconsultantname:
                                patientDetails.lastvisistconsultantname ?? '',
                            concession: patientDetails.concession ?? '',
                            credit: patientDetails.credit ?? '',
                            creditcolor: patientDetails.creditcolor ?? '',
                            concessioncolor: patientDetails.concessioncolor ?? '',
                            admittedstatus: patientDetails.admittedstatus ?? 0,
                            admittedstatuscolor:
                                patientDetails.admittedstatuscolor ?? '',
                            inpatientno: patientDetails.inpatientno ?? 0,
                            mlcstatus: patientDetails.mlcstatus ?? 0,
                            mlcstatuscolor: patientDetails.mlcstatuscolor ?? '',
                            bednumber: patientDetails.bednumber ?? '',
                            wardnumber: patientDetails.wardnumber ?? '',
                            admittedate: patientDetails.admittedate,
                            admittedconsultant: patientDetails.admittedconsultant,
                            hopapatientblocking:
                                patientDetails.hopapatientblocking,
                            patientBlockDetails:
                                patientDetails.patientBlockDetails,
                          ),
                        ),
                        const SizedBox(height: 10),
                      ],
                    ),
                  ),
                  SliverFillRemaining(
                    child: OpipCommonReportTabview(
                      patient: patientDetails,
                      tabCode: 'A',
                      user: widget.user,
                    ),
                  ),
                ],
              ),
              Positioned(
                right: 20,
                bottom: 20,
                child: commonFloatingActionButton(
                 padding: 3,
                  context: context,
                  height: 40,
                  width: 75,
                  SizedBoxheight_between_topicon_and_text: 0,
                  herotag: 'Scroll_btn',
                  buttoncolor: Provider.of<ColorNotifier>(context).selectedColor,
                  buttonname: _isHeaderHidden ? 'Scroll Up' : 'Scroll Down',
                  topicon: _isHeaderHidden
                      ? Icons.keyboard_arrow_up
                      : Icons.keyboard_arrow_down,
                  topiconsize: 20,
                  buttonTextFontSize: 12,
                  onPressed: () {
                    if (_isHeaderHidden) {
                      _scrollController.animateTo(
                        0,
                        duration: const Duration(milliseconds: 500),
                        curve: Curves.easeInOut,
                      );
                    } else {
                      _scrollController.animateTo(
                        300,
                        duration: const Duration(milliseconds: 500),
                        curve: Curves.easeInOut,
                      );
                    }
      
                    setState(() {
                      _isHeaderHidden = !_isHeaderHidden;
                    });
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _performbackaction() {
    Navigator.pop(context);
  }
}
