import 'package:flutter/material.dart';
import 'package:homes/Models/dynamic_report_models/dynamicform_fields_model.dart';
import 'package:homes/View/dynamic_report_Folder/view/dynamic_report_form/dynamic_form_containers/report_left_container.dart';
import 'package:homes/View/dynamic_report_Folder/view/dynamic_report_form/dynamic_form_containers/report_right_container.dart';

//controller: _scrollController, fix thsi tomorrow ok
class FullReportDynamicForm extends StatefulWidget {
  final HospitalReportResponse dynamicFormresponseModelDatas;
  const FullReportDynamicForm({
    super.key,
    required this.dynamicFormresponseModelDatas,
  });

  @override
  State<FullReportDynamicForm> createState() => _FullReportDynamicFormState();
}

class _FullReportDynamicFormState extends State<FullReportDynamicForm> {
  late List<ReportSection> leftContainerValues;
  late ReportSection? rightContainerValues;

  @override
  void initState() {
    super.initState();
    containerDataSpliter();
  }

  void containerDataSpliter() {
    final details = widget.dynamicFormresponseModelDatas.data.detail;

    if (details.isNotEmpty) {
      rightContainerValues = details.first;
      leftContainerValues = details.sublist(1);
    } else {
      rightContainerValues = null;
      leftContainerValues = [];
    }
  }

  // @override
  // Widget build(BuildContext context) {
  //   return Column(
  //     children: [
  //       Container(
  //         height: 220,
  //         width: double.infinity,
  //         decoration: BoxDecoration(
  //           border: Border.all(color: Colors.grey),
  //         ),
  //         child: Row(
  //           children: [
  //             /// LEFT
  //             Expanded(
  //               flex: 3,
  //               child: DynamicReportLeftContainer(
  //                 leftContainerValues: leftContainerValues,
  //               ),
  //             ),

  //             const VerticalDivider(
  //               thickness: 1,
  //               color: Colors.black26,
  //               width: 1,
  //             ),
  //            const SizedBox(width: 3,),
  //             const VerticalDivider(
  //               thickness: 1,
  //               color: Colors.black26,
  //               width: 1,
  //             ),

  //             /// RIGHT
  //             Expanded(
  //               flex: 2,
  //               child: DynamicReportRightContainer(
  //                 rightContainerValues: rightContainerValues,
  //               ),
  //             ),
  //           ],
  //         ),
  //       ),
  //     ],
  //   );
  // }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobileLayout = screenWidth < 600;

    return Column(
      children: [
        Container(
          height: isMobileLayout ? 400 : 220,
          width: double.infinity,
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey),
          ),
          child: isMobileLayout
              ? Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Expanded(
                      child: DynamicReportLeftContainer(
                        leftContainerValues: leftContainerValues,
                      ),
                    ),
                    const Divider(
                      thickness: 1,
                      color: Colors.black26,
                      height: 1,
                    ),
                    const SizedBox(height: 5),
                    const Divider(
                      thickness: 1,
                      color: Colors.black26,
                      height: 1,
                    ),
                    Expanded(
                      child: DynamicReportRightContainer(
                        rightContainerValues: rightContainerValues,
                      ),
                    ),
                  ],
                )
              : Row(
                  children: [
                    /// LEFT
                    Expanded(
                      flex: 3,
                      child: DynamicReportLeftContainer(
                        leftContainerValues: leftContainerValues,
                      ),
                    ),

                    const VerticalDivider(
                      thickness: 1,
                      color: Colors.black26,
                      width: 1,
                    ),

                    const SizedBox(width: 3),

                    const VerticalDivider(
                      thickness: 1,
                      color: Colors.black26,
                      width: 1,
                    ),

                    /// RIGHT
                    Expanded(
                      flex: 2,
                      child: DynamicReportRightContainer(
                        rightContainerValues: rightContainerValues,
                      ),
                    ),
                  ],
                ),
        ),
      ],
    );
  }
}
