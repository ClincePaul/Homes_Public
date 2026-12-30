class PaymentMethodTableModel {
  final double upiamount;
  final double cardamount;
  final double cashamount;
  final double netbankingamount;
  final String upitransactionid;
  final String upibankname;
  final String upiremarks;
  final String cardtransactionid;
  final String cardbankname;
  final String cardremarks;
  final String netbankingtransactionid;
  final String netbankingbankname;
  final String netbankingremarks;

  // Constructor
  PaymentMethodTableModel({
    required this.cardamount,
    required this.cardbankname,
    required this.cardremarks,
    required this.cardtransactionid,
    required this.cashamount,
    required this.netbankingamount,
    required this.netbankingbankname,
    required this.netbankingremarks,
    required this.netbankingtransactionid,
    required this.upiamount,
    required this.upibankname,
    required this.upiremarks,
    required this.upitransactionid,
  });

  // Convert a JSON map to a PaymentMethodTableModel
  factory PaymentMethodTableModel.fromJson(Map<String, dynamic> json) {
    return PaymentMethodTableModel(
      cardamount: json['cardamount']?.toDouble() ?? 0.0,
      cardbankname: json['cardbankname'] ?? '',
      cardremarks: json['cardremarks'] ?? '',
      cardtransactionid: json['cardtransactionid'] ?? '',
      cashamount: json['cashamount']?.toDouble() ?? 0.0,
      netbankingamount: json['netbankingamount']?.toDouble() ?? 0.0,
      netbankingbankname: json['netbankingbankname'] ?? '',
      netbankingremarks: json['netbankingremarks'] ?? '',
      netbankingtransactionid: json['netbankingtransactionid'] ?? '',
      upiamount: json['upiamount']?.toDouble() ?? 0.0,
      upibankname: json['upibankname'] ?? '',
      upiremarks: json['upiremarks'] ?? '',
      upitransactionid: json['upitransactionid'] ?? '',
    );
  }

  // Convert a PaymentMethodTableModel to a JSON map
  Map<String, dynamic> toJson() {
    return {
      'cardamount': cardamount,
      'cardbankname': cardbankname,
      'cardremarks': cardremarks,
      'cardtransactionid': cardtransactionid,
      'cashamount': cashamount,
      'netbankingamount': netbankingamount,
      'netbankingbankname': netbankingbankname,
      'netbankingremarks': netbankingremarks,
      'netbankingtransactionid': netbankingtransactionid,
      'upiamount': upiamount,
      'upibankname': upibankname,
      'upiremarks': upiremarks,
      'upitransactionid': upitransactionid,
    };
  }

    @override
  String toString() => toJson().toString();
}
