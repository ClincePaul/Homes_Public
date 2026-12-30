import 'package:flutter/material.dart';
import 'package:homes/Controllers/Booking_Screen_Controllers/c_form/c_form_fetch_details.dart';
import 'package:homes/Controllers/Booking_Screen_Controllers/c_form/c_form_html_report_ctrl.dart';
import 'package:homes/Controllers/Booking_Screen_Controllers/c_form/c_form_save_controller.dart';
import 'package:homes/Global_Widgets/Appbars/CommonAppbar.dart';
import 'package:homes/Global_Widgets/Buttons/Custom_Button.dart';
import 'package:homes/Global_Widgets/Cards/Patient_Card/Patient_BookingCard.dart';
import 'package:homes/Global_Widgets/CircularProgressindicators/Square_Shape_Bubble.dart';
import 'package:homes/Global_Widgets/Dialogue_Boxes/error_dialogue_boxes_helper_method.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/Models/Booking_Screen_Models/c_form/c_form_details_model.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/View/appointment_folder/c_form/c_form_fields/c_form_alloted_room_no.dart';
import 'package:homes/View/appointment_folder/c_form/c_form_fields/c_form_arrival_details.dart';
import 'package:homes/View/appointment_folder/c_form/c_form_fields/c_form_other_details.dart';
import 'package:homes/View/appointment_folder/c_form/c_form_fields/c_form_Indian_address.dart';
import 'package:homes/View/appointment_folder/c_form/c_form_fields/c_form_remarks_details.dart';
import 'package:homes/View/appointment_folder/c_form/c_form_fields/c_form_visa_details.dart';
import 'package:homes/View/appointment_folder/c_form/c_form_fields/c_form_permanent_address.dart';
import 'package:homes/View/appointment_folder/c_form/c_form_fields/c_form_passport_details.dart';
import 'package:homes/View/appointment_folder/c_form/c_form_header.dart';
import 'package:homes/View/appointment_folder/c_form/c_form_html_view.dart';
import 'package:homes/constants/color_consts.dart';
import 'package:homes/utils/date_converters/Date_Converter.dart';
import 'package:homes/utils/platform_checker/platform_utils.dart';

class Cform extends StatefulWidget {
  final LoginModel user;
  final PatientCard patientCard;
  const Cform({super.key, required this.user, required this.patientCard});

  @override
  State<Cform> createState() => _CformState();
}

class _CformState extends State<Cform> {
//passport Details
  final TextEditingController passportNoController = TextEditingController();
  final TextEditingController passportplaceOfIssueController =
      TextEditingController();
  final TextEditingController passportdateOfIssueController =
      TextEditingController();
  final TextEditingController passportExpiryDateController =
      TextEditingController();
//visa Details
  final TextEditingController visanumberController = TextEditingController();
  final TextEditingController visatypeController = TextEditingController();
  final TextEditingController visaissuedateController = TextEditingController();
  final TextEditingController visaexpiredateController =
      TextEditingController();
  final TextEditingController visasubtypeController = TextEditingController();
  final TextEditingController visaPlaceofissueController =
      TextEditingController();
//PermanentAddress Details
  final TextEditingController addressController = TextEditingController();
  final TextEditingController cityController = TextEditingController();
  final TextEditingController countryController = TextEditingController();
  final TextEditingController phoneNoController = TextEditingController();
//indianAddress Details
  final TextEditingController indiaAddressController = TextEditingController();
  final TextEditingController indiacityOrDistrictController =
      TextEditingController();
  final TextEditingController indiaStateController = TextEditingController();
  final TextEditingController indiaPinCodeController = TextEditingController();
  final TextEditingController indiaPhoneNoController = TextEditingController();
//Arrival Details
  final TextEditingController arrivedFromCountryController =
      TextEditingController();
  final TextEditingController arrivedFromCityController =
      TextEditingController();
  final TextEditingController arrivedFromPlaceController =
      TextEditingController();
  final TextEditingController arrivalDateInIndiaController =
      TextEditingController();
  final TextEditingController dateOfArrivalInHospitalController =
      TextEditingController();
  final TextEditingController stayDurationInIndiaController =
      TextEditingController();
  final TextEditingController stayDurationInHospitalController =
      TextEditingController();
  final TextEditingController noOfCertificateController =
      TextEditingController();

//Other Details
  final TextEditingController visitPurposeController = TextEditingController();
  final TextEditingController nextDestinationPlaceController =
      TextEditingController();
  final TextEditingController nextDestinationCityController =
      TextEditingController();
  final TextEditingController nextDestinationCountryController =
      TextEditingController();
  final TextEditingController dateOfDepartureController =
      TextEditingController();
//Remarks
  final TextEditingController remarksController = TextEditingController();

//Alloted room no
  final TextEditingController allotedRoomNoController = TextEditingController();
  bool isEmploymentInIndiaValue = false;

