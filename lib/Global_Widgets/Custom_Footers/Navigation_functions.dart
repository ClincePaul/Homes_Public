import 'package:homes/constants/footer_codes.dart';
import 'package:homes/Models/Login_Screen_Model.dart';

class RightsUpdateResult {
  final List<realavailableoptiondetails> availableRights;
//----------------------------------booking screeeen variables --------------------------------------//
  final bool? registrationscreenavailable;
  final bool? patientinfoavailable;
  final bool? patientPostponeAvailable;
  final bool? patienthistoryavailable;
  final bool? showpreviousbilling;
  final bool? showPatientLinking;
  final bool? showCForm;
  final bool? ShowTokenhistory;
  final bool? showcancelicon;
  final bool? showConfirmButton;
  final String? buttonText3;
  final bool? showSummaryScren;
//----------------------------------registration screeeen variables --------------------------------------//
  final bool? bookingscreenavailable;
  final bool? phoneBookingScreenAvailable;
  final bool? showeditdetails;
  final bool? showregistrationadvancesearch;
  final bool? showsavebutton;
//----------------------------------OP billing screeeen variables --------------------------------------//
  final bool? bedscreenavailable;
  final bool? showinvestigationsearch;
  final bool? showPatientSearch;
  final bool? showconsultationcancellation;
  final bool? showaddinvestigation;
  final bool? showIpAddInvestigation;
//advance search screen------------------------------------------------------------------------------------//
  final bool? showedit_details_in_patientcard;
  final int? Advancesearchsearchtype;
  final bool? enablesearchaction;
  final bool? isconcessionscreenavailabl;
  final bool? showBlockScreen;
  final bool? showUnBlockScreen;
  final bool? phonePostponeAvailable;

  final bool? showEntryPass;
  final bool? showAdvanceOption;
  final bool? showRefundOption;
  final bool? showAdvanceSave;
  final bool? showRefundSave;
  final bool? showReportOption;

  RightsUpdateResult({
    required this.availableRights,
//--------------------------------booking screen variables -----------------------------------//
    this.registrationscreenavailable,
    this.patientinfoavailable,
    this.patientPostponeAvailable,
    this.patienthistoryavailable,
    this.showpreviousbilling,
    this.showPatientLinking,
    this.showCForm,
    this.ShowTokenhistory,
    this.showcancelicon,
    this.showConfirmButton,
    this.buttonText3,
//--------------------------------registration screen variables  -----------------------------------//
    this.bookingscreenavailable,
    this.phoneBookingScreenAvailable,
    this.showeditdetails,
    this.showregistrationadvancesearch,
    this.showsavebutton,
//----------------------------------OP billing screeeen variables --------------------------------------//
    this.bedscreenavailable,
    this.showinvestigationsearch,
    this.showPatientSearch,
    this.showconsultationcancellation,
    this.showaddinvestigation,
    this.showIpAddInvestigation,
//advance search screen----------------------------------------------------------------------------------//
    this.showedit_details_in_patientcard,
    this.Advancesearchsearchtype,
    this.enablesearchaction,
    this.isconcessionscreenavailabl,
//----------------------------------Postpone screeeen variables --------------------------------------//
    this.showSummaryScren,
    this.showBlockScreen,
    this.showUnBlockScreen,
    this.phonePostponeAvailable,
    this.showEntryPass,
    this.showAdvanceOption,
    this.showRefundOption,
    this.showAdvanceSave,
    this.showRefundSave,
    this.showReportOption,
  });
}

