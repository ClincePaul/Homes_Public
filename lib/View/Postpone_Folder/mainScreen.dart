import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/Appbars/CommonAppbar.dart';
import 'package:homes/Global_Widgets/Custom_Footers/Custom_Footer.dart';
import 'package:homes/Global_Widgets/Custom_Footers/Navigation_functions.dart';
import 'package:homes/Global_Widgets/Dialogue_Boxes/error_dialogue_boxes_helper_method.dart';
import 'package:homes/Global_Widgets/Screen_header.dart';
import 'package:homes/Global_Widgets/Tab_bar_widget.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/theme/base/app_fontsize.dart';
import 'package:homes/View/Base_Page.dart';
import 'package:homes/View/Postpone_Folder/Appointment_Postpone/postponeScreen.dart';
import 'package:homes/View/Postpone_Folder/Postpone_Summary/summaryscreen.dart';
import 'package:flutter_material_design_icons/flutter_material_design_icons.dart';
import 'package:homes/constants/footer_codes.dart';

class PostponeMainScreen extends StatefulWidget {
  final LoginModel user;
  const PostponeMainScreen({super.key, required this.user});

  @override
  State<PostponeMainScreen> createState() => _PostponeState();
}

class _PostponeState extends State<PostponeMainScreen>
    with SingleTickerProviderStateMixin {
  TabController? _postponetabController;
  List<realavailableoptiondetails> availableRights = [];

  final GlobalKey<postponsewidgetState> _postponeKey = GlobalKey();
  final GlobalKey<postponseSummarywidgetState> _summaryKey = GlobalKey();

  bool showSummaryScren = false;
  bool showPatientInfo = false;
  bool showpatienthistory = false;

  @override
  void initState() {
    super.initState();
    _initializeData();
  }

  Future<void> _initializeData() async {
    final result = updateAvailableRightsCommon(
      ScreenCodes.consultationPostpone,
      
      widget.user,
      showSummaryScren: showSummaryScren,
      patientinfoavailable: showPatientInfo,
      patienthistoryavailable: showpatienthistory,
    );

      availableRights = result.availableRights;
      showSummaryScren = result.showSummaryScren ?? false;
      showPatientInfo = result.patientinfoavailable ?? false;
      showpatienthistory = result.patienthistoryavailable ?? false;

    _createTabController();
  }

  void _createTabController() {
    // Create tab controller dynamically depending on summary flag
    _postponetabController?.dispose(); // Dispose old controller if exists
    _postponetabController = TabController(
      length: showSummaryScren ? 2 : 1,
      vsync: this,
    );

    _postponetabController!.addListener(() {
      if (!_postponetabController!.indexIsChanging) {
        setState(() {}); // rebuild to reflect current tab
      }
    });
  }

  @override
  void dispose() {
    _postponetabController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // if controller is not yet initialized
    if (_postponetabController == null) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    // prepare tab list dynamically
    final List<Tab> tabs = [
      Tab(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(MdiIcons.arrowLeftRightBold, size: 20),
            const SizedBox(width: 12),
            Text(
              'Postpone',
              style: TextStyle(fontSize: FontSizes.subHeading(context)),
            ),
          ],
        ),
      ),
      if (showSummaryScren)
        Tab(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(MdiIcons.fileSearch, size: 20),
              const SizedBox(width: 12),
              Text(
                'Summary',
                style: TextStyle(fontSize: FontSizes.subHeading(context)),
              ),
            ],
          ),
        ),
    ];

    // prepare tab view children dynamically
    final List<Widget> tabViews = [
      postponsewidget(
        key: _postponeKey,
        user: widget.user,
        showpatienthistory: showpatienthistory,
        showpatintinfo: showPatientInfo,
      ),
      if (showSummaryScren) Summaryscreen(key: _summaryKey, user: widget.user),
    ];

    // ensure controller length matches the tab count
    if (_postponetabController!.length != tabs.length) {
      // rebuild controller dynamically
      _postponetabController = TabController(
        length: tabs.length,
        vsync: this,
      );
      _postponetabController!.addListener(() {
        if (!_postponetabController!.indexIsChanging) {
          setState(() {});
        }
      });
    }

    return Scaffold(
      appBar: CommonAppbar(
        user: widget.user,
        name: widget.user.data?.userdata.username ?? '',
        dept: widget.user.data?.userdata.department ?? '',
        showActions: true,
        showbaseButton: true,
        baseFunction: () => _performbackaction(),
      ),
      body: WillPopScope(
        onWillPop: () async {
          _performbackaction();
          return false;
        },
        child: SafeArea(
          child: Column(
            children: [
              ScreenHeader(
                screenname: 'APPOINTMENT POSTPONE',
                icon: MdiIcons.arrowLeftRightBold,
              ),
              TabBarWidget(
                tabHeight: 35,
                tabController: _postponetabController!,
                tabs: tabs,
              ),
              Expanded(
                child: TabBarView(
                  controller: _postponetabController!,
                  children: tabViews,
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: CustomFooter(
        currentType: "${ScreenCodes.consultationPostpone}",
        availableRights: availableRights,
        availableOptions: const [],
        user: widget.user,
        showRights: true,
        onAvailableRightSelected: _handleAvailableRightAction,
      ),
    );
  }

  void _handleAvailableRightAction(
      String selectedRight, String rightstype, BuildContext context) {
    if (rightstype == "1") {
      _performSaveAction(context);
    }
  }

  void _performbackaction() {
    final doctorController = _postponeKey.currentState?.doctorController;

    // Check that the controller is not null AND text is not empty
    if (doctorController != null && doctorController.text.isNotEmpty) {
      showLeaveWithoutConsultingDialog.show(
        context: context,
        confirmButtonColor: Colors.white,
        headerBackgroundColor: Colors.red.shade600,
        heading: 'Leave Postpone Screen?',
        message:
            'You have unsaved data in the current screen. Do you want to Leave?',
        cancelButtonText: 'No',
        confirmButtonText: 'Yes',
        headingTextColor: Colors.white,
        cancelbuttoncolor: Colors.red.shade600,
        confirmbuttontextcolor: Colors.grey.shade700,
        cancelButtonTextcolor: Colors.white,
        onConfirm: () {
          Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                  builder: (context) =>
                      BasePage(user: widget.user, section: false)));
        },
      );
      // Do nothing or your custom logic here
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => BasePage(user: widget.user, section: false),
        ),
      );
    }
  }

  void _performSaveAction(BuildContext context) {
    final currentTab = _postponetabController?.index ?? 0;

    if (currentTab == 0) {
      _postponeKey.currentState?.savePostponeData();
    } else if (currentTab == 1 && showSummaryScren) {
      _summaryKey.currentState?.saveSummaryData();
    }
  }
}
