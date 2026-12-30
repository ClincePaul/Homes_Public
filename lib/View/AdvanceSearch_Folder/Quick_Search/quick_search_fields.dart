import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:homes/Controllers/AdvanceSearch_Controllers/Quick_Search_Controllers/quick_search_controller.dart';
import 'package:homes/Controllers/Booking_Screen_Controllers/Doctor_List_Controllers.dart';
import 'package:homes/Global_Widgets/Buttons/Custom_Button.dart';
import 'package:homes/Global_Widgets/Custom_TextFields/Custom_Textfield.dart';
import 'package:homes/Global_Widgets/Date_Pickers/Custom_Datepicker.dart';
import 'package:homes/utils/date_converters/Date_Converter.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:homes/constants/color_consts.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/View/AdvanceSearch_Folder/Quick_Search/doctors_bottom_sheet.dart';
import 'package:homes/View/AdvanceSearch_Folder/Quick_Search/radio_button_helper.dart';
import 'package:homes/utils/platform_checker/platform_utils.dart';
import 'package:provider/provider.dart';

class QuickSearchFields extends StatefulWidget {
  final LoginModel user;
  final Function(List<Map<String, dynamic>>) searchResultsPassing;
  const QuickSearchFields(
      {super.key, required this.user, required this.searchResultsPassing});

  @override
  State<QuickSearchFields> createState() => _QuickSearchFieldsState();
}