List<realavailableoptiondetails> availableRights = [];
RightsUpdateResult updateAvailableRightsCommon(
  int optioncode,
  LoginModel user, {
//-----------------------------------booking screen ------------------------------------------
  bool registrationscreenavailable = false,
  bool patientinfoavailable = false,
  bool patientPostponeAvailable = false,
  bool phonePostponeAvailable = false,
  bool patienthistoryavailable = false,
  bool showpreviousbilling = false,
  bool showPatientLinking = false,
  bool showCForm =false,
  bool ShowTokenhistory = false,
  bool showcancelicon = false,
  bool showConfirmButton = false,
  String buttonText3 = '',
//----------------------------------registration screen-------------------------------------------
  bool bookingscreenavailable = false,
  bool phoneBookingScreenAvailable = false,
  bool showeditdetails = false,
  bool showregistrationadvancesearch = false,
  bool showsavebutton = false,
  bool bedscreenavailable = false,
//----------------------------------opbilling screen  -------------------------------------------
  bool showinvestigationsearch = false,
  bool showPatientSearch = false,
  bool showconsultationcancellation = false,
  bool showaddinvestigation = false,
  bool showIpAddInvestigation = false,
//----------------------------------advance search screen---------------------------------------------
  bool showedit_details_in_patientcard = false,
  int? Advancesearchsearchtype,
  bool? enablesearchaction,
  bool? isconcessionscreenavailabl,
//----------------------------------Postpone Screeen  screen---------------------------------------------
  bool? showSummaryScren,
  bool? showBlockScreen,
  bool? showUnBlockScreen,
  bool? showEntryPass,
  bool? showAdvanceOption,
  bool? showRefundOption,
  bool? showAdvanceSave,
  bool? showRefundSave,
  bool? showReportOption,
}) {
  List<realavailableoptiondetails> availableRights = [];
  final mainOptionsList = user.data?.optionsavailables;

  //common cases for making the variables true based on the screens ------------------------------------------------//

  registrationscreenavailable = mainOptionsList?.any((option) =>
          option.type ==
          ScreenCodes
              .registration) ?? // registration screen is available --------------
      false;

  patientinfoavailable = mainOptionsList?.any((option) =>
          option.type ==
          ScreenCodes
              .patientInfo) ?? // patient information is available  -----------
      false;

  patientPostponeAvailable = mainOptionsList?.any((option) =>
          option.type ==
          ScreenCodes
              .patientPostpone) ?? // patient information is available  -----------
      false;

  phonePostponeAvailable = mainOptionsList?.any((option) =>
          option.type ==
          ScreenCodes
              .phonePostpone) ?? // patient information is available  -----------
      false;

  patienthistoryavailable = mainOptionsList?.any((option) =>
          option.type ==
          ScreenCodes
              .patientHistory) ?? // patint history is available  -------------
      false;

  bookingscreenavailable = mainOptionsList?.any((option) =>
          option.type ==
          ScreenCodes.consultation) ?? // booking screen is availabl -----------
      false;

  phoneBookingScreenAvailable = mainOptionsList?.any((option) =>
          option.type ==
          ScreenCodes
              .phoneAppointment) ?? // booking screen is availabl -----------
      false;

  bedscreenavailable = mainOptionsList?.any((option) =>
          option.type ==
          ScreenCodes.bedView) ?? // booking screen is availabl -----------
      false;

  bool showinvestigationsearch = mainOptionsList?.any(
        (option) =>
            option.type == ScreenCodes.advanceSearch &&
            (option.availableoptionss?.any((detail) =>
                    detail.type == ScreenCodes.investigationSearch) ??
                false),
      ) ??
      false;

  bool showPatientSearch = mainOptionsList?.any(
        (option) =>
            option.type == ScreenCodes.advanceSearch &&
            (option.availableoptionss?.any(
                    (detail) => detail.type == ScreenCodes.patientSearch) ??
                false),
      ) ??
      false;

  showedit_details_in_patientcard = mainOptionsList?.any((option) =>
          option.type == ScreenCodes.registration &&
          (option.availableoptionss?.any((subOption) =>
                  subOption.availableoptiondetails?.any((detail) =>
                      (detail.rightstype == "2" && detail.rights == true)) ??
                  false) ??
              false)) ??
      false;

  isconcessionscreenavailabl =
      mainOptionsList?.any((option) => option.type == 51121) ?? false;

  bool showBlockScreen = mainOptionsList?.any(
        (option) =>
            option.type == ScreenCodes.patientBlock &&
            (option.availableoptionss?.any((detail) => detail.type == 51171) ??
                false),
      ) ??
      false;

  bool showUnBlockScreen = mainOptionsList?.any(
        (option) =>
            option.type == ScreenCodes.patientBlock &&
            (option.availableoptionss?.any((detail) => detail.type == 51172) ??
                false),
      ) ??
      false;

  switch (optioncode) {
//appointment Screen------------------------------------------------------------//

    case ScreenCodes.consultation:
      for (var option in mainOptionsList ?? []) {
        if (option.type == ScreenCodes.consultation) {
          for (var detail in option.availableoptionss ?? []) {

            if (detail.type == 51022) {
              showpreviousbilling = true;
            }

            if (detail.type == 51024) {
              ShowTokenhistory = true;
            }
            if (detail.type == 51025) {
              showPatientLinking =
                  true; // only for showing the advance search icon
            }
             if (detail.type == 51026) {
               showCForm = true; // only for showing the advance search icon
            }

            if (detail.type == 51021) {
              final detailsList = detail.availableoptiondetails ?? [];
              availableRights.addAll(detailsList);

              for (var assigningdetails in detailsList) {
                if (assigningdetails.rightstype == "1" &&
                    assigningdetails.rights == true) {
                  showConfirmButton = true;
                  buttonText3 = assigningdetails.availablerights ?? '';
                }

                if (assigningdetails.rightstype == "4" &&
                    assigningdetails.rights == true) {
                  showcancelicon =
                      true; // for cancellation option inside bottomsheet of appointment
                }
              }
            }
          }
          //    final detailsList = detail.availableoptiondetails ?? [];
          //   availableRights.addAll(detailsList);

          //   for (var assigningdetails in detailsList) {
          //     if (assigningdetails.rightstype == "1" &&
          //         assigningdetails.rights == true) {
          //       showConfirmButton = true;
          //       buttonText3 = assigningdetails.availablerights ?? '';
          //     }

          //     if (assigningdetails.rightstype == "4" &&
          //         assigningdetails.rights == true) {
          //       showcancelicon =
          //           true; // for cancellation option inside bottomsheet of appointment
          //     }
          //   }
          // }
        }
      }
      break;

// Phone appointment Screen------------------------------------------------------------//
    case ScreenCodes.phoneAppointment:
      for (var option in mainOptionsList ?? []) {
        if (option.type == ScreenCodes.phoneAppointment) {
          for (var detail in option.availableoptionss ?? []) {
            if (detail.type == 51182) {
              showpreviousbilling = true;
            }
            if (detail.type == 51183) {
              ShowTokenhistory = true;
            }

            if (detail.type == 51181) {
              final detailsList = detail.availableoptiondetails ?? [];
              availableRights.addAll(detailsList);
              for (var assigningdetails in detailsList) {
                if (assigningdetails.rightstype == "1" &&
                    assigningdetails.rights == true) {
                  showConfirmButton = true;
                  buttonText3 = assigningdetails.availablerights ?? '';
                }
                if (assigningdetails.rightstype == "4" &&
                    assigningdetails.rights == true) {
                  showcancelicon =
                      true; // for cancellation option inside bottomsheet of appointment
                }
              }
            }
          }
        }
      }
      break;

//registration Screen-------------------------------------------------------------------------------//

    case ScreenCodes.registration:
      for (var option in mainOptionsList ?? []) {
        if (option.type == ScreenCodes.registration) {
          for (var detail in option.availableoptionss ?? []) {
            
            if (detail.type == 51011) {
              final detailsList = detail.availableoptiondetails ?? [];
              availableRights.addAll(detailsList);
              for (var assigningdetails in detailsList) {
                if (assigningdetails.rightstype == '1' &&
                    assigningdetails.rights == true) {
                  showsavebutton = true;
                }
                if (assigningdetails.rightstype == '2' &&
                    assigningdetails.rights == true) {
                  showeditdetails = true;
                }
              }
            }
          }
        }
      }

      break;

//OP billing  Screen-------------------------------------------------------------------------------//

    case ScreenCodes.opBilling:
      for (var option in mainOptionsList ?? []) {
        if (option.type == ScreenCodes.opBilling) {
          for (var detail in option.availableoptionss ?? []) {
            if (detail.type == 51031) {
              showpreviousbilling = true;
            }

            if (detail.type == 51032) {
              showconsultationcancellation = true;
            }

            if (detail.type == 51033) {
              showaddinvestigation = true;
            }

            if (detail.type == 51034) {
              final detailsList = detail.availableoptiondetails ?? [];

              availableRights.addAll(detailsList);

              for (var assigningdetails in detailsList) {
                if (assigningdetails.rightstype == '4' &&
                    assigningdetails.rights == true) {
                  showcancelicon = true;
                }
                if (assigningdetails.rightstype == '19' &&
                    assigningdetails.rights == true) {
                  showReportOption = true;
                }
              }
            }
          }
        }
      }

      break;

//IP billing  Screen-------------------------------------------------------------------------------//

    case ScreenCodes.requisition:
      for (var option in mainOptionsList ?? []) {
        if (option.type == ScreenCodes.requisition) {
          for (var detail in option.availableoptionss ?? []) {
            if (detail.type == 51062) {
              showconsultationcancellation =
                  true; // only for showing the advance search icon
            }
            if (detail.type == 51061) {
              showpreviousbilling =
                  true; // only for showing the advance search icon
            }

            if (detail.type == 51064) {
              showIpAddInvestigation =
                  true; // only for showing the advance search icon
            }

            if (detail.type == 51063) {
              final detailsList = detail.availableoptiondetails ?? [];
              availableRights.addAll(detailsList);

              for (var assigningdetails in detailsList) {
                if (assigningdetails.rightstype == '4' &&
                    assigningdetails.rights == true) {
                  showcancelicon = true;
                }
                if (assigningdetails.rightstype == '19' &&
                    assigningdetails.rights == true) {
                  showReportOption = true;
                }
              }
            }
          }
        }
      }

      break;

//Advanc Refund Screen -----------------------------------------------------------------------------------//

    case ScreenCodes.advance:
      for (var option in mainOptionsList ?? []) {
        if (option.type == ScreenCodes.advance) {
          for (var detail in option.availableoptionss ?? []) {
            if (detail.type == 51041) {
              showAdvanceOption = true;
            }

            if (detail.type == 51051) {
              showRefundOption = true;
            }

            if (detail.type == 51041) {
              final detailsList = detail.availableoptiondetails ?? [];

              for (var assigningdetails in detailsList) {
                if (assigningdetails.rightstype == '1' &&
                    assigningdetails.rights == true) {
                  showAdvanceSave = true;
                }
              }

              // availableRights.addAll(detailsList);
            } else if (detail.type == 51051) {
              final detailsList = detail.availableoptiondetails ?? [];

              for (var assigningdetails in detailsList) {
                if (assigningdetails.rightstype == '1' &&
                    assigningdetails.rights == true) {
                  showRefundSave = true;
                }
              }

              //availableRights.addAll(detailsList);
            }
          }
        }
      }

      break;

//refund Screen -------------------------------------------------------------------------------//

    // case ScreenCodes.refund:
    //   for (var option in mainOptionsList ?? []) {
    //     if (option.type == ScreenCodes.refund) {
    //       for (var detail in option.availableoptionss ?? []) {
    //         if (detail.type == 51051) {
    //           final detailsList = detail.availableoptiondetails ?? [];
    //           availableRights.addAll(detailsList);
    //         }
    //       }
    //     }
    //   }

    //   break;

//bed view  Screen-------------------------------------------------------------------------------//

    case ScreenCodes.bedView:
      for (var option in mainOptionsList ?? []) {
        if (option.type == ScreenCodes.bedView) {
          for (var detail in option.availableoptionss ?? []) {
            if (detail.type == 51002) {
              showEntryPass = true;
            }
          }
        }
      }

      break;

//advance search screen----------------------------------------------------------------------------
    case ScreenCodes.advanceSearch:
      for (var option in mainOptionsList ?? []) {
        if (option.type == ScreenCodes.advanceSearch) {
          final realavailableoptions? matchingOption =
              option.availableoptionss?.firstWhere(
            (detail) => detail.type == Advancesearchsearchtype,
            orElse: () => throw Exception('No matching option'),
          );

          if (matchingOption != null) {
            final detailsList = matchingOption.availableoptiondetails ?? [];
            availableRights.addAll(detailsList);

            for (var assigningdetails in detailsList) {
              if (assigningdetails.rightstype == '3' &&
                  assigningdetails.rights == true) {
                enablesearchaction = true;
              }
            }
          }
        }
      }

      break;

//Due entry screen----------------------------------------------------------------------------
    case ScreenCodes.dueEntry:
      for (var option in mainOptionsList ?? []) {
        if (option.type == ScreenCodes.dueEntry) {
          for (var detail in option.availableoptionss ?? []) {
            if (detail.type == 51081) {
              //this checking is for only adding the right items only belongs to 51081 another options rights wont come here
              final detailsList = detail.availableoptiondetails ?? [];
              availableRights.addAll(detailsList);
            }
          }
        }
      }
      break;

//Due collection screen----------------------------------------------------------------------------
    case ScreenCodes.dueCollection:
      for (var option in mainOptionsList ?? []) {
        if (option.type == ScreenCodes.dueCollection) {
          for (var detail in option.availableoptionss ?? []) {
            if (detail.type == 51091) {
              final detailsList = detail.availableoptiondetails ?? [];
              availableRights.addAll(detailsList);
            }
          }
        }
      }
      break;

//Admission screen----------------------------------------------------------------------------
    case ScreenCodes.admission:
      for (var option in mainOptionsList ?? []) {
        if (option.type == ScreenCodes.admission) {
          for (var detail in option.availableoptionss ?? []) {
            // if (detail.type == 51032) {
            //   showconsultationcancellation = true;
            // }
            final detailsList = detail.availableoptiondetails ?? [];

            availableRights.addAll(detailsList);
          }
        }
      }
      break;

//Postpone Screen -------------------------------------------------------------------------------//

    case ScreenCodes.consultationPostpone:
      for (var option in mainOptionsList ?? []) {
        if (option.type == ScreenCodes.consultationPostpone) {
          for (var detail in option.availableoptionss ?? []) {
            if (detail.type == 51152) {
              showSummaryScren = true;
            }
            final detailsList = detail.availableoptiondetails ?? [];

            availableRights.addAll(detailsList);
          }
        }
      }
      break;

//Patient(individual) Postpone Screen -------------------------------------------------------------------------------//

    case ScreenCodes.patientPostpone:
      for (var option in mainOptionsList ?? []) {
        if (option.type == ScreenCodes.patientPostpone) {
          for (var detail in option.availableoptionss ?? []) {
            if (detail.type == 51161) {
              final detailsList = detail.availableoptiondetails ?? [];
              availableRights.addAll(detailsList);
            }
          }
        }
      }
      break;

//Phone Postpone Screen -------------------------------------------------------------------------------//
    case ScreenCodes.phonePostpone:
      for (var option in mainOptionsList ?? []) {
        if (option.type == ScreenCodes.phonePostpone) {
          for (var detail in option.availableoptionss ?? []) {
            if (detail.type == 51191) {
              final detailsList = detail.availableoptiondetails ?? [];
              availableRights.addAll(detailsList);
            }
          }
        }
      }

      break;

//Block and Unblock patient Screen -------------------------------------------------------------------------------//
    case ScreenCodes.patientBlock:
      for (var option in mainOptionsList ?? []) {
        if (option.type == ScreenCodes.patientBlock) {
          for (var detail in option.availableoptionss ?? []) {
            final detailsList = detail.availableoptiondetails ?? [];
            availableRights.addAll(detailsList);
          }
        }
      }
      break;

//IP Consultation Screen-------------------------------------------------------------------------------//

    case ScreenCodes.ipConsultation:
      for (var option in mainOptionsList ?? []) {
        if (option.type == ScreenCodes.ipConsultation) {
          for (var detail in option.availableoptionss ?? []) {
            if (detail.type == 51202) {
              showpreviousbilling =
                  true; // only for showing the advance search icon
            }
            if (detail.type == 51201) {
              final detailsList = detail.availableoptiondetails ?? [];
              availableRights.addAll(detailsList);

              for (var assigningdetails in detailsList) {
                if (assigningdetails.rightstype == '4' &&
                    assigningdetails.rights == true) {
                  showcancelicon = true;
                }
              }
            }
          }
        }
      }

      break;
  }

  return RightsUpdateResult(
//--------------------------------booking screen variables -----------------------------------//
    availableRights: availableRights,
    registrationscreenavailable: registrationscreenavailable,
    patientinfoavailable: patientinfoavailable,
    patientPostponeAvailable: patientPostponeAvailable,
    phonePostponeAvailable: phonePostponeAvailable,
    patienthistoryavailable: patienthistoryavailable,
    showpreviousbilling: showpreviousbilling,
    showPatientLinking: showPatientLinking,
    showCForm: showCForm,
    ShowTokenhistory: ShowTokenhistory,
    showcancelicon: showcancelicon,
    showConfirmButton: showConfirmButton,
    buttonText3: buttonText3,
//--------------------------------registration screen variables-----------------------------------//
    bookingscreenavailable: bookingscreenavailable,
    phoneBookingScreenAvailable: phoneBookingScreenAvailable,
    showeditdetails: showeditdetails,
    showregistrationadvancesearch: showregistrationadvancesearch,
    showsavebutton: showsavebutton,
//--------------------------------op billing screen variables-----------------------------------//
    bedscreenavailable: bedscreenavailable,
    showinvestigationsearch: showinvestigationsearch,
    showPatientSearch: showPatientSearch,
    showconsultationcancellation: showconsultationcancellation,
    showaddinvestigation: showaddinvestigation,
    showIpAddInvestigation: showIpAddInvestigation,
//--------------------------------Advance search screen variables-----------------------------------//
    showedit_details_in_patientcard: showedit_details_in_patientcard,
    enablesearchaction: enablesearchaction,
    isconcessionscreenavailabl: isconcessionscreenavailabl,
    showSummaryScren: showSummaryScren,
    showBlockScreen: showBlockScreen,
    showUnBlockScreen: showUnBlockScreen,
    showEntryPass: showEntryPass,

    showAdvanceOption: showAdvanceOption,
    showRefundOption: showRefundOption,
    showAdvanceSave: showAdvanceSave,
    showRefundSave: showRefundSave,
    showReportOption: showReportOption,
  );
}
