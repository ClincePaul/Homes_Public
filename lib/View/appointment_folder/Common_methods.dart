import 'package:flutter/material.dart';
import 'package:homes/Controllers/Booking_Screen_Controllers/Consultationtype.dart';
import 'package:homes/Controllers/Booking_Screen_Controllers/booking_status_msg_controller.dart';
import 'package:homes/Global_Widgets/Emptywidget.dart';
import 'package:homes/Global_Widgets/OPIP_Common_widgets/OPIP_Common_Footer_Indicator.dart';
import 'package:homes/Global_Widgets/OP_Billing_States/Choice_Chip_State.dart';
import 'package:homes/Models/Booking_Screen_Models/Date_Array_Model.dart';
import 'package:homes/Models/Booking_Screen_Models/future_booked_msg_model.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:homes/theme/base/app_fontsize.dart';
import 'package:provider/provider.dart';

List<DateTime> getInActiveDays(List<DateArryModel?> dateArray) {
  List<DateTime> inactiveDates = [];

  for (int i = 0; i < dateArray.length; i++) {
    if (dateArray.isNotEmpty &&
        (dateArray[i]!.holiday ||
            dateArray[i]!.consultation ||
            dateArray[i]!.tokenDate.weekday == DateTime.sunday)) {
      inactiveDates.add(dateArray[i]!.tokenDate);
    }
  }

  return inactiveDates;
}

//below code allow inactive days clickable only if it sis today ok

// List<DateTime> getInActiveDays(List<DateArryModel?> dateArray) {
//   List<DateTime> inactiveDates = [];

//   final DateTime today = DateTime.parse(CoreConsts.currentdate);
//   final DateTime todayOnly =
//       DateTime(today.year, today.month, today.day);

//   for (int i = 0; i < dateArray.length; i++) {
//     if (dateArray[i] == null) continue;

//     final DateTime date =
//         DateTime(
//           dateArray[i]!.tokenDate.year,
//           dateArray[i]!.tokenDate.month,
//           dateArray[i]!.tokenDate.day,
//         );

//     final bool isToday = date == todayOnly;

//     final bool shouldBeInactive =
//         dateArray[i]!.holiday ||
//         dateArray[i]!.consultation ||
//         dateArray[i]!.tokenDate.weekday == DateTime.sunday;

//     // ✅ Add only if NOT today
//     if (shouldBeInactive && !isToday) {
//       inactiveDates.add(dateArray[i]!.tokenDate);
//     }
//   }

//   return inactiveDates;
// }

//-----------------------no department and consultants listed methode-------------------------------------

Widget showemptywidget(String mainmessage, Object icon, String submessage) {
  return EmptyWidget(
    message: submessage,
    messageTextColor: Colors.grey,
    color: const Color.fromARGB(255, 82, 94, 119),
    main: mainmessage,
    mainTextColor: const Color.fromARGB(255, 82, 94, 119),
    icon: icon,
    iconsize: 38,
  );
}

//-----------------------month name to shown inside the bottom sheet of dates in doctortile-------------------------------------

String getMonthName(int monthNumber) {
  const monthNames = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec'
  ];

  if (monthNumber >= 1 && monthNumber <= 12) {
    return monthNames[monthNumber - 1];
  } else {
    return 'Invalid';
  }
}

//for get edge color on the patient card-----------------------------------------------------------

ConsultationTypeService consultation = ConsultationTypeService();
Future<Map<String, dynamic>?> fetchConsultationData(
    int hosuDoctor, int patientId, DateTime datePassed,int hospitalCentreCode, int hosuHospital) async {
  final res = await consultation.fetchConsultationType(
      hosuDoctor, patientId, datePassed ,hospitalCentreCode , hosuHospital);
  return res.isNotEmpty ? res['data']['consultationtype'][0] : null;
}
//for get edge color on the patient card--------------------------------------------------------

