
import 'package:flutter/foundation.dart';  
import 'package:homes/Models/IP_Billing_Models/Ip_SelectedItem.dart';

class DepartmentConcessionInfo {
  final int departmentCode;
  final List<int> investigationList;
  final double amount;
  final String departmentwise; // 'Y' or 'N'
  final String amountorpercentagevalue;
  String? color;
 
  DepartmentConcessionInfo({
    required this.departmentCode,
    required this.investigationList,
    required this.amount,
    required this.departmentwise,
    required this.amountorpercentagevalue,
    this.color,
  });
}
  

  
class DepartmentCreditInfo {
  final int departmentCode;
  final List<int> investigationList;
  final double amount;
  final String departmentwise; // 'Y' or 'N'
  final String departmentpackagedivision;
  final String creditpackagedivision;
  final int hopacredit;
  final String credittype;
  String? restrictiononumberValue;
  int? balanceNumberValue;
  String? color;
 
  DepartmentCreditInfo(
      {required this.departmentCode,
      required this.investigationList,
      required this.amount,
      required this.departmentwise,
      required this.departmentpackagedivision,
      required this.creditpackagedivision,
      required this.credittype,
      this.restrictiononumberValue,
      this.balanceNumberValue,
      this.color,
      required this.hopacredit});
 
  @override
  String toString() {
    return 'DepartmentCreditInfo('
        'departmentCode: $departmentCode, '
        'investigationList: $investigationList, '
        'amount: $amount, '
        'departmentwise: $departmentwise, '
        'departmentpackagedivision: $departmentpackagedivision, '
        'creditpackagedivision: $creditpackagedivision, '
        'credittype: $credittype, '
        'hopacredit: $hopacredit'
        ')';
  }
}





class IPBillingState extends ChangeNotifier {
  // Private fields to store various state properties
 final List<IPSelectedItem> _selectedItems = [];
  List<int> _concessionItems = [];
  List<int> _creditItems = [];
  double _finalAmount = 0.0;
  double _card = 0.0;
  double _netBanking = 0.0;
  double _upi = 0.0;
  double _totalConcessionAmount = 0.0;
  double _totalCreditAmount = 0.0;
  double _initialConcessionAmount = 0.0;
  double _initialCreditAmount = 0.0;

  List<IPSelectedItem> get selectedItems => _selectedItems;
  List<int> get concessionItem => _concessionItems;
  List<int> get creditItem => _creditItems;


  double get finalAmount => _finalAmount;
  double get card => _card;
  double get netBanking => _netBanking;
  double get upi => _upi;
  double get concessionAmount => _totalConcessionAmount;
  double get creditAmount => _totalCreditAmount;
  final List<DepartmentConcessionInfo> _departmentConcessionList = [];
  List<DepartmentConcessionInfo> get departmentConcessionList =>
      _departmentConcessionList;
 
  final List<DepartmentCreditInfo> _departmentCreditList = [];
 
  List<DepartmentCreditInfo> get departmentCreditList => _departmentCreditList;
 
    void addDepartmentCredit({
    required int departmentCode,
    required List<int> investigationList,
    required double amount,
    required String departmentwise,
    required String creditpackagedivision,
    required String departmentpackagedivision,
    required int hopacredit,
    required String credittype,
    String? restrictiononumber,
    int? balancenumber,
     String? color,
  }) {
    _departmentCreditList.add(DepartmentCreditInfo(
      departmentCode: departmentCode,
      investigationList: investigationList,
      amount: amount,
      departmentwise: departmentwise,
      creditpackagedivision: creditpackagedivision,
      credittype: credittype,
      departmentpackagedivision: departmentpackagedivision,
      hopacredit: hopacredit,
      restrictiononumberValue: restrictiononumber,
      balanceNumberValue: balancenumber,
      color: color
    ));
    notifyListeners();
  }
 
  // Setters and update methods
  void addDepartmentConcession({
    required int departmentCode,
    required List<int> investigationList,
    required double amount,
    required String departmentwise,
    required String amountorpercentagevalue,
     String? color,
  }) {
    _departmentConcessionList.add(DepartmentConcessionInfo(
      departmentCode: departmentCode,
      investigationList: investigationList,
      amount: amount,
      departmentwise: departmentwise,
      amountorpercentagevalue : amountorpercentagevalue,
      color: color
    ));
    notifyListeners();
  }
 
  void setConcessionList(List<int> concessionList) {
    _concessionItems = concessionList;
    notifyListeners();
  }

  void setCreditList(List<int> creditList) {
    _creditItems = creditList;
    notifyListeners();
  }

  void setTotalConcessionAmount(double amount) {
    _totalConcessionAmount = amount;
    _initialConcessionAmount = amount;
  }

  void setTotalCreditAmount(double amount) {
    _totalCreditAmount = amount;
    _initialCreditAmount = amount;
  }


  void addItem(IPSelectedItem item) {
    _selectedItems.add(item);
  }

  void clearAllItems() {
    _selectedItems.clear();
    notifyListeners();
  }

 
  void resetBillingState() {
    _selectedItems.clear();
    _concessionItems.clear();
    _creditItems.clear();
    _finalAmount = 0.0;
    _card = 0.0;
    _netBanking = 0.0;
    _upi = 0.0;
    _totalConcessionAmount = 0.0;
    _totalCreditAmount = 0.0;
    _initialConcessionAmount = 0.0;
    _initialCreditAmount = 0.0;
    _departmentConcessionList.clear();
    _departmentCreditList.clear();
    notifyListeners();
  }
}