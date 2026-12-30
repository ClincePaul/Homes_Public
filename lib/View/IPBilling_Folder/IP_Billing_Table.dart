import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // Import for input formatters
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:homes/Controllers/IP_Billing_Controllers/Requested_investigation_Controller.dart';
import 'package:homes/Controllers/OPIP_Common_Controllers/OPIP_Common_DoctorList.dart';
import 'package:homes/Controllers/OPIP_Common_Controllers/opip_common_addrow_inv_rate.dart';
import 'package:homes/Controllers/OP_Billing_Controllers/OP_INV_Bottomsheet_alreadybilledmessage.dart';
import 'package:homes/Controllers/OP_Billing_Controllers/Patient_requestController.dart';
import 'package:homes/Global_Widgets/Custom_Footers/advance_search_navigation.dart';
import 'package:homes/Global_Widgets/OPIP_Common_widgets/opip_collection_type_icon_container/colection_type_icon_container.dart';
import 'package:homes/Global_Widgets/OPIP_Common_widgets/opip_investigation_card_design/investigation_type_map.dart';
import 'package:homes/Global_Widgets/a_b_c_d_filteration.dart';
import 'package:homes/Global_Widgets/Buttons/Custom_Icon_Button.dart';
import 'package:homes/Global_Widgets/CircularProgressindicators/Square_Shape_Bubble.dart';
import 'package:homes/Global_Widgets/CustomBottomsheet.dart';
import 'package:homes/Global_Widgets/Custom_Footers/Navigation_functions.dart';
import 'package:homes/Global_Widgets/Custom_TextFields/Custom_Textfield.dart';
import 'package:homes/Global_Widgets/Dialogue_Boxes/error_dialogue_boxes_helper_method.dart';
import 'package:homes/Global_Widgets/IP_Billing_States/IP_Bill_State.dart';
import 'package:homes/Global_Widgets/Nodata_image_showing_widget.dart';
import 'package:homes/Global_Widgets/OPIP_Common_widgets/OPIP_DoctorList.dart';
import 'package:homes/Global_Widgets/OPIP_Common_widgets/OPIP_Remarks_dialogue_box.dart';
import 'package:homes/Global_Widgets/OPIP_Common_widgets/opip_investigation_card_design/opip_billing_table_cad.dart';
import 'package:homes/Global_Widgets/Scroll_Arrows.dart';
import 'package:homes/Global_Widgets/Search_bars/Filter_SearchBar.dart';
import 'package:homes/Global_Widgets/keyboard_Listeners/escape_listener.dart';
import 'package:homes/Models/Booking_Screen_Models/Doctor_List_Model.dart';
import 'package:homes/Models/IP_Billing_Models/IP_Patient_Card_Model.dart';
import 'package:homes/Models/IP_Billing_Models/Ip_SelectedItem.dart';
import 'package:homes/Models/IP_Billing_Models/Requested_Inveestigation.dart';
import 'package:homes/Models/IP_Billing_Models/ip_maintable_model.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/Models/OP_BillScreen_Models/Patient_request_Model.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:homes/Providers/Starting_Page_Provider.dart';
import 'package:homes/constants/color_consts.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/constants/assets_image_constants.dart';
import 'package:homes/utils/platform_checker/platform_utils.dart';
import 'package:flutter_material_design_icons/flutter_material_design_icons.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';

import '../../constants/footer_codes.dart';

class BillTable extends StatefulWidget {
  final InpatientCardModel patient;
  final LoginModel user;
  final Function(IpMainTableModel) ipScreenModel;
  final void Function(String, int)? doctorselected;
  final bool showinveestigationsearch;

  const BillTable({
    super.key,
    required this.patient,
    required this.user,
    required this.ipScreenModel,
    this.doctorselected,
    required this.showinveestigationsearch,
  });

  @override
  State<BillTable> createState() => _BillTableState();
}

class _BillTableState extends State<BillTable> {
  final RequestedInvestigationsListController _controller =
      RequestedInvestigationsListController();
  late Future<List<IpRequestedInvestigations>?> _requestedfuture;
  TextEditingController searchController = TextEditingController();
  TextEditingController searchControllerss = TextEditingController();
  ScrollController ipscrolling = ScrollController();

  double totalAmount = 0.0;
  double totalConcessionValue = 0.0;
  double totalCredit = 0.0;
  double totalCashes = 0.0;
  //double creditsa = 100;

  int sectiondata = 0;
  int finanacialyeardata = 0;

  bool showIPaddinvestigation = false;

  final List<String> columns = [
    'Name',
    'No(s)',
    'Rate',
    'Amount',
    'Concession',
    'Credit',
    'Cash',
    'Performed Consultant',
    'Delete', // New column for delete action
  ];

  final totalTableWidth = columnWidths.values.reduce((a, b) => a + b);
  static const columnWidths = {
    'Name': 180.0,
    'No(s)': 70.0,
    'Rate': 95.0,
    'Amount': 110.0,
    'Concession': 110.0,
    'Credit': 110.0,
    'Cash': 110.0,
    'Performing By': 190.0,
    'Delete': 60.0,
  };

  final List<TextEditingController> nameControllers = [];
  final List<TextEditingController> numberControllers = [];
  final List<TextEditingController> concessionControllers = [];
  final List<TextEditingController> creditControllers = [];
  final NumberFormat currencyForm = NumberFormat('#,##,##0', 'en_IN');
  final NumberFormat currency = NumberFormat('##0', 'en_IN');
  final opipdoctorlistcontroller = OPIPDoctorListController();
  final newInvestigationRateController = AddNewRowInvestigationRate();
  DoctorsList? OPIPdoctorslist;

  List<TextEditingController> rateControllers = [];
  List<TextEditingController> RemarksControllers = [];
  List<IpRequestedInvestigations> requisitions = [];
  List<IpRequestedInvestigations> availableRequisitions = [];
  List<FocusNode> numberFocusNodes = [];
  List<String> departmentwisecredit = [];
  List<String> departmentwiseconcession = [];
  List<String> departmentpackagedivision =
      []; // for do not reduce credit amount from total based on this departmentwisepackage value
  List<String> restrictiononumbers = [];
  List<String> ipShowPerformedDoctor = [];
  List<int> balanceNumbers = [];
  List<bool> rateFieldsEmpty = [];

  List<TextEditingController> IPDoctorControllers = [];
  List<int> IPdoctorscode = [];
  List<TextEditingController> IPPerformingDoctorControllers = [];
  List<int> IPperformingdoctorscode = [];
  InvestigationAlreadyBilled inv_billed_controller =
      InvestigationAlreadyBilled();

  Set<int> pendingInvestigations = {};
  String searchQuery = "";
  bool donotcancel = false;