//for checking if the patient already booked to this same doctor in future -----------------------------------------------------------
BookingStatusMsgController futureBookedMessageCtrl =
    BookingStatusMsgController();

Future<FutureBookedMsgModel?> fetchAlreadyBookedMessage({
  required int hosuDoctor,
  required int hopapatient,
  required int hosuHospital,
  required DateTime datePassed,
  required int hospitalCentreCode,
}) async {
  return await futureBookedMessageCtrl.fetchFutureBookedMsg(
    datePassed: datePassed,
    hopapatient: hopapatient,
    hosuHospital: hosuHospital,
    hosudoctor: hosuDoctor,
    hospitalCentreCode: hospitalCentreCode,

  );
}
//for checking if the patient already booked to this same doctor in future  --------------------------------------------------------

//----------------------------------------------------------------------------------------------------------//
//-------------------------------below methods are used inside the DoctorDetail screen---------------------//
//---------------------------------------------------------------------------------------------------------//

// used inside the doctordetails screns month list------------------------------------------------
final List<String> monthList = [
  'January',
  'February',
  'March',
  'April',
  'May',
  'June',
  'July',
  'August',
  'September',
  'October',
  'November',
  'December'
];

List<Tab> buildTabs(BuildContext context) {
  return [
    Tab(
      child: Padding(
        padding: const EdgeInsets.only(top: 3),
        child: Column(
          children: [
            const Icon(
              Icons.format_list_bulleted,
              size: 18,
            ),
            const SizedBox(height: 2),
            Text(
              'Token List',
              style: TextStyle(
                overflow: TextOverflow.ellipsis,
                fontSize: FontSizes.subHeading(context) - 3,
              ),
            ),
          ],
        ),
      ),
    ),
    Tab(
      child: Padding(
        padding: const EdgeInsets.only(top: 3),
        child: Column(
          children: [
            const Icon(
              Icons.people_alt,
              size: 18,
            ),
            const SizedBox(height: 2),
            Text(
              'Booked Patients',
              style: TextStyle(
                overflow: TextOverflow.ellipsis,
                fontSize: FontSizes.subHeading(context) - 3,
              ),
            ),
          ],
        ),
      ),
    ),
  ];
}
// tab bar view of doctordetail screens ---------------------------------------------------------------

// below method is used in both doctordetail scren and booking screen-------------------------------------

class ChoiceChipSelector extends StatelessWidget {
  final ValueChanged<int> onIndexChanged;
  final Function(String? fromDate, String? toDate)? onDateSelected;

  const ChoiceChipSelector({
    Key? key,
    required this.onIndexChanged,
    this.onDateSelected,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<ChoiceChipProvider>(
      builder: (context, provider, child) {
        return SizedBox(
          height: 35,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: provider.choices.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4.0),
                child: ChoiceChip(
                  avatar: Icon(
                    Icons.calendar_month,
                    size: 18,
                    color: Provider.of<ColorNotifier>(context).selectedColor,
                  ),
                  showCheckmark: false,
                  label: Text(
                    provider.choices[index],
                    style: TextStyle(
                      fontSize: FontSizes.body(context) - 1,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  selected: provider.selectedIndex == index,
                  onSelected: (selected) {
                    provider
                        .selectIndex(selected ? index : provider.selectedIndex);
                    onIndexChanged(selected ? index : provider.selectedIndex);

                    if (provider.choices[index] == 'Date') {
                      showDialog(
                        context: context,
                        builder: (context) => buildDateRangePopup(
                          context: context,
                          onCancel: (_) {
                            onDateSelected?.call(null, null);
                          },
                          onApply: (from, to) {
                            onDateSelected?.call(from, to);
                          },
                        ),
                      );
                    } else {
                      onDateSelected?.call(null, null);
                    }
                  },
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(0),
                  ),
                  backgroundColor: provider.selectedIndex == index
                      ? Colors.grey.shade50
                      : Colors.white,
                ),
              );
            },
          ),
        );
      },
    );
  }
}
