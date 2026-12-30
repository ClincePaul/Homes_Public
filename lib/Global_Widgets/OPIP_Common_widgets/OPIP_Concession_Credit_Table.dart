import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/CustomBottomsheet.dart';
import 'package:homes/utils/date_converters/Date_Converter.dart';
import 'package:homes/Global_Widgets/Selection_Containers_insidelist.dart';
import 'package:homes/Global_Widgets/Tab_bar_widget.dart';
import 'package:homes/Models/OPIP_Common_Models/OPIP_Common_ConcessionSplit.dart';
import 'package:homes/Models/OPIP_Common_Models/OPIP_Common_CreditSplit.dart';
import 'package:homes/theme/base/app_fontsize.dart';

Widget concessioncredittable(
    {required BuildContext context,
    required String concessionamount,
    required String amountorpercentage,
    required String creditamount,
    required Color headingcreditcolor,
    required Color headingconcessioncolor,
    required Color creditcontainerbgcolor,
    required Color concessioncontainerbgcolor,
    required Color concessionbodytextcolor,
    required Color creditbodytextcolor,
    required double screenwidth,
    required VoidCallback onTap}) {
  return Padding(
    padding: const EdgeInsets.all(2),
    child: SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: InkWell(
        onTap: () {
          onTap();
        },
        child: Table(
          defaultVerticalAlignment: TableCellVerticalAlignment.middle,
          border: TableBorder.all(color: Colors.grey.shade400, width: 1),
          columnWidths: {
            0: FixedColumnWidth(screenwidth > 500 ? 90 : 80),
            1: FixedColumnWidth(screenwidth > 500 ? 100 : 90),
          },
          children: [
            // Header Row
            TableRow(
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
              ),
              children: [
                Padding(
                  padding: const EdgeInsets.all(1),
                  child: Text(
                    'Credit',
                    textAlign: TextAlign.right,
                    style: TextStyle(
                      fontSize: FontSizes.body(context) - 2,
                      fontWeight: FontWeight.w500,
                      color: headingcreditcolor,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(1),
                  child: Text(
                    'Concession',
                    textAlign: TextAlign.right,
                    style: TextStyle(
                      fontSize: FontSizes.body(context) - 2,
                      fontWeight: FontWeight.w500,
                      color: headingconcessioncolor,
                    ),
                  ),
                ),
              ],
            ),
            // Value Row
            TableRow(
              children: [
                Container(
                  color: creditcontainerbgcolor,
                  padding: const EdgeInsets.all(2),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        '₹ ',
                        textAlign: TextAlign.right,
                        style: TextStyle(
                          fontSize: FontSizes.subHeading(context) + 1,
                          fontWeight: FontWeight.bold,
                          color: creditbodytextcolor,
                        ),
                      ),
                      Text(
                        creditamount,
                      
                        textAlign: TextAlign.right,
                        style: TextStyle(
                          fontSize: FontSizes.subHeading(context) + 1,
                          fontWeight: FontWeight.bold,
                          color: creditbodytextcolor,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  color: concessioncontainerbgcolor,
                  padding: const EdgeInsets.all(2),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      if (amountorpercentage == 'A')
                        Text(
                          '₹ ',
                          textAlign: TextAlign.right,
                          style: TextStyle(
                              fontSize: FontSizes.subHeading(context) + 1,
                              fontWeight: FontWeight.bold,
                              color: concessionbodytextcolor),
                        ),
                      if (amountorpercentage == 'A')
                        Text(
                          concessionamount,
                          textAlign: TextAlign.right,
                          style: TextStyle(
                              fontSize: FontSizes.subHeading(context) + 1,
                              fontWeight: FontWeight.bold,
                              color: concessionbodytextcolor),
                        ),
                      if (amountorpercentage == 'A/P')
                        Text(
                          'Amt(₹) / Pct(%)',
                          textAlign: TextAlign.right,
                          style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                              color: concessionbodytextcolor),
                        ),
                      if (amountorpercentage == 'P')
                        Text(
                          'Pct(%)',
                          textAlign: TextAlign.right,
                          style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                              color: concessionbodytextcolor),
                        ),
                    ],
                  ),
                ),
//                 Container(
//   color: concessioncontainerbgcolor,
//   padding: const EdgeInsets.all(2),
//   child: Row(
//     mainAxisAlignment: MainAxisAlignment.end,
//     children: [
//       Text(
//         amountorpercentage == 'A/P'
//             ? 'Rate / Pct(%)'
//             : '${amountorpercentage == 'A' ? '₹' : ''}'
//               '$concessionamount'
//               '${amountorpercentage == 'P' ? '%' : ''}',
//         textAlign: TextAlign.right,
//         style: TextStyle(
//           fontSize: amountorpercentage == 'A/P'
//               ? 11
//               : FontSizes.subHeading(context) + 1,
//           fontWeight: FontWeight.bold,
//           color: concessionbodytextcolor,
//         ),
//       ),
//     ],
//   ),
// )
              ],
            ),
          ],
        ),
      ),
    ),
  );
}

