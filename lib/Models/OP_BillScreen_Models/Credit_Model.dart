//you called me 
class Credit {
  final int code;
  final int hopapatient;
  final int hopacredit;
  final int hosudepartment;
  final String creditid;
  final String credittype;
  final String packagedivision;
  final String permanentcredit;
  final DateTime fromdate;
  final DateTime todate;
  final double balancecreditamount;
  final int creditutilised;
  final String creditexceedingstatus;
  final int balanceadditionalcreditceiling;
    final String? color;
  final int additionalcreditutilised;
  final List<int>? investigationlist; // Changed to List<int>
  final String departmentwise;
  final String departmentpackagedivision;
  final String? restrictiononumber;
  final int? balancenumber;

  Credit({
    required this.code,
    required this.hopapatient,
    required this.hopacredit,
    required this.creditid,
    required this.credittype,
    required this.hosudepartment,
    required this.packagedivision,
    required this.permanentcredit,
    this.color,
    required this.fromdate,
    required this.todate,
    required this.balancecreditamount,
    required this.creditutilised,
    required this.creditexceedingstatus,
    required this.balanceadditionalcreditceiling,
    required this.additionalcreditutilised,
    this.investigationlist, // Changed to List<int>
    required this.departmentwise,
    required this.departmentpackagedivision,
    this.restrictiononumber,
    this.balancenumber,

  });

  factory Credit.fromJson(Map<String, dynamic> json) {
    return Credit(
      code: json['code'],
      hopapatient: json['hopapatient'],
      hopacredit: json['hopacredit'],
      hosudepartment : json['hosudepartment'],
      creditid: json['creditid'],
      credittype: json['credittype'],
      packagedivision: json['packagedivision'],
      departmentwise : json['departmentwise'] ?? 'N',
      permanentcredit: json['permanentcredit'],
      fromdate: DateTime.parse(json['fromdate']),
      color: json['color'],
      todate: DateTime.parse(json['todate']),
      balancecreditamount: (json['balancecreditamount'] as num).toDouble(),
      creditutilised: json['creditutilised'],
      creditexceedingstatus: json['creditexceedingstatus'],
      balanceadditionalcreditceiling: json['balanceadditionalcreditceiling'],
      departmentpackagedivision: json['departmentpackagedivision'],
      additionalcreditutilised: json['additionalcreditutilised'],
      restrictiononumber: json['restrictiononumber'] ?? 'N',
      balancenumber: json['balancenumber'],
       investigationlist: json['investigationlist'] != null &&
              json['investigationlist'].isNotEmpty
          ? (json['investigationlist'] as String)
              .split(', ')
              .map((id) => int.parse(id))
              .toList()
          : [], 

    );
  }

  Map<String, dynamic> toJson() {
    return {
      'code': code,
      'hopapatient': hopapatient,
      'hopacredit': hopacredit,
      'creditid': creditid,
      'credittype': credittype,
      'color' : color,
      'hosudepartment': hosudepartment,
      'packagedivision': packagedivision,
      'departmentwise' : departmentwise,
      'permanentcredit': permanentcredit,
      'fromdate': fromdate.toIso8601String(),
      'todate': todate.toIso8601String(),
      'balancecreditamount': balancecreditamount,
      'creditutilised': creditutilised,
      'creditexceedingstatus': creditexceedingstatus,
      'balanceadditionalcreditceiling': balanceadditionalcreditceiling,
      'additionalcreditutilised': additionalcreditutilised,
      'departmentpackagedivision':departmentpackagedivision,
       'investigationlist': investigationlist!.isNotEmpty
          ? investigationlist!.join(', ')
          : '',
          'restrictiononumber':restrictiononumber,
          'balancenumber':balancenumber
      
    };
  }
}
