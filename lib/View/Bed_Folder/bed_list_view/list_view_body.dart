import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/Nodata_image_showing_widget.dart';
import 'package:homes/Global_Widgets/Scroll_Arrows.dart';
import 'package:homes/Models/BedScreen_Models/BedScreen_Model.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:homes/View/Bed_Folder/Bed_Screen_helper_Methods.dart';
import 'package:homes/constants/assets_image_constants.dart';
import 'package:provider/provider.dart';

// ── MAP: selectedSearchOption  →  column label ────────────────────────────────
//
// This is the single source of truth that connects the search-option string
// (from the parent sheet) to the column label used in _ColDef.
// Add / change entries here if either side ever changes.
const Map<String, String> _searchOptionToColumnLabel = {
  'Bed No': 'Bed No',
  'Bed Category': 'Category',
  'Ward': 'Ward',
  'Patient No': 'Patient No',
  'Patient Name': 'Name',
  'Doctor Name': 'Doctor',
  'Admitted Date': 'Admitted Date',
  // options that have NO matching visible column → no cell highlight
  'Place': 'Place',
  'Clinical Unit': '',
  'Father/Husband': '',
  'House Name': 'House Name',
};

class BedViewBody extends StatefulWidget {
  final List<Bed> filteredBeds;
  final String searchQuery;
  final String selectedSearchOption;
  final bool onSubmitPressed;
  final String selectedStatus;

  const BedViewBody({
    super.key,
    required this.filteredBeds,
    required this.searchQuery,
    this.selectedSearchOption = '',
    required this.onSubmitPressed,
    required this.selectedStatus,
  });

  @override
  State<BedViewBody> createState() => _BedViewBodyState();
}

class _BedViewBodyState extends State<BedViewBody> {
  late ScrollController _headerController;
  late ScrollController _bodyController;
  late ScrollController _verticalController;
  bool _isSyncing = false;

  static const double headerHeight = 24.0;
  static const double rowHeight = 42.0;

  // ── COLUMN DEFINITIONS ─────────────────────────────────────────────────────
  static const List<_ColDef> _allColumns = [
    _ColDef(label: 'Bed No', width: 60, align: Alignment.centerRight),
    _ColDef(label: 'Category', width: 180, align: Alignment.centerLeft),
    _ColDef(label: 'Ward', width: 160, align: Alignment.centerLeft),
    _ColDef(label: 'Patient No', width: 75, align: Alignment.centerRight),
    _ColDef(label: 'Name', width: 150, align: Alignment.centerLeft),
    _ColDef(label: 'House Name', width: 150, align: Alignment.centerLeft),
    _ColDef(label: 'Age', width: 100, align: Alignment.center),
    _ColDef(label: 'Status', width: 85, align: Alignment.centerLeft),
    _ColDef(label: 'Days', width: 60, align: Alignment.centerRight),
    _ColDef(label: 'Admitted Date', width: 150, align: Alignment.center),
    _ColDef(label: 'Doctor', width: 170, align: Alignment.centerLeft),
  ];

  static const List<_ColDef> _vStatusColumns = [
    _ColDef(label: 'Bed No', width: 70, align: Alignment.centerRight),
    _ColDef(label: 'Category', width: 250, align: Alignment.centerLeft),
    _ColDef(label: 'Ward', width: 200, align: Alignment.centerLeft),
    _ColDef(label: 'Status', width: 105, align: Alignment.centerLeft),
  ];

  List<_ColDef> get _columns {
    if (widget.selectedStatus == 'V') {
      return _vStatusColumns;
    }

    return _allColumns;
  }

  // static double get _totalWidth => _columns.fold(0, (s, c) => s + c.width);
  double get _totalWidth => _columns.fold(0, (s, c) => s + c.width);
  // ── HIGHLIGHT HELPERS ──────────────────────────────────────────────────────

  /// The Bed field value that corresponds to the active search option.
  String _fieldValue(Bed bed) {
    switch (widget.selectedSearchOption) {
      case 'Ward':
        return bed.wardname ?? '';
      case 'Bed No':
        return bed.bedno ?? '';
      case 'Patient Name':
        return bed.patientname ?? '';
      case 'Place':
        return bed.street ?? '';
      case 'Doctor Name':
        return bed.doctorname ?? '';
      case 'Clinical Unit':
        return bed.clinicalunit ?? '';
      case 'Bed Category':
        return bed.bedcategoryname ?? '';
      case 'Patient No':
        return bed.patientno?.toString() ?? '';
      case 'Father/Husband':
        return bed.fatherorhusband ?? '';
      case 'House Name':
        return bed.housename ?? '';
      case 'Admitted Date':
        return bed.admitteddate ?? '';
      default:
        return '';
    }
  }