  @override
  void initState() {
    super.initState();
    _requestedfuture =
        _controller.fetchRequestedInvestigations(widget.patient, context);

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      // final list = await _requestedfuture;

      // if (list == null || list.isEmpty) return;

      // // Send to parent for showing the doctor name and code above
      // final selected = list.firstWhere(
      //   (e) => e.doctorname?.trim().isNotEmpty == true,
      //   orElse: () => list.first,
      // );

      widget.doctorselected?.call(
        widget.patient.admittedconsultant ?? '',
        widget.patient.admittedconsultantcode ?? 0,
      );
//---------------------------------------------------------------------------------
    });

    final result = updateAvailableRightsCommon(
        ScreenCodes.requisition, widget.user,
        showIpAddInvestigation: showIPaddinvestigation);
    showIPaddinvestigation = result.showIpAddInvestigation ?? false;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    sectiondata =
        context.watch<startingpageprovider>().selectedsection!.toInt();
    finanacialyeardata =
        context.watch<startingpageprovider>().selectedfinancialyear!.toInt();
  }

  @override
  void dispose() {
    // Dispose all text controllers
    for (var controller in nameControllers) {
      controller.dispose();
    }
    for (var controller in numberControllers) {
      controller.dispose();
    }
    for (var controller in concessionControllers) {
      controller.dispose();
    }
    for (var controller in creditControllers) {
      controller.dispose();
    }
    for (var controller in rateControllers) {
      controller.dispose();
    }
    for (var controller in RemarksControllers) {
      controller.dispose();
    }
    for (var controller in IPDoctorControllers) {
      controller.dispose();
    }
    for (var controller in IPPerformingDoctorControllers) {
      controller.dispose();
    }

    // Dispose any focus nodes
    for (var node in numberFocusNodes) {
      node.dispose();
    }

    // Dispose search controllers
    searchController.dispose();
    searchControllerss.dispose();

    // Dispose scroll controllers
    ipscrolling.dispose();

    super.dispose();
  }

  void clearAllData() {
    setState(() {
      requisitions.clear();
      numberControllers.clear();
      concessionControllers.clear();
      creditControllers.clear();
      nameControllers.clear();
      rateControllers.clear();
      rateFieldsEmpty.clear();

      IPDoctorControllers.clear();
      IPdoctorscode.clear();
      ipShowPerformedDoctor.clear();
      IPPerformingDoctorControllers.clear();
      IPperformingdoctorscode.clear();
      RemarksControllers.clear();

      Provider.of<IPBillingState>(context, listen: false).clearAllItems();
    });
  }

  // void toggleRow(IpRequestedInvestigations requisition) {
  //   setState(() {
  //     // Check if the item already exists in the table
  //     final existingIndex = requisitions.indexWhere(
  //         (item) => item.hosuInvestigation == requisition.hosuInvestigation);

  //     if (existingIndex != -1) {
  //       // Item exists, remove it
  //       deleteRow(existingIndex);
  //       availableRequisitions.add(requisition); // Add back to available list
  //     } else {
  //       // Item doesn't exist, add it
  //       addNewRow(requisition);
  //       availableRequisitions.remove(requisition); // Remove from available list
  //     }
  //   });
  // }

  void addNewRow({
    required IpRequestedInvestigations requisition,
    double? investigationRateAfterProcedureCall,
  }) {
    setState(() {
      requisitions.add(requisition);
      availableRequisitions.remove(requisition);
      rateFieldsEmpty.add(false);
      numberControllers.add(TextEditingController(
          text: requisition.noOfInvestigation.toString()));

      // rateControllers.add(TextEditingController(
      //     text: requisition.investigationRate.toStringAsFixed(0)));

      rateControllers.add(TextEditingController(
        text: (investigationRateAfterProcedureCall ??
                requisition.investigationRate)
            .toStringAsFixed(0),
      ));

      IPDoctorControllers.add(TextEditingController(
        text: requisition.doctorname ?? requisition.doctorRequired ?? '',
      ));
      IPdoctorscode.add(requisition.hosuDoctor ?? 0);

      // IPPerformingDoctorControllers.add(TextEditingController(
      //   text: requisition.doctorname ?? requisition.doctorRequired ??  widget.patient.admittedconsultant,
      // ));

      String performingDoctorName = (requisition.doctorname != null &&
              requisition.doctorname!.trim().isNotEmpty)
          ? requisition.doctorname!
          : (requisition.doctorRequired != null &&
                  requisition.doctorRequired!.trim().isNotEmpty)
              ? requisition.doctorRequired!
              : (widget.patient.admittedconsultant ?? '');

      IPPerformingDoctorControllers.add(
        TextEditingController(text: performingDoctorName),
      );

      ipShowPerformedDoctor.add(requisition.showperformdoctor ?? 'Y');
      int performingDoctorCode =
          (requisition.hosuDoctor != null && requisition.hosuDoctor != 0)
              ? requisition.hosuDoctor!
              : (widget.patient.admittedconsultantcode ?? 0);

      IPperformingdoctorscode.add(performingDoctorCode);

      concessionControllers.add(TextEditingController(
          text: requisition.departmentConcession.toString()));
      creditControllers.add(
          TextEditingController(text: requisition.departmentCredit.toString()));
      Provider.of<IPBillingState>(context, listen: false).clearAllItems();

      RemarksControllers.add(
        TextEditingController(
            text: requisition.remarks ?? ""), // Use remarks if available
      );
      final index = requisitions.length - 1;

      final newFocusNode = FocusNode();
      newFocusNode.addListener(() {
        final index = numberFocusNodes.indexOf(newFocusNode);
        if (index >= 0 && index < numberControllers.length) {
          if (newFocusNode.hasFocus &&
              numberControllers[index].text.trim() == '1') {
            numberControllers[index].clear();
          } else if (!newFocusNode.hasFocus &&
              numberControllers[index].text.trim().isEmpty) {
            numberControllers[index].text = '1';
          }
        }
      });

      numberFocusNodes.add(newFocusNode);
      Provider.of<IPBillingState>(context, listen: false).clearAllItems();
    });
  }

  void deleteRow(int index) {
    setState(() {
      if (index == 0) {
        donotcancel =
            true; // ===========> on this if you want to cancel table fully
      }
      IpRequestedInvestigations deletedRequisition = requisitions[index];
      availableRequisitions.add(deletedRequisition); // Add back to bottom sheet
      requisitions.removeAt(index);
      numberControllers.removeAt(index);
      rateControllers.removeAt(index);
      rateFieldsEmpty.removeAt(index);

      IPDoctorControllers.removeAt(index);
      IPdoctorscode.removeAt(index);
      ipShowPerformedDoctor.removeAt(index);
      IPPerformingDoctorControllers.removeAt(index);
      IPperformingdoctorscode.removeAt(index);
      RemarksControllers.removeAt(index);
      if (index < numberFocusNodes.length) {
        numberFocusNodes[index].dispose();
        numberFocusNodes.removeAt(index);
      }
      concessionControllers.removeAt(index);
      creditControllers.removeAt(index);
      Provider.of<IPBillingState>(context, listen: false).clearAllItems();
    });
  }

  double calculateTotal(List<TextEditingController> controllers) {
    return controllers.fold(0.0, (sum, controller) {
      return sum + (double.tryParse(controller.text) ?? 0.0);
    });
  }