void showOPIPcreditOrConcessionBottomSheet(
  BuildContext context,
  List<ConcessionDataModel> concessionData,
  List<DataModel> creditData,
  TabController _tabController,
  IconData headerIcon,
  String headerTitle,
) {
  _tabController.index = 0;
  int selectedTabIndex = 0;
  int? expandedIndex;

  const double colInvDept = 150;
  const double colRate = 50;
  const double colFromDate = 75;
  const double colToDate = 75;
  const double colBalanceNo = 58;

  // Common TextStyles
  const headingStyle = TextStyle(
    fontWeight: FontWeight.w500,
    fontSize: 11,
    color: Colors.black54,
  );

  const dataCellStyle = TextStyle(
    fontSize: 12,
    color: Colors.black,
    fontWeight: FontWeight.bold,
  );

  Widget _buildConcessionList(
      List<ConcessionDataModel> data, Function(void Function()) setState) {
    return Column(
      children: [
        for (int i = 0; i < data.length; i++) ...[
          InkWell(
            onTap: () =>
                setState(() => expandedIndex = expandedIndex == i ? null : i),
            child: selectioncontainer(
                context,
                data[i].departmentcatgeory,
                Icons.copyright,
                expandedIndex == i
                    ? Icons.keyboard_arrow_up
                    : Icons.keyboard_arrow_down,
                const Color(0xFFd7ffc9),
                null),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 8, right: 8, top: 6),
            child: SizedBox(
              height: expandedIndex == i ? null : 0,
              child: expandedIndex == i
                  ? ClipRect(
                      child: LayoutBuilder(
                        builder: (context, constraints) {
                          return SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: ConstrainedBox(
                              constraints: BoxConstraints(
                                  minWidth: constraints.maxWidth),
                              child: DataTable(
                                headingRowHeight: 16,
                                dataRowMinHeight: 30,
                                dataRowMaxHeight: 40,
                                headingRowColor: MaterialStateProperty.all(
                                    Colors.grey.shade100),
                                border: TableBorder.all(
                                  color: Colors.grey.shade300,
                                  width: 1,
                                  borderRadius: BorderRadius.circular(0),
                                ),
                                columns: const [
                                  DataColumn(
                                    label: Align(
                                      alignment: Alignment.centerLeft,
                                      child: Text('Inv / Dept',
                                          style: headingStyle),
                                    ),
                                  ),
                                  DataColumn(
                                    numeric: true,
                                    label: Align(
                                      alignment: Alignment.centerRight,
                                      child: Text('Rate / pct (%)',
                                          style: headingStyle),
                                    ),
                                  ),
                                  DataColumn(
                                    label: Align(
                                      alignment: Alignment.center,
                                      child: Text('From Date',
                                          style: headingStyle),
                                    ),
                                  ),
                                  DataColumn(
                                    label: Align(
                                      alignment: Alignment.center,
                                      child:
                                          Text('To Date', style: headingStyle),
                                    ),
                                  ),
                                ],
                                rows: data[i].concessionarray.map((c) {
                                  return DataRow(
                                    cells: [
                                      DataCell(Text(c.departmentname ?? '_',
                                          style: dataCellStyle)),
                                      DataCell(Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.end,
                                        children: [
                                          // Show ₹ if A or empty
                                          if (c.amountorpercentage == 'A')
                                            const Text(
                                              '₹',
                                              textAlign: TextAlign.right,
                                              style: TextStyle(
                                                color: Color.fromARGB(
                                                    255, 7, 107, 10),
                                                fontWeight: FontWeight.bold,
                                                fontSize: 13,
                                              ),
                                            ),

                                          // Always show the number
                                          Text(
                                            '${c.balanceconcessionamount.round()}',
                                            textAlign: TextAlign.right,
                                            style: const TextStyle(
                                              color: Color.fromARGB(
                                                  255, 7, 107, 10),
                                              fontWeight: FontWeight.bold,
                                              fontSize: 13,
                                            ),
                                          ),

                                          // Show % if P
                                          if (c.amountorpercentage == 'P')
                                            const Text(
                                              '%',
                                              textAlign: TextAlign.right,
                                              style: TextStyle(
                                                color: Color.fromARGB(
                                                    255, 7, 107, 10),
                                                fontWeight: FontWeight.bold,
                                                fontSize: 13,
                                              ),
                                            ),
                                        ],
                                      )),
                                      DataCell(Text(
                                          c.fromdate != null
                                              ? formatDateToDDMMYYYY(
                                                  c.fromdate!)
                                              : '',
                                          style: dataCellStyle)),
                                      DataCell(Text(
                                          c.todate != null
                                              ? formatDateToDDMMYYYY(c.todate!)
                                              : '',
                                          style: dataCellStyle)),
                                    ],
                                  );
                                }).toList(),
                              ),
                            ),
                          );
                        },
                      ),
                    )
                  : const SizedBox.shrink(),
            ),
          )
        ],
      ],
    );
  }

  // 🧩 Credit Table Builder
  Widget _buildCreditList(
      List<DataModel> data, Function(void Function()) setState) {
    return Column(
      children: [
        for (int i = 0; i < data.length; i++) ...[
          InkWell(
            onTap: () =>
                setState(() => expandedIndex = expandedIndex == i ? null : i),
            child: selectioncontainer(
                context,
                data[i].packagename,
                Icons.credit_score_rounded,
                expandedIndex == i
                    ? Icons.keyboard_arrow_up
                    : Icons.keyboard_arrow_down,
                const Color(0xFFFCA7A7).withOpacity(0.4),
                null),
          ),
          const SizedBox(
            height: 6,
          ),
          Padding(
            padding: const EdgeInsets.only(left: 8, right: 8, top: 6),
            child: SizedBox(
              height: expandedIndex == i ? null : 0,
              child: expandedIndex == i
                  ? ClipRect(
                      child: LayoutBuilder(
                        builder: (context, constraints) {
                          return SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: ConstrainedBox(
                              constraints: BoxConstraints(
                                  minWidth: constraints.maxWidth),
                              child: DataTable(
                                horizontalMargin: 8, // default is 24
                                columnSpacing: 12,
                                headingRowHeight: 16,
                                dataRowMinHeight: 30,
                                dataRowMaxHeight: 40,
                                headingRowColor: MaterialStateProperty.all(
                                    Colors.grey.shade100),
                                border: TableBorder.all(
                                  color: Colors.grey.shade300,
                                  width: 1,
                                ),
                                columns: const [
                                  DataColumn(
                                    label: SizedBox(
                                      width: colInvDept,
                                      child: Align(
                                        alignment: Alignment.centerLeft,
                                        child: Text('Inv / Dept',
                                            style: headingStyle),
                                      ),
                                    ),
                                  ),
                                  DataColumn(
                                    numeric: true,
                                    label: SizedBox(
                                      width: colRate,
                                      child: Align(
                                        alignment: Alignment.centerRight,
                                        child:
                                            Text('Rate', style: headingStyle),
                                      ),
                                    ),
                                  ),
                                  DataColumn(
                                    label: Padding(
                                      padding: EdgeInsets.only(left: 10),
                                      child: SizedBox(
                                        width: colFromDate,
                                        child: Align(
                                          alignment: Alignment.center,
                                          child: Text('From Date',
                                              style: headingStyle),
                                        ),
                                      ),
                                    ),
                                  ),
                                  DataColumn(
                                    label: Padding(
                                      padding: EdgeInsets.only(left: 10),
                                      child: SizedBox(
                                        width: colToDate,
                                        child: Align(
                                          alignment: Alignment.center,
                                          child: Text('To Date',
                                              style: headingStyle),
                                        ),
                                      ),
                                    ),
                                  ),
                                  DataColumn(
                                    label: SizedBox(
                                      width: colBalanceNo,
                                      child: Align(
                                        alignment: Alignment.center,
                                        child: Text('Balance No',
                                            style: headingStyle),
                                      ),
                                    ),
                                  ),
                                ],
                                rows: data[i].creditarray.map((credit) {
                                  return DataRow(
                                    cells: [
                                      DataCell(
                                        SizedBox(
                                          width: colInvDept,
                                          child: SingleChildScrollView(
                                            scrollDirection: Axis.horizontal,
                                            physics:
                                                const BouncingScrollPhysics(),
                                            child: Text(
                                              credit.departmentname.isEmpty
                                                  ? '-'
                                                  : credit.departmentname,
                                              style: const TextStyle(
                                                fontSize: 10.5,
                                                color: Colors.black,
                                                fontWeight: FontWeight.bold,
                                              ),
                                              softWrap: false, // IMPORTANT
                                            ),
                                          ),
                                        ),
                                      ),
                                      DataCell(SizedBox(
                                        width: colRate,
                                        child: Text(
                                          '₹ ${credit.balancecreditamount.round()}',
                                          textAlign: TextAlign.right,
                                          style: const TextStyle(
                                              color: Color.fromARGB(
                                                  255, 7, 107, 10),
                                              fontWeight: FontWeight.bold,
                                              fontSize: 13),
                                        ),
                                      )),
                                      DataCell(Padding(
                                        padding:
                                            const EdgeInsets.only(left: 10),
                                        child: SizedBox(
                                          width: colFromDate,
                                          child: Text(
                                              textAlign: TextAlign.center,
                                              formatDateToDDMMYYYY(
                                                  credit.fromdate),
                                              style: dataCellStyle),
                                        ),
                                      )),
                                      DataCell(Padding(
                                        padding:
                                            const EdgeInsets.only(left: 10),
                                        child: SizedBox(
                                          width: colToDate,
                                          child: Text(
                                              textAlign: TextAlign.center,
                                              formatDateToDDMMYYYY(
                                                  credit.todate),
                                              style: dataCellStyle),
                                        ),
                                      )),
                                      DataCell(SizedBox(
                                        width: colBalanceNo,
                                        child: Text(
                                          credit.balancenumber.toString(),
                                          textAlign: TextAlign.right,
                                          style: const TextStyle(
                                              color: Colors.black,
                                              fontWeight: FontWeight.bold,
                                              fontSize: 13),
                                        ),
                                      )),
                                    ],
                                  );
                                }).toList(),
                              ),
                            ),
                          );
                        },
                      ),
                    )
                  : const SizedBox.shrink(),
            ),
          )
        ],
      ],
    );
  }

  // 🧱 Main Bottom Sheet
  CustomBottomSheet.show(
    context: context,
    backgroundColor: Colors.white,
    headerText: headerTitle,
    headerIcon: headerIcon,
    onClose: () {
      Navigator.pop(context);
    },
    builder: (context, scrollController) {
      return StatefulBuilder(
        builder: (context, setState) {
          return Column(
            children: [
              const SizedBox(
                height: 5,
              ),
              TabBarWidget(
                tabHeight: 35,
                tabController: _tabController,
                onTap: (tabIndex) {
                  setState(() {
                    selectedTabIndex = tabIndex;
                    expandedIndex = null;
                  });
                },
                tabs: const [
                  Tab(
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.copyright, size: 20),
                        SizedBox(width: 8),
                        Text(
                          "Concession",
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 13),
                        ),
                      ],
                    ),
                  ),
                  Tab(
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.credit_score_rounded, size: 18),
                        SizedBox(width: 8),
                        Text(
                          "Credit",
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 13),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Expanded(
                child: SingleChildScrollView(
                  controller: scrollController,
                  child: selectedTabIndex == 0
                      ? _buildConcessionList(concessionData, setState)
                      : _buildCreditList(creditData, setState),
                ),
              ),
            ],
          );
        },
      );
    },
  );
}
