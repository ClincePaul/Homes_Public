import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:homes/Global_Widgets/Appbars/CommonAppbar.dart';
import 'package:homes/Global_Widgets/Boxshadow_Container.dart';
import 'package:homes/Global_Widgets/Custom_Footers/Navigation_functions.dart';
import 'package:homes/Global_Widgets/IP_Billing_States/IP_Bill_State.dart';
import 'package:homes/Global_Widgets/Cards/Patient_Card/Patient_BookingCard.dart';
import 'package:homes/Global_Widgets/keyboard_Listeners/escape_listener.dart';
import 'package:homes/Models/IP_Billing_Models/IP_Patient_Card_Model.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:homes/View/IP-Consultation_Folder/ip_consultation_screen.dart';
import 'package:homes/View/IPBilling_Folder/IP_Billing_Screen.dart';
import 'package:homes/View/IPBilling_Folder/Previous_Bill_Files/Custom_tab_Content.dart';
import 'package:homes/View/Phone_Booking_folder/phone_booking_screen.dart';
import 'package:homes/View/appointment_folder/Booking_Screen.dart';
import 'package:homes/constants/footer_codes.dart';
import 'package:flutter_material_design_icons/flutter_material_design_icons.dart';
import 'package:provider/provider.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';

class IPPreviousBillingPage extends StatefulWidget {
  final InpatientCardModel patient;
  final LoginModel user;
  final List<realavailableoptiondetails>? availableRights;
  final String initialTabName; // ✅ added
  final String whichscreen;
  final int? footerPassingCode;

  const IPPreviousBillingPage({
    super.key,
    required this.patient,
    required this.user,
    this.availableRights,
    this.initialTabName = 'Appointment', // ✅ default
    required this.whichscreen,
    this.footerPassingCode,
  });

  @override
  State<IPPreviousBillingPage> createState() => _IPPreviousBillingPageState();
}

