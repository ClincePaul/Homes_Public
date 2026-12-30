import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:homes/Controllers/Block_Controllers/Block_Patient/block_save_controller.dart';
import 'package:homes/Controllers/Block_Controllers/Block_Patient/blocking_category_controller.dart';
import 'package:homes/Global_Widgets/Cards/Patient_Card/Patient_BookingCard.dart';
import 'package:homes/Global_Widgets/CircularProgressindicators/Square_Shape_Bubble.dart';
import 'package:homes/Global_Widgets/Custom_TextFields/Advance_Refund_Textfield.dart';
import 'package:homes/Global_Widgets/Custom_TextFields/Custom_Textfield.dart';
import 'package:homes/Global_Widgets/Date_Pickers/Custom_Datepicker.dart';
import 'package:homes/Global_Widgets/Dialogue_Boxes/Big_Dialoguebox.dart';
import 'package:homes/Global_Widgets/Dialogue_Boxes/error_dialogue_boxes_helper_method.dart';
import 'package:homes/Global_Widgets/Selection_Containers_insidelist.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/constants/color_consts.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';

class BlockPatientView extends StatefulWidget {
  final LoginModel user;
  final PatientCard patient;
  const BlockPatientView(
      {super.key, required this.user, required this.patient});

  @override
  State<BlockPatientView> createState() => BlockPatientViewState();
}

class BlockPatientViewState extends State<BlockPatientView> {
  final TextEditingController blockingCategController = TextEditingController();
  final TextEditingController blockingEndDateController =
      TextEditingController();
  final TextEditingController reasonController = TextEditingController();

  final BlockingCategoryController categories = BlockingCategoryController();
  List<Map<String, dynamic>>? categorieItems;

  final TextStyle _labelStyle = const TextStyle(
      fontSize: 10.3, color: Color(0xFF455A64), fontWeight: FontWeight.w500);

  final TextStyle _textStyle = const TextStyle(
    fontSize: 13, // Customize text font size inside the TextField
    color: Color.fromARGB(255, 17, 17, 17), // Customize color
    fontWeight: FontWeight.bold, // Customize text weight
  );

  bool? isChecked = false; // matches bool?
  bool _guardFetchingCategories = false;
  bool _guardbolockpatientSaving = false;
  Color _selectedCatgColor = const Color.fromARGB(255, 17, 17, 17);

  String? sendingEndDateToBackend;
  String? selectedCategoryValue;

  void _onCheckboxChanged(bool? value) {
    setState(() {
      blockingEndDateController.text = '';
      sendingEndDateToBackend = null;
      isChecked = value;
    });
  }

  void callCategories() async {
    if (_guardFetchingCategories) return;
    _guardFetchingCategories = true;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const Center(child: CustomProgressIndicator()),
    );

