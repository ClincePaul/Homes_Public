import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:homes/Controllers/Due_Controllers/Due_Patient_Search_Controller.dart';
import 'package:homes/Global_Widgets/Appbars/CommonAppbar.dart';
import 'package:homes/Global_Widgets/CircularProgressindicators/Square_Shape_Bubble.dart';
import 'package:homes/Global_Widgets/Custom_Footers/Custom_Footer.dart';
import 'package:homes/Global_Widgets/Custom_Footers/Navigation_functions.dart';
import 'package:homes/Global_Widgets/Dialogue_Boxes/error_dialogue_boxes_helper_method.dart';
import 'package:homes/Global_Widgets/Emptywidget.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/Models/Due_Models/Due_Search_Model.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/View/Base_Page.dart';
import 'package:homes/View/appointment_folder/Common_methods.dart';
import 'package:homes/View/due_entry_due_collection_folder/due_entry/widgets/due_entry_form/due_entry_form.dart';
import 'package:homes/View/due_entry_due_collection_folder/due_entry/widgets/due_entry_form/form_controllers.dart';
import 'package:homes/View/due_entry_due_collection_folder/due_entry/widgets/due_entry_form/form_header.dart';
import 'package:homes/View/due_entry_due_collection_folder/due_entry/widgets/due_entry_header.dart';
import 'package:homes/View/due_entry_due_collection_folder/due_entry/widgets/due_entry_patient_card.dart';
import 'package:homes/constants/footer_codes.dart';

class DueEntryScreen extends StatefulWidget {
  final LoginModel user;
  const DueEntryScreen({super.key, required this.user});

  @override
  State<DueEntryScreen> createState() => _DueEntryScreenState();
}

class _DueEntryScreenState extends State<DueEntryScreen> {
  final TextEditingController patientIDSearchController =
      TextEditingController();
  final TextEditingController recNoController = TextEditingController();
  final TextEditingController amountController = TextEditingController();
  final TextEditingController dueController = TextEditingController();
  final TextEditingController dateController = TextEditingController();
  final TextEditingController typeController = TextEditingController();
  final TextEditingController personController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController remarksController = TextEditingController();
  final int typeDataValue = 0 ;
  final String sectionBillType = '';
  late DueEntryFormControllers formControllers;
  final ValueNotifier<String> selectedBillType =
    ValueNotifier<String>('');
      final ValueNotifier<String> dueAmountInWords =
    ValueNotifier<String>('');

  bool bedScreenAvailable = false;
  bool showblockscreen = false;
  bool showunblockscreen = false;
  bool showPatientInfo = false;
  PatientDetail? patientSearchedDetails;

  @override
  void initState() {
    super.initState();

  formControllers = DueEntryFormControllers(
    recNoController: recNoController,
    amountController: amountController,
    dueController: dueController,
    dateController: dateController,
    typeController: typeController,
    personController: personController,
    phoneController: phoneController,
    remarksController: remarksController,
    typeDataValue: typeDataValue,
    selectedBillType: selectedBillType,
    dueAmountInWords: dueAmountInWords
  );

    final result = updateAvailableRightsCommon(
      ScreenCodes.dueEntry,
      widget.user,
      bedscreenavailable: bedScreenAvailable,
      showBlockScreen: showblockscreen,
      showUnBlockScreen: showunblockscreen,
      patientinfoavailable: showPatientInfo,
    );
    availableRights = result.availableRights;
    bedScreenAvailable = result.bedscreenavailable ?? false;
    showblockscreen = result.showBlockScreen ?? false;
    showunblockscreen = result.showUnBlockScreen ?? false;
    showPatientInfo = result.patientinfoavailable ?? false;
  }

 void searchPatientDetails() async {
  if (patientIDSearchController.text.isNotEmpty) {
    // Store context locally to use in finally block
    final BuildContext dialogContext = context;

    try {
      showDialog(
        context: dialogContext,
        barrierDismissible: false,
        builder: (dialogContext) => const Center(child: CustomProgressIndicator()),
      );

      DuePatientSearchController advanceController = DuePatientSearchController();

      var response = await advanceController.fetchDueReceipt(
          1, patientIDSearchController.text, context);

      // Close loading dialog first
      if (Navigator.canPop(dialogContext)) {
        Navigator.pop(dialogContext);
      }

      // Check if response is null or empty
      if (response == null || response.patientDetails.isEmpty) {
        if (dialogContext.mounted) {
          CoreConsts().showCustomSnackBar(
            context: dialogContext,
            showCloseIcon: true,
            borderColor: Colors.orange,
            message: "Patient Not Found",
            subMessage: "No patient found with ID: ${patientIDSearchController.text}. Please verify and try again.",
            color: Colors.orange,
            duration: 4,
          );
        }
        return;
      }

      var firstDue = response.patientDetails.first;
      setState(() {
        patientSearchedDetails = firstDue;
      });
    } catch (e) {
      // Ensure dialog is closed on error
      if (Navigator.canPop(dialogContext)) {
        Navigator.pop(dialogContext);
      }
      
      if (dialogContext.mounted) {
        CoreConsts().showCustomSnackBar(
          context: dialogContext,
          showCloseIcon: true,
          borderColor: Colors.redAccent,
          message: "Error occurred",
          subMessage: "Something went wrong. Please try again.",
          color: Colors.red.shade400,
          duration: 4,
        );
      }
    }
  }
}

