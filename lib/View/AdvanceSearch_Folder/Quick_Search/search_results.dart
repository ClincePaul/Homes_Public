import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/Cards/Patient_Card/Patient_BookingCard.dart';
import 'package:homes/Global_Widgets/IP_Billing_States/IP_Bill_State.dart';
import 'package:homes/Global_Widgets/OP_Billing_States/Billing_States.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/View/IP-Consultation_Folder/ip_consultation_screen.dart';
import 'package:homes/View/IPBilling_Folder/IP_Billing_Screen.dart';
import 'package:homes/View/OP_Billing_Folder/OP_Billing_Screen.dart';
import 'package:homes/View/Phone_Booking_folder/phone_booking_screen.dart';
import 'package:homes/View/appointment_folder/Booking_Screen.dart';
import 'package:homes/View/appointment_folder/Common_methods.dart';
import 'package:provider/provider.dart';

// class QuickSearchResults extends StatefulWidget {
//   final List<Map<String, dynamic>>? patient;
//   final LoginModel user;
//   const QuickSearchResults({super.key , this.patient , required this.user});

//   @override
//   State<QuickSearchResults> createState() => _QuickSearchResultsState();
// }

// class _QuickSearchResultsState extends State<QuickSearchResults> {

//  @override
//   void initState() {
//     super.initState();

//     if(widget.patient != null){

//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.only(top: 8,bottom: 8, right: 4,left: 4),
//       child: Container(
//         decoration: BoxDecoration(
//           border: Border.all(width: 2 , color: Colors.black26),
//           borderRadius: BorderRadius.circular(5)
//         ),
//         height: MediaQuery.of(context).size.height,
//         width: double.infinity,
//         child: SingleChildScrollView(
//           scrollDirection: Axis.vertical,
//           child: Column(
//             children: [
//                 if(widget.patient != null)...[

//                 ]else
//                 Center(
//                           child: shownodataimageandmessage(
//                               context,
//                               CommonImages.nomessagefound,
//                               120,
//                               170,
//                               'NO Data Available',
//                               false,
//                               '',
//                               Colors.grey),
//                         )
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

class QuickSearchResults extends StatefulWidget {
  final List<Map<String, dynamic>>? patient;
  final LoginModel user;

  final bool neednavigation;
  final bool searchfromopbillingscreen;
  final bool searchfromipbillingscreeen;
  final bool searchfrombookingscreen;
  final bool phoneBookingScreen;
  final bool showeditDetails;
  final bool searchFromIPConsultation;

  const QuickSearchResults({
    super.key,
    this.patient,
    required this.user,
    required this.neednavigation,
    required this.searchfromopbillingscreen,
    required this.searchfromipbillingscreeen,
    required this.searchfrombookingscreen,
    required this.phoneBookingScreen,
    required this.showeditDetails,
    required this.searchFromIPConsultation,
  });

  @override
  State<QuickSearchResults> createState() => _QuickSearchResultsState();
}

class _QuickSearchResultsState extends State<QuickSearchResults> {
  String messages = '';

  @override
  void initState() {
    super.initState();
    if (widget.searchfrombookingscreen == true) {
      messages = 'Consultation';
    } else if (widget.searchfromopbillingscreen == true) {
      messages = 'OP Billing';
    } else if (widget.searchfromipbillingscreeen == true) {
      messages = 'IP Billing';
    } else if (widget.phoneBookingScreen == true) {
      messages = 'Phone \n Appointment';
    } else if (widget.searchFromIPConsultation == true) {
      messages = 'IP \n Consultation';
    }
  }

  @override
  Widget build(BuildContext context) {
    final patientList = widget.patient ?? [];

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(width: 2, color: Colors.black26),
          borderRadius: BorderRadius.circular(5),
        ),
        height: MediaQuery.of(context).size.height,
        width: double.infinity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Show count at the top

