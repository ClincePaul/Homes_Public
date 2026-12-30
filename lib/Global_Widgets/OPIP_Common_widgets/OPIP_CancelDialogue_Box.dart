import 'package:flutter/material.dart';
import 'package:homes/Controllers/OPIP_Common_Controllers/OPIP_Common_Specimen_controller.dart';
import 'package:homes/Controllers/OPIP_Common_Controllers/OPIP_Common_Bill_Deleting_Controller.dart';
import 'package:homes/Controllers/OPIP_Common_Controllers/opip_ip_consult_bill_deleting.dart';
import 'package:homes/Global_Widgets/Buttons/Custom_Button.dart';
import 'package:homes/Global_Widgets/Custom_TextFields/Custom_Textfield.dart';
import 'package:homes/Global_Widgets/Dialogue_Boxes/Big_Dialoguebox.dart';
import 'package:homes/Models/IP_Billing_Models/IP_Patient_Card_Model.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/Models/OP_BillScreen_Models/OPIP_Common_Jasper_Model.dart';
import 'package:homes/Models/OP_BillScreen_Models/Patient_Bill_Card_Model.dart';
import 'package:homes/Providers/Starting_Page_Provider.dart';
import 'package:homes/Global_Widgets/notifications/FlushBar.dart';
import 'package:homes/View/OP_Billing_Folder/Previousbilling_Files/Previous_Billing_Screen.dart';
import 'package:homes/constants/color_consts.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/theme/base/app_fontsize.dart';
import 'package:homes/View/IPBilling_Folder/Previous_Bill_Files/Previous_Bills_Screen.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:homes/constants/footer_codes.dart';

class CancelDialog extends StatefulWidget {
  final BillCardModel billcard;
  final LoginModel user;
  final String billtype;
  final String tabname;
  final InpatientCardModel? ippatient;
  final PatientBillingCardModel? oppatient;
  final String whichScreen;

  const CancelDialog({
    super.key,
    required this.billcard,
    required this.user,
    required this.tabname,
    required this.billtype,
    this.ippatient,
    this.oppatient,
    required this.whichScreen,
  });
  @override
  __CancelDialogState createState() => __CancelDialogState();
}

