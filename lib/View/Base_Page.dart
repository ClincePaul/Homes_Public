// import 'package:flutter/material.dart';
// import 'package:homes/Models/Login_Screen_Model.dart';
// import 'package:homes/Global_Widgets/Appbars/CommonAppbar.dart';
// import 'package:homes/Services/Automatic_Logout_After_12_AM.dart';
// import 'package:homes/constants/color_consts.dart';
// import 'package:homes/View/Starting_Folder/starting_page.dart';
// class BasePage extends StatefulWidget {
//   final LoginModel user;
//   final bool showinfo;
//   final String? patientNo;
//   final bool section;

//   const BasePage({
//     super.key,
//     this.showinfo = false,
//     required this.user,
//     this.patientNo,
//     required this.section,
//   });

//   @override
//   State<BasePage> createState() => _BasePageState();
// }

// class _BasePageState extends State<BasePage> {
//   late PageController _pageController;

//   int _selectedIndex = 2;

//   @override
//   void initState() {
//     super.initState();

//     _pageController = PageController(initialPage: _selectedIndex);

//      final backendTimeString =
//       widget.user.data?.userdata.currentdate;

//   if (backendTimeString != null) {
//     final backendTime = DateTime.parse(backendTimeString);
//     scheduleMidnightDialogFromBackend(backendTime);
//   }
//   }

//   // Future<bool?> _showBackDialog(BuildContext context) async {
//   //   return await showLeaveWithoutConsultingDialog(
//   //       context: context,
//   //       onLeavePressed: () {
//   //         Provider.of<TimerService>(context, listen: false).stopTimer();
//   //         Provider.of<TimerService>(context, listen: false).resetTimer();
//   //         SystemNavigator.pop();
//   //       },
//   //       mainmessage: 'Exit the app?',
//   //       subMessage:'Are you certain you want to log out and close your account',
//   //       buttonname: 'Exit');
//   // }

//   @override
//   Widget build(BuildContext context) {
//     return PopScope(
//       // onPopInvoked: (bool didPop) async {
//       //   if (didPop) {
//       //     return;
//       //   }
//       //   final bool shouldPop = await _showBackDialog(context) ?? false;
//       //   if (context.mounted && shouldPop) {
//       //     Navigator.pop(context);
//       //   }
//       // },
//       canPop: false,
//       child: Scaffold(
//         resizeToAvoidBottomInset: false,
//         backgroundColor: ColorConstants.scaffoldBackgroundColor,
//         appBar: CommonAppbar(
//             showinfo: widget.showinfo,
//             user: widget.user,
//             name: widget.user.data?.userdata.username ?? '',
//             dept: widget.user.data?.userdata.department ?? ''),
//         body: PageView(
//           physics: const NeverScrollableScrollPhysics(),
//           controller: _pageController,
//           onPageChanged: (index) {
//             setState(() => _selectedIndex = index);
//           },
//           children: [
//             HomesStartingPage(
//               user: widget.user,
//               section: widget.section,
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   @override
//   void dispose() {
//     _pageController.dispose();
//     super.dispose();
//   }
// }



import 'package:flutter/material.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/Global_Widgets/Appbars/CommonAppbar.dart';
import 'package:homes/Services/Automatic_Logout_After_12_AM.dart';
import 'package:homes/constants/color_consts.dart';
import 'package:homes/View/Starting_Folder/starting_page.dart';
class BasePage extends StatefulWidget {
  final LoginModel user;
  final bool showinfo;
  final String? patientNo;
  final bool section;

  const BasePage({
    super.key,
    this.showinfo = false,
    required this.user,
    this.patientNo,
    required this.section,
  });

  @override
  State<BasePage> createState() => _BasePageState();
}

class _BasePageState extends State<BasePage> {

  @override
  void initState() {
    super.initState();
     final backendTimeString =
      widget.user.data?.userdata.currentdate;

  if (backendTimeString != null) {
    final backendTime = DateTime.parse(backendTimeString);
    scheduleMidnightDialogFromBackend(backendTime);
  }
  }
  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        backgroundColor: ColorConstants.scaffoldBackgroundColor,
        appBar: CommonAppbar(
            showinfo: widget.showinfo,
            user: widget.user,
            name: widget.user.data?.userdata.username ?? '',
            dept: widget.user.data?.userdata.department ?? ''),
        body: HomesStartingPage(
              user: widget.user,
              section: widget.section,
            ),
      ),
    );
  }
}