            Padding(
              padding: const EdgeInsets.all(4),
              child: Align(
                alignment: Alignment.centerRight,
                child: Text(
                  'Total Patients: ${patientList.length}',
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 12),
                ),
              ),
            ),

            Expanded(
              child: patientList.isNotEmpty
                  ? ListView.builder(
                      itemCount: patientList.length,
                      itemBuilder: (context, index) {
                        final outCome = patientList[index];
                        List<Map<String, dynamic>>? blockingList;
                        if (outCome['patientblockiing'] is List) {
                          blockingList = (outCome['patientblockiing'] as List)
                              .map((e) => Map<String, dynamic>.from(e))
                              .toList();
                        }
                        return Padding(
                          padding: const EdgeInsets.only(
                              left: 8, right: 8, bottom: 7),
                          child: PatientCard(
                            mlcstatus: outCome['mlcstatus'],
                            mlcstatuscolor: outCome['mlcstatuscolor'],
                            admittedstatus: outCome['admittedstatus'],
                            admittedstatuscolor: outCome['admittedstatuscolor'],
                            discardstatus: outCome['discardmessage'],
                            showendactionpane: true,
                            showblockscreen: false,
                            showunblockscreen: false,
                            showPatientBlockScreen: false,
                            whichScreen: 'Quick_Search',
                            showpatientdetails: false,
                            showpatintinfo: true, // or adjust as needed
                            goToBookingNotPatientInfo: false,
                            user: widget.user,
                            hopapatint: outCome['hopapatient'],

                            inpatientno: outCome['inpatientno'],
                            bednumber: outCome['bednumber'],
                            wardnumber: outCome['wardnumber'] ?? '',
                            admittedate: outCome['admittedate'] ?? '',
                            admittedconsultant:
                                outCome['admittedconsultant'] ?? '',
                            hopapatientblocking: outCome['hopapatientblocking'],
                            patientBlockDetails: blockingList,

                            needelevation: 0,
                            borderColor: Colors.grey.shade500,
                            showstartaction: true,
                            showpatienteditdetails: false,
                            forbedscreensize: false,
                            bookdoctorfromanotherscreen: false,
                            showleftsideedgecolor: true,
                            enablebookingfrombottomsheet: false,
                            consultationcancellation: false,
                            patientId: outCome['patientno'].toString(),
                            name: outCome['patientname'] ?? '',
                            age: outCome['age'].toString(),
                            sex: outCome['sex'] == "M"
                                ? "MALE"
                                : outCome['sex'] == "F"
                                    ? "FEMALE"
                                    : "OTHER",
                            postoffice: outCome['postoffice'] ?? '',
                            lastvisistconsultantname:
                                outCome['lastvisitconsultantname']
                                        ?.toString() ??
                                    '',
                            lastvisiteddate: outCome[
                                'lastvisitdate'], // you can map if available
                            phone: outCome['mobilephoeno'] ?? '',
                            houseName: outCome['housename'] ?? '',

                            navigatetoscreens: widget
                                .neednavigation, // for going back to booking or op or ip
                            onslide1: () {
                              _performNavigationFunction(
                                patientId: outCome['patientno'].toString(),
                                lastvistConsultantName:
                                    outCome['lastvisitconsultantname']
                                            ?.toString() ??
                                        '',
                              );
                              // Navigator.pop(context,patientNo);
                            },

                            message: messages,
                          ),
                        );
                      },
                    )
                  : Center(
                      child: showemptywidget(
                          'Quick Search',
                          Icons.person_search,
                          'Feel free to utilize all the searches'),
                    ),
            ),
          ],
        ),
      ),
    );
  }

  void _performNavigationFunction({
    required String patientId,
    required String lastvistConsultantName,
  }) {
    if (widget.searchfromopbillingscreen == false &&
        widget.searchfromipbillingscreeen == true &&
        widget.searchfrombookingscreen == false &&
        widget.phoneBookingScreen == false &&
        widget.searchFromIPConsultation == false) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => ChangeNotifierProvider(
            create: (_) => IPBillingState(),
            child: IpbillingScreen(user: widget.user, patientId: patientId),
          ),
        ),
      );
    } else if (widget.searchfromopbillingscreen ==
            false && //=====> on this when you wnat navigation
        widget.searchfromipbillingscreeen == false &&
        widget.searchfrombookingscreen == true &&
        widget.phoneBookingScreen == false &&
        widget.searchFromIPConsultation == false) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => PatientBookingScreen(
            user: widget.user,
            patientNo: patientId,
            doctorName: lastvistConsultantName,
            availableRights: const [],
          ),
        ),
      );
    } else if (widget.searchfromopbillingscreen == true &&
        widget.searchfromipbillingscreeen == false &&
        widget.searchfrombookingscreen == false &&
        widget.phoneBookingScreen == false &&
        widget.searchFromIPConsultation == false) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => ChangeNotifierProvider(
            create: (_) => BillingState(),
            child: OPBillingScreen(user: widget.user, patientId: patientId),
          ),
        ),
      );
    } else if (widget.searchfromopbillingscreen == false &&
        widget.searchfromipbillingscreeen == false &&
        widget.searchfrombookingscreen == false &&
        widget.phoneBookingScreen == true &&
        widget.searchFromIPConsultation == false) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => PhoneBookingScreen(
            user: widget.user,
            patientNo: patientId,
            doctorName: lastvistConsultantName,
            availableRights: const [],
          ),
        ),
      );
    } else if (widget.searchfromopbillingscreen ==
            false && //=====> on this when you wnat navigation
        widget.searchfromipbillingscreeen == false &&
        widget.searchfrombookingscreen == false &&
        widget.phoneBookingScreen == false &&
        widget.searchFromIPConsultation == true) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => IpConsultationScreen(
            user: widget.user,
            patientID: patientId,
            availableRights: const [],
          ),
        ),
      );
    }
  }
}
