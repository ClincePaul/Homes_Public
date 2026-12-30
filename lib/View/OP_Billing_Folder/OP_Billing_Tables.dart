//above is the orginal code ok ====================================================================
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // Import for input formatters
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:homes/Controllers/Booking_Screen_Controllers/Doctor_List_Controllers.dart';
import 'package:homes/Controllers/OPIP_Common_Controllers/OPIP_Common_DoctorList.dart';
import 'package:homes/Controllers/OPIP_Common_Controllers/opip_common_addrow_inv_rate.dart';
import 'package:homes/Controllers/OP_Billing_Controllers/OP_INV_Bottomsheet_alreadybilledmessage.dart';
import 'package:homes/Controllers/OP_Billing_Controllers/Requested_Investigation_Controller.dart';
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
import 'package:homes/Global_Widgets/OPIP_Common_widgets/OPIP_DoctorList.dart';
import 'package:homes/Global_Widgets/OPIP_Common_widgets/OPIP_Remarks_dialogue_box.dart';
import 'package:homes/Global_Widgets/OPIP_Common_widgets/opip_investigation_card_design/opip_billing_table_cad.dart';
import 'package:homes/Global_Widgets/OPIP_Common_widgets/opip_tax_widgets/tax_table_body_widget.dart';
import 'package:homes/Global_Widgets/OPIP_Common_widgets/opip_tax_widgets/tax_table_header_widget.dart';
import 'package:homes/Global_Widgets/OP_Billing_States/Billing_States.dart';
import 'package:homes/Global_Widgets/PaymentMethodTable/Payment_Methode_Table.dart';
import 'package:homes/Global_Widgets/Scroll_Arrows.dart';
import 'package:homes/Global_Widgets/Search_bars/Filter_SearchBar.dart';
import 'package:homes/Models/Booking_Screen_Models/Doctor_List_Model.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/Models/OP_BillScreen_Models/Main_Table_Model.dart';
import 'package:homes/Models/OP_BillScreen_Models/Patient_Bill_Card_Model.dart';
import 'package:homes/Models/OP_BillScreen_Models/Patient_request_Model.dart';
import 'package:homes/Models/OP_BillScreen_Models/Requested_Investigation_Model.dart';
import 'package:homes/Models/OP_BillScreen_Models/Selected_Item_Model.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:homes/constants/color_consts.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/Providers/Starting_Page_Provider.dart';
import 'package:homes/constants/assets_image_constants.dart';
import 'package:homes/utils/platform_checker/platform_utils.dart';
import 'package:flutter_material_design_icons/flutter_material_design_icons.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../../Controllers/OP_Billing_Controllers/Patient_requestController.dart';
import 'package:homes/constants/footer_codes.dart';

class BillTable extends StatefulWidget {
  final PatientBillingCardModel patient;
  final Function(MainTableModel) opipModel;
  final LoginModel user;
  final void Function(String, int)? doctorselected;
  final bool showinveestigationsearch;

  const BillTable({
    super.key,
    required this.patient,
    required this.opipModel,
    required this.user,
    this.doctorselected,
    required this.showinveestigationsearch,
  });

  @override
  State<BillTable> createState() => BillTableState();
}

class BillTableState extends State<BillTable> {
  final RequestedInvestigationsListController _controller =
      RequestedInvestigationsListController();
  TextEditingController searchControllerss = TextEditingController();
  ScrollController opscrolling = ScrollController();
  late Future<List<RequestedInvestigations>?> _requestedfuture;
  InvestigationAlreadyBilled inv_billed_controller =
      InvestigationAlreadyBilled();

  DoctorsList? OPIPdoctorslist;

  bool donottypable = false;
  bool showaddinvestigation = false;
  bool donotcancel =
      false; //===========> on this if you want to cancel table fully
  int sectiondata = 0;
  int finanacialyeardata = 0;

  //double totalAmount = 0.0;
  double totalConcessionValue = 0.0;
  double totalCredit = 0.0;
  double totalCashes = 0.0;
  double creditsa = 0.0;
  double totalTaxAmount = 0.0; //

  static const columnWidths = {
    'Name': 180.0,
    'No(s)': 70.0,
    'Rate': 95.0,
    'Tax Amount': 110.0,
    'Amount': 110.0,
    'Concession': 110.0,
    'Credit': 110.0,
    'Cash': 110.0,
    'Performing By': 190.0,
    'Delete': 45.0,
  };

  final List<TextEditingController> numberControllers = [];
  final NumberFormat currencyForm = NumberFormat('#,##,##0', 'en_IN');
  final NumberFormat currency = NumberFormat('##0', 'en_IN');
  final List<TextEditingController> concessionControllers = [];
  final List<TextEditingController> creditControllers = [];
  final doctorlistcontroller = DoctorListController();
  final totalTableWidth = columnWidths.values.reduce((a, b) => a + b);
  final opipdoctorlistcontroller = OPIPDoctorListController();
  final newInvestigationRateController = AddNewRowInvestigationRate();

  List<TextEditingController> RemarksControllers = [];
  List<RequestedInvestigations> requisitions = [];
  List<RequestedInvestigations> availableRequisitions = [];
  List<TextEditingController> rateControllers = [];
  List<bool> rateFieldsEmpty = [];

  List<TextEditingController> PerformingDoctorControllers = [];
  List<int> performingdoctorscode = [];
  List<String> showPerformedDoctor = [];
  List<String> deparmentcreditList = [];
  List<String> departmentpackagedivision =
      []; // for do not reduce credit amount from total based on this departmentwisepackage value
  List<String> restrictiononumbers = [];
  List<int> balanceNumbers = [];
  List<String> deparmentconcessionlist = [];
  List<FocusNode> numberFocusNodes = [];

  Set<int> pendingInvestigations = {};
  DoctorsList? doctorslist;
  String searchQuery = "";

