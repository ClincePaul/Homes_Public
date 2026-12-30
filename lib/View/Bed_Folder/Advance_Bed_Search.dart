import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:homes/Global_Widgets/Buttons/Custom_Button.dart';
import 'package:homes/Global_Widgets/Custom_TextFields/Custom_Textfield.dart';
import 'package:homes/Global_Widgets/Date_Pickers/Scrolling_DatePicker.dart';
import 'package:homes/Global_Widgets/Scroll_Arrows.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/View/Bed_Folder/search_operator_dialog.dart';
import 'package:homes/constants/color_consts.dart';
import 'package:provider/provider.dart';

// <-- make sure this is the right import path

class Advancebedsearch extends StatefulWidget {
  final Function(bool goback) goback;
  final Function(Map<String, String>) onFilterChanged;
  const Advancebedsearch({
    super.key,
    required this.goback,
    required this.onFilterChanged,
  });

  @override
  State<Advancebedsearch> createState() => _AdvancebedsearchState();
}

class _AdvancebedsearchState extends State<Advancebedsearch> {
  final TextEditingController _patientNoController = TextEditingController();
  final TextEditingController _wardcontroller = TextEditingController();
  final TextEditingController _categorycontroller = TextEditingController();
  final TextEditingController _bedNoController = TextEditingController();
  final TextEditingController _patientNameController = TextEditingController();
  final TextEditingController _phoneNumberController = TextEditingController();
  final TextEditingController _placeController = TextEditingController();
  final TextEditingController _doctorNameController = TextEditingController();
  final TextEditingController _clinicalUnitController = TextEditingController();
  final TextEditingController _houseNameController = TextEditingController();
  final TextEditingController _admitDateController = TextEditingController();
  final TextEditingController _ageController = TextEditingController();
  final ScrollController tableScrollController = ScrollController();

  final FocusNode _patientNoFocus = FocusNode();
  final FocusNode _wardFocus = FocusNode();
  final FocusNode _categoryFocus = FocusNode();
  final FocusNode _bedNoFocus = FocusNode();
  final FocusNode _patientNameFocus = FocusNode();
  final FocusNode _phoneNumberFocus = FocusNode();
  final FocusNode _placeFocus = FocusNode();
  final FocusNode _doctornameFocus = FocusNode();
  final FocusNode _clinicalunitFocus = FocusNode();
  final FocusNode _housenameFocus = FocusNode();
  final FocusNode _admiteddateFocus = FocusNode();
  final FocusNode _ageFocus = FocusNode();

  bool enabledate = false;
  SearchOperator? operator;

  @override
  void initState() {
    super.initState();

    operator = SearchOperator(
      name: 'Starts With',
      code: 'ES',
      icon: Icons.first_page,
    );
    WidgetsBinding.instance.addPostFrameCallback((_) {
      FocusScope.of(context).requestFocus(_patientNoFocus);
    });
  }

  @override
  void dispose() {
    _patientNoController.dispose();
    _wardcontroller.dispose();
    _categorycontroller.dispose();
    _bedNoController.dispose();
    _patientNameController.dispose();
    _phoneNumberController.dispose();
    _placeController.dispose();
    _doctorNameController.dispose();
    _clinicalUnitController.dispose();
    _houseNameController.dispose();
    _admitDateController.dispose();
    _ageController.dispose();
    _patientNoFocus.dispose();
    _wardFocus.dispose();
    _categoryFocus.dispose();
    _bedNoFocus.dispose();
    _patientNameFocus.dispose();
    _phoneNumberFocus.dispose();
    _placeFocus.dispose();
    _doctornameFocus.dispose();
    _clinicalunitFocus.dispose();
    _housenameFocus.dispose();
    _admiteddateFocus.dispose();
    _ageFocus.dispose();
    tableScrollController.dispose();
    super.dispose();
  }

  void _triggerFilterUpdate() {
    widget.onFilterChanged({
      'patientNo': _patientNoController.text,
      'bedNo': _bedNoController.text,
      'patientName': _patientNameController.text,
      'place': _placeController.text,
      'doctorName': _doctorNameController.text,
      'clinicalUnit': _clinicalUnitController.text,
      'houseName': _houseNameController.text,
      'admitDate': _admitDateController.text,
      'age': _ageController.text,
      'phone': _phoneNumberController.text,
      'ward': _wardcontroller.text,
      'category': _categorycontroller.text,
      'filterCode': operator?.code ?? 'ES'
    });
  }

  void clearFilter() {
    _patientNoController.clear();
    _bedNoController.clear();
    _patientNameController.clear();
    _placeController.clear();
    _doctorNameController.clear();
    _clinicalUnitController.clear();
    _houseNameController.clear();
    _admitDateController.clear();
    _ageController.clear();
    _phoneNumberController.clear();
    _wardcontroller.clear();
    _categorycontroller.clear();
    _triggerFilterUpdate();
  }