  bool _isExactMatch(Bed bed) {
    final q = widget.searchQuery.trim();
    if (q.isEmpty) return false;
    return _fieldValue(bed).toLowerCase() == q.toLowerCase();
  }

  bool _isStartsWithMatch(Bed bed) {
    final q = widget.searchQuery.trim();
    if (q.isEmpty) return false;
    return _fieldValue(bed).toLowerCase().startsWith(q.toLowerCase());
  }

  bool _isContainsMatch(Bed bed) {
    final q = widget.searchQuery.trim().toLowerCase();
    if (q.isEmpty) return false;

    return _fieldValue(bed).toLowerCase().contains(q);
  }

  // ── SCROLL SYNC ────────────────────────────────────────────────────────────
  @override
  void initState() {
    super.initState();
    _headerController = ScrollController();
    _bodyController = ScrollController();
    _verticalController = ScrollController();

    _bodyController.addListener(() {
      if (_isSyncing) return;
      if (_headerController.hasClients) {
        _isSyncing = true;
        _headerController.jumpTo(_bodyController.offset);
        _isSyncing = false;
      }
    });

    _headerController.addListener(() {
      if (_isSyncing) return;
      if (_bodyController.hasClients) {
        _isSyncing = true;
        _bodyController.jumpTo(_headerController.offset);
        _isSyncing = false;
      }
    });
  }

  @override
  void dispose() {
    _headerController.dispose();
    _bodyController.dispose();
    _verticalController.dispose();
    super.dispose();
  }

  // ── BUILD ──────────────────────────────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    if (widget.filteredBeds.isEmpty) {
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

    // The column label that should receive cell-level highlighting.
    // Empty string means no column gets highlighted (option not in the map).
    final String highlightColumnLabel =
        _searchOptionToColumnLabel[widget.selectedSearchOption] ?? '';