// Calculate credits dynamically based on remaining after concessions

  // List<double> _calculateCredits(List<double> concessions) {
  //   departmentwisecredit = [];
  //   departmentpackagedivision = [];
  //   restrictiononumbers = [];
  //   balanceNumbers = [];
  //   final billingState = Provider.of<IPBillingState>(context, listen: false);
  //   final List<DepartmentCreditInfo> creditsData =
  //       billingState.departmentCreditList;

  //   // Map to track remaining credit per department
  //   final Map<int, double> remainingMap = {
  //     for (var c in creditsData) c.departmentCode: c.amount
  //   };

  //   List<double> credits = [];

  //   for (int i = 0; i < requisitions.length; i++) {
  //     final req = requisitions[i];
  //     final deptCode = req.hosuDepartment;
  //     final invId = req.hosuInvestigation;

  //     final rate = double.tryParse(rateControllers[i].text) ??
  //         req.investigationRate.toDouble();
  //     final number = double.tryParse(numberControllers[i].text) ?? 0.0;
  //     final amount = rate * number;

  //     final remainingAfterConcession = amount - concessions[i];
  //     double applied = 0.0;
  //     String depflag = "N";
  //     String departmentpackagedivisionvalue = '';
  //     String? restrictiononumberValue;
  //     int? balanceNumberValue;

  //     for (var credit in creditsData) {
  //       final remaining = remainingMap[credit.departmentCode] ?? 0.0;
  //       final isDepartmentMatch = credit.departmentCode == deptCode;
  //       final isGlobal =
  //           credit.departmentCode == -1 && credit.departmentwise == 'N';
  //       final isInvestigationEligible =
  //           credit.investigationList.contains(invId);
  //       if (isDepartmentMatch &&
  //           credit.departmentwise == 'Y' &&
  //           isInvestigationEligible) {
  //         departmentpackagedivisionvalue = credit.departmentpackagedivision;
  //         restrictiononumberValue = credit.restrictiononumberValue;
  //         balanceNumberValue = credit.balanceNumberValue;

  //         applied = remainingAfterConcession < remaining
  //             ? remainingAfterConcession
  //             : remaining;
  //         remainingMap[credit.departmentCode] =
  //             (remaining - applied).clamp(0.0, double.infinity);
  //         depflag = "Y";
  //         break;
  //       }

  //       if (isGlobal) {
  //         departmentpackagedivisionvalue = credit.departmentpackagedivision;
  //         restrictiononumberValue = credit.restrictiononumberValue;
  //         balanceNumberValue = credit.balanceNumberValue;

  //         applied = remainingAfterConcession < remaining
  //             ? remainingAfterConcession
  //             : remaining;
  //         remainingMap[credit.departmentCode] =
  //             (remaining - applied).clamp(0.0, double.infinity);
  //         depflag = "N";
  //         break;
  //       }
  //     }
  //     restrictiononumbers.add(restrictiononumberValue ?? '');
  //     balanceNumbers.add(balanceNumberValue ?? 0);
  //     departmentpackagedivision.add(departmentpackagedivisionvalue);
  //     departmentwisecredit.add(depflag);
  //     credits.add(applied);
  //   }

  //   return credits;
  // }

  List<int> _calculateCredits(List<int> concessions) {
    departmentwisecredit = [];
    departmentpackagedivision = [];
    restrictiononumbers = [];
    balanceNumbers = [];
    final billingState = Provider.of<IPBillingState>(context, listen: false);
    final List<DepartmentCreditInfo> creditsData =
        billingState.departmentCreditList;

    // Map to track remaining credit per department
    final Map<DepartmentCreditInfo, double> remainingMap = {};
    for (var credit in creditsData) {
      remainingMap[credit] = credit.amount;
    }

    List<int> credits = [];

    for (int i = 0; i < requisitions.length; i++) {
      final req = requisitions[i];
      final deptCode = req.hosuDepartment;
      final invId = req.hosuInvestigation;

      final rate = double.tryParse(rateControllers[i].text) ??
          req.investigationRate.toDouble();
      final number = double.tryParse(numberControllers[i].text) ?? 0.0;
      final amount = rate * number;

      final remainingAfterConcession = amount - concessions[i];
      double applied = 0.0;
      String depflag = "N";
      String departmentpackagedivisionvalue = '';
      String? restrictiononumberValue;
      int? balanceNumberValue;

      for (var credit in creditsData) {
        final remaining = remainingMap[credit] ?? 0.0;
        final isDepartmentMatch =
            credit.departmentwise == 'Y' && credit.departmentCode == deptCode;
        final isInvestigationEligible =
            credit.investigationList.contains(invId);
        final isGlobal = credit.departmentwise == 'N';

        if ((isDepartmentMatch && isInvestigationEligible) || isGlobal) {
          // Assign department/credit info for this requisition
          departmentpackagedivisionvalue = credit.departmentpackagedivision;
          restrictiononumberValue = credit.restrictiononumberValue;
          balanceNumberValue = credit.balanceNumberValue;

          // Determine how much credit can be applied
          double remainingToApply = remainingAfterConcession;
          double used =
              remainingToApply < remaining ? remainingToApply : remaining;

          // Deduct from this credit only
          remainingMap[credit] = (remaining - used).clamp(0.0, double.infinity);

          applied = used;
          depflag = isDepartmentMatch ? "Y" : "N";

          break; // stop after applying one matching credit
        }
      }
      restrictiononumbers.add(restrictiononumberValue ?? '');
      balanceNumbers.add(balanceNumberValue ?? 0);
      departmentpackagedivision.add(departmentpackagedivisionvalue);
      departmentwisecredit.add(depflag);
      credits.add(applied.round());
    }

    return credits;
  }

  List<int> _calculateConcessions() {
    departmentwiseconcession = [];
    final billingState = Provider.of<IPBillingState>(context, listen: false);
    final List<DepartmentConcessionInfo> concessionsData =
        billingState.departmentConcessionList;

    // Create a working copy of remaining amounts per dept code
    final Map<int, double> remainingMap = {
      for (var c in concessionsData) c.departmentCode: c.amount
    };

    List<int> concessions = [];

    for (int i = 0; i < requisitions.length; i++) {
      final req = requisitions[i];
      final deptCode = req.hosuDepartmentCategory;
      final invId = req.hosuInvestigation;

      final rate = double.tryParse(rateControllers[i].text) ??
          req.investigationRate.toDouble();
      final number = double.tryParse(numberControllers[i].text) ?? 0.0;
      final amount = rate * number;

      double applied = 0.0;
      String depflag = "N";

      for (var concession in concessionsData) {
        final amountorpercentagevalue = concession.amountorpercentagevalue;
        final remaining = remainingMap[concession.departmentCode] ?? 0.0;

        final isDepartmentMatch = concession.departmentCode == deptCode;
        final isGlobal =
            concession.departmentCode == -1 && concession.departmentwise == 'N';
        final isInvestigationEligible =
            concession.investigationList.contains(invId);

        // Department-wise concession with valid investigation
        if (isDepartmentMatch &&
            concession.departmentwise == 'Y' &&
            isInvestigationEligible) {
          if (amountorpercentagevalue == 'P') {
            final percent = remaining;
            final calculatedPercentageValue = (percent / 100) * amount;
            applied = calculatedPercentageValue > amount
                ? amount
                : calculatedPercentageValue;
          } else {
            applied = amount < remaining ? amount : remaining;
            remainingMap[concession.departmentCode] =
                (remaining - applied).clamp(0.0, double.infinity);
          }

          depflag = "Y";
          break;
        }

        // Global concession (apply to all investigations)
        if (isGlobal) {
          if (amountorpercentagevalue == 'P') {
            final percent = remaining;
            final calculatedPercentageValue = (percent / 100) * amount;
            applied = calculatedPercentageValue > amount
                ? amount
                : calculatedPercentageValue;
          } else {
            applied = amount < remaining ? amount : remaining;
            remainingMap[concession.departmentCode] =
                (remaining - applied).clamp(0.0, double.infinity);
          }

          depflag = "N";
          break;
        }
      }
      departmentwiseconcession.add(depflag);
      concessions.add(applied.round());
    }

    return concessions;
  }

  void _calculateTotals() {
    totalAmount = 0.0;
    totalConcessionValue = 0.0;
    totalCredit = 0.0;
    totalCashes = 0.0;

    // Calculate concessions and credits dynamically
    List<int> concessions = _calculateConcessions();
    List<int> credits = _calculateCredits(concessions);

    for (int i = 0; i < requisitions.length; i++) {
      // final rate = requisitions[i].investigationRate.toDouble();
      final rate = double.tryParse(rateControllers[i].text) ??
          requisitions[i].investigationRate.toDouble();
      final number = double.tryParse(numberControllers[i].text) ?? 0.0;

      final amount = rate * number;
      final concession = concessions[i];
      final credit = credits[i];
      // final remaining =
      //     (amount - concession - credit).clamp(0.0, double.infinity);

//------------above is the old code----------------------------------------------

      // double remaining = 0;
      // if (departmentpackagedivision[i] == 'I'&& restrictiononumbers[i] == 'N' ){
      //   remaining = 0;
      // } else if (departmentpackagedivision[i] == 'I'&& restrictiononumbers[i] == 'Y' && balanceNumbers[i] > 0) {
      //    remaining = 0;
      // } else{
      //   remaining = (amount - concession - credit).clamp(0.0, double.infinity);
      // }

      int remaining = (departmentpackagedivision[i] == 'I' &&
              (restrictiononumbers[i] == 'N' ||
                  (restrictiononumbers[i] == 'Y' && balanceNumbers[i] > 0)))
          ? 0
          : (amount - concession - credit).clamp(0.0, double.infinity).round();

      totalAmount += amount;
      totalConcessionValue += concession;
      totalCredit += credit;
      totalCashes += remaining;
    }
  }

  double getResponsiveFontSize(double baseSize) {
    final screenWidth = MediaQuery.of(context).size.width;
    if (screenWidth <= 600) {
      return baseSize;
    } else if (screenWidth <= 1200) {
      return baseSize * 1.2;
    } else {
      return baseSize * 1.3;
    }
  }

  List<DepartmentCreditInfo?> _showcreditdetails() {
    final billingState = Provider.of<IPBillingState>(context, listen: false);
    final List<DepartmentCreditInfo> creditData =
        billingState.departmentCreditList;

    final Map<int, double> remainingMap = {
      for (var c in creditData) c.departmentCode: c.amount
    };

    List<DepartmentCreditInfo?> creditDetails = [];

    for (int i = 0; i < requisitions.length; i++) {
      final req = requisitions[i];
      final deptCode = req.hosuDepartment;
      final invId = req.hosuInvestigation;

      final rate = double.tryParse(rateControllers[i].text) ??
          req.investigationRate.toDouble();
      final number = double.tryParse(numberControllers[i].text) ?? 0.0;
      final amount = rate * number;

      DepartmentCreditInfo? applied;

      for (var credit in creditData) {
        final remaining = remainingMap[credit.departmentCode] ?? 0.0;

        final isDepartmentMatch = credit.departmentCode == deptCode;
        final isGlobal =
            credit.departmentCode == -1 && credit.departmentwise == 'N';
        final isInvestigationEligible =
            credit.investigationList.contains(invId);

        if ((isDepartmentMatch &&
                credit.departmentwise == 'Y' &&
                isInvestigationEligible) ||
            isGlobal) {
          // Calculate how much can be applied
          final toApply = amount < remaining ? amount : remaining;

          if (toApply > 0) {
            applied = credit;
            remainingMap[credit.departmentCode] =
                (remaining - toApply).clamp(0.0, double.infinity);

            break; // Stop after first valid match
          }
        }
      }

      creditDetails.add(applied);
    }

    return creditDetails;
  }

  List<DepartmentConcessionInfo?> _showconcessiondetails() {
    final billingState = Provider.of<IPBillingState>(context, listen: false);
    final List<DepartmentConcessionInfo> creditData =
        billingState.departmentConcessionList;

    final Map<int, double> remainingMap = {
      for (var c in creditData) c.departmentCode: c.amount
    };

    List<DepartmentConcessionInfo?> concessionDetails = [];

    for (int i = 0; i < requisitions.length; i++) {
      final req = requisitions[i];
      final deptCode = req.hosuDepartment;
      final invId = req.hosuInvestigation;

      final rate = double.tryParse(rateControllers[i].text) ??
          req.investigationRate.toDouble();
      final number = double.tryParse(numberControllers[i].text) ?? 0.0;
      final amount = rate * number;

      DepartmentConcessionInfo? applied;

      for (var concession in creditData) {
        final remaining = remainingMap[concession.departmentCode] ?? 0.0;

        final isDepartmentMatch = concession.departmentCode == deptCode;
        final isGlobal =
            concession.departmentCode == -1 && concession.departmentwise == 'N';
        final isInvestigationEligible =
            concession.investigationList.contains(invId);

        if ((isDepartmentMatch &&
                concession.departmentwise == 'Y' &&
                isInvestigationEligible) ||
            isGlobal) {
          // Calculate how much can be applied
          final toApply = amount < remaining ? amount : remaining;

          if (toApply > 0) {
            applied = concession;
            remainingMap[concession.departmentCode] =
                (remaining - toApply).clamp(0.0, double.infinity);

            break; // Stop after first valid match
          }
        }
      }

      concessionDetails.add(applied);
    }

    return concessionDetails;
  }

  Future<double> callNewRateForAddNewRow(hosuinvestigation) async {
    final newRateResult =
        await newInvestigationRateController.fetchingInvRateOnly(
            ipPatient: widget.patient,
            whichScreen: 'IPBILLING',
            hosuinvestigation: hosuinvestigation);
    return newRateResult;
  }

  Widget Normal() {
    List<int> concessions = _calculateConcessions();
    List<int> creditAmount = _calculateCredits(concessions);

    bool showcreditcolor = creditAmount.any((c) => c > 0);
    bool showconcessioncolor = concessions.any((c) => c > 0);

    List<DepartmentCreditInfo?> creditdetail = _showcreditdetails();
    List<DepartmentConcessionInfo?> concessiondetail = _showconcessiondetails();
    _calculateTotals();

    return SizedBox(
        height: 805,
        child: Column(children: [
          Stack(
            children: [
              Container(
                padding: const EdgeInsets.all(5),
                //  height: 320,
                height: 370,
                //height: MediaQuery.of(context).size.height * 0.78,
                decoration: BoxDecoration(
                  border: Border.all(
                    color:
                        Colors.blueGrey.shade200, // Set the color of the border
                    width: 1.0, // Set the width of the border
                  ),
                  borderRadius: BorderRadius.circular(
                      0), // Optional: if you want rounded corners
                ),
                child: Center(
                  child: SingleChildScrollView(
                    child: ConstrainedBox(
                      constraints:
                          const BoxConstraints(maxWidth: double.infinity),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 5),
                        child: Column(
                          children: [
                            SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              controller: ipscrolling,
                              child: requisitions.isNotEmpty
                                  ? Theme(
                                      data: Theme.of(context).copyWith(
                                        dataTableTheme:
                                            const DataTableThemeData(
                                          dataRowMinHeight:
                                              47, // Set your preferred row height
                                          dataRowMaxHeight: 47,
                                        ),
                                      ),
                                      child: DataTable(
                                        columnSpacing: 10,
                                        border:
                                            TableBorder.all(color: Colors.grey),
                                        showBottomBorder: true,
                                        headingRowHeight: 30,
                                        headingRowColor:
                                            MaterialStateProperty.all(
                                          Colors.grey.shade100,
                                        ),
                                        columns: columns.map((col) {
                                          if (col == 'Name') {
                                            return DataColumn(
                                              label: SizedBox(
                                                width: columnWidths['Name'],
                                                child: Text(
                                                  col,
                                                  textAlign: TextAlign.left,
                                                  style: TextStyle(
                                                    fontSize:
                                                        getResponsiveFontSize(
                                                            11),
                                                    color: Colors.black,
                                                    fontWeight: FontWeight.w400,
                                                  ),
                                                ),
                                              ),
                                            );
                                          } else if (col ==
                                              'Performed Consultant') {
                                            return DataColumn(
                                              label: Container(
                                                alignment: Alignment.centerLeft,
                                                width: columnWidths[
                                                    'Performing By'],
                                                child: Text(
                                                  col,
                                                  textAlign: TextAlign.left,
                                                  style: TextStyle(
                                                    fontSize:
                                                        getResponsiveFontSize(
                                                            11),
                                                    color: Colors.black,
                                                    fontWeight: FontWeight.w400,
                                                  ),
                                                ),
                                              ),
                                            );
                                          } else if (col == 'Delete') {
                                            return DataColumn(
                                              label: SizedBox(
                                                width: columnWidths['Delete'],
                                                child: Text(
                                                  col,
                                                  textAlign: TextAlign.center,
                                                  style: TextStyle(
                                                    fontSize:
                                                        getResponsiveFontSize(
                                                            11),
                                                    color: Colors.black,
                                                    fontWeight: FontWeight.w400,
                                                  ),
                                                ),
                                              ),
                                            );
                                          } else if (col == 'Concession') {
                                            return DataColumn(
                                              label: SizedBox(
                                                width:
                                                    columnWidths['Concession'],
                                                child: Text(
                                                  col,
                                                  textAlign: TextAlign.right,
                                                  style: TextStyle(
                                                    fontSize:
                                                        getResponsiveFontSize(
                                                            11),
                                                    color:
                                                        showconcessioncolor ==
                                                                true
                                                            ? const Color
                                                                .fromARGB(
                                                                255, 5, 133, 9)
                                                            : Colors.black,
                                                    fontWeight: FontWeight.w400,
                                                  ),
                                                ),
                                              ),
                                            );
                                          } else if (col == 'Credit') {
                                            return DataColumn(
                                              label: SizedBox(
                                                width: columnWidths['Credit'],
                                                child: Text(
                                                  col,
                                                  textAlign: TextAlign.end,
                                                  style: TextStyle(
                                                    fontSize:
                                                        getResponsiveFontSize(
                                                            11),
                                                    color: showcreditcolor ==
                                                            true
                                                        ? const Color.fromARGB(
                                                            255, 4, 17, 143)
                                                        : Colors.black,
                                                    fontWeight: FontWeight.w400,
                                                  ),
                                                ),
                                              ),
                                            );
                                          } else {
                                            return DataColumn(
                                              label: SizedBox(
                                                width: columnWidths[col] ?? 80,
                                                child: Text(
                                                  textAlign: TextAlign.right,
                                                  col,
                                                  style: TextStyle(
                                                    fontSize:
                                                        getResponsiveFontSize(
                                                            11),
                                                    color: Colors.black,
                                                    fontWeight: FontWeight.w400,
                                                  ),
                                                ),
                                              ),
                                            );
                                          }
                                        }).toList(),
                                        rows: List.generate(
                                            requisitions.length + 1, (index) {
                                          if (index < requisitions.length) {
                                            final requisition =
                                                requisitions[index];
                                            final numberController =
                                                numberControllers[index];

                                            final ratecontroller =
                                                rateControllers[index];

                                            final departmentconcession =
                                                departmentwiseconcession[index];
                                            final departmentcredit =
                                                departmentwisecredit[index];
                                            final departmentpackagedivisionValues =
                                                departmentpackagedivision[
                                                    index];
                                            final restrictiononumberValue =
                                                restrictiononumbers[index];
                                            final balanceNumberValue =
                                                balanceNumbers[index];
                                            final concessionController =
                                                concessionControllers[index];
                                            final creditController =
                                                creditControllers[index];
                                            final remarksController =
                                                RemarksControllers[index];

                                            final IPPerformingDoctorController =
                                                IPPerformingDoctorControllers[
                                                    index];
                                            final ipShowPerformedDoctors =
                                                ipShowPerformedDoctor[index];
                                            final concession =
                                                concessions[index];
                                            final creditdata =
                                                creditdetail.length > index
                                                    ? creditdetail[index]
                                                    : null;
                                            final concessiondata =
                                                concessiondetail.length > index
                                                    ? creditdetail[index]
                                                    : null;
                                            void updateAmountAndCash() =>
                                                setState(() {
                                                  Provider.of<IPBillingState>(
                                                          context,
                                                          listen: false)
                                                      .clearAllItems();
                                                });

                                            numberController.addListener(
                                                updateAmountAndCash);
                                            ratecontroller.addListener(
                                                updateAmountAndCash);
                                            concessionController.addListener(
                                                updateAmountAndCash);
                                            creditController.addListener(
                                                updateAmountAndCash);

                                            IPPerformingDoctorController
                                                .addListener(
                                                    updateAmountAndCash);
                                            remarksController.addListener(
                                                updateAmountAndCash);

                                            // final sendingIPDoctorName =
                                            //     requisition
                                            //             .doctorRequired!.isEmpty
                                            //         ? IPDoctorControllers[index]
                                            //             .text
                                            //             .trim()
                                            //         : (requisition
                                            //                 .doctorRequired ??
                                            //             '');

//------------------------------------------------------------------------------------------------

                                            final sendingperformingIPDoctorCode =
                                                IPperformingdoctorscode[index];

                                            final rateText =
                                                ratecontroller.text.trim();

                                            final rate =
                                                double.tryParse(rateText) ??
                                                    requisition
                                                        .investigationRate
                                                        .toDouble();
                                            final donottypable = rate == 0;

                                            final number = double.tryParse(
                                                    numberController.text) ??
                                                1;
                                            // final concession =
                                            //  double.tryParse(concessionController.text) ?? 0.0;
                                            final credit = creditAmount[index];

                                            final amount = rate * number;

                                            // final cash = (amount -
                                            //         concession -
                                            //         credit)
                                            //     .clamp(0.0, double.infinity);

                                            // double cash = 0;
                                            // if (departmentpackagedivisionValues ==
                                            //     'I' && restrictiononumberValue  == 'Y' && balanceNumberValue > 0 ) {
                                            //   cash = 0;
                                            // } else {
                                            //   cash = (amount -
                                            //           concession -
                                            //           credit)
                                            //       .clamp(0.0, double.infinity);
                                            // }

                                            int cash = (departmentpackagedivisionValues ==
                                                        'I' &&
                                                    (restrictiononumberValue ==
                                                            'N' ||
                                                        (restrictiononumberValue ==
                                                                'Y' &&
                                                            balanceNumberValue >
                                                                0)))
                                                ? 0
                                                : (amount - concession - credit)
                                                    .clamp(0.0, double.infinity)
                                                    .round();
                                            final collectionTypeDetails =
                                                showIcon(requisition);
                                            final item = IPSelectedItem(
                                                investigationname: requisition
                                                    .investigationName,
                                                noOfInvestigation:
                                                    number.toInt(),
                                                investigationrate: rate.toInt(),
                                                // investigationCharge: requisition
                                                //   .investigationCharge
                                                //   .toInt(),
                                                //investigationCharge: amount.toInt(),
                                                investigationCharge:
                                                    amount.toInt(),
                                                //(requisition.investigationCharge ?? 0).toInt(),

                                                hopaConcession:
                                                    requisition.hopaConcession ??
                                                        0,
                                                hopaCredit: creditdata?.hopacredit ??
                                                    requisition.hopaCredit ??
                                                    0,
                                                paidamount: cash,
                                                hosuhospital: sectiondata,
                                                hosufinancialyear:
                                                    finanacialyeardata,
                                                code: pid,
                                                hoenRequisition:
                                                    requisition.hoenRequisition ??
                                                        0,
                                                hopaProvisionalDetails: requisition
                                                        .hopaProvisionalDetails ??
                                                    0,
                                                hosuDoctor:
                                                    sendingperformingIPDoctorCode,
                                                // accountDate: requisition
                                                //     .accountDate
                                                //     .toString(),
                                                accountDate: requisition.accountDate
                                                        ?.toString() ??
                                                    '',
                                                // requisitionDate: requisition
                                                //     .requisitionDate
                                                //     .toString(),
                                                requisitionDate: requisition
                                                        .requisitionDate
                                                        ?.toString() ??
                                                    '',
                                                requisitionStatus:
                                                    requisition.requisitionStatus ??
                                                        '',
                                                hosuDepartment:
                                                    requisition.hosuDepartment ??
                                                        0,
                                                departmentName:
                                                    requisition.departmentName ??
                                                        '',
                                                hosuSubDepartment:
                                                    requisition.hosuSubDepartment ?? 0,
                                                subDepartmentName: requisition.hosuSubDepartment.toString(),
                                                hosuInvestigation: requisition.hosuInvestigation ?? 0,
                                                hosuOt: requisition.hosuOt ?? 0,
                                                hosuConcession: requisition.hosuConcession ?? 0,
                                                hosuAuthorisor: requisition.hosuAuthorisor ?? 0,
                                                // investigationrate: requisition
                                                //     .investigationRate
                                                //     .toInt(),

                                                // concessionPercentage: requisition
                                                //     .concessionPercentage!
                                                //     .toInt(),
                                                concessionPercentage: (requisition.concessionPercentage ?? 0).toInt(),
                                                concessionamount: concession,
                                                // investigationAmount: requisition
                                                //     .investigationAmount!
                                                //     .toInt(),
                                                investigationAmount: (requisition.investigationAmount ?? 0).toInt(),
                                                entryUserId: widget.user.data?.userdata.suuser ?? 0,
                                                remarks: remarksController.text,
                                                hopapatient: requisition.hopaPatient ?? 0,
                                                hosuCredit: requisition.hosuCredit ?? 0,
                                                rateEditable: requisition.rateEditable ?? '',
                                                requisitionNo: requisition.requisitionNo ?? 0,
                                                // doctorRequired:
                                                //     requisition.doctorRequired!,

                                                collectionType: requisition.collectiontype ?? '',
                                                doctorProtect: requisition.doctorProtect ?? 0,
                                                departmentWiseCredit: departmentcredit,
                                                departmentWiseConcession: departmentconcession,
                                                // departmentConcession: requisition
                                                //     .departmentConcession!
                                                //     .toInt(), // Initial value, adjust as needed
                                                // departmentCredit: requisition
                                                //     .departmentCredit!
                                                //     .toInt(), // Initial value, adjust as needed

                                                departmentCredit: credit,
                                                departmentConcession: concession,
                                                hosuDepartmentCategory: requisition.hosuDepartmentCategory ?? 0,
                                                hopaCoRequisition: requisition.hopaCoRequisition ?? 0,
                                                creditBill: requisition.creditBill ?? '',
                                                creditDueCash: requisition.creditDueCash ?? '',
                                                creditPackageDivision: creditdata?.creditpackagedivision ?? requisition.creditPackageDivision ?? '',
                                                departmentPackageDivision: creditdata?.departmentpackagedivision ?? requisition.departmentPackageDivision ?? '',
                                                patientCode: requisition.patientCode ?? 0,
                                                additionalCredit: (requisition.additionalCredit ?? 0).toInt(),
                                                creditType: creditdata?.credittype ?? requisition.creditType ?? "",
                                                creditamount: credit,
                                                restrictionOnNumber: requisition.restrictionOnNumber ?? '',
                                                homrps: requisition.homrps ?? 0);

                                            final billingState =
                                                Provider.of<IPBillingState>(
                                                    context,
                                                    listen: false);
                                            if (!billingState.selectedItems.any(
                                                (existingItem) =>
                                                    existingItem
                                                            .investigationname ==
                                                        item
                                                            .investigationname &&
                                                    existingItem
                                                            .hosuInvestigation ==
                                                        item.hosuInvestigation)) {
                                              billingState.addItem(
                                                  item); // Adding the item to the state
                                            } else {}
                                            // Color color;

                                            return DataRow(cells: [
                                              DataCell(SizedBox(
                                                width: columnWidths['Name'],
                                                child: Container(
                                                  decoration: BoxDecoration(
                                                    border: Border(
                                                      left: BorderSide(
                                                          color: concession > 0
                                                              ? const Color
                                                                  .fromARGB(255,
                                                                  5, 133, 9)
                                                              : Colors.white,
                                                          width:
                                                              3), // Left edge color
                                                      right: BorderSide(
                                                          color: credit > 0
                                                              ? const Color
                                                                  .fromARGB(255,
                                                                  4, 17, 143)
                                                              : Colors.white,
                                                          width: 3),
                                                    ),
                                                  ),
                                                  padding: const EdgeInsets
                                                      .symmetric(horizontal: 8),
                                                  child: Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment.start,
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      collectionTypeIconContainer(
                                                          collectionTypeData:
                                                              collectionTypeDetails),
                                                      const SizedBox(width: 3),
                                                      Expanded(
                                                        child: Text(
                                                          requisition
                                                              .investigationName,
                                                          style: TextStyle(
                                                            color: Colors.black,
                                                            fontSize:
                                                                getResponsiveFontSize(
                                                                    9),
                                                            fontWeight:
                                                                FontWeight.bold,
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              )),
                                              DataCell(Align(
                                                alignment:
                                                    Alignment.centerRight,
                                                child: SizedBox(
                                                  width: columnWidths['No(s)'],
                                                  child: Padding(
                                                    padding:
                                                        const EdgeInsets.only(
                                                            left: 2,
                                                            top: 4,
                                                            bottom: 4),
                                                    child: TextField(
                                                      focusNode:
                                                          numberFocusNodes[
                                                              index],
                                                      controller:
                                                          numberController,
                                                      onSubmitted: (_) {
                                                        if (index + 1 <
                                                            numberFocusNodes
                                                                .length) {
                                                          FocusScope.of(context)
                                                              .requestFocus(
                                                                  numberFocusNodes[
                                                                      index +
                                                                          1]);
                                                        } else {
                                                          FocusScope.of(context)
                                                              .unfocus(); // No more fields; unfocus
                                                        }
                                                      },
                                                      onChanged: (text) {
                                                        final intValue =
                                                            int.tryParse(
                                                                    text) ??
                                                                0;

                                                        // determine the correct maxAllowed
                                                        final bool
                                                            needsRestriction =
                                                            departmentpackagedivision[index] == 'I' &&
                                                                restrictiononumbers[
                                                                        index] ==
                                                                    'Y' &&
                                                                balanceNumbers[
                                                                        index] !=
                                                                    0;

                                                        final int maxAllowed =
                                                            needsRestriction
                                                                ? balanceNumbers[
                                                                    index]
                                                                : 999;

                                                        if (intValue >
                                                            maxAllowed) {
                                                          if (context.mounted) {
                                                            CoreConsts()
                                                                .showCustomSnackBar(
                                                              context: context,
                                                              showCloseIcon:
                                                                  false,
                                                              borderColor:
                                                                  ColorConstants
                                                                      .brightOrange,
                                                              message:
                                                                  "Maximum allowed No is $maxAllowed",
                                                              subMessage:
                                                                  "You can only enter up to $maxAllowed for this investigation.",
                                                              color: ColorConstants
                                                                  .brightOrange,
                                                              duration: 2,
                                                            );
                                                          }

                                                          // enforce the limit immediately
                                                          numberController
                                                                  .text =
                                                              maxAllowed
                                                                  .toString();

                                                          // move cursor to end
                                                          numberController
                                                                  .selection =
                                                              TextSelection
                                                                  .fromPosition(
                                                            TextPosition(
                                                                offset:
                                                                    numberController
                                                                        .text
                                                                        .length),
                                                          );
                                                        }

                                                        // update totals
                                                        Provider.of<IPBillingState>(
                                                                context,
                                                                listen: false)
                                                            .clearAllItems();
                                                      },
                                                      enabled: !donottypable,
                                                      decoration:
                                                          InputDecoration(
                                                              isDense:
                                                                  true, // helps reduce extra vertical space
                                                              contentPadding:
                                                                  const EdgeInsets
                                                                      .symmetric(
                                                                      horizontal:
                                                                          6,
                                                                      vertical:
                                                                          12),
                                                              enabledBorder:
                                                                  OutlineInputBorder(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            3),
                                                                borderSide:
                                                                    BorderSide(
                                                                  color: (numberController
                                                                              .text
                                                                              .isEmpty ||
                                                                          (int.tryParse(numberController.text) ?? 0) ==
                                                                              0)
                                                                      ? Colors
                                                                          .red
                                                                      : Colors
                                                                          .grey, // 🔴 empty → red
                                                                  width: 1,
                                                                ),
                                                              ),
                                                              focusedBorder:
                                                                  OutlineInputBorder(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            3),
                                                                borderSide:
                                                                    BorderSide(
                                                                  color: (numberController
                                                                              .text
                                                                              .isEmpty ||
                                                                          (int.tryParse(numberController.text) ?? 0) ==
                                                                              0)
                                                                      ? Colors
                                                                          .red
                                                                      : Colors
                                                                          .blue, // 🔴 empty → red
                                                                  width: 1.5,
                                                                ),
                                                              ),
                                                              border:
                                                                  OutlineInputBorder(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            3), // No rounding on corners (set as zero)
                                                              )),
                                                      keyboardType:
                                                          TextInputType.number,
                                                      inputFormatters: [
                                                        FilteringTextInputFormatter
                                                            .digitsOnly,
                                                      ],
                                                      textAlign:
                                                          TextAlign.right,
                                                      style: TextStyle(
                                                        fontSize:
                                                            getResponsiveFontSize(
                                                                12),
                                                        fontWeight:
                                                            FontWeight.bold,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              )),
                                              DataCell(
                                                Align(
                                                  alignment:
                                                      Alignment.centerRight,
                                                  child: Container(
                                                    width: columnWidths['Rate'],
                                                    alignment:
                                                        Alignment.centerRight,
                                                    child: requisition
                                                                .rateEditable ==
                                                            'Y'
                                                        ? Padding(
                                                            padding:
                                                                const EdgeInsets
                                                                    .only(
                                                                    top: 3,
                                                                    bottom: 3,
                                                                    left: 2),
                                                            child: TextField(
                                                              controller:
                                                                  ratecontroller,
                                                              keyboardType:
                                                                  TextInputType
                                                                      .number,
                                                              inputFormatters: [
                                                                FilteringTextInputFormatter
                                                                    .digitsOnly,
                                                                LengthLimitingTextInputFormatter(
                                                                    9),
                                                              ],
                                                              textAlign:
                                                                  TextAlign
                                                                      .right,
                                                              style: TextStyle(
                                                                fontSize:
                                                                    getResponsiveFontSize(
                                                                        12),
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold,
                                                              ),
                                                              decoration:
                                                                  InputDecoration(
                                                                      enabledBorder:
                                                                          OutlineInputBorder(
                                                                        borderSide:
                                                                            BorderSide(
                                                                          color: (ratecontroller.text.isEmpty)
                                                                              ? Colors.red
                                                                              : Colors.grey,
                                                                        ),
                                                                      ),
                                                                      focusedBorder:
                                                                          OutlineInputBorder(
                                                                        borderSide:
                                                                            BorderSide(
                                                                          color: (ratecontroller.text.isEmpty)
                                                                              ? Colors.red
                                                                              : Colors.blue,
                                                                          width:
                                                                              2,
                                                                        ),
                                                                      ),
                                                                      isDense:
                                                                          true, // <-- makes the field more compact and avoids overflow
                                                                      contentPadding: const EdgeInsets
                                                                          .symmetric(
                                                                          vertical:
                                                                              8,
                                                                          horizontal:
                                                                              8), // <-- fix!
                                                                      border:
                                                                          OutlineInputBorder(
                                                                        borderRadius:
                                                                            BorderRadius.circular(3), // No rounding on corners (set as zero)
                                                                        borderSide:
                                                                            const BorderSide(
                                                                          color:
                                                                              Colors.grey, // Change the color as needed
                                                                          width:
                                                                              1.0, // Adjust the width if necessary
                                                                        ),
                                                                      )),
                                                              onChanged:
                                                                  (newValue) {
                                                                rateFieldsEmpty[
                                                                        index] =
                                                                    newValue
                                                                        .trim()
                                                                        .isEmpty;
                                                              },
                                                            ),
                                                          )
                                                        : Text(
                                                            currency.format(
                                                                rate.round()),
                                                            style: TextStyle(
                                                              fontSize:
                                                                  getResponsiveFontSize(
                                                                      12),
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold,
                                                            ),
                                                          ),
                                                  ),
                                                ),
                                              ),
                                              DataCell(Container(
                                                width: columnWidths['Amount'],
                                                alignment:
                                                    Alignment.centerRight,
                                                child: Text(
                                                  //  (rate * number).toStringAsFixed(2),
                                                  currency
                                                      .format(amount.round()),
                                                  style: TextStyle(
                                                      fontSize:
                                                          getResponsiveFontSize(
                                                              12),
                                                      fontWeight:
                                                          FontWeight.bold),
                                                ),
                                              )),
                                              DataCell(Align(
                                                alignment:
                                                    Alignment.centerRight,
                                                child: Container(
                                                  width: columnWidths[
                                                      'Concession'],
                                                  padding:
                                                      const EdgeInsets.only(
                                                          top: 8,
                                                          bottom: 8,
                                                          right: 2),
                                                  height: double.infinity,
                                                  color: concession > 0
                                                      ? const Color.fromARGB(
                                                          255, 5, 133, 9)
                                                      : Colors.white,
                                                  child: Text(
                                                    currency.format(concession),
                                                    textAlign: TextAlign.right,
                                                    style: TextStyle(
                                                      color: concession > 0
                                                          ? Colors.white
                                                          : Colors.black,
                                                      fontSize:
                                                          getResponsiveFontSize(
                                                              12),
                                                      fontWeight:
                                                          FontWeight.bold,
                                                    ),
                                                  ),
                                                ),
                                              )),
                                              DataCell(Container(
                                                padding: const EdgeInsets.only(
                                                    top: 8,
                                                    bottom: 8,
                                                    right: 2),
                                                color: credit > 0
                                                    ? const Color.fromARGB(
                                                        255, 4, 17, 143)
                                                    : Colors.white,
                                                width: columnWidths['Credit'],
                                                child: Text(
                                                  currency.format(credit),
                                                  textAlign: TextAlign.right,
                                                  style: TextStyle(
                                                      color: credit > 0
                                                          ? Colors.white
                                                          : Colors.black,
                                                      fontSize:
                                                          getResponsiveFontSize(
                                                              12),
                                                      fontWeight:
                                                          FontWeight.bold),
                                                ),
                                              )),
                                              DataCell(Container(
                                                width: columnWidths['Cash'],
                                                alignment:
                                                    Alignment.centerRight,
                                                child: Text(
                                                  currency.format(cash),
                                                  style: TextStyle(
                                                    fontSize:
                                                        getResponsiveFontSize(
                                                            12),
                                                    fontWeight: FontWeight.bold,
                                                    color: (totalCredit > 0 &&
                                                            totalCashes > 0)
                                                        ? Colors.red
                                                        : Colors.black,
                                                  ),
                                                ),
                                              )),
                                              DataCell(
                                                Row(
                                                  children: [
                                                    if (ipShowPerformedDoctors
                                                            .isNotEmpty &&
                                                        ipShowPerformedDoctors !=
                                                            'N')
                                                      SizedBox(
                                                        width: columnWidths[
                                                            'Performing By'],
                                                        child: Padding(
                                                          padding:
                                                              const EdgeInsets
                                                                  .all(4.0),
                                                          child:
                                                              CustomTextField(
                                                            contentpadding:
                                                                const EdgeInsets
                                                                    .symmetric(
                                                                    horizontal:
                                                                        7,
                                                                    vertical:
                                                                        8),
                                                            prefixIcon:
                                                                FontAwesomeIcons
                                                                    .userDoctor,
                                                            prefixiconcolor:
                                                                ColorConstants
                                                                    .brightRed,
                                                            label:
                                                                'Select Consultant',
                                                            controller:
                                                                IPPerformingDoctorControllers[
                                                                    index],
                                                            readOnly: true,
                                                            onTap: () async {
                                                              // Show loader
                                                              showDialog(
                                                                context:
                                                                    context,
                                                                barrierDismissible:
                                                                    false,
                                                                builder:
                                                                    (context) =>
                                                                        const Center(
                                                                  child:
                                                                      CustomProgressIndicator(),
                                                                ),
                                                              );

                                                              try {
                                                                int hopapatient =
                                                                    widget.patient
                                                                            .hopapatient ??
                                                                        0;
                                                                final result =
                                                                    await opipdoctorlistcontroller
                                                                        .OPIPdoctorCards(
                                                                  hopapatient,
                                                                  'A',
                                                                );

                                                                // Close loader BEFORE opening bottom sheet
                                                                if (context
                                                                    .mounted) {
                                                                  Navigator.of(
                                                                          context,
                                                                          rootNavigator:
                                                                              true)
                                                                      .pop();
                                                                }

                                                                if (result !=
                                                                        null &&
                                                                    result
                                                                        .data
                                                                        .allDoctorList
                                                                        .isNotEmpty) {
                                                                  setState(() {
                                                                    OPIPdoctorslist =
                                                                        result;

                                                                    // Set initial value only if doctorname is available and controller is empty
                                                                    if (requisition
                                                                            .doctorname
                                                                            .toString()
                                                                            .isNotEmpty &&
                                                                        IPPerformingDoctorControllers[index]
                                                                            .text
                                                                            .isEmpty) {
                                                                      IPPerformingDoctorControllers[index]
                                                                              .text =
                                                                          requisition
                                                                              .doctorname
                                                                              .toString();
                                                                    }
                                                                  });

                                                                  openConsultant(
                                                                    context,
                                                                    widget.user,
                                                                    result,
                                                                    'Performing Consultants',
                                                                    (Doctor
                                                                        selectedDoctor) {
                                                                      setState(
                                                                          () {
                                                                        IPPerformingDoctorControllers[index].text =
                                                                            selectedDoctor.username;
                                                                        IPperformingdoctorscode[index] = selectedDoctor
                                                                            .hosuconsultant
                                                                            .toInt();
                                                                      });
                                                                    },
                                                                  );
                                                                }
                                                              } catch (e) {
                                                                // Close loader if an error occurs
                                                                if (context
                                                                    .mounted) {
                                                                  Navigator.of(
                                                                          context,
                                                                          rootNavigator:
                                                                              true)
                                                                      .pop();
                                                                }
                                                              }
                                                            },
                                                          ),
                                                        ),
                                                      ),
                                                    const Spacer(),
                                                    CustomIconButton(
                                                      onTap: () {
                                                        showDialog(
                                                          context: context,
                                                          builder: (BuildContext
                                                              context) {
                                                            // return RemarksDialog();
                                                            return RemarksDialog(
                                                              controller:
                                                                  remarksController, // Pass the controller
                                                              onSave: () {},
                                                              onSubmited: () {},
                                                            );
                                                          },
                                                        );
                                                      },
                                                      icon: Icons.comment,
                                                      iconColor: Provider.of<
                                                                  ColorNotifier>(
                                                              context)
                                                          .selectedColor,
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              DataCell(Container(
                                                alignment: Alignment.center,
                                                child: CustomIconButton(
                                                  onTap: () {
                                                    showLeaveWithoutConsultingDialog
                                                        .show(
                                                      context: context,
                                                      confirmButtonColor:
                                                          Colors.white,
                                                      headerBackgroundColor:
                                                          Colors
                                                              .orange.shade600,
                                                      heading:
                                                          'Delete investigation?',
                                                      message:
                                                          'Are you sure you want to Delete this investigation from the list?',
                                                      cancelButtonText: 'No',
                                                      confirmButtonText: 'Yes',
                                                      headingTextColor:
                                                          Colors.white,
                                                      cancelbuttoncolor: Colors
                                                          .orange.shade600,
                                                      confirmbuttontextcolor:
                                                          Colors.grey.shade700,
                                                      cancelButtonTextcolor:
                                                          Colors.white,
                                                      onConfirm: () {
                                                        // Then call setState in the parent widget's context
                                                        WidgetsBinding.instance
                                                            .addPostFrameCallback(
                                                                (_) {
                                                          setState(() {
                                                            if (requisitions
                                                                    .length >
                                                                0) {
                                                              deleteRow(index);
                                                            }
                                                          });
                                                        });
                                                        // Push it back to end
                                                      },
                                                    );
                                                  },
                                                  icon: Icons.delete,
                                                  iconColor: requisitions
                                                              .length ==
                                                          0
                                                      ? Colors
                                                          .grey // Disabled state for only one row
                                                      : Colors.red[600] ??
                                                          Colors.red,
                                                  iconSize:
                                                      MediaQuery.of(context)
                                                                  .size
                                                                  .width <=
                                                              600
                                                          ? 20
                                                          : 24,
                                                ),
                                              )),
                                            ]);
                                          } else {
                                            final totalAmount = requisitions
                                                .asMap()
                                                .entries
                                                .fold(0.0, (sum, entry) {
                                              final rate = double.tryParse(
                                                      rateControllers[entry.key]
                                                          .text) ??
                                                  entry.value.investigationRate
                                                      .toDouble();

                                              final number = double.tryParse(
                                                      numberControllers[
                                                              entry.key]
                                                          .text) ??
                                                  0.0;
                                              return sum + (rate * number);
                                            });

                                            final bool
                                                isAllPerformingDoctorValid =
                                                !requisitions
                                                    .asMap()
                                                    .entries
                                                    .any(
                                              (entry) {
                                                final index = entry.key;
                                                return ipShowPerformedDoctor[
                                                            index] ==
                                                        'Y' &&
                                                    IPPerformingDoctorControllers[
                                                            index]
                                                        .text
                                                        .trim()
                                                        .isEmpty;
                                              },
                                            );

                                            IpMainTableModel mainTableModel =
                                                IpMainTableModel(
                                                    ipreceiptamount:
                                                        totalCashes,
                                                    iptotalConcessionValue:
                                                        totalConcessionValue,
                                                    iptotalCredit: totalCredit,
                                                    iptotalamount: totalAmount,
                                                    isAllPerformingDoctorValid:
                                                        isAllPerformingDoctorValid,
                                                    isAnyEditableRateRowIsEmpty:
                                                        rateFieldsEmpty
                                                            .any((e) => e));
                                            widget
                                                .ipScreenModel(mainTableModel);

                                            return DataRow(
                                              color: MaterialStateProperty.all(
                                                  Colors.grey[100]),
                                              cells: [
                                                DataCell(Text(
                                                  'Total',
                                                  style: TextStyle(
                                                    fontSize:
                                                        getResponsiveFontSize(
                                                            14),
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                )),
                                                const DataCell(Text('')),
                                                const DataCell(Text('')),
                                                DataCell(Container(
                                                  alignment:
                                                      Alignment.centerRight,
                                                  child: Text(
                                                    currencyForm.format(
                                                        totalAmount.round()),
                                                    textAlign: TextAlign.right,
                                                    style: TextStyle(
                                                        fontSize:
                                                            getResponsiveFontSize(
                                                                14),
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        color: Colors.black),
                                                  ),
                                                )),
                                                DataCell(Container(
                                                  alignment:
                                                      Alignment.centerRight,
                                                  child: Text(
                                                    currencyForm.format(
                                                        totalConcessionValue
                                                            .round()),
                                                    textAlign: TextAlign.right,
                                                    style: TextStyle(
                                                      fontSize:
                                                          getResponsiveFontSize(
                                                              14),
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      color:
                                                          showconcessioncolor ==
                                                                  true
                                                              ? const Color
                                                                  .fromARGB(255,
                                                                  5, 133, 9)
                                                              : Colors.black,
                                                    ),
                                                  ),
                                                )),
                                                DataCell(Container(
                                                  alignment:
                                                      Alignment.centerRight,
                                                  child: Text(
                                                    currencyForm.format(
                                                        totalCredit.round()),
                                                    textAlign: TextAlign.right,
                                                    style: TextStyle(
                                                      fontSize:
                                                          getResponsiveFontSize(
                                                              14),
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      color: showcreditcolor ==
                                                              true
                                                          ? const Color
                                                              .fromARGB(
                                                              255, 4, 17, 143)
                                                          : Colors.black,
                                                    ),
                                                  ),
                                                )),
                                                DataCell(Container(
                                                  alignment:
                                                      Alignment.centerRight,
                                                  child: Text(
                                                    currencyForm.format(
                                                        totalCashes.round()),
                                                    textAlign: TextAlign.right,
                                                    style: TextStyle(
                                                      fontSize:
                                                          getResponsiveFontSize(
                                                              14),
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      color: (totalCredit > 0 &&
                                                              totalCashes > 0)
                                                          ? Colors.red
                                                          : Colors.black,
                                                    ),
                                                  ),
                                                )),
                                                // Empty cell for the delete icon in the total row

                                                DataCell(Container()),
                                                DataCell(Container()),
                                              ],
                                            );
                                          }
                                        }),
                                      ),
                                    )
                                  : shownodataimageandmessage(
                                      context,
                                      CommonImages.nomessagefound,
                                      120,
                                      170,
                                      'No investigations available',
                                      false,
                                      '',
                                      Colors.grey),
                            ),
                            const SizedBox(
                              height: 5,
                            ),
                            if (showIPaddinvestigation == true &&
                                !(totalCredit > 0 && totalCashes > 0))
                              Align(
                                alignment: Alignment.bottomRight,
                                child: Container(
                                  width: 47,
                                  height: 47,
                                  decoration: BoxDecoration(
                                    color: Provider.of<ColorNotifier>(context)
                                        .selectedColor,
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: Colors.white,
                                      width: 3,
                                    ),
                                    boxShadow: [
                                      BoxShadow(
                                        // ignore: deprecated_member_use
                                        color: Colors.black.withOpacity(0.5),
                                        offset: const Offset(2, 2),
                                        blurRadius: 3,
                                        spreadRadius: 2,
                                      ),
                                    ],
                                  ),
                                  child: CustomIconButton(
                                    onTap: () {
                                      showSearchBottomSheet(context);
                                    },
                                    icon: Icons.add,
                                    iconColor: Colors.white,
                                    iconSize: 25,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              if (requisitions.isNotEmpty && !Platform.isAndroid) ...[
                Positioned(
                  left: 0, // small padding from the edge
                  top: 0, // vertically center-ish
                  bottom: 0,
                  child: SizedBox(
                    width: 40,
                    height: 40,
                    child: Container(
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: ScrollArrow(
                          arrowColor: Colors.white,
                          backgroundColor: Provider.of<ColorNotifier>(context)
                              .selectedColor, // container handles background
                          scrollController: ipscrolling,
                          isLeft: true,
                        ),
                      ),
                    ),
                  ),
                ),
                Positioned(
                  right: 0, // small padding from the edge
                  top: 0, // vertically center-ish
                  bottom: 0,
                  child: SizedBox(
                    width: 40,
                    height: 40,
                    child: Container(
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: ScrollArrow(
                          arrowColor: Colors.white,
                          backgroundColor: Provider.of<ColorNotifier>(context)
                              .selectedColor, // container handles background
                          scrollController: ipscrolling,
                          isLeft: false,
                        ),
                      ),
                    ),
                  ),
                ),
              ]
            ],
          ),

//this is the container where payment tablee-------------------------------------------
        ]));
  }

  void showSearchBottomSheet(BuildContext context) {
    // Sample data, can be replaced with the actual data source
    List<InvestigationsModel> investigations = [];
    List<InvestigationsModel> filteredInvestigations = [];
    final FocusNode investigationsearchfocusnode = FocusNode();
    // Initial search query
    String searchQuery = '';
    List<InvestigationsModel> matched;
    bool isFetching = false;
    final TextEditingController searchBarController = TextEditingController();
    bool hasRequestedFocus = false;
    final ValueNotifier<int?> selectedCodeNotifier = ValueNotifier(null);

    void filterInvestigations(String query) {
      String normalized(String? s) => s?.trim().toLowerCase() ?? '';

      if (query.isEmpty) {
        matched = List.from(investigations);
      } else {
        List<InvestigationsModel> exactMatches =
            investigations.where((investigation) {
          return normalized(investigation.investigationname) ==
                  normalized(query) ||
              investigation.hosuinvestigation.toString().toLowerCase() ==
                  normalized(query) ||
              investigation.departmentname.toString().toLowerCase() ==
                  normalized(query);
        }).toList();

        if (exactMatches.isNotEmpty) {
          matched = exactMatches;
        } else {
          matched = investigations.where((investigation) {
            return normalized(investigation.investigationname)
                    .contains(normalized(query)) ||
                investigation.hosuinvestigation
                    .toString()
                    .toLowerCase()
                    .contains(normalized(query)) ||
                investigation.departmentname
                    .toString()
                    .toLowerCase()
                    .contains(normalized(query));
          }).toList();
        }
      }

      // Separate selected and unselected
      List<InvestigationsModel> selected = [];
      List<InvestigationsModel> unselected = [];

      for (var item in matched) {
        if (requisitions
            .any((r) => r.hosuInvestigation == item.hosuinvestigation)) {
          selected.add(item);
        } else {
          unselected.add(item);
        }
      }

      // Combine: selected at top
      filteredInvestigations = [...selected, ...unselected];
    }

    String letter = '';
    void filterBasedOnAbcd() {
      String normalized(String? s) => s?.trim().toLowerCase() ?? '';
      List<InvestigationsModel> matched;
      // If letter is empty, show all
      if (letter.isEmpty) {
        matched = List.from(investigations);
      } else {
        matched = investigations.where((investigation) {
          final name = normalized(investigation.investigationname);
          return name.startsWith(letter.toLowerCase());
        }).toList();
      }

      // Separate selected and unselected
      List<InvestigationsModel> selected = [];
      List<InvestigationsModel> unselected = [];

      for (var item in matched) {
        if (requisitions
            .any((r) => r.hosuInvestigation == item.hosuinvestigation)) {
          selected.add(item);
        } else {
          unselected.add(item);
        }
      }

      // Combine: selected at top
      setState(() {
        filteredInvestigations = [...selected, ...unselected];
      });
    }

    CustomBottomSheet.show(
      backgroundColor: Colors.white,
      headerText: 'Investigations',
      headerIcon: Icons.query_stats,
      context: context,
      showYourCustomIconOnTap: widget.showinveestigationsearch
          ? () {
              hasRequestedFocus = true;
              investigationsearchfocusnode.unfocus();
              FocusManager.instance.primaryFocus?.unfocus();

              showinvestigationsearch(context, widget.user)
                  .then((selectedHosuInvestigation) {
                if (!context.mounted) return;
                hasRequestedFocus = false;
                if (selectedHosuInvestigation != null) {
                  selectedCodeNotifier.value = selectedHosuInvestigation;
                  searchBarController.text = selectedHosuInvestigation
                      .toString(); //just for showcasing
                }
                if (PlatformUtils.isComputer()) {
                  Future.delayed(const Duration(milliseconds: 100), () {
                    if (investigationsearchfocusnode.canRequestFocus) {
                      investigationsearchfocusnode.requestFocus();
                    }
                  });
                }
              });
            }
          : null,
      showYourCustomIconName: MdiIcons.tagSearch,
      showYourCustomButtonNmae: 'Investigations',
      blinkShowYourCustomButton: true,
      builder: (BuildContext context, ScrollController) {
        return StatefulBuilder(
          builder: (context, setState) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (!isFetching && investigations.isEmpty) {
                isFetching = true;

                InvestigationController.fetchInvestigations().then((data) {
                  if (!context.mounted) return;

                  setState(() {
                    investigations = data;
                    filterInvestigations(searchQuery);
                  });
                });
              }

              if (selectedCodeNotifier.value != null &&
                  investigations.isNotEmpty) {
                final code = selectedCodeNotifier.value!;
                selectedCodeNotifier.value =
                    null; // reset so it doesn't re-trigger

                setState(() {
                  filteredInvestigations = investigations
                      .where((inv) => inv.hosuinvestigation == code)
                      .toList();
                });
              }

              if (!hasRequestedFocus &&
                  investigationsearchfocusnode.canRequestFocus &&
                  PlatformUtils.isComputer()) {
                FocusScope.of(context)
                    .requestFocus(investigationsearchfocusnode);
              }
            });

            return LayoutBuilder(builder: (context, constraints) {
              final double bottomSheetWidth = constraints.maxWidth;
              return Stack(
                children: [
                  SizedBox(
                    child: Padding(
                      padding: const EdgeInsets.only(
                        left: 8,
                        right: 8,
                      ),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: SearchBarWidget(
                                  hintText: 'Search Investigations',
                                  needPopUp: false,
                                  onTapOutside: (_) =>
                                      investigationsearchfocusnode.unfocus(),
                                  needController: false,
                                  externalController: searchBarController,
                                  externalfocusnode:
                                      investigationsearchfocusnode,
                                  onChanged: (query) {
                                    setState(() {
                                      searchQuery = query;
                                      filterInvestigations(query);
                                    });
                                  },
                                  popUpMenu: () async {
                                    return null;
                                  },
                                  onSubmitted: (query) async {
                                    if (query.trim().isEmpty) return;
                                    if (filteredInvestigations.isEmpty) return;

                                    final selectedInvestigation =
                                        filteredInvestigations.length == 1
                                            ? filteredInvestigations.first
                                            : filteredInvestigations.first;

                                    await handleInvestigationSelection(
                                      selectedInvestigation,
                                      setState,
                                      context,
                                      filteredInvestigations,
                                      pendingInvestigations,
                                      requisitions,
                                    );
                                    searchBarController.clear();
                                  },
                                ),
                              ),
                            ],
                          ),
                          // Loading or empty state
                          if (investigations.isEmpty)
                            const Center(child: CustomProgressIndicator())
                          else if (filteredInvestigations.isEmpty)
                            Center(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  const SizedBox(height: 20),
                                  Image.asset(
                                    CommonImages.nomessagefound,
                                    height: 100,
                                    width: 270,
                                  ),
                                  const Text(
                                    'No investigations found',
                                    style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.grey),
                                  ),
                                ],
                              ),
                            )
                          else
                            Expanded(
                              child: Column(
                                children: [
                                  Align(
                                    alignment: Alignment.topRight,
                                    child: Text(
                                      'Selected: ${requisitions.length} / ${investigations.length}',
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 10,
                                        color: Colors.black87,
                                      ),
                                    ),
                                  ),
                                  // Table header

                                  const SizedBox(
                                    height: 3,
                                  ),

                                  Expanded(
                                    child: ListView.builder(
                                      itemCount: filteredInvestigations.length,
                                      itemBuilder: (context, index) {
                                        final requisition =
                                            filteredInvestigations[index];
                                        final alreadyExists = requisitions.any(
                                            (item) =>
                                                item.hosuInvestigation ==
                                                requisition.hosuinvestigation);

                                        // Color textColor = Colors.black;
                                        Color rateColor = ColorConstants()
                                            .hexToColor(
                                                requisition.ratecolor, context);

                                        return Padding(
                                          padding: const EdgeInsets.only(
                                              bottom:
                                                  8), // <-- Gap between rows
                                          child: InkWell(
                                              onTap: () async {
                                                await handleInvestigationSelection(
                                                  requisition,
                                                  setState,
                                                  context,
                                                  filteredInvestigations,
                                                  pendingInvestigations,
                                                  requisitions,
                                                );
                                                searchBarController.clear();
                                              },
                                              child: opipaddinvcarddesign(
                                                context: context,
                                                alreadyExists: alreadyExists,
                                                rateColor: rateColor,
                                                requisition: requisition,
                                                searchQuery: searchQuery,
                                              )),
                                        );
                                      },
                                    ),
                                  ),
                                ],
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                  Align(
                    alignment: Alignment.bottomRight,
                    child: Padding(
                      padding: const EdgeInsets.only(right: 1, bottom: 1),
                      child: DraggableAbcdFilteration(
                        parrentwidth: bottomSheetWidth,
                        onLetterSelected: (selectedLetter) {
                          setState(() {
                            letter = selectedLetter;
                          });
                          filterBasedOnAbcd();
                        },
                      ),
                    ),
                  ),
                ],
              );
            });
          },
        );
      },
    );
  }

  bool _dialogOpen = false;
  Future<void> handleInvestigationSelection(
    InvestigationsModel requisition,
    StateSetter setState,
    BuildContext context,
    List<InvestigationsModel> filteredInvestigations,
    Set<int> pendingInvestigations,
    List requisitions,
  ) async {
    if (_dialogOpen) return;
    final alreadyExists = requisitions.any(
      (item) => item.hosuInvestigation == requisition.hosuinvestigation,
    );
    if (alreadyExists) {
      final index = requisitions.indexWhere(
        (item) => item.hosuInvestigation == requisition.hosuinvestigation,
      );
      if (index != -1) {
        _dialogOpen = true;
        showLeaveWithoutConsultingDialog.show(
          context: context,
          confirmButtonColor: Colors.white,
          headerBackgroundColor: Colors.orange.shade600,
          heading: 'Remove investigation?',
          message:
              'Are you sure you want to remove this investigation from the list?',
          cancelButtonText: 'No',
          confirmButtonText: 'Yes',
          headingTextColor: Colors.white,
          cancelbuttoncolor: Colors.orange.shade600,
          confirmbuttontextcolor: Colors.grey.shade700,
          cancelButtonTextcolor: Colors.white,
          onCancel: () {
            _dialogOpen = false;
          },
          onConfirm: () {
            _dialogOpen = false;
            WidgetsBinding.instance.addPostFrameCallback((_) {
              setState(() {
                deleteRow(index);
                filteredInvestigations.removeWhere(
                  (item) =>
                      item.hosuinvestigation == requisition.hosuinvestigation,
                );
                filteredInvestigations.add(requisition);
              });
            });
          },
        );
      }
    } else {
      if (pendingInvestigations.contains(requisition.hosuinvestigation)) return;
      pendingInvestigations.add(requisition.hosuinvestigation);
      try {
        final requestedInvestigation =
            IpRequestedInvestigations.fromInvestigationModel(requisition);

        int hopapatient = widget.patient.hopapatient ?? 0;
        int hosuinvestigation = requestedInvestigation.hosuInvestigation ?? 0;

        // 🔄 Check if already billed
        final billedMessage = await inv_billed_controller
            .checkInvestigationAlreadyBilled(hopapatient, hosuinvestigation);

        if ((billedMessage ?? '').isNotEmpty) {
          _dialogOpen = true;
          showLeaveWithoutConsultingDialog.show(
            context: context,
            confirmButtonColor: Colors.orange.shade600,
            headerBackgroundColor: Colors.orange.shade600,
            heading: 'Investigation already billed.',
            message: '$billedMessage',
            cancelButtonText: 'Add',
            confirmButtonText: 'Close',
            onConfirm: () {
              _dialogOpen = false;
            },
            onCancel: () async {
              _dialogOpen = false;
              double newRateResult =
                  await callNewRateForAddNewRow(hosuinvestigation);
              setState(() {
                addNewRow(
                  requisition: requestedInvestigation,
                  investigationRateAfterProcedureCall: newRateResult,
                );

                filteredInvestigations.removeWhere(
                  (item) =>
                      item.hosuinvestigation == requisition.hosuinvestigation,
                );

                filteredInvestigations.insert(0, requisition);
              });
            },
            headingTextColor: Colors.white,
            cancelbuttoncolor: Colors.orange.shade600,
            confirmbuttontextcolor: Colors.white,
            cancelButtonTextcolor: Colors.white,
            onlyshowconfirmbutton: false,
          );
          return;
        }

        // ✅ Safe to add
        double newRateResult = await callNewRateForAddNewRow(hosuinvestigation);

        setState(() {
          addNewRow(
            requisition: requestedInvestigation,
            investigationRateAfterProcedureCall: newRateResult,
          );

          filteredInvestigations.removeWhere(
            (item) => item.hosuinvestigation == requisition.hosuinvestigation,
          );

          filteredInvestigations.insert(0, requisition);
        });
      } finally {
        pendingInvestigations
            .remove(requisition.hosuinvestigation); // 🔓 Always unlock
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder<List<IpRequestedInvestigations>?>(
        future: _requestedfuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CustomProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Normal(); // Pass the label here
          } else {
            // Make sure requisitions is not empty before proceeding
            if (requisitions.isEmpty && donotcancel != true) {
              requisitions.addAll(snapshot.data!);
              availableRequisitions.addAll(snapshot.data!);

              for (int i = 0; i < snapshot.data!.length; i++) {
                final requisition = snapshot.data![i];

                numberControllers.add(TextEditingController(
                  text: requisition.noOfInvestigation.toString(),
                ));
                rateControllers.add(TextEditingController(
                  text: requisition.investigationRate.toStringAsFixed(0),
                ));
                concessionControllers.add(TextEditingController(
                  text: requisition.departmentConcession.toString(),
                ));
                RemarksControllers.add(
                  TextEditingController(
                      text: requisition.remarks ??
                          ""), // Use remarks if available
                );

                IPDoctorControllers.add(TextEditingController(
                  text: requisition.doctorname ??
                      requisition.doctorRequired ??
                      '',
                ));

                IPdoctorscode.add(requisition.hosuDoctor ?? 0);

                IPPerformingDoctorControllers.add(TextEditingController(
                  text: requisition.doctorname ??
                      requisition.doctorRequired ??
                      widget.patient.admittedconsultant,
                ));
                IPperformingdoctorscode.add(requisition.hosuDoctor ??
                    widget.patient.admittedconsultantcode ??
                    0);
                ipShowPerformedDoctor.add(requisition.showperformdoctor ?? 'Y');
                creditControllers.add(TextEditingController(
                  text: requisition.departmentCredit.toString(),
                ));

                final focusNode = FocusNode();

                focusNode.addListener(() {
                  final index = numberFocusNodes
                      .indexOf(focusNode); // ← get current index

                  if (index >= 0 && index < numberControllers.length) {
                    if (focusNode.hasFocus &&
                        numberControllers[index].text.trim() == '1') {
                      numberControllers[index].clear();
                    } else if (!focusNode.hasFocus &&
                        numberControllers[index].text.trim().isEmpty) {
                      numberControllers[index].text = '1';
                    }
                  }
                });

                numberFocusNodes.add(focusNode);
              }
            }

            return Normal(); // Pass the label here
          }
        },
      ),
    );
  }
}
