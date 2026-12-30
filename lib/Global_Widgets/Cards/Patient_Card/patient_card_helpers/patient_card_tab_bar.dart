import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:homes/Global_Widgets/Tab_bar_widget.dart';

Widget tabbarWidget({required TabController tabController}) {
  return TabBarWidget(
    tabHeight: 35,
    tabs: const [
      // Consultant Tab with Icon and Text
      Tab(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            FaIcon(
              FontAwesomeIcons.userDoctor,
              size: 18,
            ), // Icon for Consultant Tab

            Text(
              'Consultation',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 10,
              ),
            ),
          ],
        ),
      ),
      // Clinical Department Tab with Icon and Text
      Tab(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            FaIcon(
              FontAwesomeIcons.bedPulse,
              size: 18,
            ), // Icon for Clinical Department Tab

            Text('Admission',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 10,
                )),
          ],
        ),
      ),

      Tab(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.calendar_month,
              size: 18,
            ), // Icon for Consultant Tab

            Text('Appointments',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 10,
                )),
          ],
        ),
      ),
      // Additional Tabs can be added here
    ],
    tabController: tabController,
  );
}
