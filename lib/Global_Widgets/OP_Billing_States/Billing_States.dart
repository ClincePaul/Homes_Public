
import 'package:flutter/foundation.dart';
import 'package:homes/Models/OP_BillScreen_Models/Selected_Item_Model.dart';

class BillingState extends ChangeNotifier {
  final List<SelectedItem> _selectedItems = [];
  List<int> _concessionItems = [];
  List<int> _creditItems = [];
 // double _totalCash = totah;
  double _finalAmount = 0.0;
  double _card = 0.0;
  double _netBanking = 0.0;
  double _upi = 0.0;
  double _totalConcessionAmount = 0.0;
  double _totalCreditAmount = 0.0;
  double _initialConcessionAmount = 0.0;
  double _initialCreditAmount = 0.0;
  DateTime?  selctdtime_of_firstelementinthelist;

  List<SelectedItem> get selectedItems => _selectedItems;
  List<int> get concessionItem => _concessionItems;
  List<int> get creditItem => _creditItems;

 // double get totalCash => _totalCash;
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
    required String departmentpackagedivision,
    String? restrictiononumber,
    int? balancenumber,
    String? color,
  }) {
    _departmentCreditList.add(DepartmentCreditInfo(
      departmentCode: departmentCode,
      investigationList: investigationList,
      amount: amount,
      departmentwise: departmentwise,
      color: color,
      departmentpackagedivisionValue: departmentpackagedivision,
      restrictiononumberValue: restrictiononumber,
      balanceNumberValue: balancenumber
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
      amountorpercentagevalue: amountorpercentagevalue,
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


  void addItem(SelectedItem item) {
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
 

 //from here it is directly going to opbilling table----------------------------
class DepartmentCreditInfo {
  final int departmentCode;
  final List<int> investigationList;  
  final double amount;
  final String departmentwise; // 'Y' or 'N'
  String? color;
  final String departmentpackagedivisionValue;
  String? restrictiononumberValue;
  int? balanceNumberValue;
 
  DepartmentCreditInfo({
    required this.departmentCode,
    required this.investigationList,
    required this.amount,
    required this.departmentwise,
    this.color,
    required this.departmentpackagedivisionValue,
    this.restrictiononumberValue,
    this.balanceNumberValue,
  });
}
 