    try {
      final categ = await categories.fetchBlockingCatgItems();

      if (categ.isNotEmpty) {
        if (!mounted) return; // safety check

        setState(() {
          categorieItems = categ;
          selectedCategoryValue = null;
          blockingCategController.text = '';
        });
        // Dismiss the loading dialog first
        if (Navigator.canPop(context)) {
          Navigator.pop(context);
        }
        // Then show your slide-up category dialog
        showCategoryDropdown();
      } else {
        // If empty, just dismiss the loading dialog
        if (Navigator.canPop(context)) {
          Navigator.pop(context);
        }
      }
    } catch (e) {
      if (Navigator.canPop(context)) {
        Navigator.pop(context);
      }
    } finally {
      _guardFetchingCategories = false;
    }
  }

  void showCategoryDropdown() async {
    if (categorieItems?.isEmpty ?? true) return;

    await showDialog<void>(
      context: context,
      builder: (BuildContext context) {
        return SlideUpDialog(
          height: 255,
          width: 400,
          children: [
            // Title
            const Padding(
              padding: EdgeInsets.only(left: 10, right: 10, top: 6),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.category,
                    size: 20,
                    color: Color(0xFF546E7A),
                  ),
                  SizedBox(
                    width: 8,
                  ),
                  Text(
                    'Select Blocking Category',
                    style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF546E7A)),
                  ),
                ],
              ),
            ),

            // Divider
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              child: Divider(
                thickness: 1,
                color: Colors.blueGrey.shade200,
              ),
            ),

            // Category list
            Expanded(
              child: ListView.builder(
                shrinkWrap: true,
                itemCount: categorieItems!.length,
                itemBuilder: (context, index) {
                  final item = categorieItems![index];
                  return InkWell(
                    onTap: () {
                      setState(() {
                        selectedCategoryValue = item['datavalue'];
                        blockingCategController.text = item['displayvalue'];
                        _selectedCatgColor = ColorConstants()
                            .hexToColor(item['color'] ?? "#000000", context);
                      });
                      Navigator.pop(context); // Close slide-up dialog
                    },
                    child: selectioncontainer(
                      context,
                      item['displayvalue'],
                      Icons.category,
                      null,
                      null,
                      ColorConstants()
                          .hexToColor(item['color'] ?? "#000000", context),
                    ),
                  );
                },
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  void dispose() {
    // Dispose TextEditingControllers
    blockingCategController.dispose();
    blockingEndDateController.dispose();
    reasonController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          const SizedBox(
            height: 5,
          ),
          SizedBox(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RefNumberTextField(
                  isEditable: true,
                  hintText: 'Choose Blocking Category', // Pass custom hint text
                  controller: blockingCategController,
                  labelText: 'Blocking Category :',
                  labelStyle: _labelStyle,
                  textStyle: TextStyle(
                    fontSize:
                        13, // Customize text font size inside the TextField
                    color: _selectedCatgColor, // Customize color
                    fontWeight: FontWeight.bold,
                  ),
                  prefixIcon: Icons.type_specimen,
                  custamizeLeftPadding: 0,
                  enableTap: true,
                  requiredMark: true,
                  isEmptyBorder: true,
                  onTap: () {
                    callCategories();
                  },
                ),
                const SizedBox(
                  width: 8,
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 23),
                  child: InkWell(
                    onTap: () {
                      // Toggle checkbox when container is tapped
                      _onCheckboxChanged(!(isChecked ?? false));
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 18),
                      decoration: BoxDecoration(
                        color: isChecked == true
                            ? Colors.yellow.shade100
                            : Colors.grey.shade100, // background color
                        border: Border.all(
                          color: Colors.grey.shade400, // border color
                          width: 1,
                        ),
                        borderRadius: BorderRadius.circular(
                            4), // optional rounded corners
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Checkbox(
                            value: isChecked,
                            onChanged: _onCheckboxChanged,
                            activeColor: Colors.green,
                            checkColor: Colors.white,
                            visualDensity: VisualDensity.compact,
                          ),
                          const Text(
                            'Permanent',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: Colors.black,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(
                  width: 3,
                ),
                RefNumberTextField(
                    isEditable: isChecked == true ? false : true,
                    hintText: 'Choose Date', // Pass custom hint text
                    controller: blockingEndDateController,
                    labelText: 'Block UpTo :',
                    labelStyle: _labelStyle,
                    textStyle: _textStyle,
                    prefixIcon: Icons.calendar_month,
                    custamizeLeftPadding: 6,
                    enableTap: isChecked == true ? false : true,
                    requiredMark: isChecked == true ? false : true,
                    isEmptyBorder: true,
                    onTap: () async {
                      final currentDate =
                          DateTime.tryParse(CoreConsts.currentdate) ??
                              DateTime(2000); // fallback
                      final picked = await showCustomDatePicker(
                        context,
                        initialDate: currentDate,
                        firstDate: currentDate,
                        lastDate: DateTime(currentDate.year + 300,
                            currentDate.month, currentDate.day),
                      );

                      if (picked != null) {
                        // Format the selected date to 'dd/MM/yyyy'
                        String formattedDate =
                            '${picked.day.toString().padLeft(2, '0')}/'
                            '${picked.month.toString().padLeft(2, '0')}/'
                            '${picked.year}';

                        sendingEndDateToBackend =
                            "${picked.year.toString().padLeft(4, '0')}-"
                            "${picked.month.toString().padLeft(2, '0')}-"
                            "${picked.day.toString().padLeft(2, '0')}";

                        blockingEndDateController.text = formattedDate;
                      }
                    }),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Align(
            alignment: AlignmentGeometry.centerLeft,
            child: Text(
              'Reason for blocking',
              style: _labelStyle,
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 6, bottom: 8),
            child: CustomTextField(
              label: "Enter Reason here",
              controller: reasonController,
              prefixIcon: Icons.message,
              maxLines: 3,
            ),
          )
        ],
      ),
    );
  }

  void saveBlockPatientData() async {
    if (_guardbolockpatientSaving) return;
    _guardbolockpatientSaving = true;

    // Show loading dialog
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const Center(
        child: CustomProgressIndicator(),
      ),
    );

    // Give Flutter a frame to render the dialog
    await Future.delayed(Duration.zero);

    try {
      // 1️⃣ Validation: Category
      if (selectedCategoryValue?.isEmpty ?? true) {
        coreconst(
          context,
          'Category Not Selected',
          "Please select a category before saving.",
        );
        return;
      }

      // 2️⃣ Validation: Block type
      if ((sendingEndDateToBackend?.isEmpty ?? true) && !(isChecked ?? false)) {
        coreconst(
          context,
          'Block Up To Not Selected',
          "Please select either Permanent Block or an Up To Date before saving.",
        );
        return;
      }

      final BlockPatientSaveController blocksavecontroller =
          BlockPatientSaveController();

      final resultAfterBlock = await blocksavecontroller.saveBlockData(
        context: context,
        blockentryuserid: widget.user.data?.userdata.suuser ?? 0,
        blockreason: reasonController.text,
        blocktype: (isChecked ?? false) ? 'P' : 'T',
        blockupto: sendingEndDateToBackend, // null allowed
        hopapatient: widget.patient.hopapatint,
        hosublockingnature: int.tryParse(selectedCategoryValue ?? '0') ?? 0,
      );

      // 3️⃣ Success handling
      if (resultAfterBlock != null && context.mounted) {
        CoreConsts().showCustomSnackBar(
          leading: FontAwesomeIcons.circleCheck,
          context: context,
          showCloseIcon: true,
          borderColor: ColorConstants.successColor,
          message: 'Save Success!',
          subMessage: 'Data saved successfully.',
          color: ColorConstants.successColor,
          duration: 3,
        );

        setState(() {
          selectedCategoryValue = null;
          sendingEndDateToBackend = null;
          _selectedCatgColor = Colors.black;
          isChecked = false;
          reasonController.clear();
          blockingCategController.clear();
          blockingEndDateController.clear();
        });

        Navigator.pop(
          context,
          {
            'patientId':
                widget.patient.patientId, // or your selected patient id
          },
        );
      }
    } catch (e) {
      debugLog('Error saving block patient data: $e');
    } finally {
      _guardbolockpatientSaving = false;
      // Close loading indicator if still open
      if (context.mounted) {
        Navigator.of(context).pop();
      }
    }
  }

  void performBlockbackaction() {
    // Check if all are empty/false
    final isCategoryEmpty = selectedCategoryValue?.isEmpty ?? true;
    final isEndDateEmpty = sendingEndDateToBackend?.isEmpty ?? true;
    final isPermanentUnchecked = !isChecked!;
    final isreasonavailable = reasonController.text.isEmpty;

    if (isCategoryEmpty &&
        isEndDateEmpty &&
        isPermanentUnchecked &&
        isreasonavailable) {
      Navigator.pop(context);
    } else {
      showLeaveWithoutConsultingDialog.show(
        context: context,
        confirmButtonColor: Colors.white,
        headerBackgroundColor: Colors.red.shade600,
        heading: 'Leave Block Screen?',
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
  }
}