  Future<void> handleDatePickerTap({
    required BuildContext context,
    required TextEditingController controller,
    required VoidCallback onChanged,
  }) async {
    final DateTime currentDate =
        DateTime.tryParse(CoreConsts.currentdate) ?? DateTime(2000, 1, 1);

    final picked = await CustomDatePicker.show(
      context,
      initialDate: currentDate,
      firstDate:
          DateTime(currentDate.year - 200, currentDate.month, currentDate.day),
      lastDate:
          DateTime(currentDate.year + 200, currentDate.month, currentDate.day),
    );
    if (picked != null) {
      controller.text =
          "${picked.year}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}";
      FocusScope.of(context).requestFocus(_ageFocus);
      if (controller.text.isNotEmpty) {
        onChanged(); // trigger update
      }
    }
  }

  Widget _buildSearchField(
    String label,
    TextEditingController controller, {
    bool isDate = false,
    IconData? icon,
    List<TextInputFormatter>? inputFormatters,
    void Function(String)? onSubmitted,
    FocusNode? focusNode,
  }) {
    return Builder(builder: (fieldContext) {
      return Padding(
        padding: const EdgeInsets.only(right: 10),
        child: SizedBox(
          width: 170,
          height: 38,
          child: CustomTextField(
            borderColor: Colors.black87,
            inputFormatters: inputFormatters,
            label: label,
            textFontWeight: FontWeight.bold,
            labelfontsize: 11,
            controller: controller,
            height: 37,
            prefixIcon: icon,
            readOnly: isDate,
            focusNode: focusNode,
            //textInputAction: nextFocusNode != null ? TextInputAction.next : TextInputAction.done,
            onSubmitted: onSubmitted,

            onChanged: (_) => _triggerFilterUpdate(),
            onTap: (isDate)
                ? () => handleDatePickerTap(
                      context: context,
                      controller: controller,
                      onChanged: _triggerFilterUpdate,
                    )
                : null,
            isRequired: false,
          ),
        ),
      );
    });
  }

