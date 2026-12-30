import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:homes/Global_Widgets/Appbars/CommonAppbar.dart';
import 'package:homes/Global_Widgets/Boxshadow_Container.dart';
import 'package:homes/Global_Widgets/Buttons/floating_action_button/Common_Floatingactionbutton.dart';
import 'package:homes/Global_Widgets/Custom_Footers/Navigation_functions.dart';
import 'package:homes/Global_Widgets/OP_Billing_States/Billing_States.dart';
import 'package:homes/Global_Widgets/Cards/Patient_Card/Patient_BookingCard.dart';
import 'package:homes/Global_Widgets/keyboard_Listeners/escape_listener.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/Models/OP_BillScreen_Models/Patient_Bill_Card_Model.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:homes/View/IP-Consultation_Folder/ip_consultation_screen.dart';
import 'package:homes/View/OP_Billing_Folder/OP_Billing_Screen.dart';
import 'package:homes/View/OP_Billing_Folder/Previousbilling_Files/Custom_tab_Content.dart';
import 'package:homes/View/Phone_Booking_folder/phone_booking_screen.dart';
import 'package:homes/View/appointment_folder/Booking_Screen.dart';
import 'package:homes/constants/footer_codes.dart';
import 'package:flutter_material_design_icons/flutter_material_design_icons.dart';
import 'package:provider/provider.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';

class PreviousBillingPage extends StatefulWidget {
  final PatientBillingCardModel patient;

  final List<realavailableoptiondetails>? availableRights;
  final LoginModel user;
  final String initialTabName; // 👈 NEW
  final String whichScreen;

  const PreviousBillingPage({
    super.key,
    required this.patient,
 
    this.availableRights,
    required this.user,
    this.initialTabName = 'Appointment', // 👈 default
    required this.whichScreen
  });

  @override
  State<PreviousBillingPage> createState() => _PreviousBillingPageState();
}

class _PreviousBillingPageState extends State<PreviousBillingPage>
    with SingleTickerProviderStateMixin {
  late PatientBillingCardModel _patient;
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

  List<realavailableoptiondetails> availableRights = [];

  bool showbedview = false;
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
    if (initialIndex == -1) {
      initialIndex = 1; // fallback to Appointment
    }

    _selectedTabName = _tabNames[initialIndex];

    _tabController = TabController(
      length: _tabNames.length,
      vsync: this,
      initialIndex: initialIndex,
    );

    final result = updateAvailableRightsCommon(
      ScreenCodes.opBilling,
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
    showconsultationcancellation = result.showconsultationcancellation ?? false;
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
      context,
      MaterialPageRoute(
        builder: (context) => (widget.whichScreen == 'Booking_Screen')
            ? PatientBookingScreen(
                user: widget.user,
                availableRights: widget.availableRights ?? [],
                patientNo: _patient.patientNo.toString(),
              )
            : (widget.whichScreen == 'Phone_Booking') 
            ? PhoneBookingScreen(
                user: widget.user,
                availableRights: widget.availableRights ?? [],
                patientNo: _patient.patientNo.toString(),
              ):
            (widget.whichScreen == 'IpConsultation') ?
            IpConsultationScreen( //this wont work because ip consultation is always for ip patient so teh ip previous bills will open default 
                user: widget.user,
                availableRights: widget.availableRights ?? [],
                patientID: _patient.patientNo.toString(),
              ):
            ChangeNotifierProvider(
                create: (_) => BillingState(),
                child: OPBillingScreen(user: widget.user , patientId: _patient.patientNo.toString()),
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
                  showPatientBlockScreen: (showblockscreen || showunblockscreen),
                  whichScreen: 'Op_PreviousBilling',
                  goToBookingNotPatientInfo: false,
                  consultationcancellation: showconsultationcancellation,
                  bookdoctorfromanotherscreen: true,
                  showleftsideedgecolor: true,
                  showstartaction: true,
                  showpatintinfo: showpatientinfo,
                  forbedscreensize: false,
                  showpatienteditdetails: false,
                  user: widget.user,
                  image: _patient.image ?? '',
                  lastvisiteddate: _patient.lastvisitdate ?? '',
                  name: _patient.patientName.toString(),
                  showrighticon: false,
                  age: _patient.fullage ?? '',
                  postoffice: _patient.postoffice ?? '',
                  sex: _patient.sex == 'M' ? 'Male' : 'Female',
                  houseName: _patient.houseName.toString(),
                  phone: _patient.mobileNo,
                  patientId: _patient.patientNo.toString(),
                  hopapatint: _patient.hoPaPatient ?? 0,
                  jsonData: _patient.consultationdetails,
                  admissionData: _patient.admissiondetails,
                  bookingData: _patient.bookingdetails,
                  showCreditIndicator: showpatienthistory,
                  enablebookingfrombottomsheet: enablebooking,
                  lastvisistconsultantname:
                      _patient.lastvisistconsultantname ?? '',
                  concession: _patient.concession ?? '',
                  credit: _patient.credit ?? '',
                  creditcolor: _patient.creditcolor ?? '',
                  concessioncolor: _patient.concessioncolor ?? '',
                  admittedstatus: _patient.admittedstatus ?? 0,
                  admittedstatuscolor: _patient.admittedstatuscolor ?? '',
                  inpatientno: _patient.inpatientno ?? 0,
                  mlcstatus: _patient.mlcstatus ?? 0,
                  mlcstatuscolor: _patient.mlcstatuscolor ?? '',
                  bednumber: _patient.bednumber ?? '',
                  wardnumber: _patient.wardnumber ?? '',
                  admittedate: _patient.admittedate ?? '',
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
                  labelPadding: EdgeInsets.symmetric(horizontal: screenWidth < 600 ? 5 : 6),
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
                    return _buildTab(icon, tab , isSelected: _selectedTabName == tab,);
                  }).toList(),
                ),
              ),
              Expanded(
                child: TabBarView(
                  controller: _tabController,
                  physics: const NeverScrollableScrollPhysics(),
                  children: _tabNames.map((tabName) {
                    return CustomTabContent(
                      whichScreen: widget.whichScreen,
                      tabName: tabName,
                      patient: _patient,
                      user: widget.user,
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
   Object icon,
  String text, {
  required bool isSelected,
}) {
  double screenWidth = MediaQuery.of(context).size.width;
  double scaleFactor = screenWidth < 600 ? 0.85 : 1.0;

  return customContainerWithNeumorphism(
    borderRadius: 0,
    width: 100 * scaleFactor,
    color: isSelected
        ? Provider.of<ColorNotifier>(context).selectedColor // 🔵 Blue
        : Colors.white,
    padding: EdgeInsets.all(3.0 * scaleFactor),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Icon(
        //   icon,
        //   size: 23.0 * scaleFactor,
        //   color: isSelected ? Colors.white : Provider.of<ColorNotifier>(context).selectedColor,
        // ),
                switch (icon) {
          FaIconData fa => FaIcon(
              fa,
              size: 23.0 * scaleFactor,
              color: isSelected
                  ? Colors.white
                  : Provider.of<ColorNotifier>(context).selectedColor,
            ),
          IconData data => Icon(
              data,
              size: 23.0 * scaleFactor,
              color: isSelected
                  ? Colors.white
                  : Provider.of<ColorNotifier>(context).selectedColor,
            ),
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