  void onCancelPressed() {
    setState(() {
      patientSearchedDetails = null;
      formControllers.clearAll();
    });
  }

  @override
  void dispose() {
    patientIDSearchController.dispose();
    formControllers.disposeAll();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: CommonAppbar(
        user: widget.user,
        name: widget.user.data?.userdata.username ?? '',
        dept: widget.user.data?.userdata.department ?? '',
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
        child: SafeArea(
            child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              DueEntryHeader(
                user: widget.user,
                screenwidth: screenWidth,
                patientIDSearchCtrl: patientIDSearchController,
                bedscreenAvailable: bedScreenAvailable,
                hopapatientBlocking:
                    patientSearchedDetails?.hopapatientBlocking ??
                        0, //-------------------do thsi its very urgent ok
                patientSearchCancelled: () {
                  onCancelPressed();
                },
                patientSearchPressed: () {
                  searchPatientDetails();
                },
                onrefreshPressed: () {
                  patientIDSearchController.clear();
                  onCancelPressed();
                },
              ),
              if (patientSearchedDetails != null) ...[
                DueEntryPatientCard(
                  user: widget.user,
                  patientSearchedDetails: patientSearchedDetails,
                  clearDatas: () {
                    setState(() {
                      patientSearchedDetails = null;
                    });
                  },
                  showBlockScreen: showblockscreen,
                  showPatientInfo: showPatientInfo,
                  showUnBlockScreen: showunblockscreen,
                ),
                if ((patientSearchedDetails?.hopapatientBlocking ?? 0) ==
                    0) ...[
                  const FormHeader(),
                  DueEntryForm(
                    screenWidth: screenWidth,
                    controllers: formControllers,
                    patientSearchedDetails: patientSearchedDetails,
                    )
                ] else ...[
                  const SizedBox(
                    height: 70,
                  ),
                  const EmptyWidget(
                    message:
                        ' This patient is currently blocked. \n Please unblock to continue',
                    messageTextColor: Color.fromARGB(255, 250, 120, 120),
                    color: Color(0xFFE57373),
                    main: 'Blocked patient',
                    mainTextColor: Color(0xFFD32F2F),
                    icon: Icons.no_accounts,
                    iconsize: 48,
                  )
                ]
              ] else ...[
                const SizedBox(
                  height: 150,
                ),
                Center(
                  child: showemptywidget(
                      'No patient found.',
                      FontAwesomeIcons.userDoctor,
                      'Enter a valid Patient ID to start due entry'),
                ),
              ]
            ],
          ),
        )),
      ),
      bottomNavigationBar: CustomFooter(
        currentType: "${ScreenCodes.dueEntry}",
        availableRights: availableRights, // Pass the available rights to footer
        availableOptions: const [], // No options are passed here
        user: widget.user,
        showRights: true, // Display the available rights in footer
        onAvailableRightSelected: _handleAvailableRightAction,
      ),
    );
  }

  void _handleAvailableRightAction(
      String selectedRight, String rightstype, BuildContext context) {
    // Based on the rightstype, perform actions
    switch (rightstype) {
      case "1":
        _performSaveAction(context); // Implement your SAVE action logic here
        break;
      default:
        break;
    }
  }

  void _performSaveAction(BuildContext contex) async {
    //sendData();
  }

  void _performbackaction() {
    if (patientIDSearchController.text.isEmpty) {
      Navigator.pushReplacement(
          context,
          MaterialPageRoute(
              builder: (context) => BasePage(
                    user: widget.user,
                    section: false,
                  )));
    } else {
      showLeaveWithoutConsultingDialog.show(
        context: context,
        confirmButtonColor: Colors.white,
        headerBackgroundColor: Colors.red.shade600,
        heading: 'Leave Due Entry Screen?',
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
                  builder: (context) => BasePage(
                        user: widget.user,
                        section: false,
                      )));
        },
      );
    }
  }
}
