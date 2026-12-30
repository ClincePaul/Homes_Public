class Concession {
  final int hopapatient;
  final int hopaconcession;
  final int? hosudepartmentcategory; // New field
  final String? permanentconcession;
  final DateTime fromdate;
  final DateTime todate;
  final String? departmentwise;
  final String? departmentpermanentconcession; // New field
  final DateTime? departmentfromdate; // New field
  final DateTime? departmenttodate; // New field
  final double balanceconcessionamount;
  final double concessionamountprovided;
  final String amountorpercentage; // New field
  final String? concessionprovidednature;
  final double balanceinpatientconcessionamount;
  final double balanceoutpatientconcessionamount;
  final String? admittedstatus;
  final String? color;
  final List<int>? investigationlist; // Changed to List<int>


  Concession({
    required this.hopapatient,
    required this.hopaconcession,
    this.hosudepartmentcategory, // New field
    this.permanentconcession,
    required this.fromdate,
    required this.todate,
    this.departmentwise,
    this.departmentpermanentconcession, // New field
    this.departmentfromdate, // New field
    this.color,
    this.departmenttodate, // New field
    required this.balanceconcessionamount,
    required this.concessionamountprovided,
    required this.amountorpercentage, // New field
    this.concessionprovidednature,
    required this.balanceinpatientconcessionamount,
    required this.balanceoutpatientconcessionamount,
    this.admittedstatus,
    this.investigationlist, // Changed to List<int>
  
  });

  factory Concession.fromJson(Map<String, dynamic> json) {
    return Concession(
      hopapatient: json['hopapatient'],
      hopaconcession: json['hopaconcession'],
      hosudepartmentcategory: json['hosudepartmentcategory'], // New field
      permanentconcession: json['permanentconcession'],
      fromdate: DateTime.parse(json['fromdate']),
      todate: DateTime.parse(json['todate']),
      departmentwise: json['departmentwise'],
      departmentpermanentconcession:
          json['departmentpermanentconcession'], // New field
      departmentfromdate: json['departmentfromdate'] != null
          ? DateTime.parse(json['departmentfromdate'])
          : null, // Handle null date
      departmenttodate: json['departmenttodate'] != null
          ? DateTime.parse(json['departmenttodate'])
          : null, // Handle null date
          color: json['color'],
      balanceconcessionamount:
          (json['balanceconcessionamount'] as num).toDouble(),
      concessionamountprovided:
          (json['concessionamountprovided'] as num).toDouble(),
      amountorpercentage: json['amountorpercentage'], // New field
      concessionprovidednature: json['concessionprovidednature'],
      balanceinpatientconcessionamount:
          (json['balanceinpatientconcessionamount'] as num).toDouble(),
      balanceoutpatientconcessionamount:
          (json['balanceoutpatientconcessionamount'] as num).toDouble(),
      admittedstatus: json['admittedstatus'],
      // Handle null or empty string for investigationlist
      investigationlist: json['investigationlist'] != null &&
              json['investigationlist'].isNotEmpty
          ? (json['investigationlist'] as String)
              .split(', ')
              .map((id) => int.parse(id))
              .toList()
          : [], // Empty list if null or empty string


//           investigationlist: (() {
//   final inv = json['investigationlist'];
//   if (inv == null) return <int>[];
//   if (inv is String && inv.isNotEmpty) {
//     return inv.split(',').map((e) => int.parse(e.trim())).toList();
//   } else if (inv is List) {
//     return inv.map((e) => e is int ? e : int.parse(e.toString())).toList();
//   } else {
//     return <int>[];
//   }
// })(),
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'hopapatient': hopapatient,
      'hopaconcession': hopaconcession,
      'hosudepartmentcategory': hosudepartmentcategory, // New field
      'permanentconcession': permanentconcession,
      'fromdate': fromdate.toIso8601String(),
      'todate': todate.toIso8601String(),
      'departmentwise': departmentwise,
      'color' : color,
      'departmentpermanentconcession':
          departmentpermanentconcession, // New field
      'departmentfromdate': departmentfromdate?.toIso8601String(), // New field
      'departmenttodate': departmenttodate?.toIso8601String(), // New field
      'balanceconcessionamount': balanceconcessionamount,
      'concessionamountprovided': concessionamountprovided,
      'amountorpercentage': amountorpercentage, // New field
      'concessionprovidednature': concessionprovidednature,
      'balanceinpatientconcessionamount': balanceinpatientconcessionamount,
      'balanceoutpatientconcessionamount': balanceoutpatientconcessionamount,
      'admittedstatus': admittedstatus,
      'investigationlist': investigationlist!.isNotEmpty
          ? investigationlist!.join(', ')
          : '', // Empty string if list is empty
    };
  }
}
