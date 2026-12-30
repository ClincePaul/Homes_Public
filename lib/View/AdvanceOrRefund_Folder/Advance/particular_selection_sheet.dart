import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:homes/Global_Widgets/CircularProgressindicators/Square_Shape_Bubble.dart';
import 'package:homes/Global_Widgets/CustomBottomsheet.dart';
import 'package:homes/Global_Widgets/Selection_Containers_insidelist.dart';
import 'package:homes/Models/Advance_Models/Advance_Particular_Model.dart';

void showInvestigationsDialog({
  required BuildContext context,
  required Future<List<Investigation>> futureInvestigations,
  required Function(Investigation? selectedInvestigation)
      oninvestigationSelected,
}) {
  CustomBottomSheet.show(
    context: context,
    headerIcon: Icons.query_stats,
    headerText: 'Investigations List',
    builder: (context, scrollController) {
      return Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
          left: 6,
          right: 6,
          top: 0,
        ),
        child: Column(
          children: [
            Expanded(
              child: FutureBuilder<List<Investigation>>(
                future: futureInvestigations,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CustomProgressIndicator());
                  }
                  if (snapshot.hasError) {
                    return Center(child: Text('Error: ${snapshot.error}'));
                  }
                  if (!snapshot.hasData || snapshot.data!.isEmpty) {
                    return const Center(
                        child: Text('No investigations found.'));
                  }
                  final investigations = snapshot.data!;
                  return ListView.builder(
                    itemCount: investigations.length,
                    itemBuilder: (context, index) {
                      final investigation = investigations[index];
                      return GestureDetector(
                          onTap: () {
                            oninvestigationSelected(investigation);
                            Navigator.of(context).pop();
                          },
                          child: selectioncontainer(
                              context,
                              investigation.investigationName,
                              FontAwesomeIcons.vials,
                              null,
                              null,
                              null));
                    },
                  );
                },
              ),
            ),
          ],
        ),
      );
    },
  );
}