  final FocusNode indiaAddressFocusNode = FocusNode();
  final FocusNode passportnoFocusNode = FocusNode();
  final FocusNode arrivedFromCountryFocusNode = FocusNode();
  final FocusNode visaNoFocusNode = FocusNode();
  final FocusNode purposeOfVisitFocusNode = FocusNode();
  final FocusNode allottedRoomNoFocusNode = FocusNode();
  final FocusNode remarksFocusNode = FocusNode();

  List<String> passportCopyImageUrls = [];
  List<String> visaCopyImageUrls = [];
  final double textFieldHeight = 36;
  final TextStyle labelStyle = const TextStyle(
    fontWeight: FontWeight.w500,
    fontSize: 12,
    color: Colors.black87,
  );
  final TextStyle textStyle = const TextStyle(
    fontSize: 15, // Customize text font size inside the TextField
    color: Colors.black,
    fontWeight: FontWeight.bold,
  );
  final TextStyle hintStyle = TextStyle(
    fontWeight: FontWeight.normal,
    fontSize: 11,
    color: Colors.blueGrey[400],
  );
  final Color borderColor = const Color.fromARGB(221, 49, 49, 49);
  int editFlag = 0;
  int code = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      fetchPreviousCFormData();
    });
  }

  Future<void> fetchPreviousCFormData() async {
    final CFormDetailsModel? data = await CFormFetchDetails().fetchData(
      context: context,
      hopapatient: widget.patientCard.hopapatint,
    );
    if (!mounted) return;
    if (data == null) {
      editFlag = 1;
      return;
    }

    setState(() {
      editFlag = 2;
      code = data.code ?? 0;
      isEmploymentInIndiaValue = data.employedInIndia ?? false;
      // Passport images
      passportCopyImageUrls = data.passportcopies
          .map((file) => file.uri ?? '')
          .where((url) => url.isNotEmpty)
          .toList();
      // Visa images
      visaCopyImageUrls = data.visacopies
          .map((file) => file.uri ?? '')
          .where((url) => url.isNotEmpty)
          .toList();
    });
    // Permanent Address
    addressController.text = data.permanentaddress ?? '';
    cityController.text = data.permanentcity ?? '';
    countryController.text = data.permanentcountry ?? '';
    phoneNoController.text = data.permanentphoneno ?? '';

    // Indian Address
    indiaAddressController.text = data.indiaaddress ?? '';
    indiacityOrDistrictController.text = data.indiacityordistrict ?? '';
    indiaStateController.text = data.indiastate ?? '';
    indiaPinCodeController.text = data.indiapincode ?? '';
    indiaPhoneNoController.text = data.indiaphoneno ?? '';

    // Passport
    passportNoController.text = data.passportno ?? '';
    passportplaceOfIssueController.text = data.passportplaceofissue ?? '';

    passportdateOfIssueController.text =
        data.passportdateofissue != null && data.passportdateofissue!.isNotEmpty
            ? formatDateToDDMMYYYY(
                DateTime.parse(data.passportdateofissue!),
              )
            : '';

    passportExpiryDateController.text =
        data.passportexpirydate != null && data.passportexpirydate!.isNotEmpty
            ? formatDateToDDMMYYYY(
                DateTime.parse(data.passportexpirydate!),
              )
            : '';

    // Visa
    visanumberController.text = data.visano ?? '';
    visatypeController.text = data.visatype ?? '';
    visaissuedateController.text =
        data.visaissuedate != null && data.visaissuedate!.isNotEmpty
            ? formatDateToDDMMYYYY(
                DateTime.parse(data.visaissuedate!),
              )
            : '';

    visaexpiredateController.text =
        data.visaexpirydate != null && data.visaexpirydate!.isNotEmpty
            ? formatDateToDDMMYYYY(
                DateTime.parse(data.visaexpirydate!),
              )
            : '';

    visasubtypeController.text = data.visasubtype ?? '';
    visaPlaceofissueController.text = data.visaplaceofissue ?? '';

    // Arrival Details
    arrivedFromCountryController.text = data.arrivedfromcountry ?? '';

    arrivedFromCityController.text = data.arrivedfromcity ?? '';

    arrivedFromPlaceController.text = data.arrivedfromplace ?? '';

    arrivalDateInIndiaController.text =
        data.arrivaldateinindia != null && data.arrivaldateinindia!.isNotEmpty
            ? formatDateToDDMMYYYY(
                DateTime.parse(data.arrivaldateinindia!),
              )
            : '';

    dateOfArrivalInHospitalController.text =
        data.dateofarrivalinhospital != null &&
                data.dateofarrivalinhospital!.isNotEmpty
            ? formatDateToDDMMYYYY(
                DateTime.parse(data.dateofarrivalinhospital!),
              )
            : '';

    stayDurationInHospitalController.text = data.hospitalstayduration ?? '';

    stayDurationInIndiaController.text = data.indiastayduration ?? '';

    noOfCertificateController.text = data.noofCertificate?.toString() ?? '';

    // Other Details
    visitPurposeController.text = data.visitpurpose ?? '';

    dateOfDepartureController.text =
        data.departuredate != null && data.departuredate!.isNotEmpty
            ? formatDateToDDMMYYYY(
                DateTime.parse(data.departuredate!),
              )
            : '';

    nextDestinationPlaceController.text = data.nextdestinationplace ?? '';

    nextDestinationCityController.text = data.nextdestinationcity ?? '';

    nextDestinationCountryController.text = data.nextdestinationcountry ?? '';

    // Allotted Room
    allotedRoomNoController.text = data.allottedroomno ?? '';

    // Remarks
    remarksController.text = data.remarks ?? '';
  }

  void clearAllControllers() {
    passportNoController.clear();
    passportplaceOfIssueController.clear();
    passportdateOfIssueController.clear();
    passportExpiryDateController.clear();

    // Visa
    visanumberController.clear();
    visatypeController.clear();
    visaissuedateController.clear();
    visaexpiredateController.clear();
    visasubtypeController.clear();
    visaPlaceofissueController.clear();

    // Permanent Address
    addressController.clear();
    cityController.clear();
    countryController.clear();
    phoneNoController.clear();

    // Indian Address
    indiaAddressController.clear();
    indiacityOrDistrictController.clear();
    indiaStateController.clear();
    indiaPinCodeController.clear();
    indiaPhoneNoController.clear();

    // Arrival Details
    arrivedFromCountryController.clear();
    arrivedFromCityController.clear();
    arrivedFromPlaceController.clear();
    arrivalDateInIndiaController.clear();
    dateOfArrivalInHospitalController.clear();
    stayDurationInIndiaController.clear();
    stayDurationInHospitalController.clear();
    noOfCertificateController.clear();

    // Other Details
    visitPurposeController.clear();
    nextDestinationPlaceController.clear();
    nextDestinationCityController.clear();
    nextDestinationCountryController.clear();
    dateOfDepartureController.clear();

    // Remarks
    remarksController.clear();

    // Allotted Room
    allotedRoomNoController.clear();
  }

  void clearForm() {
    setState(() {
      clearAllControllers();

      passportCopyImageUrls.clear();
      visaCopyImageUrls.clear();

      isEmploymentInIndiaValue = false;

      editFlag = 1;
      code = 0;
    });
  }

  @override
  void dispose() {
    passportNoController.dispose();
    passportplaceOfIssueController.dispose();
    passportdateOfIssueController.dispose();
    passportExpiryDateController.dispose();

    visanumberController.dispose();
    visatypeController.dispose();
    visaissuedateController.dispose();
    visaexpiredateController.dispose();
    visasubtypeController.dispose();
    visaPlaceofissueController.dispose();

    addressController.dispose();
    cityController.dispose();
    countryController.dispose();
    phoneNoController.dispose();

    indiaAddressController.dispose();
    indiacityOrDistrictController.dispose();
    indiaStateController.dispose();
    indiaPinCodeController.dispose();
    indiaPhoneNoController.dispose();

    arrivedFromCountryController.dispose();
    arrivedFromCityController.dispose();
    arrivedFromPlaceController.dispose();
    arrivalDateInIndiaController.dispose();
    dateOfArrivalInHospitalController.dispose();
    stayDurationInIndiaController.dispose();
    stayDurationInHospitalController.dispose();
    noOfCertificateController.dispose();

    visitPurposeController.dispose();
    nextDestinationPlaceController.dispose();
    nextDestinationCityController.dispose();
    nextDestinationCountryController.dispose();
    dateOfDepartureController.dispose();

    remarksController.dispose();
    allotedRoomNoController.dispose();

    indiaAddressFocusNode.dispose();
    passportnoFocusNode.dispose();
    arrivedFromCountryFocusNode.dispose();
    visaNoFocusNode.dispose();
    purposeOfVisitFocusNode.dispose();
    allottedRoomNoFocusNode.dispose();
    remarksFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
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
          return false; // Prevent default pop since you're handling it manually
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: SingleChildScrollView(
                scrollDirection: Axis.vertical,
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    return Center(
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(
                            maxWidth: 950,
                          ),
                          child: Container(
                            decoration: BoxDecoration(
                                border: Border.all(
                                    width: 1, color: Colors.black38)),
                            width: double.infinity,
                            padding: const EdgeInsets.only(
                              left: 4,
                              right: 4,
                              bottom: 4,
                            ),
                            child: Column(
                              children: [
                                const SizedBox(
                                  height: 5,
                                ),
                                CFormHeader(
                                  patientCard: widget.patientCard,
                                  user: widget.user,
                                ),
                                CFormPermanentAddress(
                                  addressController: addressController,
                                  cityController: cityController,
                                  countryController: countryController,
                                  phoneNoController: phoneNoController,
                                  borderColor: borderColor,
                                  hintStyle: hintStyle,
                                  labelStyle: labelStyle,
                                  textStyle: textStyle,
                                  textFieldHeight: textFieldHeight,
                                  nextFocusNode: indiaAddressFocusNode,
                                ),
                                CFormIndianAddress(
                                  borderColor: borderColor,
                                  hintStyle: hintStyle,
                                  labelStyle: labelStyle,
                                  textFieldHeight: textFieldHeight,
                                  textStyle: textStyle,
                                  indiaAddressController:
                                      indiaAddressController,
                                  indiaPhoneNoController:
                                      indiaPhoneNoController,
                                  indiaPinCodeController:
                                      indiaPinCodeController,
                                  indiaStateController: indiaStateController,
                                  indiacityOrDistrictController:
                                      indiacityOrDistrictController,
                                  indiaAddressFocusNode: indiaAddressFocusNode,
                                  nextFocusNode: passportnoFocusNode,
                                ),
                                CFormPassportDetails(
                                  borderColor: borderColor,
                                  hintStyle: hintStyle,
                                  labelStyle: labelStyle,
                                  textFieldHeight: textFieldHeight,
                                  textStyle: textStyle,
                                  passportExpiryDateController:
                                      passportExpiryDateController,
                                  passportNoController: passportNoController,
                                  passportdateOfIssueController:
                                      passportdateOfIssueController,
                                  passportplaceOfIssueController:
                                      passportplaceOfIssueController,
                                  passportCopyImageUrls: passportCopyImageUrls,
                                  passportNoFocusNode: passportnoFocusNode,
                                  nextFocusNode: visaNoFocusNode,
                                ),
                                CFormVisaDetails(
                                  textFieldHeight: textFieldHeight,
                                  hintStyle: hintStyle,
                                  labelStyle: labelStyle,
                                  textStyle: textStyle,
                                  borderColor: borderColor,
                                  issueDateController: visaissuedateController,
                                  placeofissueController:
                                      visaPlaceofissueController,
                                  visaexpiredateController:
                                      visaexpiredateController,
                                  visaissuedateController:
                                      visaissuedateController,
                                  visanumberController: visanumberController,
                                  visatypeController: visatypeController,
                                  visaSubTypeController: visasubtypeController,
                                  visaCopyImageUrls: visaCopyImageUrls,
                                  nextFocusNode: arrivedFromCountryFocusNode,
                                  visaNoFocusnode: visaNoFocusNode,
                                ),
                                CFormArrivalDetails(
                                  isEmploymentInIndiaValue:
                                      isEmploymentInIndiaValue,
                                  arrivedFromCountryFocusnode:
                                      arrivedFromCountryFocusNode,
                                  nextFocusNode: purposeOfVisitFocusNode,
                                  arrivalDateInIndiaController:
                                      arrivalDateInIndiaController,
                                  arrivedFromCountryController:
                                      arrivedFromCountryController,
                                  arrivedFromCityController:
                                      arrivedFromCityController,
                                  arrivedFromPlaceController:
                                      arrivedFromPlaceController,
                                  dateOfArrivalInHospitalController:
                                      dateOfArrivalInHospitalController,
                                  noOfCertificateController:
                                      noOfCertificateController,
                                  stayDurationInHospitalController:
                                      stayDurationInHospitalController,
                                  stayDurationInIndiaController:
                                      stayDurationInIndiaController,
                                  employedInIndiaOrNot: (value) {
                                    if (value != null) {
                                      setState(() {
                                        isEmploymentInIndiaValue = value;
                                      });
                                    }
                                  },
                                  borderColor: borderColor,
                                  hintStyle: hintStyle,
                                  labelStyle: labelStyle,
                                  textStyle: textStyle,
                                  textFieldHeight: textFieldHeight,
                                ),
                                CFormOtherDetails(
                                  purposeOfVisitFocusnode:
                                      purposeOfVisitFocusNode,
                                  nextFocusNode: allottedRoomNoFocusNode,
                                  visitPurposeController:
                                      visitPurposeController,
                                  nextDestinationCityController:
                                      nextDestinationCityController,
                                  nextDestinationCountryController:
                                      nextDestinationCountryController,
                                  nextDestinationPlaceController:
                                      nextDestinationPlaceController,
                                  dateOfDepartureController:
                                      dateOfDepartureController,
                                  borderColor: borderColor,
                                  hintStyle: hintStyle,
                                  labelStyle: labelStyle,
                                  textFieldHeight: textFieldHeight,
                                  textStyle: textStyle,
                                ),
                                CFormAllotedRoomNo(
                                  allottedRoomNoFocusnode:
                                      allottedRoomNoFocusNode,
                                  nextFocusNode: remarksFocusNode,
                                  borderColor: borderColor,
                                  hintStyle: hintStyle,
                                  labelStyle: labelStyle,
                                  textFieldHeight: textFieldHeight,
                                  textStyle: textStyle,
                                  allotedRoomNoController:
                                      allotedRoomNoController,
                                ),
                                CFormRemarksDetails(
                                  borderColor: borderColor,
                                  hintStyle: hintStyle,
                                  labelStyle: labelStyle,
                                  textFieldHeight: textFieldHeight,
                                  textStyle: textStyle,
                                  remarksController: remarksController,
                                  remarksFocusnode: remarksFocusNode,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              SizedBox(
                height: 48,
                width: 80,
                child: CustomButton(
                  onPressed: () {
                    // Preview action
                  },
                  text: 'Preview',
                  elevation: 5,
                  fontSize: 12,
                  iconSize: 20,
                  icon: Icons.remove_red_eye,
                  showVertically: true,
                  padding: const EdgeInsets.only(
                      left: 2, right: 2, top: 3, bottom: 3),
                  backgroundColor: Colors.blueGrey,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              SizedBox(
                height: 48,
                width: 80,
                child: CustomButton(
                  onPressed: () {
                    if (PlatformUtils.isComputer()) {
                      showLeaveWithoutConsultingDialog.show(
                          context: context,
                          confirmButtonColor: Colors.white,
                          headerBackgroundColor: Colors.grey.shade200,
                          heading: "Save C-Form?",
                          message:
                              "Data will be saved successfully. Report view is not available on Windows. You can view the report on an Android mobile or tablet.",
                          cancelButtonText: 'Save',
                          confirmButtonText: 'Close',
                          headingTextColor: Colors.green,
                          cancelbuttoncolor: Colors.green,
                          confirmbuttontextcolor: Colors.grey.shade700,
                          cancelButtonTextcolor: Colors.white,
                          onCancel: () {
                            saveData();
                          });
                    } else {
                      saveData();
                    }
                  },
                  text: 'Save',
                  elevation: 5,
                  fontSize: 12,
                  icon: Icons.save,
                  showVertically: true,
                  padding: const EdgeInsets.only(
                      left: 2, right: 2, top: 4, bottom: 3),
                  backgroundColor: const Color.fromARGB(255, 8, 94, 10),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _performbackaction() {
    showLeaveWithoutConsultingDialog.show(
      context: context,
      confirmButtonColor: Colors.white,
      headerBackgroundColor: Colors.red.shade600,
      heading: 'Leave C-Form Screen?',
      message:
          'You have unsaved data in the current screen. Do you want to Leave?',
      cancelButtonText: 'No',
      confirmButtonText: 'Yes',
      headingTextColor: Colors.white,
      cancelbuttoncolor: Colors.red.shade600,
      confirmbuttontextcolor: Colors.grey.shade700,
      cancelButtonTextcolor: Colors.white,
      onConfirm: () {
        Navigator.pop(context);
      },
    );
  }

  bool _isSaving = false;

  // void saveData() async {
  //   if (_isSaving) return;
  //   _isSaving = true;
  //   // Show loading dialog
  //   showDialog(
  //     context: context,
  //     barrierDismissible: false,
  //     builder: (dialogContext) {
  //       return const PopScope(
  //         canPop: false,
  //         child: Center(
  //           child: CustomProgressIndicator(),
  //         ),
  //       );
  //     },
  //   );

  //   try {
  //     final userInfo = {
  //       "group": {
  //         "option": "flhopapatientcform1",
  //         "suuser": widget.user.data?.userdata.suuser,
  //         "editflag": editFlag,
  //         "code": code,
  //         "hopapatient": widget.patientCard.hopapatint,
  //         "permanentaddress": addressController.text.trim(),
  //         "permanentcity": cityController.text.trim(),
  //         "permanentcountry": countryController.text.trim(),
  //         "permanentphoneno": phoneNoController.text.trim(),
  //         "indiaaddress": indiaAddressController.text.trim(),
  //         "indiacityordistrict": indiacityOrDistrictController.text.trim(),
  //         "indiastate": indiaStateController.text.trim(),
  //         "indiapincode": indiaPinCodeController.text.trim(),
  //         "indiaphoneno": indiaPhoneNoController.text.trim(),
  //         "passportno": passportNoController.text.trim(),
  //         "passportplaceofissue": passportplaceOfIssueController.text.trim(),
  //         "passportdateofissue":
  //             convertDDMMYYYYToISO(passportdateOfIssueController.text.trim()),
  //         "passportexpirydate":
  //             convertDDMMYYYYToISO(passportExpiryDateController.text.trim()),
  //         "passportcopies": passportCopyImageUrls.join(','),
  //         "visano": visanumberController.text.trim(),
  //         "visatype": visatypeController.text.trim(),
  //         "visaissuedate":
  //             convertDDMMYYYYToISO(visaissuedateController.text.trim()),
  //         "visaexpirydate":
  //             convertDDMMYYYYToISO(visaexpiredateController.text.trim()),
  //         "visasubtype": visasubtypeController.text.trim(),
  //         "visaplaceofissue": visaPlaceofissueController.text.trim(),
  //         "visacopies": visaCopyImageUrls.join(','),
  //         "arrivedfromcountry": arrivedFromCountryController.text.trim(),
  //         "arrivedfromcity": arrivedFromCityController.text.trim(),
  //         "arrivedfromplace": arrivedFromPlaceController.text.trim(),
  //         "arrivaldateinindia":
  //             convertDDMMYYYYToISO(arrivalDateInIndiaController.text.trim()),
  //         "dateofarrivalinhospital": convertDDMMYYYYToISO(
  //             dateOfArrivalInHospitalController.text.trim()),
  //         "hospitalstayduration": stayDurationInHospitalController.text.trim(),
  //         "indiastayduration": stayDurationInIndiaController.text.trim(),
  //         "noofCertificate": noOfCertificateController.text.trim(),
  //         "employedinindia": isEmploymentInIndiaValue,
  //         "visitpurpose": visitPurposeController.text.trim(),
  //         "departuredate":
  //             convertDDMMYYYYToISO(dateOfDepartureController.text.trim()),
  //         "nextdestinationplace": nextDestinationPlaceController.text.trim(),
  //         "nextdestinationcity": nextDestinationCityController.text.trim(),
  //         "nextdestinationcountry":
  //             nextDestinationCountryController.text.trim(),
  //         "allottedroomno": allotedRoomNoController.text.trim(),
  //         "remarks": remarksController.text.trim(),
  //       },
  //     };

  //     final int? patientId = await CFormSaveController().cFormSaveData(
  //       context,
  //       userInfo,
  //     );

  //     if (!mounted) return;

  //     if (patientId != null) {
  //       final bool isMobile = !PlatformUtils.isComputer();

  //       if (isMobile) {
  //         final String? html = await CFormHtmlController().fetchCFormHtml(
  //           context: context,
  //           patientId: patientId,
  //         );

  //         if (!mounted) return;

  //         if (html != null && html.isNotEmpty) {
  //           Navigator.push(
  //             context,
  //             MaterialPageRoute(
  //               builder: (context) => CFormHtmlViewer(
  //                 html: html,
  //                 user: widget.user,
  //               ),
  //             ),
  //           );
  //         } else {
  //           if (context.mounted) {
  //             CoreConsts().showCustomSnackBar(
  //               context: context,
  //               showCloseIcon: true,
  //               borderColor: ColorConstants.brightRed,
  //               message: "Failed to Fetch Report",
  //               subMessage:
  //                   "Unable to load the C-Form report. Please try again.",
  //               color: Colors.red,
  //               duration: 3,
  //             );
  //           }
  //         }
  //       } else {
  //         ScaffoldMessenger.of(context).showSnackBar(
  //           const SnackBar(
  //             backgroundColor: ColorConstants.brightOrange,
  //             content: Text(
  //               'C-Form report preview is not available on Windows. Please use an Android mobile or tablet to view the report.',
  //               style: TextStyle(
  //                 fontSize: 14,
  //                 fontWeight: FontWeight.w500,
  //               ),
  //             ),
  //           ),
  //         );
  //       }
  //     }

  //     clearForm();
  //   } catch (e) {
  //     if (!mounted) return;
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       const SnackBar(
  //         content: Text(
  //           'Something went wrong. Please try again.',
  //         ),
  //       ),
  //     );
  //   } finally {
  //     _isSaving = false;
  //     if (mounted && Navigator.of(context).canPop()) {
  //       Navigator.of(context).pop();
  //     }
  //   }
  // }



Future<void> saveData() async {
  if (_isSaving) return;

  _isSaving = true;

  bool loadingDialogShown = false;

  try {
    // ----------------------------------------------------------
    // Show loading dialog
    // ----------------------------------------------------------
    if (mounted) {
      loadingDialogShown = true;

      showDialog(
        context: context,
        barrierDismissible: false,
        useRootNavigator: true,
        builder: (dialogContext) {
          return const PopScope(
            canPop: false,
            child: Center(
              child: CustomProgressIndicator(),
            ),
          );
        },
      );
    }

    // ----------------------------------------------------------
    // Prepare data
    // ----------------------------------------------------------
    final userInfo = {
        "group": {
          "option": "flhopapatientcform1",
          "suuser": widget.user.data?.userdata.suuser,
          "editflag": editFlag,
          "code": code,
          "hopapatient": widget.patientCard.hopapatint,
          "permanentaddress": addressController.text.trim(),
          "permanentcity": cityController.text.trim(),
          "permanentcountry": countryController.text.trim(),
          "permanentphoneno": phoneNoController.text.trim(),
          "indiaaddress": indiaAddressController.text.trim(),
          "indiacityordistrict": indiacityOrDistrictController.text.trim(),
          "indiastate": indiaStateController.text.trim(),
          "indiapincode": indiaPinCodeController.text.trim(),
          "indiaphoneno": indiaPhoneNoController.text.trim(),
          "passportno": passportNoController.text.trim(),
          "passportplaceofissue": passportplaceOfIssueController.text.trim(),
          "passportdateofissue":
              convertDDMMYYYYToISO(passportdateOfIssueController.text.trim()),
          "passportexpirydate":
              convertDDMMYYYYToISO(passportExpiryDateController.text.trim()),
          "passportcopies": passportCopyImageUrls.join(','),
          "visano": visanumberController.text.trim(),
          "visatype": visatypeController.text.trim(),
          "visaissuedate":
              convertDDMMYYYYToISO(visaissuedateController.text.trim()),
          "visaexpirydate":
              convertDDMMYYYYToISO(visaexpiredateController.text.trim()),
          "visasubtype": visasubtypeController.text.trim(),
          "visaplaceofissue": visaPlaceofissueController.text.trim(),
          "visacopies": visaCopyImageUrls.join(','),
          "arrivedfromcountry": arrivedFromCountryController.text.trim(),
          "arrivedfromcity": arrivedFromCityController.text.trim(),
          "arrivedfromplace": arrivedFromPlaceController.text.trim(),
          "arrivaldateinindia":
              convertDDMMYYYYToISO(arrivalDateInIndiaController.text.trim()),
          "dateofarrivalinhospital": convertDDMMYYYYToISO(
              dateOfArrivalInHospitalController.text.trim()),
          "hospitalstayduration": stayDurationInHospitalController.text.trim(),
          "indiastayduration": stayDurationInIndiaController.text.trim(),
          "noofCertificate": noOfCertificateController.text.trim(),
          "employedinindia": isEmploymentInIndiaValue,
          "visitpurpose": visitPurposeController.text.trim(),
          "departuredate":
              convertDDMMYYYYToISO(dateOfDepartureController.text.trim()),
          "nextdestinationplace": nextDestinationPlaceController.text.trim(),
          "nextdestinationcity": nextDestinationCityController.text.trim(),
          "nextdestinationcountry":
              nextDestinationCountryController.text.trim(),
          "allottedroomno": allotedRoomNoController.text.trim(),
          "remarks": remarksController.text.trim(),
        },
      };

    // ----------------------------------------------------------
    // Save
    // ----------------------------------------------------------
    final int? patientId =
        await CFormSaveController().cFormSaveData(
      context,
      userInfo,
    );

    if (!mounted) return;

    if (patientId == null) {
      CoreConsts().showCustomSnackBar(
        context: context,
        showCloseIcon: true,
        borderColor: ColorConstants.brightRed,
        message: "Save Failed",
        subMessage:
            "Unable to save the C-Form. Please try again.",
        color: Colors.red,
        duration: 3,
      );

      return;
    }

    // ----------------------------------------------------------
    // IMPORTANT:
    // Close loading dialog BEFORE navigating.
    // ----------------------------------------------------------
    if (loadingDialogShown) {
      Navigator.of(
        context,
        rootNavigator: true,
      ).pop();

      loadingDialogShown = false;
    }

    // ----------------------------------------------------------
    // Mobile
    // ----------------------------------------------------------
    final bool isMobile =
        !PlatformUtils.isComputer();

    if (isMobile) {
      final String? html = await CFormHtmlController().fetchCFormHtml(
        context: context,
        patientId: patientId,
      );
      if (!mounted) return;

      if (html != null && html.isNotEmpty) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => CFormHtmlViewer(
              html: html,
              user: widget.user,
            ),
          ),
        );
      } else {
        CoreConsts().showCustomSnackBar(
          context: context,
          showCloseIcon: true,
          borderColor: ColorConstants.brightRed,
          message: "Failed to Fetch Report",
          subMessage: "Unable to load the C-Form report. Please try again.",
          color: Colors.red,
          duration: 3,
        );
      }
    }

    // ----------------------------------------------------------
    // Windows
    // ----------------------------------------------------------
    else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          backgroundColor:
              ColorConstants.brightOrange,
          content: Text(
            'C-Form report preview is not available on Windows. Please use an Android mobile or tablet to view the report.',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      );
    }
    clearForm();
  } catch (e) {
    if (!mounted) return;
    CoreConsts().showCustomSnackBar(
      context: context,
      showCloseIcon: true,
      borderColor: ColorConstants.brightRed,
      message: "Something went wrong",
      subMessage:"Unable to save the C-Form. Please try again.",
      color: Colors.red,
      duration: 3,
    );
  } finally {
    if (loadingDialogShown && mounted) {
      Navigator.of(
        context,
        rootNavigator: true,
      ).pop();

      loadingDialogShown = false;
    }
    _isSaving = false;
  }
}

}
