import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/Appbars/CommonAppbar.dart';
import 'package:homes/Global_Widgets/Buttons/floating_action_button/Common_Floatingactionbutton.dart';
import 'package:homes/Global_Widgets/Custom_Footers/Custom_Footer.dart';
import 'package:homes/Global_Widgets/Custom_Footers/Navigation_functions.dart';
import 'package:homes/Global_Widgets/Dialogue_Boxes/error_dialogue_boxes_helper_method.dart';
import 'package:homes/Global_Widgets/Emptywidget.dart';
import 'package:homes/Global_Widgets/Screen_header.dart';
import 'package:homes/Global_Widgets/Tab_bar_widget.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/constants/footer_codes.dart';
import 'package:homes/theme/base/app_fontsize.dart';
import 'package:homes/View/Admission_Folder/admission.dart';
import 'package:homes/View/Admission_Folder/admission_options_gridview.dart';
import 'package:homes/View/Base_Page.dart';
import 'package:flutter_material_design_icons/flutter_material_design_icons.dart';


class AdmissionMainScreen extends StatefulWidget {
  final LoginModel user;
  const AdmissionMainScreen({super.key, required this.user});

  @override
  State<AdmissionMainScreen> createState() => __AdmissionMainScrenState();
}

class __AdmissionMainScrenState extends State<AdmissionMainScreen>
    with SingleTickerProviderStateMixin {
  List<realavailableoptiondetails> availableRights = [];
  final TextEditingController _patientIdController = TextEditingController();
  late TabController _tabController;
  final FocusNode _patientsearchfocusnod = FocusNode();
  final ScrollController _scrollController = ScrollController();
  bool _showFab = false;
  String selectedTabName = 'ADMISSION CATEGORY'; //chnag this basd on footr
  Widget? selectedActionScreen;
  String selectedGridName = '';
  IconData? selectedGridIcon;
  IconData? selectedTabIcon;
  Map<String, dynamic>? selectedItem;

  final List<String> tabNames = [
    'ADMISSION CATEGORY',
    'BILLING CATEGORY',
  ];

  bool showpatienthistory = false;
  bool showpatientdetails = false;
  bool enablebedview = false;
  bool bookingscreenavailable = false;
  bool showconsultationcancellation = false;
  bool showeditdetails = false;

  void initState() {
    super.initState();

    //_loadPrefCatg();

    _tabController =
        TabController(length: tabNames.length, vsync: this, initialIndex: 0);

    // Listen to tab changes (including initial)
    _tabController.addListener(() {
      if (_tabController.indexIsChanging) return;
      setState(() {
        selectedTabName = tabNames[_tabController.index];
      });
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _patientsearchfocusnod.requestFocus();
    });

    final result = updateAvailableRightsCommon(
      ScreenCodes.admission,
      widget.user,
      bedscreenavailable: enablebedview,
      patienthistoryavailable: showpatienthistory,
      patientinfoavailable: showpatientdetails,
      bookingscreenavailable: bookingscreenavailable,
      showconsultationcancellation: showconsultationcancellation,
      showedit_details_in_patientcard: showeditdetails,
    );
    setState(() {
      availableRights = result.availableRights;
      enablebedview = result.bedscreenavailable ?? false;
      showpatienthistory = result.patienthistoryavailable ?? false;
      showpatientdetails = result.patientinfoavailable ?? false;
      bookingscreenavailable = result.bookingscreenavailable ?? false;
      showconsultationcancellation =
          result.showconsultationcancellation ?? false;
      showeditdetails = result.showedit_details_in_patientcard ?? false;
    });

    _scrollController.addListener(() {
      if (_scrollController.offset > 0 && !_showFab) {
        setState(() {
          _showFab = true; // show FAB when scrolling down
        });
      } else if (_scrollController.offset <= 0 && _showFab) {
        setState(() {
          _showFab = false; // hide FAB when at top
        });
      }
    });
  }

@override
void dispose() {
  _patientIdController.dispose();
  _tabController.dispose();
  _patientsearchfocusnod.dispose();
  _scrollController.dispose();

  super.dispose();
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppbar(
        user: widget.user,
        name: widget.user.data?.userdata.username ?? '',
        dept: widget.user.data?.userdata.username ?? '',
        showActions: true,
        showbaseButton: true,
        baseFunction: () {
          _performbackaction();
        },
      ),
      body: WillPopScope(
        onWillPop: () async {
          _performbackaction();
          return false;
        },
        child: Column(children: [
          ScreenHeader(
            screenname: selectedTabName,
            icon: (selectedTabName == tabNames[0])
                ? MdiIcons.bedEmpty
                : MdiIcons.receiptTextPlus,
            secondTextIcon: selectedGridIcon,
            secondTextName: selectedGridName,
          ),
          TabBarWidget(
            tabController: _tabController,
            tabHeight: 38,
            onTap: (index) {
              setState(() {
                selectedActionScreen = null;
                selectedGridName = '';
                selectedGridIcon = null;
                selectedTabName = tabNames[index]; // updates on tap
              });
            },
            tabs: [
              Tab(
                child: Row(
                  //mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,

                  children: [
                    Icon(
                      MdiIcons.bedEmpty,
                      size: 24,
                    ), // Icon for Consultant Tab
                    const SizedBox(
                      width: 8,
                    ),
                    Flexible(
                      child: Text(
                        tabNames[0],
                        style: TextStyle(
                          fontSize: FontSizes.subHeading(context) - 2,
                        ),
                        overflow: TextOverflow.ellipsis, // Prevents overflow
                      ),
                    ),
                  ],
                ),
              ),
              Tab(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(MdiIcons
                        .receiptTextPlus), // Icon for Clinical Department Tab
                    const SizedBox(
                      width: 8,
                    ),
                    Flexible(
                      child: Text(
                        tabNames[1],
                        style: TextStyle(
                          fontSize: FontSizes.subHeading(context) - 2,
                        ),
                        overflow: TextOverflow.ellipsis, // Prevents overflow
                      ),
                    ),
                  ],
                ),
              ),
            ],
        
          ),
          if (selectedTabName == tabNames[0]) ...[
            Expanded(
              child: SingleChildScrollView(
                controller: _scrollController,
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    if (selectedActionScreen != null) {
                      return selectedActionScreen!;
                    }

                    // Adjust the max width of each box
                    return Padding(
                      padding:
                          const EdgeInsets.only(left: 12, right: 12, top: 20),
                      child: Column(
                        children: [
                          GridView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            gridDelegate:
                                const SliverGridDelegateWithMaxCrossAxisExtent(
                              maxCrossAxisExtent: 145,
                              mainAxisSpacing: 12,
                              crossAxisSpacing: 12,
                              childAspectRatio: 1.2,
                            ),
                            itemCount: patientActions.length,
                            itemBuilder: (context, index) {
                              final item = patientActions[index];
                              return GridBox(
                                icon: item['icon'] as IconData,
                                color: item['color'] as Color,
                                label: item['label'] as String,
                                //onTap: item['onTap'] as VoidCallback,
                                onTap: () {
                                  setState(() {
                                     selectedItem = item; 
                                    switch (item['label']) {
                                      case 'Admission':
                                        selectedGridName = item['label'];
                                        selectedGridIcon = item['icon'];
                                        selectedActionScreen = AdmissionScreen(
                                            user: widget.user,
                                            goback: () {
                                              setState(() {
                                                selectedActionScreen = null;
                                                selectedGridName = '';
                                                selectedGridIcon = null;
                                              });
                                            });
                                        break;
                                      case 'Transfer':
                                        selectedGridName = item['label'];
                                        selectedGridIcon = item['icon'];
                                        // selectedActionScreen = TransferScreen(onBack: () {
                                        //   setState(() {
                                        //     selectedActionScreen = null;
                                        //   });
                                        // });
                                        break;
                                      case 'Retain':
                                        selectedGridName = item['label'];
                                        selectedGridIcon = item['icon'];
                                        // selectedActionScreen = RetainScreen(onBack: () {
                                        //   setState(() {
                                        //     selectedActionScreen = null;
                                        //   });
                                        // });
                                        break;
                                      default:
                                        selectedActionScreen = Center(
                                          child: Padding(
                                            padding:
                                                const EdgeInsets.only(top: 80),
                                            child: Text(
                                              'Screen for ${item['label']} coming soon!',
                                              style: const TextStyle(
                                                color: Colors.grey,
                                                fontSize: 16,
                                              ),
                                            ),
                                          ),
                                        );
                                    }
                                  });
                                },
                              );
                            },
                          ),
                          const SizedBox(
                            height: 50,
                          ),
                          EmptyWidget(
                            message: 'Select an option to proceed',
                            messageTextColor: Colors.grey,
                            color: const Color.fromARGB(255, 82, 94, 119),
                            main: "Select an option",
                            mainTextColor: const Color.fromARGB(255, 82, 94, 119),
                            icon: MdiIcons.selectionSearch,
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),
          ] else if (selectedTabName == tabNames[1]) ...[
            const Center(
              child: Text('working on it'),
            )
          ]
        ]),
      ),
     bottomNavigationBar: selectedItem != null && selectedItem!['label'] != null
          ? CustomFooter(
              currentType: "${ScreenCodes.admission}",
              availableRights: availableRights,
              availableOptions: const[],
              user: widget.user,
              showRights: true,
              onAvailableRightSelected: _handleAvailableRightAction,
            )
          : null,
     
      
      
      floatingActionButton: _showFab
          ? commonFloatingActionButton(
              context: context,
              height: 35,
              width: 35,
              herotag: 'Bed_search',
              topicon: Icons.keyboard_double_arrow_up_outlined,
              topiconsize: 22,
              onPressed: () {
                _scrollController.animateTo(
                  0, // scroll to top
                  duration: const Duration(milliseconds: 500),
                  curve: Curves.easeOut,
                );
              },
            )
          : null,
    );
  }

  void _handleAvailableRightAction(
      String selectedRight, String rightstype, BuildContext context) {
    // Based on the rightstype, perform actions
    switch (rightstype) {
      case "1":
        // _performSaveAction(context);
        break;
      case "3":
        // showpatientsearch(
        //     context: context,
        //     user: widget.user,
        //     neednavigation: neednavigation,
        //     searchfromopbillingscreen: false,
        //     searchfromipbillingscreeen: false,
        //     searchfrombookingscreen: true);
        break;

      default:
        break;
    }
  }

  void _performbackaction() {
    if (_patientIdController.text.isNotEmpty) {
      showLeaveWithoutConsultingDialog.show(
        context: context,
        confirmButtonColor: Colors.white,
        headerBackgroundColor: Colors.red.shade600,
        heading: 'Leave Admission Screen?',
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
    } else {
      Navigator.pushReplacement(
          context,
          MaterialPageRoute(
              builder: (context) =>
                  BasePage(user: widget.user, section: false)));
    }
  }

}
