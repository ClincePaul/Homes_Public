import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:homes/Global_Widgets/Custom_TextFields/Custom_Textfield.dart';
import 'package:homes/Global_Widgets/OPIP_Common_widgets/OPIP_DoctorList.dart';
import 'package:homes/Global_Widgets/OPIP_Common_widgets/OPIP_Remarks_dialogue_box.dart';
import 'package:homes/Models/Booking_Screen_Models/Doctor_List_Model.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:homes/constants/color_consts.dart';
import 'package:provider/provider.dart';

Widget consultantSelection({
  required BuildContext context,
  required int hopapatients,
  required double screenwidth,
  required TextEditingController controller,
  required void Function(String, int) doctorselected,
  required LoginModel user,
  required TextEditingController remarksController,
  required void Function(String) remarks,
  required DoctorsList? requestedConsultantList
}) {
  //final opipdoctorlistcontroller = OPIPDoctorListController();

  return Container(
      padding: const EdgeInsets.only(left: 6,right: 6,bottom: 6),
    decoration: BoxDecoration(
  color: Colors.white,
  border: Border.all(
    color: Colors.black26,
    width: 1,
  ),
  borderRadius: BorderRadius.circular(4), // Optional
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Requested Consultant',
          style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: screenwidth > 500 ? 10 : 9, 
              color: Colors.blueGrey.shade700),
        ),
        const SizedBox(
          height: 2,
        ),
        SizedBox(
          height: 30,
          width: screenwidth > 500 ? 270 : 161,
          child: CustomTextField(
            isRequired: true,
            prefixiconcolor: ColorConstants.brightRed,
            label: 'Consultant',
            labelfontsize: screenwidth > 500 ? 11 : 9,
            prefixIcon: FontAwesomeIcons.userDoctor,
            suffixIcon: Icon(
              Icons.message,
              size: screenwidth > 500 ? 22 : 20,
              color: Provider.of<ColorNotifier>(context).selectedColor,
            ),
            suffixiconpressed: () {
              showDialog(
                context: context,
                builder: (BuildContext context) {
                  // return RemarksDialog();
                  return RemarksDialog(
                    controller: remarksController, // Pass the controller
                    onSave: () {
                      remarks(remarksController.text);
                    },
                    onSubmited: () {
                      remarks(remarksController.text);
                    },
                  );
                },
              );
            },
            controller: controller,
            contentpadding:
                const EdgeInsets.symmetric(horizontal: 0, vertical: 8),
            readOnly: true,
             onTap: () {
  
                 if (requestedConsultantList != null && requestedConsultantList.data.allDoctorList.isNotEmpty) {
                  openConsultant(
                    context,
                    user,
                    requestedConsultantList,
                    'Requested Consultants',
                    (Doctor selectedDoctor) {
                      doctorselected(selectedDoctor.username,
                          selectedDoctor.hosuconsultant.toInt());
                    },
                  );
                }  
             },
            // onTap: () async {
            //   // Show loader
            //   // showDialog(
            //   //   context: context,
            //   //   barrierDismissible: false,
            //   //   builder: (context) =>
            //   //       const Center(child: CustomProgressIndicator()),
            //   // );
    
            //   try {
            //     // int hopapatient = hopapatients;
    
            //     // final result = await opipdoctorlistcontroller.OPIPdoctorCards(
            //     //   hopapatient,
            //     //   'R',
            //     // );
    
            //     // // Close loader BEFORE opening bottom sheet
            //     // if (context.mounted) {
            //     //   Navigator.of(context, rootNavigator: true).pop();
            //     // }
    
            //     if (result != null && result.data.allDoctorList.isNotEmpty) {
            //       openConsultant(
            //         context,
            //         user,
            //         result,
            //         'Requested Consultants',
            //         (Doctor selectedDoctor) {
            //           doctorselected(selectedDoctor.username,
            //               selectedDoctor.hosuconsultant.toInt());
            //         },
            //       );
            //     }
            //   } catch (e) {
            //     // Close loader if error occurs
            //     if (context.mounted) {
            //       Navigator.of(context, rootNavigator: true).pop();
            //     }
            //   }
            // },
          ),
        ),
      ],
    ),
  );
}
