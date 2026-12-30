import 'package:flutter/material.dart';
import 'package:homes/Controllers/BedScreen_Controllers/BedScreen_controller.dart';
import 'package:homes/Global_Widgets/IP_Billing_States/IP_Bill_State.dart';
import 'package:homes/Global_Widgets/OP_Billing_States/Billing_States.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/View/Admission_Folder/admissiom_main_screen.dart';
import 'package:homes/View/AdvanceOrRefund_Folder/advance_refund_main_screen.dart';
import 'package:homes/View/Base_Page.dart';
import 'package:homes/View/Bed_Folder/Bed_Screen.dart';
import 'package:homes/View/Collection_Folder/Collection.dart';
import 'package:homes/View/ConcessionAllocation_Folder/Concession_allocation.dart';
import 'package:homes/View/IP-Consultation_Folder/ip_consultation_screen.dart';
import 'package:homes/View/IPBilling_Folder/IP_Billing_Screen.dart';
import 'package:homes/View/OP_Billing_Folder/OP_Billing_Screen.dart';
import 'package:homes/View/Phone_Booking_folder/phone_booking_screen.dart';
import 'package:homes/View/Postpone_Folder/mainScreen.dart';
import 'package:homes/View/Registration_Folder/registration_screen.dart';
import 'package:homes/View/appointment_folder/Booking_Screen.dart';
import 'package:homes/View/due_entry_due_collection_folder/due_entry/view/due_entry_screen.dart';
import 'package:homes/View/dynamic_report_Folder/providers/dynamic_for_save_data_method.dart';
import 'package:homes/View/dynamic_report_Folder/view/dynamic_report_main.dart';
import 'package:homes/constants/footer_codes.dart';
import 'package:provider/provider.dart';

// IMPORT ALL REQUIRED SCREENS & MODELS

class ScreenNavigationService {
  static Future<void> navigateToScreen({
    required BuildContext context,
    required LoginModel user,
    required int screenType,
    required Function(List<realavailableoptiondetails>) setRights,
      required Function(List<realavailableoptions>) setRealAvailableOptions,
    required VoidCallback showBottomBorder,
  }) async {
    // Get only the visible options
    final visibleOptions = user.data!.optionsavailables!
        .where((item) => item.visibility)
        .toList();

    // Try to find the selected option by type
    optionsavailabless? selectedOption;

    try {
      selectedOption = visibleOptions.firstWhere(
        (item) => item.type == screenType,
      );
    } catch (e) {
      selectedOption = null;
    }

    // If no matching option is found, go to fallback screen
    if (selectedOption == null) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => BasePage(
            user: user,
            section: false,
          ),
        ),
      );
      return;
    }

    // Extract available rights for selected screen
    List<realavailableoptiondetails> optionDetails =
        selectedOption.availableoptionss?.isNotEmpty == true
            ? selectedOption
                    .availableoptionss![0]
                    .availableoptiondetails ??
                []
            : [];

    // Update parent state
    setRights(optionDetails);

    setRealAvailableOptions(
      selectedOption.availableoptionss ?? [],
    );

    // Navigate based on screen type
    switch (screenType) {
      case ScreenCodes.bedView:
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => BedListWidget(
              user: user,
              bedDataController: BedDataController(),
              neednavigation: false,
              message: '',
            ),
          ),
        );
        break;

      case ScreenCodes.registration:
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => PatientRegistrationPage(
              user: user,
              availableRights: optionDetails,
            ),
          ),
        );
        break;

      case ScreenCodes.consultation:
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => PatientBookingScreen(
              user: user,
              availableRights: optionDetails,
            ),
          ),
        );
        break;

      case ScreenCodes.phoneAppointment:
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => PhoneBookingScreen(
              user: user,
              availableRights: optionDetails,
            ),
          ),
        );
        break;

      case ScreenCodes.opBilling:
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ChangeNotifierProvider(
              create: (_) => BillingState(),
              child: OPBillingScreen(user: user),
            ),
          ),
        );
        break;

      case ScreenCodes.advance:
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => AdvanceRefundMainScreen(
              user: user,
              patientId: '',
            ),
          ),
        );
        break;

      case ScreenCodes.requisition:
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ChangeNotifierProvider(
              create: (_) => IPBillingState(),
              child: IpbillingScreen(user: user),
            ),
          ),
        );
        break;

      case ScreenCodes.advanceSearch:
        showBottomBorder();
        break;

      case ScreenCodes.dueEntry:
        // Navigator.push(
        //   context,
        //   MaterialPageRoute(
        //     builder: (_) => DueEntry(
        //       user: user,
        //       availableRights: optionDetails,
        //     ),
        //   ),
        // );
        
         Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => DueEntryScreen(
              user: user,
            ),
          ),
        );
        break;

      case ScreenCodes.dueCollection:
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => Collection(
              user: user,
              availableRights: optionDetails,
            ),
          ),
        );
        break;

      case ScreenCodes.concessionAllocation:
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ConcessionAllocation(
              user: user,
            ),
          ),
        );
        break;

      case ScreenCodes.ipConsultation:
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => IpConsultationScreen(
              user: user,
              availableRights: optionDetails,
            ),
          ),
        );
        break;

      case ScreenCodes.admission:
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => AdmissionMainScreen(
              user: user,
            ),
          ),
        );
        break;

      case ScreenCodes.consultationPostpone:
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => PostponeMainScreen(
              user: user,
            ),
          ),
        );
        break;

      case ScreenCodes.fullReport:
        Navigator.push(
          context,
          // MaterialPageRoute(
          //   builder: (_) => FullReportMain(
          //     user: user,
          //   ),
          // ),
          MaterialPageRoute(
            builder: (_) => ChangeNotifierProvider(
              create: (_) => DynamicFormMethod(),
              child: FullReportMain(user: user),
            ),
          ),
        );
        break;

      default:
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => BasePage(
              user: user,
              section: false,
            ),
          ),
        );
    }
  }
}