class _QuickSearchFieldsState extends State<QuickSearchFields> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController fatherHusbandController = TextEditingController();
  final TextEditingController houseNameController = TextEditingController();
  final TextEditingController postOfficeController = TextEditingController();
  final TextEditingController districtController = TextEditingController();
  final TextEditingController pinCodeController = TextEditingController();
  final TextEditingController landphoneController = TextEditingController();
  final TextEditingController mobileNOController = TextEditingController();
  final TextEditingController consultantController = TextEditingController();
  final TextEditingController unitController = TextEditingController();
  final TextEditingController dateController = TextEditingController();

  final FocusNode nameFocusNode = FocusNode();
  final FocusNode fatherHusbandFocusnode = FocusNode();
  final FocusNode houseNameFocusnode = FocusNode();
  final FocusNode postOfficeFocusnode = FocusNode();
  final FocusNode districtFocusnode = FocusNode();
  final FocusNode pinCodeFocusnode = FocusNode();
  final FocusNode landphoneFocusnode = FocusNode();
  final FocusNode mobileNOFocusnode = FocusNode();

  Key ageGroupKey =
      UniqueKey(); //same widget type , same key , same position flutter reuse the old state thats why we use Uniquekey it always give new keys thats how rebuld happens
  Key sexGroupKey = UniqueKey();

  final doctorlistcontroller = DoctorListController();
  final searchSaveController = QuickSearchSaveController();
  List<Map<String, dynamic>>? searchResults;

  String? selectedage;
  String? selectedSex;
  int? hosuConsultant;
  int? hosuClinicalUnit;

  bool? guardSearching = false;

  final TextStyle _labelStyle = const TextStyle(
      fontSize: 10.5, color: Color(0xFF455A64), fontWeight: FontWeight.w500);

  final List<TextInputFormatter> stringOnlyInputFormatter = [
    FilteringTextInputFormatter.deny(
      RegExp(r'[0-9]'),
    ),
  ];

  final List<TextInputFormatter> numbersOnlyInputFormatter = [
    FilteringTextInputFormatter.allow(
      RegExp(r'[0-9]'), // allow only digits 0-9
    ),
  ];

  

  @override
  void initState() {
    super.initState();
    // 🔥 Give focus AFTER first frame renders
    if(PlatformUtils.isComputer()){
    WidgetsBinding.instance.addPostFrameCallback((_) {
      nameFocusNode.requestFocus();
    });
    }
  }

  @override
  void dispose() {
    nameFocusNode.dispose();
    fatherHusbandFocusnode.dispose();
    houseNameFocusnode.dispose();
    postOfficeFocusnode.dispose();
    districtFocusnode.dispose();
    pinCodeFocusnode.dispose();
    landphoneFocusnode.dispose();
    mobileNOFocusnode.dispose();

    nameController.dispose();
    fatherHusbandController.dispose();
    houseNameController.dispose();
    postOfficeController.dispose();
    districtController.dispose();
    pinCodeController.dispose();
    landphoneController.dispose();
    mobileNOController.dispose();
    consultantController.dispose();
    unitController.dispose();
    dateController.dispose();
    super.dispose();
  }

  void callDoctorsList(bool showConsultants) async {
    final result = await doctorlistcontroller.doctorCards();

    if (result != null &&
        result.data.allDoctorList.isNotEmpty &&
        showConsultants) {
      openDoctorsBottomSheet(
        context: context,
        doctors: result.data.allDoctorList,
        user: widget.user,
        showConsultants: true,
        onSelected: (doctorName, hosuDoctor) {
          setState(() {
            consultantController.text = doctorName;
            hosuConsultant = hosuDoctor;
          });
        },
      );
    } else if (result != null &&
        result.data.allDoctorList.isNotEmpty &&
        !showConsultants) {
      openDoctorsBottomSheet(
        // ignore: use_build_context_synchronously
        context: context,
        doctors: result.data.allDoctorList,
        user: widget.user,
        showConsultants: false,
        onSelected: (doctorName, hosuDoctor) {
          setState(() {
            unitController.text =
                doctorName; // here we are not passing doctorname / we are passing cliniculunitName
            hosuClinicalUnit = hosuDoctor;
          });
        },
      );
    }
  }

  final Map<String, String> ageToCharMap = {
    'Less than 10': 'A',
    'Between 10 - 30': 'B',
    'Between 30 - 50': 'C',
    'Between 50 - 70': 'D',
    'Between 70 - 90': 'E',
    'Greater than 90': 'F',
    'All': 'G',
  };

  final Map<String, String> gendercatg = {
    'Male': 'M',
    'Female': 'F',
    'All': 'A',
  };

  void clearFields() {
    nameController.clear();
    fatherHusbandController.clear();
    houseNameController.clear();
    postOfficeController.clear();
    districtController.clear();
    pinCodeController.clear();
    landphoneController.clear();
    mobileNOController.clear();
    consultantController.clear();
    unitController.clear();
    dateController.clear();
    selectedage = 'G';
    selectedSex = 'A';
    hosuConsultant = null;
    hosuClinicalUnit = null;
    searchResults = null;

    setState(() {
      ageGroupKey = UniqueKey();
      sexGroupKey = UniqueKey();
    });
   
   widget.searchResultsPassing(searchResults ?? []);
      
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color.fromARGB(255, 242, 248, 252),
      width: 320,
      child: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Padding(
          padding:
              const EdgeInsets.only(left: 5, right: 5, top: 13, bottom: 13),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Name :',
                style: _labelStyle,
              ),
              const SizedBox(
                height: 5,
              ),
              CustomTextField(
                label: 'Name',
                controller: nameController,
                inputFormatters: stringOnlyInputFormatter,
                prefixIcon: Icons.person,
                focusNode: nameFocusNode,
                onSubmitted: (_) {
                  FocusScope.of(context).requestFocus(fatherHusbandFocusnode);
                },
              ),
              const SizedBox(
                height: 7,
              ),
              Text(
                'Father/Husband :',
                style: _labelStyle,
              ),
              const SizedBox(
                height: 5,
              ),
              CustomTextField(
                label: 'Father/Husband',
                controller: fatherHusbandController,
                prefixIcon: Icons.family_restroom_outlined,
                focusNode: fatherHusbandFocusnode,
                onSubmitted: (_) {
                  FocusScope.of(context).requestFocus(houseNameFocusnode);
                },
              ),
              const SizedBox(
                height: 7,
              ),
              Text(
                'House Name :',
                style: _labelStyle,
              ),
              const SizedBox(
                height: 5,
              ),
              CustomTextField(
                label: 'House Name ',
                controller: houseNameController,
                prefixIcon: Icons.house,
                focusNode: houseNameFocusnode,
                onSubmitted: (_) {
                  FocusScope.of(context).requestFocus(postOfficeFocusnode);
                },
              ),
              const SizedBox(
                height: 7,
              ),
              Text(
                'Post Office :',
                style: _labelStyle,
              ),
              const SizedBox(
                height: 5,
              ),
              CustomTextField(
                label: 'post office',
                controller: postOfficeController,
                prefixIcon: Icons.post_add,
                focusNode: postOfficeFocusnode,
                onSubmitted: (_) {
                  FocusScope.of(context).requestFocus(districtFocusnode);
                },
              ),
              const SizedBox(
                height: 7,
              ),
              Text(
                'District :',
                style: _labelStyle,
              ),
              const SizedBox(
                height: 5,
              ),
              CustomTextField(
                label: 'District',
                controller: districtController,
                prefixIcon: Icons.public,
                focusNode: districtFocusnode,
                onSubmitted: (_) {
                  FocusScope.of(context).requestFocus(pinCodeFocusnode);
                },
              ),
              const SizedBox(
                height: 7,
              ),
              Text(
                'Pin :',
                style: _labelStyle,
              ),
              const SizedBox(
                height: 5,
              ),
              CustomTextField(
                label: 'pin',
                controller: pinCodeController,
                prefixIcon: Icons.location_on,
                inputFormatters: numbersOnlyInputFormatter,
                focusNode: pinCodeFocusnode,
                onSubmitted: (_) {
                  FocusScope.of(context).requestFocus(landphoneFocusnode);
                },
              ),
              const SizedBox(
                height: 7,
              ),
              Text(
                'Land Ph No :',
                style: _labelStyle,
              ),
              const SizedBox(
                height: 5,
              ),
              CustomTextField(
                label: 'Land Ph No ',
                controller: landphoneController,
                prefixIcon: Icons.phone,
                inputFormatters: numbersOnlyInputFormatter,
                focusNode: landphoneFocusnode,
                onSubmitted: (_) {
                  FocusScope.of(context).requestFocus(mobileNOFocusnode);
                },
              ),
              const SizedBox(
                height: 7,
              ),
              Text(
                'Mobile :',
                style: _labelStyle,
              ),
              const SizedBox(
                height: 5,
              ),
              CustomTextField(
                label: 'Mobile ',
                controller: mobileNOController,
                prefixIcon: Icons.phone_android_outlined,
                inputFormatters: numbersOnlyInputFormatter,
                focusNode: mobileNOFocusnode,
                
              ),
              const SizedBox(
                height: 10,
              ),
              Text(
                'Age Group :',
                style: _labelStyle,
              ),
              RadioButtonHelper(
                key: ageGroupKey,
                options: const [
                  'Less than 10',
                  'Between 70 - 90',
                  'Between 10 - 30',
                  'Greater than 90',
                  'Between 30 - 50',
                  'All',
                  'Between 50 - 70'
                ],
                onChanged: (value) {
                  // Map the selected value to the corresponding character
                  selectedage = ageToCharMap[value ?? 'All'] ?? 'G';
                },
              ),
              const SizedBox(
                height: 10,
              ),
              Text(
                'Sex :',
                style: _labelStyle,
              ),
              RadioButtonHelper(
                key: sexGroupKey,
                options: const ['Male', 'Female', 'All'],
                onChanged: (value) {
                  //selectedSex = value ?? 'All';
                  selectedSex = gendercatg[value ?? 'All'] ?? 'A';
                },
              ),
              const SizedBox(
                height: 10,
              ),
              const Text(
                'Consultation',
                style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Color.fromARGB(255, 27, 37, 170),
                    fontSize: 12),
              ),
              const SizedBox(
                height: 7,
              ),
              Text(
                'Consultant :',
                style: _labelStyle,
              ),
              const SizedBox(
                height: 5,
              ),
              CustomTextField(
                label: 'Consultant ',
                controller: consultantController,
                prefixIcon: FontAwesomeIcons.userDoctor,
                suffixIcon: const Icon(
                  Icons.arrow_drop_down,
                  size: 24,
                ),
                readOnly: true,
                onTap: () {
                  callDoctorsList(true);
                },
              ),
              const SizedBox(
                height: 7,
              ),
              Text(
                'Unit :',
                style: _labelStyle,
              ),
              const SizedBox(
                height: 5,
              ),
              CustomTextField(
                label: 'Unit',
                readOnly: true,
                controller: unitController,
                prefixIcon: Icons.group,
                suffixIcon: const Icon(
                  Icons.arrow_drop_down,
                  size: 24,
                ),
                onTap: () {
                  callDoctorsList(false);
                },
              ),
              const SizedBox(
                height: 7,
              ),
              Text(
                'Date :',
                style: _labelStyle,
              ),
              const SizedBox(
                height: 5,
              ),
              CustomTextField(
                label: 'Date ',
                controller: dateController,
                prefixIcon: Icons.calendar_month,
                inputFormatters: numbersOnlyInputFormatter,
                readOnly: true,
                onTap: () async {
                  final DateTime currentDate =
                      DateTime.tryParse(CoreConsts.currentdate) ??
                          DateTime(2000, 1, 1);

                  // ✅ Use your custom date picker here
                  final DateTime? selectedDate = await showCustomDatePicker(
                    context,
                    initialDate: currentDate,
                    firstDate: DateTime(currentDate.year - 200,
                        currentDate.month, currentDate.day),
                    lastDate: DateTime(currentDate.year + 600,
                        currentDate.month, currentDate.day),
                  );

                  if (selectedDate != null) {
                    setState(() {
                      String passingDate = formatDateToDDMMYYYY(selectedDate);
                      dateController.text = passingDate; // optional: only date
                    });
                  }
                },
              ),
              const SizedBox(
                height: 15,
              ),
              Row(
                children: [
                  Expanded(
                    flex: 4,
                    child: CustomButton(
                      onPressed: (guardSearching == true)
                          ? () {}
                          : () {
                              _handleQuickSearch();
                            },
                      text: 'Patient Search',
                      backgroundColor: guardSearching == true ? Colors.green :
                          Provider.of<ColorNotifier>(context).selectedColor,
                      elevation: 2,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadiusGeometry.circular(3)),
                      icon: Icons.person_search,
                      iconSize: 22,
                    ),
                  ),
                  const SizedBox(
                    width: 8,
                  ),
                  Expanded(
                    flex: 2,
                    child: CustomButton(
                      onPressed: () {
                        clearFields();
                      },
                      text: 'Clear',
                      
                      backgroundColor: Colors.red,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadiusGeometry.circular(3)),
                      prefixicon: Icons.delete_sharp,
                      iconSize: 20,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
               SizedBox(
                height: (PlatformUtils.isComputer()== false) ? 30 : 15,
              ),
            ],
          ),
        ),
      ),
    );
  }


  bool _areAllSearchFieldsEmpty() {
  return nameController.text.trim().isEmpty &&
      fatherHusbandController.text.trim().isEmpty &&
      houseNameController.text.trim().isEmpty &&
      postOfficeController.text.trim().isEmpty &&
      districtController.text.trim().isEmpty &&
      pinCodeController.text.trim().isEmpty &&
      landphoneController.text.trim().isEmpty &&
      mobileNOController.text.trim().isEmpty &&
      (hosuConsultant == null || hosuConsultant == 0) &&
      (hosuClinicalUnit == null || hosuClinicalUnit == 0) &&
      dateController.text.trim().isEmpty &&
      selectedage == 'G' && // default All
      selectedSex == 'A';   // default All
}

  Future<void> _handleQuickSearch() async {

     if (_areAllSearchFieldsEmpty()) {
   
     if (context.mounted) {
          CoreConsts().showCustomSnackBar(
            context: context,
            showCloseIcon: true,
            borderColor: ColorConstants.brightOrange,
            message: "Oops! Search Failed",
            subMessage: "You haven’t entered anything to search",
            color: ColorConstants.brightOrange2,
            duration: 2,
          );
        }
    return;
  }

    if (guardSearching == true) return; // extra safety

    setState(() {
      guardSearching = true;
    });
 

    try {
      final Map<String, dynamic> patientsearch = {
        "groups": {
          'procedurename': "flpbdwpatientquicksearch",
          'patientno': null,
          'patientname':
              nameController.text.isEmpty ? null : nameController.text,
          'fatherorhusbandname': fatherHusbandController.text.isEmpty
              ? null
              : fatherHusbandController.text,
          'housename': houseNameController.text.isEmpty
              ? null
              : houseNameController.text,
          'street': postOfficeController.text.isEmpty
              ? null
              : postOfficeController.text,
          'district':
              districtController.text.isEmpty ? null : districtController.text,
          'pincode':
              pinCodeController.text.isEmpty ? null : pinCodeController.text,
          'landphoneno': landphoneController.text.isEmpty
              ? null
              : landphoneController.text,
          'mobileno':
              mobileNOController.text.isEmpty ? null : mobileNOController.text,
          'agegroup': selectedage,
          'sex': selectedSex,
          'consultationdoctor': (hosuConsultant == null || hosuConsultant == 0)
              ? null
              : hosuConsultant,
          'hosuclinicalunit':
              (hosuClinicalUnit == null || hosuClinicalUnit == 0)
                  ? null
                  : hosuClinicalUnit,
          'consultationdate': convertDDMMYYYYToISO(dateController.text).isEmpty
              ? null
              : convertDDMMYYYYToISO(dateController.text),
          'oldpatientno': null,
        }
      };

      final result = await searchSaveController.fetchQuickSearchPatients(
          context, patientsearch);


      if (!mounted) return;

      setState(() {
        searchResults = result;
      });
       debugLog('Quick search results is  == $searchResults');

      if (searchResults != null) {
        widget.searchResultsPassing(searchResults!);
      }
    } catch (e) {
      // optional: log or snackbar if needed
    } finally {
      if (mounted) {
        setState(() {
          guardSearching = false;
        });
      }
    }
  }

}
