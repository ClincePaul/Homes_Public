import 'package:homes/Models/Payment_Methode_Table_Model.dart';

class PaymentMethodStore {
  static final PaymentMethodStore _instance = PaymentMethodStore._internal();

  factory PaymentMethodStore() => _instance;

  PaymentMethodStore._internal();

  PaymentMethodTableModel data = PaymentMethodTableModel(
    cardamount: 0.0,
    cardbankname: "",
    cardremarks: "",
    cardtransactionid: "",
    cashamount: 0.0,
    netbankingamount: 0.0,
    netbankingbankname: "",
    netbankingremarks: "",
    netbankingtransactionid: "",
    upiamount: 0.0,
    upibankname: "",
    upiremarks: "",
    upitransactionid: "",
  );

  /// ✅ Update method
  void update(PaymentMethodTableModel newData) {
    data = newData;
  }

  /// ✅ Clear method (VERY IMPORTANT)
  void clear() {
    data = PaymentMethodTableModel(
      cardamount: 0,
      cardbankname: "",
      cardremarks: "",
      cardtransactionid: "",
      cashamount: 0,
      netbankingamount: 0,
      netbankingbankname: "",
      netbankingremarks: "",
      netbankingtransactionid: "",
      upiamount: 0,
      upibankname: "",
      upiremarks: "",
      upitransactionid: "",
    );
  }
}