class __CancelDialogState extends State<CancelDialog>
    with SingleTickerProviderStateMixin {
  TextEditingController _Reasoncontroller = TextEditingController();

  //late AnimationController _controllerAnimation;
  late BillCardRemovelController _Rcontroller;
  late IPConsultBillRemovelController ipConsultCtrl;
  late SpecimenController _Scontroller;
  final FocusNode _reasonFocusNode = FocusNode();

  int sectiondata = 0;
  int finanacialyeardata = 0;
  String message = '';
  bool showmessage = false;
  bool showfailedmessage = false;
  bool _guardfetchspecimenfunction = false;
  bool _isTextFieldNotEmpty = false;

  @override
  void initState() {
    super.initState();

    _Rcontroller = BillCardRemovelController();
    ipConsultCtrl = IPConsultBillRemovelController();
    _Scontroller = SpecimenController();

    _Reasoncontroller.addListener(_onTextChanged);

    Future.delayed(const Duration(milliseconds: 300), () {
      if (mounted) {
        FocusScope.of(context).requestFocus(_reasonFocusNode);
      }
    });
  }

  //-------------------------------------------------------------------------------------------------------------
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    sectiondata =
        context.watch<startingpageprovider>().selectedsection!.toInt();
    finanacialyeardata =
        context.watch<startingpageprovider>().selectedfinancialyear!.toInt();
  }


  Future<void> removeBillCards() async {
    try {
      final response = await _Rcontroller.removeBillCards(
          context: context,
          code: widget.billcard.code,
          hoenspecimencollection: widget.billcard.hoenspecimencollection,
          hopaconcession: widget.billcard.hopaconcession,
          hopacredit: widget.billcard.hopacredit,
          hosufinancialyear: finanacialyeardata,
          sucompany: sectiondata,
          hopapatient: widget.billcard.hopapatient,
          hosuhospital: widget.billcard.hosuhospital,
          cancelDate: DateFormat('yyyy-MM-dd').format(DateTime.parse(CoreConsts.currentdate)),
          cancelReason: _Reasoncontroller.text,
          cancelStatus: "Y",
          cancelUserId: widget.user.data?.userdata.suuser,
          departmentwiseconcession: widget.billcard.departmentwiseconcession,
          departmentwisecredit: widget.billcard.departmentwisecredit,
          refundamount: widget.billcard.refundamount,
          hopacorequisition: widget.billcard.hopacorequisition,
          tabname: widget.tabname);
      if (response != null) {
        CoreConsts().showCustomSnackBar(
            context: context,
            message: "Cancellation Successful",
            subMessage: "The bill has been successfully cancelled.",
            color: ColorConstants.successColor,
            duration: 4,
            borderColor: ColorConstants.successColor);
      }
    } catch (error) {
      CoreConsts().showFlushBarNotification(
          context: context,
          message: "Cancellation Failed",
          subMessage: 'Unable to cancel the bill. Please try again.',
          color: Colors.red,
          borderColor: Colors.red);
    }
  }

  Future<void> removeIPConsultationBills() async {
    try {
      final response = await ipConsultCtrl.removeipconsultationBills(
        context: context,
        code: widget.billcard.code,
        hopacredit: widget.billcard.hopacredit,
        hosufinancialyear: finanacialyeardata,
        sucompany: sectiondata,
        hopadoctor: widget.billcard.hopadoctor,
        hosuhospital: widget.billcard.hosuhospital,
        cancelReason: _Reasoncontroller.text,
        cancelUserId: widget.user.data?.userdata.suuser,
        tabname: widget.tabname,
      );
      if (response != null) {
        CoreConsts().showCustomSnackBar(
          context: context,
          message: "Cancellation Successful",
          subMessage: "The bill has been successfully cancelled.",
          color: ColorConstants.successColor,
          duration: 4,
          borderColor: ColorConstants.successColor,
        );
      }
    } catch (error) {
      CoreConsts().showFlushBarNotification(
        context: context,
        message: "Cancellation Failed",
        subMessage: 'Unable to cancel the bill. Please try again.',
        color: Colors.red,
        borderColor: Colors.red,
      );
    } finally {
      if (!mounted) return; // Important safety check
      if (widget.billtype == 'I' &&
          widget.ippatient != null &&
          widget.whichScreen == 'IpConsultation') {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => IPPreviousBillingPage(
              whichscreen: widget.whichScreen,
              patient: widget.ippatient!,
              user: widget.user,
              initialTabName: 'IP Consultation',
              footerPassingCode: ScreenCodes.ipConsultation,
            ),
          ),
        );
      }
    }
  }

  void navigateToPreviousBilling() {
    if (widget.billtype == 'O' && widget.oppatient != null) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => PreviousBillingPage(
            whichScreen: widget.whichScreen,
            patient: widget.oppatient!,
            user: widget.user,
            initialTabName: 'Outpatient',
          ),
        ),
      );
    }else if (widget.billtype == 'I' &&
          widget.ippatient != null &&
          widget.whichScreen == 'IpConsultation') {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => IPPreviousBillingPage(
              whichscreen: widget.whichScreen,
              patient: widget.ippatient!,
              user: widget.user,
              initialTabName: 'IP Consultation',
              footerPassingCode: ScreenCodes.ipConsultation,
            ),
          ),
        );
      }else if (widget.billtype == 'I' && widget.ippatient != null) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => IPPreviousBillingPage(
            whichscreen: widget.whichScreen,
            patient: widget.ippatient!,
            user: widget.user,
            initialTabName: 'Requisition',
            footerPassingCode: ScreenCodes.requisition,
          ),
        ),
      );
    } 
  }

  bool closeDialogueAutomatically = false;
  Future<void> fetchspecimen(int hoPaPatient, int hoenRequisition) async {
    // Check if function is already running
    if (_guardfetchspecimenfunction) return;

    setState(() {
  _guardfetchspecimenfunction = true;
});
    try {
      final response = await _Scontroller.fetchPatientSpecimenData(
          hoPaPatient, hoenRequisition, widget.billtype, context);

      if (response != null) {
        if (response['description'][0]['status'] == 'Y') {
          setState(() {
            showmessage = true;
            message = response['description'][0]['submessage'];
            closeDialogueAutomatically = true;
            _guardfetchspecimenfunction = false;
          });
          await removeBillCards();
        } else {
          setState(() {
            showfailedmessage = true;
            message = response['description'][0]['submessage'];
            _guardfetchspecimenfunction = true;
            closeDialogueAutomatically = false;
          });
          CoreConsts().showCustomSnackBar(
            context: context,
            message: response['description'][0]['message'],
            subMessage: response['description'][0]['submessage'],
            color: ColorConstants.errorColor,
            borderColor: ColorConstants.errorColor,
            showCloseIcon: false,
            duration: 5,
          );
        }
      }
    } catch (e) {
      // Handle error if needed
    } finally {
      if (closeDialogueAutomatically == true) {
        navigateToPreviousBilling();
      }
    }
  }

  void _onTextChanged() {
    setState(() {
      _isTextFieldNotEmpty = _Reasoncontroller.text.isNotEmpty;
      if (_isTextFieldNotEmpty) {
        //_controllerAnimation.forward();
      }
    });
  }

  @override
  void dispose() {
    _Reasoncontroller.removeListener(_onTextChanged);
    _Reasoncontroller.dispose();
    _reasonFocusNode.dispose();
    //_controllerAnimation.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SlideUpDialog(
      height: (showmessage || showfailedmessage) == true ? 250 : 225,
      width: 350,
      cancelFunction: () {
        navigateToPreviousBilling();
      },
      children: [
        const SizedBox(height: 10),
        Align(
          alignment: Alignment.center,
          child: Text(
            'Please confirm !!',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.blue,
              fontSize: FontSizes.heading(context),
            ),
          ),
        ),
        const SizedBox(height: 10),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'Reason for bill cancellation ?',
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: Colors.black,
                fontSize: FontSizes.subHeading(context) - 1,
              ),
            ),
          ),
        ),
        const SizedBox(height: 10),
        Padding(
          padding: const EdgeInsets.only(left: 12, right: 12, bottom: 3),
          child: CustomTextField(
            focusNode: _reasonFocusNode,
            label: 'Enter reason here...',
            controller: _Reasoncontroller,
            maxLines: 3,
            prefixIcon: Icons.contact_support,
            iconsize: 28,
          ),
        ),
        const SizedBox(height: 6),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              CustomButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                text: 'Back',
                fontSize: FontSizes.body(context),
                buttonSize: const Size(90, 30),
                backgroundColor: Colors.blueGrey.shade50,
                textColor: Colors.black,
                iconcolor: Colors.black,
                icon: Icons.reply,
                borderColor: Colors.blueGrey.shade700,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(0)),
              ),
              const SizedBox(
                width: 14,
              ),
              Visibility(
                visible: _isTextFieldNotEmpty,
                child: CustomButton(
                  onPressed: () async {
                    // _RemoveBillCards();
                    if (widget.whichScreen == 'IpConsultation') {
                      removeIPConsultationBills();
                    } else {
                      await fetchspecimen(widget.billcard.hopapatient ?? 1,
                          widget.billcard.code);
                    }
                  },
                  text: _guardfetchspecimenfunction ? 'Wait...' : 'Cancel',
                  fontSize: FontSizes.body(context),
                  icon: Icons.block,
                  buttonSize: const Size(110, 30),
                  backgroundColor:
                      _guardfetchspecimenfunction ? Colors.green : Colors.red,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(0)),
                ),
              )
            ],
          ),
        ),
        (showmessage || showfailedmessage)
            ? Padding(
                padding:
                    const EdgeInsets.only(top: 6, bottom: 1, left: 4, right: 4),
                child: Center(
                  child: Text(
                    message,
                    style: TextStyle(
                        color: showmessage
                            ? const Color.fromARGB(
                                255, 15, 145, 19) // success green
                            : const Color.fromARGB(
                                255, 209, 7, 7), // failure red
                        fontSize: 14,
                        fontWeight: FontWeight.bold),
                  ),
                ),
              )
            : const SizedBox.shrink(),
      ],
    );
  }
}
