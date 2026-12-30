import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:homes/Controllers/AdvanceSearch_Controllers/Advance_Searche_controllers/AdvanceSearch_Controller.dart';
import 'package:homes/Global_Widgets/Buttons/Custom_Icon_Button.dart';
import 'package:homes/Models/AdvanceSearch_Models/AdvanceSearch_Model.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:homes/View/AdvanceSearch_Folder/Advance_Search/AdvanceSearch_Screen.dart' show SearchResultsScreen;
import 'package:homes/theme/base/app_fontsize.dart';
import 'package:provider/provider.dart';

class MenuIconScreen extends StatefulWidget {
  final LoginModel user; // Pass user data (if needed)
  final bool? medicinesearch;
  final bool? bookingSearch;
  final bool OPSearch;
  final bool IPSearch;
  final double? iconsize;
  final bool? neednavigate;

  // Constructor to accept user (if required)
  const MenuIconScreen({
    super.key,
    required this.user,
    this.medicinesearch = false,
    this.bookingSearch = false,
    this.OPSearch = false,
    this.IPSearch = false,
    this.iconsize,
    this.neednavigate,
  });

  @override
  _MenuIconScreenState createState() => _MenuIconScreenState();
}

class _MenuIconScreenState extends State<MenuIconScreen> {
  // Initialize futureData as null or provide an initial empty Future
  Future<PatientSearchModel>? futureData;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
     

        CustomIconButton(
          onTap: () {
            if (widget.bookingSearch == true) {
              _showpatientsearch();
            } else if (widget.IPSearch == true) {
              _showpatientsearch();
            } else if (widget.OPSearch == true) {
              _showpatientsearch();
            } else {
              _showMenu(context);
            }
          },
          icon: Icons.person_search,
          iconSize: widget.iconsize ?? 30,
          buttonSize: 40,
        ),
      ],
    );
  }

  //showing the patient advancee search ----------------------------------------------------

  void _showpatientsearch() {
    setState(() {
      futureData = PatientSearchController().fetchPatientSearchData(1, context);
    });
    futureData?.then((data) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => SearchResultsScreen(
            searchItems: data.data.search,
            user: widget.user,
            opbill: widget.OPSearch,
            currentType: 51071,
            ipbill: widget.IPSearch,
            search_type:"patient search",
            searchonbooking: widget.bookingSearch,
            neednavigate: widget.neednavigate ?? true,
           
          ),
        ),
      );
    });
  }

  //-----------------------------------------------------------------------------------------

  void _showMenu(BuildContext context) {
    final menuItems = <PopupMenuEntry<String>>[
      // Heading - Centered "Advanced Search"
      PopupMenuItem<String>(
        enabled: false,
        child: Center(
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.person_search,
                    color: Provider.of<ColorNotifier>(context, listen: false)
                        .selectedColor,
                  ),
                  const SizedBox(
                    width: 5,
                  ),
                  const Text(
                    'Search',
                    style: TextStyle(
                        fontWeight: FontWeight.bold, color: Colors.black),
                  ),
                ],
              ),
              const SizedBox(
                height: 5,
              ),
              Divider(
                thickness: 1,
                color: Colors.blueGrey.shade200,
              )
            ],
          ),
        ),
      ),
    ];

    if (widget.medicinesearch == true) {
      // Only show Medicine Search when medicinesearch is true
      menuItems.addAll([
        PopupMenuItem<String>(
          value: 'patient_search',
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                FaIcon(
                  FontAwesomeIcons.bedPulse,
                  color: Provider.of<ColorNotifier>(context, listen: false)
                      .selectedColor,
                  size: 20,
                ),
                const SizedBox(
                  width: 8,
                ),
                Text(
                  'Patient',
                  style: TextStyle(
                    fontSize: FontSizes.body(context),
                  ),
                ),
              ],
            ),
          ),
        ),
        PopupMenuItem<String>(
          value: 'Investigation',

          // child: Text('Doctor Search'),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                FaIcon(
                  FontAwesomeIcons.syringe,
                  color: Provider.of<ColorNotifier>(context, listen: false)
                      .selectedColor,
                  size: 20,
                ),
                const SizedBox(
                  width: 8,
                ),
                Text(
                  'Investigation',
                  style: TextStyle(
                    fontSize: FontSizes.body(context),
                  ),
                )
              ],
            ),
          ),
        ),
      ]);
    } else {
      // Show other search options when medicinesearch is false
      menuItems.addAll([
        PopupMenuItem<String>(
          value: 'patient_search',
          child: Padding(
            padding: const EdgeInsets.all(5),
            child: Row(
              children: [
                FaIcon(
                  FontAwesomeIcons.bedPulse,
                  color: Provider.of<ColorNotifier>(context, listen: false)
                      .selectedColor,
                  size: 20,
                ),
                const SizedBox(
                  width: 8,
                ),
                Text('Patients',
                    style: TextStyle(
                      fontSize: FontSizes.body(context),
                    ))
              ],
            ),
          ),
        ),
        PopupMenuItem<String>(
          value: 'doctor_search',

          // child: Text('Doctor Search'),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                FaIcon(
                  FontAwesomeIcons.userDoctor,
                  color: Provider.of<ColorNotifier>(context, listen: false)
                      .selectedColor,
                  size: 20,
                ),
                const SizedBox(
                  width: 8,
                ),
                Text(
                  'consultants',
                  style: TextStyle(
                    fontSize: FontSizes.body(context),
                  ),
                )
              ],
            ),
          ),
        ),
      ]);
    }
  
    showMenu(
      context: context,
      position: const RelativeRect.fromLTRB(100.0, 130.0, 0.0, 0.0),
      color: Colors.white,
      items: menuItems,
      constraints: const BoxConstraints(
        maxWidth: 140, // Adjust this value to reduce the width of the menu
      ),
    ).then((value) {
      
      if (value == 'patient_search') {
        // Fetch data for patient search (passing value 1)
        setState(() {
          futureData =
              PatientSearchController().fetchPatientSearchData(1, context);
        });
        futureData?.then((data) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => SearchResultsScreen(
                searchItems: data.data.search,
                user: widget.user,
                opbill: widget.OPSearch,
                currentType: 51071,
                ipbill: widget.IPSearch,
                search_type:"patient search",
                searchonbooking: widget.bookingSearch,
                neednavigate: widget.neednavigate ?? true,
              ),
            ),
          );
        });
      } else if (value == 'doctor_search') {
        // Fetch data for doctor search (passing value 2)
        setState(() {
          futureData =
              PatientSearchController().fetchPatientSearchData(8, context);
        });
        futureData?.then((data) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => SearchResultsScreen(
                searchItems: data.data.search,
                user: widget.user,
                currentType: 51072,
                search_type:"doctor search",
                neednavigate:
                    false, //==========> on this when you need navigation and write logic in searchresult screen
              ),
            ),
          );
        });
      } else if (value == 'Investigation') {
        setState(() {
          futureData =
              PatientSearchController().fetchPatientSearchData(5, context);
        });
        futureData?.then((data) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => SearchResultsScreen(
                searchItems: data.data.search,
                currentType: 51073,
                user: widget.user,
                search_type:"investigation search",
                neednavigate: false,
              ),
            ),
          );
        });
      }
    });
  }
}
