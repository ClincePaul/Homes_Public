class BillCardModel {
  final String? accountDate;
  final double? amount;
  final String? billDate;
  final String? billNo;
  final String? billRefNo;
  final String? cashOrCredit;
  final DateTime? entryDateTime;
  final String? entryPerson;
  final String? type;
  final int code;
  final int? hosufinancialyear;
  final int? hosuhospital;
  final int? hopapatient;
  final int? hoenspecimencollection;
  final int? hopacredit;
  final int? hopaconcession;
  final String? departmentwiseconcession;
  final String? departmentwisecredit;
  final int? hopacorequisition;
  final double? refundamount;
  final String? cancelstatus;
  final List<ItemDetail>? itemDetails; // Added itemDetails property
  final double? concessionamount;
  final double? creditamouunt;
  final double? cardamount;
  final double? upiamount;
  final double? netbankingamount;
  final double? cashamount;
  final double? totalamount;
  final int? hopadoctor;

  BillCardModel(
      {this.accountDate,
      this.amount,
      this.billDate,
      this.billNo,
      this.billRefNo,
      this.cashOrCredit,
      this.entryDateTime,
      this.entryPerson,
      this.type,
      this.itemDetails,
      this.hosufinancialyear,
      this.hosuhospital,
      this.hopapatient,
      this.hoenspecimencollection,
      this.hopacredit,
      this.hopaconcession,
      this.departmentwiseconcession,
      this.departmentwisecredit,
      this.hopacorequisition,
      this.refundamount,
      this.cancelstatus,
      this.concessionamount,
      this.creditamouunt,
      this.cardamount,
      this.upiamount,
      this.netbankingamount,
      this.cashamount,
      this.totalamount,
      // this.Billdeletestatus,
      required this.code, // Added itemDetails parameter,
      this.hopadoctor,

      });

  factory BillCardModel.fromJson(Map<String, dynamic> json) {
    return BillCardModel(
      accountDate: json['accountdate'] as String?,
      amount: (json['amount'] as num?)?.toDouble(),
      refundamount: (json['refundamount'] as num?)?.toDouble(),
      concessionamount: (json['concessionamount'] as num?)?.toDouble(),
      creditamouunt: (json['creditamouunt'] as num?)?.toDouble(),
      cardamount: (json['cardamount'] as num?)?.toDouble(),
      upiamount: (json['upiamount'] as num?)?.toDouble(),
      netbankingamount: (json['netbankingamount'] as num?)?.toDouble(),
      cashamount: (json['cashamount'] as num?)?.toDouble(),
      totalamount: (json['totalamount'] as num?)?.toDouble(),
      billDate: json['billdate'] as String?,
      billNo: json['billno']?.toString(),
      billRefNo: json['billreferenceno'] as String?,
      cashOrCredit: json['creditduecash'] as String?,
      entryDateTime: json['entrydate'] != null
          ? DateTime.tryParse(json['entrydate'])
          : null,
      entryPerson: json['entryperson'] as String?,
      departmentwiseconcession: json['departmentwiseconcession'] as String?,
      cancelstatus: json['cancelstatus'] as String?,
      departmentwisecredit: json['departmentwisecredit'] as String?,
      hosufinancialyear: json['hosufinancialyear'] as int?,
      hosuhospital: json['hosuhospital'] as int?,
      hopapatient: json['hopapatient'] as int?,
      hopacredit: json['hopacredit'] as int?,
      hopacorequisition: json['hopacorequisition'] as int?,
      hopaconcession: json['hopaconcession'] as int?,
      hopadoctor: json['hopadoctor'] as int?,
      hoenspecimencollection: json['hoenspecimencollection'] as int?,
      type: json['billtype'] as String?,
      itemDetails: (json['itemdetails'] as List<dynamic>?)
          ?.map((item) => ItemDetail.fromJson(item as Map<String, dynamic>))
          .toList(),
      code: json['code'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'accountdate': accountDate,
      'amount': amount,
      'billdate': billDate,
      'billno': billNo,
      'billreferenceno': billRefNo,
      'creditduecash': cashOrCredit,
      'entrydate': entryDateTime?.toIso8601String(),
      'entryperson': entryPerson,
      'hosufinancialyear': hosufinancialyear,
      'hosuhospital': hosuhospital,
      'hoenspecimencollection': hoenspecimencollection,
      'hopacredit': hopacredit,
      'hopaconcession': hopaconcession,
      'hopapatient': hopapatient,
      'billtype': type,
      'departmentwiseconcession': departmentwiseconcession,
      'departmentwisecredit': departmentwisecredit,
      'refundamount': refundamount,
      'hopacorequisition': hopacorequisition,
      'cancelstatus': cancelstatus,
      'concessionamount': concessionamount,
      'cardamount': cardamount,
      'creditamouunt': creditamouunt,
      'upiamount': upiamount,
      'netbankingamount': netbankingamount,
      'cashamount': cashamount,
      'totalamount': totalamount,
      'itemdetails': itemDetails?.map((item) => item.toJson()).toList(),
    };
  }
}

class ItemDetail {
  final int? itemCode;
  final String? itemName;
  final int? hosuDepartment;
  final String? departmentName;
  final int? hosuSubDepartment;
  final String? subDepartmentName;
  final int? noOfInvestigation;
  final double? investigationRate;

  ItemDetail({
    this.itemCode,
    this.itemName,
    this.hosuDepartment,
    this.departmentName,
    this.hosuSubDepartment,
    this.subDepartmentName,
    this.noOfInvestigation,
    this.investigationRate,
  });

  factory ItemDetail.fromJson(Map<String, dynamic> json) {
    return ItemDetail(
      itemCode: json['itemcode'] as int?,
      itemName: json['itemname'] as String?,
      hosuDepartment: json['hosudepartment'] as int?,
      departmentName: json['departmentname'] as String?,
      hosuSubDepartment: json['hosusubdepartment'] as int?,
      subDepartmentName: json['subdepartmentname'] as String?,
      noOfInvestigation: json['noofinvestigation'] as int?,
      investigationRate: (json['investigationrate'] as num?)?.toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'itemcode': itemCode,
      'itemname': itemName,
      'hosudepartment': hosuDepartment,
      'departmentname': departmentName,
      'hosusubdepartment': hosuSubDepartment,
      'subdepartmentname': subDepartmentName,
      'noofinvestigation': noOfInvestigation,
      'investigationrate': investigationRate,
    };
  }
}