  Future<void> _openOperatorDialog() async {
    await showSearchOperatorDialog(
      context: context,
      onSelected: (op) {
        setState(() {
          operator = op;
        });
        _triggerFilterUpdate();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80,
      decoration: BoxDecoration(
        border: Border.all(width: 1, color: Colors.black12),
        color: Colors.grey.shade100,
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Padding(
                  padding: const EdgeInsets.only(
                      left: 6, top: 5, bottom: 8, right: 2),
                  child: SizedBox(
                    width: 88,
                    height: 25,
                    child: CustomButton(
                      onPressed: () {
                        _openOperatorDialog();
                      },
                      text: operator?.name,
                      prefixicon: operator?.icon ?? Icons.calculate_sharp,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadiusGeometry.circular(2)),
                      fontSize: 11.5,
                      iconSize: 14,
                      padding:
                          const EdgeInsets.only(bottom: 2, left: 2, right: 2),
                      backgroundColor: const Color.fromARGB(255, 7, 56, 97),
                    ),
                  )),

              // Right side: Clear button + cancel icon
              Padding(
                  padding: const EdgeInsets.only(
                      left: 6, top: 5, bottom: 8, right: 2),
                  child: SizedBox(
                    width: 80,
                    height: 25,
                    child: CustomButton(
                      onPressed: () {
                        clearFilter();
                        FocusScope.of(context).requestFocus(_patientNoFocus);
                      },
                      text: 'Clear All',
                      prefixicon: Icons.close,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadiusGeometry.circular(2)),
                      fontSize: 11,
                      iconSize: 14,
                      padding: const EdgeInsets.all(0),
                      backgroundColor:
                          ColorConstants.brightRed.withValues(alpha: 0.8),
                    ),
                  )),

              Padding(
                  padding: const EdgeInsets.only(
                      left: 6, top: 5, bottom: 8, right: 8),
                  child: SizedBox(
                    width: 80,
                    height: 25,
                    child: CustomButton(
                      onPressed: () {
                        clearFilter();
                        widget.goback(false);
                      },
                      text: 'Back',
                      prefixicon: Icons.reply,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadiusGeometry.circular(2)),
                      fontSize: 11,
                      iconSize: 16,
                      padding: const EdgeInsets.all(0),
                      backgroundColor:
                          ColorConstants.brightOrange2.withValues(alpha: 0.9),
                    ),
                  )),
            ],
          ),
          Stack(
            children: [
              FocusScope(
                child: SingleChildScrollView(
                  controller: tableScrollController,
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 30),
                  child: FocusTraversalGroup(
                    child: Row(
                      children: [
                        _buildSearchField(
                          'Patient No',
                          _patientNoController,
                          icon: Icons.perm_identity,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly
                          ],
                          focusNode: _patientNoFocus,
                          onSubmitted: (_) {
                            FocusScope.of(context).requestFocus(_wardFocus);
                          },
                        ),
                        _buildSearchField(
                          'Ward',
                          _wardcontroller,
                          icon: Icons.meeting_room,
                          inputFormatters: [
                            FilteringTextInputFormatter.allow(RegExp(r'.*')),
                          ],
                          focusNode: _wardFocus,
                          onSubmitted: (_) {
                            FocusScope.of(context).requestFocus(_categoryFocus);
                          },
                        ),
                        _buildSearchField(
                          'Category',
                          _categorycontroller,
                          icon: Icons.category,
                          inputFormatters: [
                            FilteringTextInputFormatter.allow(RegExp(r'.*')),
                          ],
                          focusNode: _categoryFocus,
                          onSubmitted: (_) {
                            FocusScope.of(context).requestFocus(_bedNoFocus);
                          },
                        ),
                        _buildSearchField(
                          'Bed No',
                          _bedNoController,
                          icon: Icons.bed_outlined,
                          inputFormatters: [
                            FilteringTextInputFormatter.allow(
                                RegExp(r'[a-zA-Z0-9\s\-_#@]')),
                          ],
                          focusNode: _bedNoFocus,
                          onSubmitted: (_) {
                            FocusScope.of(context)
                                .requestFocus(_patientNameFocus);
                          },
                        ),
                        _buildSearchField(
                          'Patient Name',
                          _patientNameController,
                          icon: Icons.person_outline,
                          inputFormatters: [
                            FilteringTextInputFormatter.allow(
                                RegExp(r'[a-zA-Z\s./]'))
                          ],
                          focusNode: _patientNameFocus,
                          onSubmitted: (_) {
                            FocusScope.of(context)
                                .requestFocus(_phoneNumberFocus);
                          },
                        ),
                        _buildSearchField('Phone No', _phoneNumberController,
                            icon: Icons.phone,
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly
                            ],
                            focusNode: _phoneNumberFocus, onSubmitted: (_) {
                          FocusScope.of(context).requestFocus(_placeFocus);
                        }),
                        _buildSearchField('Place', _placeController,
                            icon: Icons.location_on_outlined,
                            inputFormatters: [],
                            focusNode: _placeFocus, onSubmitted: (_) {
                          FocusScope.of(context).requestFocus(_doctornameFocus);
                        }),
                        _buildSearchField('Doctor Name', _doctorNameController,
                            icon: Icons.medical_services_outlined,
                           
                            focusNode: _doctornameFocus, onSubmitted: (_) {
                          FocusScope.of(context)
                              .requestFocus(_clinicalunitFocus);
                        }),
                        _buildSearchField(
                            'Clinical Unit', _clinicalUnitController,
                            icon: Icons.business_outlined,
                            inputFormatters: [],
                            focusNode: _clinicalunitFocus, onSubmitted: (_) {
                          FocusScope.of(context).requestFocus(_housenameFocus);
                        }),
                        _buildSearchField('House Name', _houseNameController,
                            icon: Icons.home_outlined,
                            inputFormatters: [],
                            focusNode: _housenameFocus, onSubmitted: (_) {
                          handleDatePickerTap(
                            context: context,
                            controller: _admitDateController,
                            onChanged: _triggerFilterUpdate,
                          );
                        }),
                        _buildSearchField(
                          'Admit Date',
                          _admitDateController,
                          isDate: true,
                          icon: Icons.calendar_today_outlined,
                          inputFormatters: [],
                          focusNode: _admiteddateFocus,
                        ),
                        _buildSearchField(
                          'Age',
                          _ageController,
                          isDate: false,
                          icon: Icons.cake_outlined,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly
                          ],
                          focusNode: _ageFocus,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              if (!Platform.isAndroid) ...[
                Positioned(
                  left: 0,
                  top: 0,
                  bottom: 0,
                  child: ScrollArrow(
                    scrollController: tableScrollController,
                    isLeft: true,
                    size: 27,
                    arrowColor: Colors.white,
                    backgroundColor:
                        Provider.of<ColorNotifier>(context, listen: false)
                            .selectedColor,
                  ),
                ),
                Positioned(
                  right: 0,
                  top: 0,
                  bottom: 0,
                  child: ScrollArrow(
                    scrollController: tableScrollController,
                    isLeft: false,
                    size: 27,
                    arrowColor: Colors.white,
                    backgroundColor:
                        Provider.of<ColorNotifier>(context, listen: false)
                            .selectedColor,
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}
