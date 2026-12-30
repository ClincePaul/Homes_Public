import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/Nodata_image_showing_widget.dart';
import 'package:homes/Global_Widgets/Scroll_Arrows.dart';
import 'package:homes/Models/BedScreen_Models/BedScreen_Model.dart';
import 'package:homes/View/Bed_Folder/Bed_Screen_helper_Methods.dart';
import 'package:homes/constants/assets_image_constants.dart';

class GroupView extends StatefulWidget {
  final List<Bed> filteredBeds;
  final String selectedSearchOption;
  final String selectedStatus;
  final Function(String selectedValue) onSelected;

  const GroupView({
    super.key,
    required this.filteredBeds,
    required this.selectedSearchOption,
    required this.selectedStatus,
    required this.onSelected,
  });

  @override
  State<GroupView> createState() => _GroupViewState();
}

class _GroupViewState extends State<GroupView> {
  final List<String> allowedGroups = [
    'Bed No',
    'Patient No',
    'Ward',
    'Patient Name',
    'Place',
    'Doctor Name',
    'Clinical Unit',
    'Bed Category',
    'Father/Husband',
    'House Name',
    'Admitted Date',
  ];

  static const List<_ColDef> _columns = [
    _ColDef('Bed No', 65, Alignment.centerRight),
    _ColDef('Category', 160, Alignment.centerLeft),
    _ColDef('Ward', 140, Alignment.centerLeft),
    _ColDef('Patient No', 80, Alignment.centerRight),
    _ColDef('Name', 160, Alignment.centerLeft),
    _ColDef('House Name', 160, Alignment.centerLeft),
    _ColDef('Age', 90, Alignment.center),
    _ColDef('Status', 90, Alignment.centerLeft),
    _ColDef('Days', 70, Alignment.centerRight),
    _ColDef('Admitted Date', 110, Alignment.center),
    _ColDef('Doctor', 180, Alignment.centerLeft),
  ];

  String _normalize(String? value) {
    return value?.replaceAll(RegExp(r'\s+'), ' ').trim().toLowerCase() ?? '';
  }

  String _getKey(Bed b) {
    debugPrint("Selected Option = ${widget.selectedSearchOption}");
    switch (widget.selectedSearchOption) {
       case 'Patient No':
      return b.patientno?.toString() ?? 'Unknown Patient';
      case 'Bed No':
  return _normalize(b.bedno).isEmpty
      ? 'Unknown Bed'
      : _normalize(b.bedno);

      case 'Ward':
        return _normalize(b.wardname).isEmpty
            ? 'Unknown Ward'
            : _normalize(b.wardname);
      case 'Patient Name':
        return _normalize(b.patientname).isEmpty
            ? 'Unknown Patient'
            : _normalize(b.patientname);
      case 'Place':
        return b.street ?? 'Unknown Place';
      case 'Doctor Name':
        return _normalize(b.doctorname).isEmpty
            ? 'Unknown Doctor'
            : _normalize(b.doctorname);
      case 'Clinical Unit':
        return b.clinicalunit ?? 'Unknown Unit';
      case 'Bed Category':
        return b.bedcategoryname ?? 'Unknown Category';
      case 'Father/Husband':
        return b.fatherorhusband ?? 'Unknown';
      case 'House Name':
        return _normalize(b.housename).isEmpty
            ? 'Unknown House'
            : _normalize(b.housename);
      case 'Admitted Date':
        return b.admitteddate ?? 'Unknown Date';
      default:
        return '';
    }
  }

  Map<String, List<Bed>> _groupBeds() {
    final Map<String, List<Bed>> map = {};

    for (final b in widget.filteredBeds) {
      final key = _getKey(b);
      if (key.isEmpty) continue;
      map.putIfAbsent(key, () => []).add(b);
    }
    return map;
  }

  final ScrollController _tableController = ScrollController();

  @override
  void dispose() {
    _tableController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!allowedGroups.contains(widget.selectedSearchOption)) {
      return Center(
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
      );
    }

    final grouped = _groupBeds();