    return Padding(
      padding: const EdgeInsets.all(3),
      child: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade400, width: 1),
            ),
            child: Column(
              children: [
                // FIXED HEADER
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  controller: _headerController,
                  physics: const ClampingScrollPhysics(),
                  child: SizedBox(
                    width: _totalWidth,
                    child: Row(
                      children:
                          _columns.map((col) => _HeaderCell(col: col)).toList(),
                    ),
                  ),
                ),

                Container(height: 1, color: Colors.grey.shade400),

                // SCROLLABLE BODY
                Expanded(
                  child: Scrollbar(
                    controller: _verticalController,
                    thumbVisibility: true,
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      controller: _bodyController,
                      physics: const ClampingScrollPhysics(),
                      child: SizedBox(
                        width: _totalWidth,
                        child: ListView.builder(
                          controller: _verticalController,
                          itemCount: widget.filteredBeds.length,
                          itemExtent: rowHeight,
                          itemBuilder: (context, index) {
                            final bed = widget.filteredBeds[index];
                            return _TableRow(
                              bed: bed,
                              columns: _columns,
                              rowHeight: rowHeight,
                              isExactMatch: _isExactMatch(bed),
                              isStartsWithMatch: _isStartsWithMatch(bed),
                              isContainsMatch: _isContainsMatch(bed),
                              highlightColumnLabel: highlightColumnLabel,
                              searchQuery: widget.searchQuery,
                            );
                          },
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          Positioned(
            left: 4,
            top: 40,
            bottom: 40,
            child: Center(
              child: ScrollArrow(
                scrollController: _bodyController,
                isLeft: true,
                backgroundColor:
                    Provider.of<ColorNotifier>(context).selectedColor,
                size: 28,
              ),
            ),
          ),

          // Right Arrow
          Positioned(
            right: 4,
            top: 40,
            bottom: 40,
            child: Center(
              child: ScrollArrow(
                scrollController: _bodyController,
                backgroundColor:
                    Provider.of<ColorNotifier>(context).selectedColor,
                size: 28,
                isLeft: false,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── COLUMN DEFINITION ─────────────────────────────────────────────────────────

class _ColDef {
  final String label;
  final double width;
  final Alignment align;

  const _ColDef({
    required this.label,
    required this.width,
    required this.align,
  });
}

// ── HEADER CELL ───────────────────────────────────────────────────────────────

class _HeaderCell extends StatelessWidget {
  final _ColDef col;
  const _HeaderCell({required this.col});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: col.width,
      height: _BedViewBodyState.headerHeight,
      alignment: col.align,
      padding: const EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        color: const Color(0xFFEEF0F3),
        border: Border(right: BorderSide(color: Colors.grey.shade300)),
      ),
      child: Text(
        col.label,
        overflow: TextOverflow.ellipsis,
        style: const TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w500,
          color: Color(0xFF555E6B),
          letterSpacing: 0.2,
        ),
      ),
    );
  }
}

// ── TABLE ROW ─────────────────────────────────────────────────────────────────

class _TableRow extends StatelessWidget {
  final Bed bed;
  final List<_ColDef> columns;
  final double rowHeight;
  final bool isExactMatch;
  final bool isStartsWithMatch;
  final String highlightColumnLabel;
  final String searchQuery;
  final bool isContainsMatch;

  const _TableRow({
    required this.bed,
    required this.columns,
    required this.rowHeight,
    required this.isExactMatch,
    required this.isStartsWithMatch,
    required this.highlightColumnLabel,
    required this.searchQuery,
    required this.isContainsMatch,
  });

  @override
  Widget build(BuildContext context) {
    String cellValue(Bed bed, String column) {
      switch (column) {
        case 'Bed No':
          return bed.bedno ?? '-';
        case 'Category':
          return bed.bedcategoryname ?? '-';
        case 'Ward':
          return bed.wardname ?? '-';
        case 'Patient No':
          return bed.patientno?.toString() ?? '-';
        case 'Name':
          return bed.patientname ?? '-';
        case 'House Name':
          return bed.housename ?? '-';
        case 'Age':
          return bed.age?.toString() ?? '-';
        case 'Status':
          return getStatusLabel(bed.bedstatus);
        case 'Days':
          return bed.admitteddays ?? '-';
        case 'Admitted Date':
          return bed.admitteddate != null ? bed.admitteddate! : '-';
        case 'Doctor':
          return bed.doctorname ?? '-';
        default:
          return '-';
      }
    }

    return Container(
      height: rowHeight,
      // color: _rowColor,
      color: getStatusColor(bed.bedstatus ?? '')
          .withValues(alpha: bed.bedstatus == 'V' ? 0.25  :  bed.bedstatus == 'R' ? 0.20 : bed.bedstatus == 'O' ? 0.20  : 0.1),
      child: Row(
        children: List.generate(columns.length, (i) {
          final col = columns[i];

          // final bool highlightThisCell = highlightColumnLabel.isNotEmpty &&
          //     col.label == highlightColumnLabel &&
          //     (isStartsWithMatch || isExactMatch);
          
          final bool highlightThisCell = highlightColumnLabel.isNotEmpty &&
              col.label == highlightColumnLabel &&
              (isStartsWithMatch || isExactMatch || isContainsMatch);

          return _BodyCell(
            // text: values[i],
            text: cellValue(bed, col.label),
            col: col,
            height: rowHeight,
            bedStatus: bed.bedstatus ?? '',
            highlightCell: highlightThisCell,
            isExactMatch: isExactMatch,
            searchQuery: searchQuery,
          );
        }),
      ),
    );
  }
}

// ── BODY CELL ─────────────────────────────────────────────────────────────────

class _BodyCell extends StatelessWidget {
  final String text;
  final _ColDef col;
  final double height;
  final String bedStatus;
  final bool highlightCell;
  final bool isExactMatch;
  final String searchQuery;

  const _BodyCell({
    required this.text,
    required this.col,
    required this.height,
    required this.bedStatus,
    required this.highlightCell,
    required this.isExactMatch,
    required this.searchQuery,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: col.width,
      height: height,
      alignment: col.align,
      padding: const EdgeInsets.symmetric(horizontal: 8),
      decoration: const BoxDecoration(
        border: Border(
          right: BorderSide(color: Colors.white),
          bottom: BorderSide(color: Colors.white),
        ),
      ),
      child: Builder(
        builder: (_) {
          final q = searchQuery.trim().toLowerCase();

          Widget buildNormalText(String value) {
            return Text(
              value,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: col.label == 'Status'
                    ? getStatusColor(bedStatus)
                    : Colors.black,
              ),
            );
          }

          if (q.isEmpty || !highlightCell) {
            return SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: buildNormalText(text),
            );
          }

          final value = text;
          final lower = value.toLowerCase();
          final index = lower.indexOf(q);

          if (index == -1) {
            return SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: buildNormalText(value),
            );
          }

          return SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: value.substring(0, index),
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: col.label == 'Status'
                          ? getStatusColor(bedStatus)
                          : Colors.black,
                    ),
                  ),
                  TextSpan(
                    text: value.substring(index, index + q.length),
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      backgroundColor:
                          isExactMatch ? Colors.amber : Colors.yellow,
                      color: Colors.black,
                    ),
                  ),
                  TextSpan(
                    text: value.substring(index + q.length),
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: col.label == 'Status'
                          ? getStatusColor(bedStatus)
                          : Colors.black,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
