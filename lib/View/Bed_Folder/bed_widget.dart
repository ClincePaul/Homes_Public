import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:homes/Global_Widgets/Cards/Patient_Card/Patient_BookingCard.dart';
import 'package:homes/Global_Widgets/Nodata_image_showing_widget.dart';
import 'package:homes/Models/BedScreen_Models/BedScreen_Model.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/View/Bed_Folder/Bed_Screen_helper_Methods.dart';
import 'package:homes/constants/assets_image_constants.dart';
import 'package:homes/theme/base/app_fontsize.dart';

Widget buildBedGridView(
    {required List<Bed> filteredBeds,
    required LoginModel user,
    required String message,
    required Function(Bed bed) onTap}) {
  return LayoutBuilder(
    builder: (context, constraints) {
      int crossAxisCount = constraints.maxWidth < 600
          ? 2
          : (constraints.maxWidth < 1200 ? 3 : 5);

      return Container(
        color: const Color.fromARGB(255, 255, 255, 255),
        child: AnimationLimiter(
          child: GridView.builder(
            padding: const EdgeInsets.all(8.0),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: crossAxisCount,
                crossAxisSpacing: 7.0,
                mainAxisSpacing: 10.0,
                childAspectRatio: 1,
                mainAxisExtent: 145), // to increase height
            itemCount: filteredBeds.length,
            itemBuilder: (context, index) {
              final bed = filteredBeds[index];
              final statusColor =
                  getStatusColor(bed.bedstatus ?? ""); //==> real color

              return AnimationConfiguration.staggeredGrid(
                position: index,
                duration: const Duration(milliseconds: 375),
                columnCount: crossAxisCount,
                child: ScaleAnimation(
                  child: FadeInAnimation(
                    child: Container(
                      decoration: BoxDecoration(
                          border: Border.all(width: 1, color: statusColor)),
                      child: InkWell(
                        onTap: () {
                          onTap(bed);
                        },
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            if (bed.bedstatus == 'O' ||
                                bed.bedstatus == 'D' ||
                                bed.bedstatus == 'R') ...[
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(
                                        left: 3, right: 3, top: 5, bottom: 5),
                                    child: IgnorePointer(
                                      ignoring: true,
                                      child: PatientCard(
                                        showendactionpane: false,
                                        showblockscreen: false,
                                        showunblockscreen: false,
                                        showPatientBlockScreen: false,
                                        whichScreen: 'BedView',
                                        goToBookingNotPatientInfo: false,
                                        enablebookingfrombottomsheet: false,
                                        consultationcancellation: false,
                                        showleftsideedgecolor: false,
                                        showBillingIndicator: false,
                                        showpatienteditdetails: false,
                                        showpatintinfo: false,
                                        forbedscreensize: true,
                                        showstartaction: false,
                                        showBedEntryPass: false,
                                        needelevation: 0.0,
                                        borderColor: Colors.black38,
                                        message: message,
                                        user: user,
                                        name: bed.patientname,
                                        age: bed.age,
                                        bookdoctorfromanotherscreen:
                                            false, // make this true if you want to book a patient from patienthistory
                                        image: bed.photourl,
                                        patientId: bed.patientno.toString(),
                                        hopapatint: bed.hopapatient ?? 0,
                                        phone: bed.mobilephoneno,
                                        dateOfAdmission: bed.admitteddate,
                                        houseName: bed.housename,
                                        postoffice: bed.postoffice,
                                        sex: bed.sex == 'M' ? 'Male' : 'Female',
                                        hopapatientblocking:
                                            bed.hopapatientBlocking,

                                        inpatientno: bed.inpatientno,
                                        wardnumber: bed.wardnumber,
                                        bednumber: bed.bednumber,
                                        admittedate: bed.admitteddate,
                                        bedCategory: bed.bedcategoryname,
                                        billCategory:
                                            bed.billingbedcategoryname,
                                        admittedconsultant: bed.doctorname,
                                        admittedstatus: bed.admittedstatus,
                                        admittedstatuscolor:
                                            bed.admittedstatuscolor,
                                        mlcstatus: bed.mlcstatus,
                                        mlcstatuscolor: bed.mlcstatuscolor,
                                      ),
                                    ),
                                  ),
                                  Row(
                                    children: [
                                      details(bed: bed, context: context),
                                      const SizedBox(
                                        width: 2,
                                      ),
                                      bedNumber(bed, context),
                                    ],
                                  ),
                                ],
                              )
                            ] else ...[
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Padding(
                                      padding: const EdgeInsets.only(
                                          left: 5, right: 5, top: 1, bottom: 1),
                                      child: Container(
                                        decoration: BoxDecoration(
                                            border: Border.all(
                                                color: Colors.blueGrey.shade100,
                                                width: 1)),
                                        child: Padding(
                                          padding: const EdgeInsets.all(3),
                                          child: Align(
                                            alignment: Alignment.center,
                                            child: shownodataimageandmessage(
                                                context,
                                                CommonImages.nomessagefound,
                                                50,
                                                100,
                                                'Bed is vacant',
                                                false,
                                                '',
                                                Colors.grey),
                                          ),
                                        ),
                                      )),
                                  Row(
                                    children: [
                                      details(bed: bed, context: context),
                                      const SizedBox(
                                        width: 2,
                                      ),
                                      bedNumber(bed, context),
                                    ],
                                  ),
                                ],
                              )
                            ],

                            //else condition should be this
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      );
    },
  );
}

Widget details({
  required BuildContext context,
  required Bed bed,
}) {
  return Expanded(
    child: Padding(
      padding: const EdgeInsets.only(left: 5),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if ((bed.wardname ?? '').trim().isNotEmpty)
            Row(
              children: [
                const Icon(Icons.meeting_room, size: 14, color: Colors.black54),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(
                    bed.wardname ?? '',
                    style: TextStyle(
                        fontWeight: FontWeight.w500,
                        overflow: TextOverflow.ellipsis,
                        color: Colors.black, // Set text color to white
                        fontSize: FontSizes.body(context) -
                            2 // Set font size for better visibility
                        ),
                  ),
                ),
              ],
            ),

          if ((bed.bedcategoryname ?? '').trim().isNotEmpty) ...[
            const SizedBox(
              height: 4,
            ),
            Row(
              children: [
                const Icon(Icons.category, size: 14, color: Colors.black54),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(
                    bed.bedcategoryname ?? '',
                    style: TextStyle(
                        fontWeight: FontWeight.w500,
                        overflow: TextOverflow.ellipsis,
                        color: Colors.black, // Set text color to white
                        fontSize: FontSizes.body(context) - 2),
                  ),
                ),
              ],
            ),
          ],

          if ((bed.doctorname ?? '').trim().isNotEmpty) ...[
            const SizedBox(height: 5),
            Row(
              children: [
                const FaIcon(FontAwesomeIcons.userDoctor,
                    size: 14, color: Color.fromARGB(255, 8, 29, 121)),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(
                    bed.doctorname!,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: const Color.fromARGB(255, 8, 29, 121),
                      fontSize: FontSizes.body(context) - 1,
                    ),
                  ),
                ),
              ],
            ),
          ],

          //add ward name
        ],
      ),
    ),
  );
}

Widget bedNumber(Bed bed, BuildContext context) {
  return Container(
    padding: const EdgeInsets.only(left: 8, right: 8, top: 3, bottom: 3),
    decoration: BoxDecoration(
      color: Colors.grey.shade200,
    ),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        statusIconFunction(bed.bedstatus ?? ''),
        const SizedBox(height: 1),
        Text(
          bed.bedno ?? '',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            overflow: TextOverflow.ellipsis,
            color: Colors.black,
            fontSize: FontSizes.body(context) + 2,
          ),
        ),
      ],
    ),
  );
}
