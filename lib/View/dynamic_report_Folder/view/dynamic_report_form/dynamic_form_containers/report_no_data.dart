import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/Nodata_image_showing_widget.dart';
import 'package:homes/constants/assets_image_constants.dart';

class DynamicReportNoData extends StatelessWidget {
  const DynamicReportNoData({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 253, 253, 253),
        border: Border.all(
          width: 1,
          color: Colors.black12,
        ),
      ),
      child: Center(
        child: shownodataimageandmessage(
          context,
          CommonImages.nomessagefound,
          120,
          170,
          'No data found !!',
          false,
          '',
          Colors.grey,
        ),
      ),
    );
  }
}