class _IPPreviousBillingPageState extends State<IPPreviousBillingPage>
    with SingleTickerProviderStateMixin {

  late InpatientCardModel _patient;
  late TabController _tabController;
  late String _selectedTabName;

  final List<String> _tabNames = const [
    'Registration',
    'Appointment',
    'Outpatient',
    'Requisition',
    'IP Consultation',
    'Advance',
    'Refund',
    'Due',
    'Pharmacy',
    'Receipt',
    'Payment',
    'Consolidation',
  ];

  bool showpatienthistory = false;
  bool showpatientinfo = false;
  bool enablebooking = false;
  bool showconsultationcancellation = false;
  bool showblockscreen = false;
  bool showunblockscreen = false;

  @override
  void initState() {
    super.initState();

    _patient = widget.patient;

    int initialIndex = _tabNames.indexOf(widget.initialTabName);
    if (initialIndex == -1) initialIndex = 1;

    _selectedTabName = _tabNames[initialIndex];

    _tabController = TabController(
      length: _tabNames.length,
      vsync: this,
      initialIndex: initialIndex,
    );

    final result = updateAvailableRightsCommon(
      widget.footerPassingCode ?? ScreenCodes.requisition,
      widget.user,
      bookingscreenavailable: enablebooking,
      patienthistoryavailable: showpatienthistory,
      patientinfoavailable: showpatientinfo,
      showconsultationcancellation: showconsultationcancellation,
      showBlockScreen: showblockscreen,
      showUnBlockScreen: showunblockscreen,
    );

    enablebooking = result.bookingscreenavailable ?? false;
    showpatienthistory = result.patienthistoryavailable ?? false;
    showpatientinfo = result.patientinfoavailable ?? false;
    showconsultationcancellation =
        result.showconsultationcancellation ?? false;
    showblockscreen = result.showBlockScreen ?? false;
    showunblockscreen = result.showUnBlockScreen ?? false;
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void navigateToTargetScreen({required BuildContext context}) {
    Navigator.pushReplacement(
      context,    //IpBilling
      MaterialPageRoute(
        builder: (context) => (widget.whichscreen == 'Booking_Screen')
            ? PatientBookingScreen(
                user: widget.user,
                availableRights: widget.availableRights ?? [],
                patientNo: _patient.patientno.toString(),
              )
            : (widget.whichscreen == 'Phone_Booking') ?
            PhoneBookingScreen(
                user: widget.user,
                availableRights: widget.availableRights ?? [],
                patientNo: _patient.patientno.toString(),
              ):
              (widget.whichscreen == 'IpConsultation') ?
            IpConsultationScreen(
                user: widget.user,
                availableRights: widget.availableRights ?? [],
                patientID: _patient.patientno.toString(),
              ):
            
            ChangeNotifierProvider<IPBillingState>(
                create: (_) => IPBillingState(),
                child: IpbillingScreen(user: widget.user , patientId: _patient.patientno.toString(),),
              ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;

    return EscBackHandler(
      onBackPressed: () {
        navigateToTargetScreen(context: context);
      },
      child: Scaffold(
        appBar: CommonAppbar(
          user: widget.user,
          name: widget.user.data?.userdata.username ?? '',
          dept: widget.user.data?.userdata.department ?? '',
          showActions: true,
          showbaseButton: true,
          baseFunction: () => navigateToTargetScreen(context: context),
        ),
        body: WillPopScope(
          onWillPop: () async {
            navigateToTargetScreen(context: context);
            return false;
          },
          child: Column(
            children: [
              const SizedBox(height: 3),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: PatientCard(
                  showendactionpane: (showblockscreen || showunblockscreen),
                  showedgecoloronrightside:
                      (showblockscreen || showunblockscreen),
                  showblockscreen: showblockscreen,
                  showunblockscreen: showunblockscreen,
                  showPatientBlockScreen:
                      (showblockscreen || showunblockscreen),
                  whichScreen: 'Ip_PreviousBills',
                  goToBookingNotPatientInfo: false,
                  consultationcancellation: showconsultationcancellation,
                  enablebookingfrombottomsheet: enablebooking,
                  showstartaction: true,
                  showpatienteditdetails: false,
                  showleftsideedgecolor: true,
                  forbedscreensize: false,
                  showpatintinfo: showpatientinfo,
                  showCreditIndicator: showpatienthistory,
                  showrighticon: false,
                  patienttype: 'IP',
                  jsonData: _patient.consultationdetails,
                  admissionData: _patient.admissiondetails,
                  bookingData: _patient.bookingdetails,
                  bookdoctorfromanotherscreen: true,
                  lastvisiteddate: _patient.lastvisitdate ?? '',
                  user: widget.user,
                  ippatientbill: _patient,
                  name: _patient.patientname ?? '',
                  postoffice: _patient.postoffice ?? '',
                  age: _patient.age.toString(),
                  hopapatint: _patient.hopapatient ?? 0,
                  sex: _patient.sex == 'M' ? 'Male' : 'Female',
                  phone: _patient.mobileno ?? '',
                  image: _patient.image ?? '',
                  patientId: _patient.patientno.toString(),
                  houseName: _patient.housename ?? '',
                  userId: _patient.patientno ?? 0,
                  showBillingIndicator: false,
                  lastvisistconsultantname:
                      _patient.lastvisistconsultantname ?? '',
                  concession: _patient.concessioncompany ?? '',
                  credit: _patient.creditcompany ?? '',
                  creditcolor: _patient.creditcolor ?? '',
                  concessioncolor: _patient.concessioncolor ?? '',
                  admittedstatus: _patient.admittedstatus ?? 0,
                  admittedstatuscolor: _patient.admittedstatuscolor ?? '',
                  inpatientno: _patient.inpatientno ?? 0,
                  mlcstatus: _patient.mlcstatus ?? 0,
                  mlcstatuscolor: _patient.mlcstatuscolor ?? '',
                  bednumber: _patient.bednumber ?? '',
                  wardnumber: _patient.wardnumber ?? '',
                  admittedate: _patient.admitteddate ?? '',
                  admittedconsultant: _patient.admittedconsultant ?? '',
                  hopapatientblocking: _patient.hopapatientblocking,
                  patientBlockDetails: _patient.patientBlockingDetails,
                ),
              ),
              Container(
                height: 50,
                color: Colors.white,
                child: TabBar(
                  controller: _tabController,
                  isScrollable: true,
                  tabAlignment: TabAlignment.center,
                  indicatorPadding: EdgeInsets.zero,
                  labelPadding:
                      EdgeInsets.symmetric(horizontal: screenWidth < 600 ? 5 : 6),
                  onTap: (index) {
                    setState(() {
                      _selectedTabName = _tabNames[index];
                    });
                  },
                  tabs: _tabNames.map((tab) {
                    Object icon;
                    switch (tab) {
                      case 'Registration':
                        icon = MdiIcons.accountPlus;
                        break;
                      case 'Appointment':
                        icon = MdiIcons.stethoscope;
                        break;
                      case 'Outpatient':
                        icon = MdiIcons.receiptTextEditOutline;
                        break;
                      case 'Requisition':
                        icon = MdiIcons.ipNetwork;
                        break;
                      case'IP Consultation':
                        icon = MdiIcons.fileAccount;
                        break;
                      case 'Advance':
                        icon = MdiIcons.handCoin;
                        break;
                      case 'Refund':
                        icon = MdiIcons.cashRefund;
                        break;
                      case 'Due':
                        icon = MdiIcons.receiptTextArrowLeft;
                        break;
                      case 'Pharmacy':
                        icon = Icons.local_pharmacy;
                        break;
                      case 'Receipt':
                        icon = FontAwesomeIcons.receipt;
                        break;
                      case 'Payment':
                        icon = FontAwesomeIcons.sackDollar;
                        break;
                      default:
                        icon = FluentIcons.merge_24_filled;
                    }
      
                    return _buildTab(
                      icon,
                      tab,
                      isSelected: _selectedTabName == tab,
                    );
                  }).toList(),
                ),
              ),
              Expanded(
                child: TabBarView(
                  controller: _tabController,
                  physics: const NeverScrollableScrollPhysics(),
                  children: _tabNames.map((tabName) {
                    return CustomTabContent(
                      whichScreen: widget.whichscreen,
                      tabName: tabName,
                      patient: _patient,
                      user: widget.user,
                      footericoncode: widget.footerPassingCode,
                    );
                  }).toList(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTab(
    Object icon, // IconData or FaIconData
    String text, {
    required bool isSelected,
  }) {
    double screenWidth = MediaQuery.of(context).size.width;
    double scaleFactor = screenWidth < 600 ? 0.85 : 1.0;
    final selectedColor = Provider.of<ColorNotifier>(context).selectedColor;
    final iconColor = isSelected ? Colors.white : selectedColor;

    return customContainerWithNeumorphism(
      borderRadius: 0,
      width: 100 * scaleFactor,
      color: isSelected ? selectedColor : Colors.white,
      padding: EdgeInsets.all(3.0 * scaleFactor),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          switch (icon) {
            FaIconData fa =>
              FaIcon(fa, size: 23.0 * scaleFactor, color: iconColor),
            IconData data =>
              Icon(data, size: 23.0 * scaleFactor, color: iconColor),
            _ => const SizedBox.shrink(),
          },
          const SizedBox(height: 3),
          Text(
            text,
            style: TextStyle(
              fontSize: screenWidth < 600 ? 10 : 11,
              fontWeight: FontWeight.bold,
              color: isSelected ? Colors.white : Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}
