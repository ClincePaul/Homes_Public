import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/Appbars/CommonAppbar.dart';
import 'package:homes/Global_Widgets/Buttons/floating_action_button/Common_Floatingactionbutton.dart';
import 'package:homes/Global_Widgets/Screen_header.dart';
import 'package:homes/Global_Widgets/keyboard_listeners/escape_listener.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:homes/View/AdvanceSearch_Folder/Quick_Search/quick_search_fields.dart';
import 'package:homes/View/AdvanceSearch_Folder/Quick_Search/search_results.dart';
import 'package:provider/provider.dart';

class QuickSearch extends StatefulWidget {
  final LoginModel user;
  final bool neednavigation;
  final bool searchfromopbillingscreen;
  final bool searchfromipbillingscreeen;
  final bool searchfrombookingscreen;
  final bool phoneBookingScreen;
  final bool showeditDetails;
  final bool searchFromIPConsultation;

  const QuickSearch(
      {super.key,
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
  State<QuickSearch> createState() => _QuickSearchState();
}

class _QuickSearchState extends State<QuickSearch> {
  List<Map<String, dynamic>>? patient;
  bool showSearchFields = false;

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return SafeArea(
      child: Scaffold(
        appBar: CommonAppbar(
          user: widget.user,
          name: widget.user.data?.userdata.username ?? '',
          dept: widget.user.data?.userdata.department ?? '',
          showActions: true,
          showBackButton: true,
        ),
        body: Column(
          children: [
            const ScreenHeader(
              icon: Icons.person_search_sharp,
              iconSize: 22,
              screenname: 'Quick Search',
              screenNameFontSize: 12,
            ),
      
            // ================= LARGE SCREEN =================
            if (screenWidth > 800)
              Expanded(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: QuickSearchResults(
                        patient: patient,
                        user: widget.user,
                        neednavigation: widget.neednavigation,
                        phoneBookingScreen: widget.phoneBookingScreen,
                        searchfrombookingscreen: widget.searchfrombookingscreen,
                        searchfromipbillingscreeen:
                            widget.searchfromipbillingscreeen,
                        searchfromopbillingscreen:
                            widget.searchfromopbillingscreen,
                        showeditDetails: widget.showeditDetails,
                        searchFromIPConsultation: widget.searchFromIPConsultation,
                      ),
                    ),
                    QuickSearchFields(
                      user: widget.user,
                      searchResultsPassing: (searchResults) {
                        setState(() {
                          patient = searchResults;
                        });
                      },
                    ),
                  ],
                ),
              )
      
            // ================= SMALL SCREEN =================
            else
              Expanded(
                child: Stack(
                  children: [
                    // Background results
                    QuickSearchResults(
                      patient: patient,
                      user: widget.user,
                      neednavigation: widget.neednavigation,
                      phoneBookingScreen: widget.phoneBookingScreen,
                      searchfrombookingscreen: widget.searchfrombookingscreen,
                      searchfromipbillingscreeen:
                          widget.searchfromipbillingscreeen,
                      searchfromopbillingscreen:
                          widget.searchfromopbillingscreen,
                      showeditDetails: widget.showeditDetails,
                      searchFromIPConsultation: widget.searchFromIPConsultation,
                    ),
      
                    // 🔥 KEEP SEARCH FIELDS ALIVE (KEY FIX)
                    Positioned(
                      right: 0,
                      top: 0,
                      child: Offstage(
                        offstage: !showSearchFields,
                        child: Container(
                          width: 330,
                          height: MediaQuery.of(context).size.height * 0.9,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                            boxShadow: const [
                              BoxShadow(
                                color: Colors.black26,
                                blurRadius: 8,
                                offset: Offset(0, 4),
                              ),
                            ],
                          ),
                          child: SingleChildScrollView(
                            child: QuickSearchFields(
                              user: widget.user,
                              searchResultsPassing: (searchResults) {
                                setState(() {
                                  patient = searchResults;
                                  showSearchFields = false; // close only
                                });
                              },
                            ),
                          ),
                        ),
                      ),
                    ),
      
                    // Floating button
                    Positioned(
                      bottom: showSearchFields ? 40 : 10,
                      right: 7,
                      child: commonFloatingActionButton(
                        context: context,
                        height: 42,
                        width: 48,
                        herotag: 'comeBack_btn',
                        buttonname: showSearchFields ? 'Close' : 'Search',
                        topicon: showSearchFields
                            ? Icons.close
                            : Icons.person_search,
                        SizedBoxheight_between_topicon_and_text: 1,
                        buttoncolor:
                            Provider.of<ColorNotifier>(context).selectedColor,
                        topiconsize: 20,
                        onPressed: () {
                          setState(() {
                            showSearchFields = !showSearchFields;
                          });
                        },
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