  @override
  void initState() {
    super.initState();

    _requestedfuture =
        _controller.fetchRequestedInvestigations(widget.patient, context);

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final list = await _requestedfuture;

      if (list == null || list.isEmpty) return;

      // Send to parent for showing the doctor name and code above
      final selected = list.firstWhere(
        (e) => e.doctorname?.trim().isNotEmpty == true,
        orElse: () => list.first,
      );

      widget.doctorselected?.call(
        selected.doctorname ?? '',
        selected.hosudoctor,
      );
//---------------------------------------------------------------------------------
    });

    RemarksControllers =
        List.generate(requisitions.length, (index) => TextEditingController());

    final result = updateAvailableRightsCommon(
      ScreenCodes.opBilling,
      widget.user,
      showaddinvestigation: showaddinvestigation,
    );
    showaddinvestigation = result.showaddinvestigation ?? false;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    sectiondata =
        context.watch<startingpageprovider>().selectedsection!.toInt();
    finanacialyeardata =
        context.watch<startingpageprovider>().selectedfinancialyear!.toInt();
  }

  void clearAllData() {
    setState(() {
      requisitions.clear();
      numberControllers.clear();
      concessionControllers.clear();
      creditControllers.clear();
      rateControllers.clear();

      PerformingDoctorControllers.clear();
      performingdoctorscode.clear();
      showPerformedDoctor.clear();
      RemarksControllers.clear();
      rateFieldsEmpty.clear();
      Provider.of<BillingState>(context, listen: false).clearAllItems();
    });
  }

  void addNewRow({
    required RequestedInvestigations requisition,
    double? investigationRateAfterProcedureCall,
  }) {
    setState(() {
      rateFieldsEmpty.add(
          false); //just for blocking the save and view if user manually made the textfield empty . in this this code will add false because we ensure that the newly added rate will always have value ok
      requisitions.add(requisition);
      availableRequisitions.remove(requisition);
      numberControllers.add(TextEditingController(
          text: requisition.noofinvestigation.toString()));

      // rateControllers.add(TextEditingController(
      //     text: requisition.investigationrate.toStringAsFixed(0)));

      rateControllers.add(TextEditingController(
        text: (investigationRateAfterProcedureCall ??
                requisition.investigationrate)
            .toStringAsFixed(0),
      ));

      concessionControllers.add(TextEditingController(
          text: requisition.departmentconcession.toString()));
      PerformingDoctorControllers.add(TextEditingController(
        text: requisition.doctorname ?? requisition.doctorrequired,
      ));
      performingdoctorscode.add(requisition.hosudoctor);

      showPerformedDoctor.add(requisition.showperformdoctor ?? 'Y');
      creditControllers.add(
          TextEditingController(text: requisition.departmentcredit.toString()));
      RemarksControllers.add(
        TextEditingController(
            text: requisition.remarks), // Use remarks if available
      );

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
      Provider.of<BillingState>(context, listen: false).clearAllItems();
    });
  }

  void deleteRow(int index) {
    setState(() {
      if (index == 0) {
        donotcancel =
            true; // ===========> on this if you want to cancel table fully
      }

      RequestedInvestigations deletedRequisition = requisitions[index];
      availableRequisitions.add(deletedRequisition); // Add back to bottom sheet
      requisitions.removeAt(index);
      numberControllers.removeAt(index);
      rateControllers.removeAt(index);
      rateFieldsEmpty.removeAt(index);

      PerformingDoctorControllers.removeAt(index);
      performingdoctorscode.removeAt(index);
      showPerformedDoctor.removeAt(index);
      concessionControllers.removeAt(index);
      creditControllers.removeAt(index);
      RemarksControllers.removeAt(index);
      if (index < numberFocusNodes.length) {
        numberFocusNodes[index].dispose();
        numberFocusNodes.removeAt(index);
      }
      Provider.of<BillingState>(context, listen: false).clearAllItems();
    });
  }

  double calculateTotal(List<TextEditingController> controllers) {
    return controllers.fold(0.0, (sum, controller) {
      return sum + (double.tryParse(controller.text) ?? 0.0);
    });
  }

  List<int> _calculateConcessions() {
    deparmentconcessionlist = [];
    final billingState = Provider.of<BillingState>(context, listen: false);
    final List<DepartmentConcessionInfo> concessionsData =
        billingState.departmentConcessionList;

//  final allInvestigationIds = concessionsData
//     .expand((concession) => concession.investigationList)
//     .toSet() // optional: remove duplicates                      // ----------- used this list for giving color if needed---------//
//     .toList();

    // Create a working copy of remaining amounts per dept code
    final Map<int, double> remainingMap = {
      for (var c in concessionsData) c.departmentCode: c.amount
    };

    List<int> concessions = [];

    for (int i = 0; i < requisitions.length; i++) {
      final req = requisitions[i];
      final deptCode = req.hosudepartmentcategory;
      final invId = req.hosuinvestigation;
      // final double cgstPercentage = req.cgstPercentage ?? 0;
      // final double sgstPercentage = req.sgstPercentage ?? 0;
      // final double igstPercentage = req.igstPercentage ?? 0;

      final rate = double.tryParse(rateControllers[i].text) ??
          req.investigationrate.toDouble();
      final number = double.tryParse(numberControllers[i].text) ?? 0.0;

      // final taxAmount = calculateTaxAmount(
      //     cgstPercentage: cgstPercentage,
      //     igstPercentage: igstPercentage,
      //     number: number,
      //     rate: rate,
      //     sgstPercentage: sgstPercentage);

      // final amount = (rate * number) + taxAmount.round();
      final amount = rate * number;
      double applied = 0.0;
      String depflag = "N";
      for (var concession in concessionsData) {
        final amountorpercentagevalue = concession.amountorpercentagevalue;
        final remaining = remainingMap[concession.departmentCode] ?? 0.0;

        final isDepartmentMatch = concession.departmentCode == deptCode;
        final isGlobal = concession.departmentCode == -1 &&
            concession.departmentwise ==
                'N'; // N means no department list its global concession
        final isInvestigationEligible =
            concession.investigationList.contains(invId);

        // Department-wise concession with valid investigation
        if (isDepartmentMatch &&
            concession.departmentwise == 'Y' &&
            isInvestigationEligible) {
          if (amountorpercentagevalue == 'P') {
            //condition for if amount is percentage
            final percent = remaining;

            final calculatedPercentageValue = (percent / 100) * amount;

            applied = calculatedPercentageValue > amount
                ? amount
                : calculatedPercentageValue;
          } else {
            applied = amount < remaining
                ? amount
                : remaining; //amount => rate * number   / remaining  => each investigations concession eg(1000 ,30 ,399 etc)
            remainingMap[concession.departmentCode] =
                (remaining - applied).clamp(0.0, double.infinity);
          }

          depflag = "Y";
          break;
        }
        // Global concession (apply to all investigations)
        if (isGlobal) {
          if (amountorpercentagevalue == 'P') {
            // for global concession percentagewise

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
      deparmentconcessionlist.add(depflag);
      concessions.add(applied.round());
    }

    return concessions;
  }

  void _calculateTotals() {
    // totalAmount = 0.0; //total amount is calculated inside teh widget
    totalConcessionValue = 0.0;
    totalCredit = 0.0;
    totalCashes = 0.0;
    totalTaxAmount = 0.0;

    // Calculate concessions and credits dynamically
    List<int> concessions = _calculateConcessions();
    List<int> credits = _calculateCredits(concessions);

    for (int i = 0; i < requisitions.length; i++) {
      final rate = double.tryParse(rateControllers[i].text) ??
          requisitions[i].investigationrate.toDouble();

      final number = double.tryParse(numberControllers[i].text) ?? 0.0;

      // final double cgstPercentage = requisitions[i].cgstPercentage ?? 0; //51.6
      // final double sgstPercentage = requisitions[i].sgstPercentage ?? 0; //489.6
      // final double igstPercentage = requisitions[i].igstPercentage ?? 0; //200
      // final taxAmount = calculateTaxAmount(
      //     cgstPercentage: cgstPercentage,
      //     igstPercentage: igstPercentage,
      //     number: number,
      //     rate: rate,
      //     sgstPercentage: sgstPercentage);

      final taxAmount = (requisitions[i].gstAmount ?? 0.0) * number;

      // final amount = (rate * number) + taxAmount.round();

      final amount = rate * number;
      final concession = concessions[i];
      final credit = credits[i];

      // final remaining =
      //    (amount - concession - credit).clamp(0.0, double.infinity);

//---------above is the old code----------------------------------------------//
      // double remaining = 0;
      // if (departmentpackagedivision[i] == 'I' &&
      //     restrictiononumbers[i] == 'Y' &&
      //     balanceNumbers[i] > 0) {
      //   remaining = 0;
      // } else {
      //   remaining = (amount - concession - credit).clamp(0.0, double.infinity);
      // }
      int remaining = (departmentpackagedivision[i] == 'I' &&
              (restrictiononumbers[i] == 'N' ||
                  (restrictiononumbers[i] == 'Y' && balanceNumbers[i] > 0)))
          ? 0
          : (amount - concession - credit).clamp(0.0, double.infinity).round();
      
      //totalAmount += amount;
      totalTaxAmount += taxAmount;
      totalConcessionValue += concession;
      totalCredit += credit;
      totalCashes += remaining;
    }
  }

  List<int> _calculateCredits(List<int> concessions) {
    deparmentcreditList = [];
    departmentpackagedivision = [];
    restrictiononumbers = [];
    balanceNumbers = [];

    final billingState = Provider.of<BillingState>(context, listen: false);
    final List<DepartmentCreditInfo> creditsData =
        billingState.departmentCreditList;

    // Map to track remaining credit per individual credit (not per department)
    final Map<DepartmentCreditInfo, double> remainingMap = {};
    for (var credit in creditsData) {
      remainingMap[credit] = credit.amount;
    }

    List<int> credits = [];

    for (int i = 0; i < requisitions.length; i++) {
      final req = requisitions[i];
      final deptCode = req.hosudepartment;
      final invId = req.hosuinvestigation;
      // final double cgstPercentage = req.cgstPercentage ?? 0;
      // final double sgstPercentage = req.sgstPercentage ?? 0;
      // final double igstPercentage = req.igstPercentage ?? 0;

      final rate = double.tryParse(rateControllers[i].text) ??
          req.investigationrate.toDouble();
      final number = double.tryParse(numberControllers[i].text) ?? 0.0;
      final amount = rate * number;
      // final taxAmount = calculateTaxAmount(
      //     cgstPercentage: cgstPercentage,
      //     igstPercentage: igstPercentage,
      //     number: number,
      //     rate: rate,
      //     sgstPercentage: sgstPercentage);
      //final amount = (rate * number) + taxAmount.round();

      final remainingAfterConcession = amount - concessions[i];
      double applied = 0.0;
      String depflag = "N";
      String departmentpackagedivisionvalue = '';
      String? restrictiononumberValue;
      int? balanceNumberValue;

      // Loop through all credits individually
      for (var credit in creditsData) {
        final remaining = remainingMap[credit] ?? 0.0;
        final isDepartmentMatch =
            credit.departmentwise == 'Y' && credit.departmentCode == deptCode;
        final isInvestigationEligible =
            credit.investigationList.contains(invId);
        final isGlobal = credit.departmentwise == 'N';

        // Apply credit only if eligible
        if ((isDepartmentMatch && isInvestigationEligible) || isGlobal) {
          // Assign department/credit info for this requisition
          departmentpackagedivisionvalue =
              credit.departmentpackagedivisionValue;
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
      //Store results for this requisition
      restrictiononumbers.add(restrictiononumberValue ?? '');
      balanceNumbers.add(balanceNumberValue ?? 0);
      departmentpackagedivision.add(departmentpackagedivisionvalue);
      deparmentcreditList.add(depflag);
      credits.add(applied.round());
    }
    return credits;
  }

  double getResponsiveFontSize(double baseSize) {
    final screenWidth = MediaQuery.of(context).size.width;
    if (screenWidth <= 600) {
      return baseSize;
    } else if (screenWidth <= 1200) {
      return baseSize * 1.2;
    } else {
      return baseSize * 1.2;
    }
  }

  Future<double> callNewRateForAddNewRow(hosuinvestigation) async {
    final newRateResult =
        await newInvestigationRateController.fetchingInvRateOnly(
            opPatient: widget.patient,
            whichScreen: 'OPBILLING',
            hosuinvestigation: hosuinvestigation);
    return newRateResult;
  }

  // double calculateTaxAmount({
  //   required double cgstPercentage,
  //   required double sgstPercentage,
  //   required double igstPercentage,
  //   required double rate,
  //   required double number,
  // }) {
  //   final double cgstAmount = ((rate * cgstPercentage) / 100) * number;
  //   final double sgstAmount = ((rate * sgstPercentage) / 100) * number;
  //   final double igstAmount = ((rate * igstPercentage) / 100) * number;
  //   final double totalTaxAmount = cgstAmount + sgstAmount + igstAmount;
  //   return totalTaxAmount;
  // }

  @override
  void dispose() {
    // Dispose all TextEditingControllers
    for (final c in numberControllers) c.dispose();
    for (final c in rateControllers) c.dispose();
    for (final c in concessionControllers) c.dispose();
    for (final c in creditControllers) c.dispose();
    for (final c in PerformingDoctorControllers) c.dispose();
    for (final c in RemarksControllers) c.dispose();
    // Dispose all FocusNodes
    for (final f in numberFocusNodes) f.dispose();
    // Dispose scroll controller
    opscrolling.dispose();
    // Dispose search controller
    searchControllerss.dispose();
    super.dispose();
  }

  Widget normal() {
    List<int> concessions = _calculateConcessions();
    List<int> creditAmount = _calculateCredits(concessions);

    bool showcreditcolor = creditAmount.any((c) => c > 0);
    bool showconcessioncolor = concessions.any((c) => c > 0);

    _calculateTotals();

    final bool hasAnyTax = requisitions.any(
      (r) =>
          (r.cgstPercentage ?? 0) != 0 ||
          (r.sgstPercentage ?? 0) != 0 ||
          (r.igstPercentage ?? 0) != 0,
    );

    final List<String> columns = [
      'Name',
      'No(s)',
      'Rate',
      if (hasAnyTax) 'Tax Amount',
      'Amount',
      'Concession',
      'Credit',
      'Cash',
      'Performed Consultant',
      'Delete', // New column for delete action
    ];

    return SizedBox(
        height: 720,
        child: Column(children: [
          Stack(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                height: 330,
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
                                controller: opscrolling,
                                scrollDirection: Axis.horizontal,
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
                                          border: TableBorder.all(
                                              color: Colors.grey),
                                          showBottomBorder: true,
                                          headingRowHeight: 33,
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
                                                      fontWeight:
                                                          FontWeight.w400,
                                                    ),
                                                  ),
                                                ),
                                              );
                                            } else if (col ==
                                                'Performed Consultant') {
                                              return DataColumn(
                                                label: Container(
                                                  alignment:
                                                      Alignment.centerLeft,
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
                                                      fontWeight:
                                                          FontWeight.w400,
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
                                                      fontWeight:
                                                          FontWeight.w400,
                                                    ),
                                                  ),
                                                ),
                                              );
                                            } else if (col == 'Concession') {
                                              return DataColumn(
                                                label: SizedBox(
                                                  width: columnWidths[
                                                      'Concession'],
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
                                                                  .fromARGB(255,
                                                                  5, 133, 9)
                                                              : Colors.black,
                                                      fontWeight:
                                                          FontWeight.w400,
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
                                                          ? const Color
                                                              .fromARGB(
                                                              255, 4, 17, 143)
                                                          : Colors.black,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                    ),
                                                  ),
                                                ),
                                              );
                                            } else if (col == 'Tax Amount' &&
                                                hasAnyTax) {
                                              return DataColumn(
                                                label: SizedBox(
                                                    width: columnWidths[
                                                        'Tax Amount'],
                                                    child: TaxTableheaderWidget(
                                                      cgstText: 'Cgst',
                                                      fontSize:
                                                          getResponsiveFontSize(
                                                              11),
                                                      igstText: 'Igst',
                                                      mainText: col,
                                                      sgstText: 'Sgst',
                                                    )),
                                              );
                                            } else {
                                              return DataColumn(
                                                label: SizedBox(
                                                  // width: 80,
                                                  width:
                                                      columnWidths[col] ?? 80,
                                                  child: Text(
                                                    textAlign: TextAlign.right,
                                                    col,
                                                    style: TextStyle(
                                                      fontSize:
                                                          getResponsiveFontSize(
                                                              11),
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.w400,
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

                                              final PerformingDoctorController =
                                                  PerformingDoctorControllers[
                                                      index];
                                              final showperformingDoctors =
                                                  showPerformedDoctor[index];

                                              final concessionController =
                                                  concessionControllers[index];
                                              final creditController =
                                                  creditControllers[index];
                                              final remarksController =
                                                  RemarksControllers[index];

                                              final deparmentwisecreditList =
                                                  deparmentcreditList[index];
                                              final departmentpackagedivisionValues =
                                                  departmentpackagedivision[
                                                      index];
                                              final restrictiononumberValue =
                                                  restrictiononumbers[index];
                                              final balanceNumberValue =
                                                  balanceNumbers[index];

                                              final deparmentwiseconcessionList =
                                                  deparmentconcessionlist[
                                                      index];

                                              final concession =
                                                  concessions[index]; //dd

                                              void updateAmountAndCash() =>
                                                  setState(() {
                                                    Provider.of<BillingState>(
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
                                              PerformingDoctorController
                                                  .addListener(
                                                      updateAmountAndCash);
                                              remarksController.addListener(
                                                  updateAmountAndCash);

//------------------------------------------------------------------------------------------------

                                              final sendingperformingDoctorCode =
                                                  performingdoctorscode[
                                                      index]; //change this with backend value

                                              final rateText =
                                                  ratecontroller.text.trim();
                                              final rate =
                                                  double.tryParse(rateText) ??
                                                      requisition
                                                          .investigationrate
                                                          .toDouble();

                                              final donottypable = rate == 0;

                                              final number = double.tryParse(
                                                      numberController.text) ??
                                                  1;

                                              final double cgstPercentage =
                                                  requisition.cgstPercentage ??
                                                      0.0;
                                              final double sgstPercentage =
                                                  requisition.sgstPercentage ??
                                                      0.0;
                                              final double igstPercentage =
                                                  requisition.igstPercentage ??
                                                      0.0;

                                              final bool showTooltip =
                                                  cgstPercentage != 0 ||
                                                      sgstPercentage != 0 ||
                                                      igstPercentage != 0;

                                              final double
                                                  cgstAmountForSavingOnly =
                                                  (requisition.cgstAmount ??
                                                          0.0) *
                                                      number;
                                              final double
                                                  sgstAmountForSavingOnly =
                                                  (requisition.sgstAmount ??
                                                          0.0) *
                                                      number;
                                              final double
                                                  igstAmountForSavingOnly =
                                                  (requisition.igstAmount ??
                                                          0.0) *
                                                      number;
                                              final taxAmount =
                                                  (requisition.gstAmount ??
                                                          0.0) *
                                                      number;

                                              final amount = (rate * number);
//========================= this calculatedAmount is for backed save purpose only not used in screen===========
                                              // final taxAmountForOne =
                                              //     calculateTaxAmount(
                                              //         cgstPercentage:
                                              //             cgstPercentage,
                                              //         igstPercentage:
                                              //             igstPercentage,
                                              //         number:
                                              //             1, // ← force number = 1
                                              //         rate: rate,
                                              //         sgstPercentage:
                                              //             sgstPercentage);
                                              // final calculatedAmount =
                                              //     (rate * 1) + taxAmountForOne;
                                              // final calculatedAmount =
                                              //   (rate * 1);
//========================================================================================================
                                              final credit =
                                                  creditAmount[index];

                                              int cash = (departmentpackagedivisionValues ==
                                                          'I' &&
                                                      (restrictiononumberValue ==
                                                              'N' ||
                                                          (restrictiononumberValue ==
                                                                  'Y' &&
                                                              balanceNumberValue >
                                                                  0)))
                                                  ? 0
                                                  : (amount -
                                                          concession -
                                                          credit)
                                                      .clamp(
                                                          0.0, double.infinity)
                                                      .round();

                                              final collectionTypeDetails =
                                                  showIcon(requisition);

                                              final item = SelectedItem(
                                                  investigationname: requisition
                                                      .investigationName,
                                                  noofinvestigation:
                                                      number.toInt(),
                                                  investigationrate:
                                                      rate.toInt(),
                                                  investigationcharge:
                                                      amount.toInt(),
                                                  hopaconcession: requisition
                                                      .hopaconcession,
                                                  hopacredit:
                                                      requisition.hopacredit,
                                                  paidamount: cash,
                                                  hocooutpatient: requisition
                                                      .hocooutpatient,
                                                  hosuhospital: sectiondata,
                                                  credittype:
                                                      requisition.credittype,
                                                  hosufinancialyear:
                                                      finanacialyeardata,
                                                  sucompany: sectiondata,
                                                  hosudepartment: requisition
                                                      .hosudepartment,
                                                  hosusubdepartment: requisition
                                                      .hosudepartment,
                                                  concessionpercentage: requisition
                                                      .concessionpercentage
                                                      .toInt(),
                                                  hosuinvestigation: requisition
                                                      .hosuinvestigation,
                                                  receiptamount: 0,
                                                  patientcode:
                                                      requisition.patientcode,
                                                  creditduecash:
                                                      requisition.creditduecash,
                                                  creditbill:
                                                      requisition.creditbill,
                                                  rateeditable:
                                                      requisition.rateeditable,
                                                  hopapatient:
                                                      requisition.hopapatient,
                                                  accountdate:
                                                      requisition.accountdate,
                                                  entryuserid: widget.user.data
                                                          ?.userdata.suuser ??
                                                      0,
                                                  hosudoctor:
                                                      sendingperformingDoctorCode,
                                                  remarks:
                                                      remarksController.text,
                                                  collectiontype: requisition
                                                      .collectiontype,
                                                  departmentwiseconcession:
                                                      deparmentwiseconcessionList,
                                                  concessionamount: concession,
                                                  requisitionno:
                                                      requisition.requisitionno,
                                                  departmentconcession:
                                                      concession,
                                                  hosudepartmentcategory: requisition
                                                      .hosudepartmentcategory,
                                                  departmentcredit: credit,
                                                  hopacorequisition: requisition
                                                      .hopacorequisition,
                                                  departmentwisecredit:
                                                      deparmentwisecreditList,
                                                  doctorprotect:
                                                      requisition.doctorprotect,
                                                  cgstamount: cgstAmountForSavingOnly
                                                      .toDouble()
                                                      .toStringAsFixed(4),
                                                  sgstamount:
                                                      sgstAmountForSavingOnly
                                                          .toDouble()
                                                          .toStringAsFixed(4),
                                                  igstamount:
                                                      igstAmountForSavingOnly
                                                          .toDouble()
                                                          .toStringAsFixed(4),
                                                  gstamount: taxAmount
                                                      .toDouble()
                                                      .toStringAsFixed(4),
                                                  // calculatedAmount:
                                                  //     calculatedAmount.round(),
                                                  homrps: requisition.homrps);

                                              final billingState =
                                                  Provider.of<BillingState>(
                                                      context,
                                                      listen: false);

                                              if (!billingState.selectedItems
                                                  .any((existingItem) =>
                                                      existingItem
                                                              .investigationname ==
                                                          item
                                                              .investigationname &&
                                                      existingItem
                                                              .hosuinvestigation ==
                                                          item.hosuinvestigation)) {
                                                billingState.addItem(
                                                    item); // Adding the item to the state
                                              } else {}
                                              return DataRow(cells: [
                                                DataCell(SizedBox(
                                                  width: columnWidths['Name'],
                                                  child: Container(
                                                    decoration: BoxDecoration(
                                                      border: Border(
                                                        left: BorderSide(
                                                            color: concession >
                                                                    0
                                                                ? const Color
                                                                    .fromARGB(
                                                                    255,
                                                                    5,
                                                                    133,
                                                                    9)
                                                                : Colors.white,
                                                            width:
                                                                3), // Left edge color
                                                        right: BorderSide(
                                                            color: credit > 0
                                                                ? const Color
                                                                    .fromARGB(
                                                                    255,
                                                                    4,
                                                                    17,
                                                                    143)
                                                                : Colors.white,
                                                            width: 3),
                                                      ),
                                                    ),
                                                    padding: const EdgeInsets
                                                        .symmetric(
                                                        horizontal:
                                                            4), // Optional: adds spacing inside the container
                                                    child: Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .start,
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        collectionTypeIconContainer(
                                                            collectionTypeData:
                                                                collectionTypeDetails),
                                                        const SizedBox(
                                                            width: 3),
                                                        Expanded(
                                                          child: Text(
                                                            requisition
                                                                .investigationName,
                                                            style: TextStyle(
                                                              color:
                                                                  Colors.black,
                                                              fontSize:
                                                                  getResponsiveFontSize(
                                                                      9),
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold,
                                                            ),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                )),
                                                DataCell(
                                                  Align(
                                                    alignment:
                                                        Alignment.centerRight,
                                                    child: SizedBox(
                                                      width:
                                                          columnWidths['No(s)'],
                                                      child: Padding(
                                                        padding:
                                                            const EdgeInsets
                                                                .only(
                                                                left: 4,
                                                                top: 6,
                                                                bottom: 6),
                                                        child: TextField(
                                                          controller:
                                                              numberController,
                                                          enabled:
                                                              !donottypable,
                                                          focusNode:
                                                              numberFocusNodes[
                                                                  index],
                                                          keyboardType:
                                                              TextInputType
                                                                  .number,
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
                                                          decoration:
                                                              InputDecoration(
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
                                                                        (int.tryParse(numberController.text) ??
                                                                                0) ==
                                                                            0)
                                                                    ? Colors.red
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
                                                                        (int.tryParse(numberController.text) ??
                                                                                0) ==
                                                                            0)
                                                                    ? Colors.red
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
                                                                          3),
                                                            ),
                                                          ),
                                                          onChanged: (text) {
                                                            final intValue =
                                                                int.tryParse(
                                                                        text) ??
                                                                    0;

                                                            // determine the correct maxAllowed
                                                            final bool
                                                                needsRestriction =
                                                                departmentpackagedivision[
                                                                            index] ==
                                                                        'I' &&
                                                                    restrictiononumbers[
                                                                            index] ==
                                                                        'Y' &&
                                                                    balanceNumbers[
                                                                            index] !=
                                                                        0;

                                                            final int
                                                                maxAllowed =
                                                                needsRestriction
                                                                    ? balanceNumbers[
                                                                        index]
                                                                    : 999;

                                                            if (intValue >
                                                                maxAllowed) {
                                                              if (context
                                                                  .mounted) {
                                                                CoreConsts()
                                                                    .showCustomSnackBar(
                                                                  context:
                                                                      context,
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
                                                                    offset: numberController
                                                                        .text
                                                                        .length),
                                                              );
                                                            }

                                                            // update totals
                                                            Provider.of<BillingState>(
                                                                    context,
                                                                    listen:
                                                                        false)
                                                                .clearAllItems();
                                                          },
                                                          onSubmitted: (_) {
                                                            if (index + 1 <
                                                                numberFocusNodes
                                                                    .length) {
                                                              FocusScope.of(
                                                                      context)
                                                                  .requestFocus(
                                                                      numberFocusNodes[
                                                                          index +
                                                                              1]);
                                                            } else {
                                                              FocusScope.of(
                                                                      context)
                                                                  .unfocus();
                                                            }
                                                          },
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                DataCell(
                                                  Align(
                                                    alignment:
                                                        Alignment.centerRight,
                                                    child: Container(
                                                      width:
                                                          columnWidths['Rate'],
                                                      alignment:
                                                          Alignment.centerRight,
                                                      child:
                                                          (requisition.rateeditable ==
                                                                      'Y' &&
                                                                  taxAmount <=
                                                                      0)
                                                              ? Padding(
                                                                  padding: const EdgeInsets
                                                                      .only(
                                                                      left: 6,
                                                                      right: 2,
                                                                      top: 3,
                                                                      bottom:
                                                                          3),
                                                                  child:
                                                                      TextField(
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
                                                                    style:
                                                                        TextStyle(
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
                                                                              8),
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
                                                                      ),
                                                                    ),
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
                                                                  style:
                                                                      TextStyle(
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
                                                if (hasAnyTax)
                                                  DataCell(
                                                    Container(
                                                      width: columnWidths[
                                                          'Tax Amount'],
                                                      alignment:
                                                          Alignment.centerRight,
                                                      child: showTooltip
                                                          ? Tooltip(
                                                              enableTapToDismiss:
                                                                  true,
                                                              preferBelow:
                                                                  true, // 👈 forces bottom

                                                              decoration:
                                                                  BoxDecoration(
                                                                color: Colors
                                                                    .grey
                                                                    .shade800,
                                                              ),
                                                              textStyle:
                                                                  const TextStyle(
                                                                color: Colors
                                                                    .white,
                                                                fontSize: 12,
                                                                height: 1.8,
                                                              ),
                                                              message:
                                                                  "CGST = ${cgstPercentage.toStringAsFixed(1)}%\n"
                                                                  "SGST = ${sgstPercentage.toStringAsFixed(1)}%\n"
                                                                  "IGST = ${igstPercentage.toStringAsFixed(1)}%",
                                                              child:
                                                                  TaxTableWidget(
                                                                amount: taxAmount
                                                                    .toStringAsFixed(
                                                                        2),
                                                                cgst:
                                                                    "${cgstPercentage.toStringAsFixed(1)}%",
                                                                sgst:
                                                                    "${sgstPercentage.toStringAsFixed(1)}%",
                                                                igst:
                                                                    "${igstPercentage.toStringAsFixed(1)}%",
                                                                fontSize:
                                                                    getResponsiveFontSize(
                                                                        12),
                                                              ),
                                                            )
                                                          : const SizedBox
                                                              .shrink(),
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
                                                    maxLines: 1,
                                                    softWrap: false,
                                                    overflow:
                                                        TextOverflow.visible,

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
                                                    padding:
                                                        const EdgeInsets.only(
                                                            top: 13,
                                                            bottom: 8,
                                                            right: 2),
                                                    height: double.infinity,
                                                    color: concession > 0
                                                        ? const Color.fromARGB(
                                                            255, 5, 133, 9)
                                                        : Colors.white,
                                                    width: columnWidths[
                                                        'Concession'],
                                                    child: Text(
                                                      currency
                                                          .format(concession),
                                                      textAlign:
                                                          TextAlign.right,
                                                      maxLines: 1,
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
                                                  padding:
                                                      const EdgeInsets.only(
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
                                                        color: (totalCredit >
                                                                    0 &&
                                                                totalCashes > 0)
                                                            ? Colors.red
                                                            : Colors.black,
                                                        fontWeight:
                                                            FontWeight.bold),
                                                  ),
                                                )),
                                                DataCell(
                                                  Row(
                                                    children: [
                                                      if (showperformingDoctors
                                                              .isNotEmpty &&
                                                          showperformingDoctors !=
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
                                                              isRequired: true,
                                                              prefixIcon:
                                                                  FontAwesomeIcons
                                                                      .userDoctor,
                                                              prefixiconcolor:
                                                                  ColorConstants
                                                                      .brightRed,
                                                              contentpadding:
                                                                  const EdgeInsets
                                                                      .symmetric(
                                                                      horizontal:
                                                                          7,
                                                                      vertical:
                                                                          8),
                                                              label:
                                                                  'Select Consultant',
                                                              controller:
                                                                  PerformingDoctorControllers[
                                                                      index],
                                                              readOnly: true,
                                                              onTap: () async {
                                                                showDialog(
                                                                  context:
                                                                      context,
                                                                  barrierDismissible:
                                                                      false,
                                                                  builder: (context) =>
                                                                      const Center(
                                                                          child:
                                                                              CustomProgressIndicator()),
                                                                );

                                                                try {
                                                                  int hopapatient =
                                                                      widget.patient
                                                                              .hoPaPatient ??
                                                                          0;

                                                                  final result =
                                                                      await opipdoctorlistcontroller
                                                                          .OPIPdoctorCards(
                                                                    hopapatient,
                                                                    'A',
                                                                  );

                                                                  // Close loader BEFORE opening sheet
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
                                                                    setState(
                                                                        () {
                                                                      OPIPdoctorslist =
                                                                          result;

                                                                      if (requisition
                                                                              .doctorname
                                                                              .toString()
                                                                              .isNotEmpty &&
                                                                          PerformingDoctorControllers[index]
                                                                              .text
                                                                              .isEmpty) {
                                                                        PerformingDoctorControllers[index].text = requisition
                                                                            .doctorname
                                                                            .toString();
                                                                      }
                                                                    });

                                                                    // Now open bottom sheet
                                                                    openConsultant(
                                                                      context,
                                                                      widget
                                                                          .user,
                                                                      result,
                                                                      'Performing Consultants',
                                                                      (Doctor
                                                                          selectedDoctor) {
                                                                        setState(
                                                                            () {
                                                                          PerformingDoctorControllers[index].text =
                                                                              selectedDoctor.username;
                                                                          performingdoctorscode[index] = selectedDoctor
                                                                              .hosuconsultant
                                                                              .toInt();
                                                                        });
                                                                      },
                                                                    );
                                                                  }
                                                                } catch (e) {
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
                                                            builder:
                                                                (BuildContext
                                                                    context) {
                                                              // return RemarksDialog();
                                                              return RemarksDialog(
                                                                controller:
                                                                    remarksController, // Pass the controller
                                                                onSave: () {},
                                                                onSubmited:
                                                                    () {},
                                                              );
                                                            },
                                                          );
                                                        },
                                                        icon: Icons.comment,
                                                        iconColor: Provider.of<
                                                                    ColorNotifier>(
                                                                context)
                                                            .selectedColor,
                                                      )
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
                                                            Colors.orange
                                                                .shade600,
                                                        heading:
                                                            'Delete investigation?',
                                                        message:
                                                            'Are you sure you want to Delete this investigation from the list?',
                                                        cancelButtonText: 'No',
                                                        confirmButtonText:
                                                            'Yes',
                                                        headingTextColor:
                                                            Colors.white,
                                                        cancelbuttoncolor:
                                                            Colors.orange
                                                                .shade600,
                                                        confirmbuttontextcolor:
                                                            Colors
                                                                .grey.shade700,
                                                        cancelButtonTextcolor:
                                                            Colors.white,
                                                        onConfirm: () {
                                                          // Then call setState in the parent widget's context
                                                          WidgetsBinding
                                                              .instance
                                                              .addPostFrameCallback(
                                                                  (_) {
                                                            setState(() {
                                                              if (requisitions
                                                                      .length >
                                                                  0) {
                                                                deleteRow(
                                                                    index);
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
                                                        rateControllers[
                                                                entry.key]
                                                            .text) ??
                                                    entry
                                                        .value.investigationrate
                                                        .toDouble();

                                                final number = double.tryParse(
                                                        numberControllers[
                                                                entry.key]
                                                            .text) ??
                                                    0.0;

                                                // final double cgstPercentage =
                                                //     entry.value
                                                //             .cgstPercentage ??
                                                //         0;
                                                // final double sgstPercentage =
                                                //     entry.value
                                                //             .sgstPercentage ??
                                                //         0;
                                                // final double igstPercentage =
                                                //     entry.value
                                                //             .igstPercentage ??
                                                //         0;
                                                // final taxAmount =
                                                //     calculateTaxAmount(
                                                //         cgstPercentage:
                                                //             cgstPercentage,
                                                //         igstPercentage:
                                                //             igstPercentage,
                                                //         number: number,
                                                //         rate: rate,
                                                //         sgstPercentage:
                                                //             sgstPercentage);
                                                // return sum +
                                                //     ((rate * number) +
                                                //         taxAmount.round());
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
                                                  return showPerformedDoctor[
                                                              index] ==
                                                          'Y' &&
                                                      PerformingDoctorControllers[
                                                              index]
                                                          .text
                                                          .trim()
                                                          .isEmpty;
                                                },
                                              );

                                              MainTableModel mainTableModel =
                                                  MainTableModel(
                                                totalCredit: totalCredit,
                                                totalConcessionValue:totalConcessionValue,
                                                totalamount: totalAmount,
                                                opipreceiptamount: totalCashes,
                                                totalTaxAmount: totalTaxAmount
                                                    .toStringAsFixed(4),
                                                isAllPerformingDoctorValid:
                                                    isAllPerformingDoctorValid,
                                                isAnyEditableRateRowIsEmpty:
                                                    rateFieldsEmpty
                                                        .any((e) => e),
                                              );

                                              widget.opipModel(mainTableModel);

                                              return DataRow(
                                                color:
                                                    MaterialStateProperty.all(
                                                        Colors.grey[100]),
                                                cells: [
                                                  DataCell(Text(
                                                    'Total',
                                                    style: TextStyle(
                                                      fontSize:
                                                          getResponsiveFontSize(
                                                              14),
                                                      fontWeight:
                                                          FontWeight.bold,
                                                    ),
                                                  )),
                                                  const DataCell(Text('')),
                                                  const DataCell(Text('')),
                                                  //const DataCell(Text('')),
                                                  if (hasAnyTax)
                                                    DataCell(Container(
                                                      alignment:
                                                          Alignment.centerRight,
                                                      child: Text(
                                                        currencyForm.format(
                                                            totalTaxAmount
                                                                .round()),
                                                        //totalTaxAmount.toStringAsFixed(2),
                                                        textAlign:
                                                            TextAlign.right,
                                                        maxLines: 1,
                                                        softWrap: false,
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                        style: TextStyle(
                                                            fontSize:
                                                                getResponsiveFontSize(
                                                                    13),
                                                            fontWeight:
                                                                FontWeight.bold,
                                                            color:
                                                                Colors.black),
                                                      ),
                                                    )),

                                                  DataCell(Container(
                                                    alignment:
                                                        Alignment.centerRight,
                                                    child: Text(
                                                      currencyForm.format(
                                                          totalAmount.round()),
                                                      // totalAmount.toString(),----
                                                      textAlign:
                                                          TextAlign.right,
                                                      maxLines: 1,
                                                      softWrap: false,
                                                      overflow:
                                                          TextOverflow.ellipsis,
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
                                                      textAlign:
                                                          TextAlign.right,
                                                      maxLines: 1,
                                                      softWrap: false,
                                                      overflow:
                                                          TextOverflow.ellipsis,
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
                                                                      .fromARGB(
                                                                      255,
                                                                      13,
                                                                      107,
                                                                      21)
                                                                  : Colors
                                                                      .black),
                                                    ),
                                                  )),
                                                  DataCell(Container(
                                                    alignment:
                                                        Alignment.centerRight,
                                                    child: Text(
                                                      currencyForm.format(
                                                          totalCredit.round()),
                                                      textAlign:
                                                          TextAlign.right,
                                                      maxLines: 1,
                                                      softWrap: false,
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                      style: TextStyle(
                                                        fontSize:
                                                            getResponsiveFontSize(
                                                                14),
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        color:
                                                            showcreditcolor ==
                                                                    true
                                                                ? const Color
                                                                    .fromARGB(
                                                                    255,
                                                                    4,
                                                                    17,
                                                                    143)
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
                                                      textAlign:
                                                          TextAlign.right,
                                                      maxLines: 1,
                                                      softWrap: false,
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                      style: TextStyle(
                                                        fontSize:
                                                            getResponsiveFontSize(
                                                                14),
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        color: (totalCredit >
                                                                    0 &&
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
                                    : Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          const SizedBox(
                                            height: 20,
                                          ),
                                          // Display image when there are no notifications
                                          Image.asset(
                                            CommonImages
                                                .nomessagefound, // Use your placeholder image
                                            height: 120,
                                            width: 170,
                                          ),
                                          // Space between image and text
                                          const Text(
                                            'No investigations available',
                                            style: TextStyle(
                                                fontSize: 15,
                                                fontWeight: FontWeight.bold,
                                                color: Colors.grey),
                                          ),
                                        ],
                                      )),
                            const SizedBox(
                              height: 5,
                            ),
                            if (showaddinvestigation == true &&
                                !(totalCredit > 0 && totalCashes > 0))
                              Align(
                                alignment: Alignment.bottomRight,
                                child: Container(
                                  width: 52,
                                  height: 52,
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
                          scrollController: opscrolling,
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
                          scrollController: opscrolling,
                          isLeft: false,
                        ),
                      ),
                    ),
                  ),
                ),
              ]
            ],
          ),
          const SizedBox(
            height: 10,
          ),
          SizedBox(
            height: 380,
            child: Center(
                child: PaymentmethodeTable(
                    //totalAmount: totalCredit > 0 ? totalCredit : totalCashes,
                    totalAmount: (totalCredit > 0 && totalCashes == 0)
                        ? totalCredit
                        : (totalCredit > 0 && totalCashes > 0)
                            ? 0
                            : totalCashes,
                    onPaymentMethodCreated: (dynamic) {},
                    text: false,
                    button1: false,
                    button2: false,
                    creditOrCash: (totalCredit > 0 && totalCashes == 0)
                        ? 'Credit'
                        : (totalCredit > 0 && totalCashes > 0)
                            ? 'Credit/Cash'
                            : 'Cash',
                    isCreditBill: totalCredit > 0 ? true : false,
                    isCreditColor: (totalCredit > 0 && totalCashes == 0)
                        ? const Color.fromARGB(255, 4, 17, 143).withOpacity(0.9)
                        : (totalCredit > 0 && totalCashes > 0)
                            ? Colors.red.withOpacity(0.9)
                            : null)),
          ),
        ]));
  }

  void showSearchBottomSheet(BuildContext context) {
    List<InvestigationsModel> investigations = [];
    List<InvestigationsModel> filteredInvestigations = [];
    final FocusNode investigationsearchfocusnode = FocusNode();
    final TextEditingController searchBarController = TextEditingController();
    String searchQuery = '';
    List<InvestigationsModel> matched;
    bool isFetching = false;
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
                normalized(investigation.departmentname)
                    .contains(normalized(query));
          }).toList();
        }
      }

      // Separate selected and unselected
      List<InvestigationsModel> selected = [];
      List<InvestigationsModel> unselected = [];

      for (var item in matched) {
        if (requisitions
            .any((r) => r.hosuinvestigation == item.hosuinvestigation)) {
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
            .any((r) => r.hosuinvestigation == item.hosuinvestigation)) {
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
                  searchBarController.text =
                      selectedHosuInvestigation.toString();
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
                                  externalfocusnode:
                                      investigationsearchfocusnode,
                                  externalController: searchBarController,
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
                                  onChanged: (query) async {
                                    setState(() {
                                      searchQuery = query;
                                      filterInvestigations(query);
                                    });
                                  },
                                  popUpMenu: () async {
                                    return null;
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
                            // Table with 4 columns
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

                                  // const Divider(height: 10),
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
                                                item.hosuinvestigation ==
                                                requisition.hosuinvestigation);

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
      (item) => item.hosuinvestigation == requisition.hosuinvestigation,
    );
    if (alreadyExists) {
      final index = requisitions.indexWhere(
        (item) => item.hosuinvestigation == requisition.hosuinvestigation,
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
      // ✅ Guard against rapid taps
      if (pendingInvestigations.contains(requisition.hosuinvestigation)) return;
      pendingInvestigations.add(requisition.hosuinvestigation);
      try {
        final requestedInvestigation =
            RequestedInvestigations.fromInvestigationModel(requisition);
        int hopapatient = widget.patient.hoPaPatient ?? 0;
        int hosuinvestigation = requestedInvestigation.hosuinvestigation;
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
      body: FutureBuilder<List<RequestedInvestigations>?>(
        future: _requestedfuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CustomProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return normal();
            // Pass the label here
          } else {
            if (requisitions.isEmpty && donotcancel != true) {
              requisitions.addAll(snapshot.data!);
              availableRequisitions.addAll(snapshot.data!);

              for (int i = 0; i < snapshot.data!.length; i++) {
                final requisition = snapshot.data![i];

                numberControllers.add(TextEditingController(
                  text: requisition.noofinvestigation.toString(),
                ));
                rateControllers.add(TextEditingController(
                  text: requisition.investigationrate.toStringAsFixed(0),
                ));

                concessionControllers.add(TextEditingController(
                  text: requisition.departmentconcession.toString(),
                ));

                PerformingDoctorControllers.add(TextEditingController(
                    text:
                        requisition.doctorname ?? requisition.doctorrequired));
                performingdoctorscode.add(requisition.hosudoctor);
                showPerformedDoctor.add(requisition.showperformdoctor ?? 'Y');
                RemarksControllers.add(
                    TextEditingController(text: requisition.remarks));
                creditControllers.add(TextEditingController(
                  text: requisition.departmentcredit.toString(),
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

            return normal(); // Pass the label here
          }
        },
      ),
    );
  }
}
