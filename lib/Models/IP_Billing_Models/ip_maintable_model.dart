class IpMainTableModel {
  final double iptotalamount;
  final double ipreceiptamount;
  final double iptotalConcessionValue;
  final double iptotalCredit;
  final bool isAllPerformingDoctorValid ;
  final bool isAnyEditableRateRowIsEmpty;

  IpMainTableModel({
  required this.iptotalamount,
  required this.ipreceiptamount,
  required this.iptotalConcessionValue,
  required this.iptotalCredit,
  required this.isAllPerformingDoctorValid,
  required this.isAnyEditableRateRowIsEmpty,

  });

  factory IpMainTableModel.fromJson(Map<String, dynamic> json) {
    return IpMainTableModel(
      iptotalamount: json['totalamount'],
      ipreceiptamount: json['opipreceiptamount'],
      iptotalConcessionValue: json['totalConcessionValue'],
      iptotalCredit: json['totalCredit'],
      isAllPerformingDoctorValid: json['isAllPerformingDoctorValid'],
      isAnyEditableRateRowIsEmpty: json['isAnyEditableRateRowIsEmpty']
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'totalamount': iptotalamount,
      'opipreceiptamount' : ipreceiptamount,
      'totalConcessionValue': iptotalConcessionValue,
      'totalCredit': iptotalCredit,
      'isAllPerformingDoctorValid' :isAllPerformingDoctorValid,
      'isAnyEditableRateRowIsEmpty' : isAnyEditableRateRowIsEmpty
    };
  }
}