    if (grouped.isEmpty) {
      return Center(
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
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(5),
      itemCount: grouped.length,
      itemBuilder: (context, index) {
        final key = grouped.keys.elementAt(index);
        final beds = grouped[key]!;

        final headerColor = widget.selectedStatus == 'ALL'
            ? Colors.black54
            : getStatusColor(beds.first.bedstatus ?? '');

        return Container(
          margin: const EdgeInsets.only(bottom: 8),
          decoration: BoxDecoration(
              border: Border.all(color: Colors.blueGrey.shade200),
              borderRadius: BorderRadius.circular(0),
              color: headerColor.withOpacity(0.12)),
          child: ExpansionTile(
            tilePadding: const EdgeInsets.symmetric(horizontal: 4),
            title: Row(
              children: [
                Text(
                  key.toUpperCase(),
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                    color: widget.selectedStatus == 'ALL'
                        ? Colors.black
                        : headerColor,
                  ),
                ),
                const Spacer(),
                Text(
                  " [${beds.length}]",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                    color: widget.selectedStatus == 'ALL'
                        ? Colors.black
                        : headerColor,
                  ),
                ),
              ],
            ),



           children: [
  LayoutBuilder(
    builder: (context, constraints) {
      const rowHeight = 42.0;
      const headerHeight = 25.0;

      final contentHeight =
          headerHeight + (beds.length * rowHeight);

      final finalHeight = contentHeight.clamp(0.0, 250.0);

      return SizedBox(
        height: finalHeight,
        child: Stack(
          children: [
            SingleChildScrollView(
              controller: _tableController,
              scrollDirection: Axis.horizontal,
              child: SizedBox(
                width: _columns.fold<double>(0.0, (s, c) => s + c.width),
                child: Column(
                  children: [
                    // ================= HEADER =================
                    Row(
                      children: _columns.map((c) {
                        return Container(
                          padding: const EdgeInsets.only(left: 4,right: 4),
                          width: c.width,
                          height: headerHeight,
                          alignment: c.align,
                          decoration: BoxDecoration(
                            color: Colors.grey.shade100,
                            border: Border.all(color: Colors.grey.shade400),
                          ),
                          child: Text(
                            c.label,
                            style: const TextStyle(
                              fontSize: 10.5,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        );
                      }).toList(),
                    ),

                    // ================= BODY =================
                    Expanded(
                      child: ListView.builder(
                        itemCount: beds.length,
                        itemExtent: rowHeight,
                        physics: const ClampingScrollPhysics(),
                        itemBuilder: (context, index) {
                          final bed = beds[index];

                          final values = [
                            bed.bedno ?? '-',
                            bed.bedcategoryname ?? '-',
                            bed.wardname ?? '-',
                            bed.patientno?.toString() ?? '-',
                            bed.patientname ?? '-',
                            bed.housename ?? '-',
                            bed.age?.toString() ?? '-',
                            getStatusLabel(bed.bedstatus ?? ''),
                            bed.admitteddays ?? '-',
                            bed.admitteddate ?? '-',
                            bed.doctorname ?? '-',
                          ];

                          return Row(
                            children: List.generate(_columns.length, (i) {
                              final col = _columns[i];

                              return Container(
                                padding: const EdgeInsets.only(left: 4,right: 4),
                                width: col.width,
                                height: rowHeight,
                                alignment: col.align,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  border: Border(
                                    right: BorderSide(color: Colors.grey.shade300),
                                    bottom: BorderSide(color: Colors.grey.shade300),
                                  ),
                                ),
                                child: SingleChildScrollView(
                                  scrollDirection: Axis.horizontal,
                                  child: Text(
                                    values[i],
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                      color: col.label == 'Status'
                                          ? getStatusColor(bed.bedstatus ?? '')
                                          : Colors.black,
                                    ),
                                  ),
                                ),
                              );
                            }),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // ================= ARROWS =================
            Positioned(
              left: 2,
              top: 0,
              bottom: 35,
              child: Center(
                child: ScrollArrow(
                  scrollController: _tableController,
                  isLeft: true,
                  backgroundColor: headerColor,
                  size: 24,
                ),
              ),
            ),
            Positioned(
              right: 2,
              top: 0,
              bottom: 35,
              child: Center(
                child: ScrollArrow(
                  scrollController: _tableController,
                  isLeft: false,
                  backgroundColor: headerColor,
                  size: 24,
                ),
              ),
            ),
          ],
        ),
      );
    },
  ),
]

          
//             children: [
//               /// ✅ SINGLE SCROLL FOR HEADER + BODY
//               Stack(
//                 children: [
//                   SingleChildScrollView(
//                     controller: _tableController,
//                     scrollDirection: Axis.horizontal,
//                     child: Column(
//                       children: [
//                         /// HEADER ROW
//                         Row(
//                           children: _columns.map((c) {
//                             return Container(
//                               width: c.width,
//                               padding: const EdgeInsets.all(3),
//                               alignment: c.align,
//                               decoration: BoxDecoration(
//                                 color: Colors.grey.shade100,
//                                 border: Border.all(color: Colors.grey.shade400),
//                               ),
//                               child: Text(
//                                 c.label,
//                                 style: const TextStyle(
//                                   fontSize: 10.5,
//                                   fontWeight: FontWeight.w500,
//                                 ),
//                               ),
//                             );
//                           }).toList(),
//                         ),

//                         /// BODY ROWS
//                         // ...beds.map((bed) {
//                         //   final values = [
//                         //     bed.bedno ?? '-',
//                         //     bed.bedcategoryname ?? '-',
//                         //     bed.wardname ?? '-',
//                         //     bed.patientno?.toString() ?? '-',
//                         //     bed.patientname ?? '-',
//                         //     bed.housename ?? '-',
//                         //     bed.age?.toString() ?? '-',
//                         //     getStatusLabel(
//                         //       bed.bedstatus ?? '',
//                         //     ),
//                         //     bed.admitteddays ?? '-',
//                         //     bed.admitteddate ?? '-',
//                         //     bed.doctorname ?? '-',
//                         //   ];

//                         //   return Row(
//                         //     children: List.generate(_columns.length, (i) {
//                         //       final col = _columns[i];

//                         //       return Container(
//                         //         width: col.width,
//                         //         padding: const EdgeInsets.all(6),
//                         //         alignment: col.align,
//                         //         decoration: BoxDecoration(
//                         //           color: Colors.white,
//                         //           border:
//                         //               Border.all(color: Colors.grey.shade300),
//                         //         ),
//                         //         child: SingleChildScrollView(
//                         //           scrollDirection: Axis.horizontal,
//                         //           child: Text(
//                         //             values[i],
//                         //             style: TextStyle(
//                         //               fontSize: 12,
//                         //               fontWeight: FontWeight.bold,
//                         //               color: col.label == 'Status'
//                         //                   ? getStatusColor(bed.bedstatus ?? '')
//                         //                   : Colors.black,
//                         //             ),
//                         //           ),
//                         //         ),
//                         //       );
//                         //     }),
//                         //   );
//                         // }).toList(),
                     

//                      SizedBox(
//   height: 400, // adjust or use MediaQuery
//   child: ListView.builder(
//     itemCount: beds.length,
//     itemBuilder: (context, index) {
//       final bed = beds[index];

//       final values = [
//         bed.bedno ?? '-',
//         bed.bedcategoryname ?? '-',
//         bed.wardname ?? '-',
//         bed.patientno?.toString() ?? '-',
//         bed.patientname ?? '-',
//         bed.housename ?? '-',
//         bed.age?.toString() ?? '-',
//         getStatusLabel(bed.bedstatus ?? ''),
//         bed.admitteddays ?? '-',
//         bed.admitteddate ?? '-',
//         bed.doctorname ?? '-',
//       ];

//       return Container(
//         decoration: BoxDecoration(
//           color: Colors.white,
//           border: Border(
//             bottom: BorderSide(color: Colors.grey.shade300),
//           ),
//         ),
//         child: Row(
//           children: List.generate(_columns.length, (i) {
//             final col = _columns[i];

//             return Container(
//               width: col.width,
//               padding: const EdgeInsets.all(6),
//               alignment: col.align,
//               decoration: BoxDecoration(
//                 border: Border(
//                   right: BorderSide(color: Colors.grey.shade300),
//                 ),
//               ),
//               child: SingleChildScrollView(
//                 scrollDirection: Axis.horizontal,
//                 child: Text(
//                   values[i],
//                   style: TextStyle(
//                     fontSize: 12,
//                     fontWeight: FontWeight.bold,
//                     color: col.label == 'Status'
//                         ? getStatusColor(bed.bedstatus ?? '')
//                         : Colors.black,
//                   ),
//                 ),
//               ),
//             );
//           }),
//         ),
//       );
//     },
//   ),
// )
                     
                     
//                       ],
//                     ),
//                   ),
//                   Positioned(
//                     left: 2,
//                     top: 0,
//                     bottom: 35,
//                     child: Center(
//                       child: ScrollArrow(
//                         scrollController: _tableController,
//                         isLeft: true,
//                         backgroundColor: headerColor,
//                         size: 24,
//                       ),
//                     ),
//                   ),
//                   Positioned(
//                     right: 2,
//                     top: 0,
//                     bottom: 35,
//                     child: Center(
//                       child: ScrollArrow(
//                         scrollController: _tableController,
//                         isLeft: false,
//                         backgroundColor: headerColor,
//                         size: 24,
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ],
         
         
          ),
        );
      },
    );
  }
}

class _ColDef {
  final String label;
  final double width;
  final Alignment align;

  const _ColDef(this.label, this.width, this.align);
}
