import 'package:localstorage/localstorage.dart';
import 'package:mobileapp_alert_app/index.dart';
import 'package:flutter/material.dart';

class UserBloc with ChangeNotifier {
  // UserModel userModel = UserModel();
  CustomerModel customer = CustomerModel();
  TextEditingController firstNameController = TextEditingController();
  TextEditingController lastNameController = TextEditingController();
  TextEditingController dateController = TextEditingController();

  List<CustomerCorporativeModel> customerCorporatives = [];

  String? token;
  String? refreshToken;

  List<CorporativeModel> corporatives = [];
  List<AccountModel> accounts = [];
  List<CustomerAccountModel> customerAccounts = [];
  CustomerAccountModel selectedAccount = CustomerAccountModel();
  List<BillerTransactionModel> customerBillerTransactions = [];

  List<AccountHistoryModel> accountHistory = [];
  List<AccountStatementModel> accountStatement = [];

  List<PaymentMethodModel> paymentMethods = [];

  bool userState = false;
  bool userLoggedIn = false;

  updateCustomer(dynamic c) {
    try {
      customer = CustomerModel.fromJson(c);
    } catch (e){
      debugPrint("Error:::: $e");
    }
    notifyListeners();
  }

  updateSelectedAccount(CustomerAccountModel a) {
    selectedAccount = a;
    notifyListeners();
  }

  updateAccounts(List<dynamic> a) {
    try{
      accounts.clear();
      for(dynamic r in a){
        accounts.add(AccountModel.fromJson(r));
      }
    } catch(e){
      debugPrint("An error occurred updating bundles");
      debugPrint("$e");
    }
    notifyListeners();
  }

  updateAccountBalance(dynamic r, String accountNumber){
    for(CustomerAccountModel account in customerAccounts){
      if(account.accountNumber == accountNumber){
        account.balance = r['Result']['AvailableBalance'];
        account.clearBalance = r['Result']['ClearBalance'];
        account.loanBalance = r['Result']['LoanBalance'];
        account.sharesBalance = r['Result']['SharesBalance'];
      }
    }

    notifyListeners();
  }

  updatePaymentMethods(List<dynamic> a) {
    try{
      paymentMethods.clear();
      for(dynamic r in a){
        paymentMethods.add(PaymentMethodModel.fromJson(r));
      }
    } catch(e){
      debugPrint("An error occurred updating bundles");
      debugPrint("$e");
    }
    notifyListeners();
  }

  clearCustomerBillerTransactions(){
    customerBillerTransactions.clear();
  }

  updateCustomerBillerTransactions(List<dynamic> a) {
    try{
      for(dynamic r in a){
        customerBillerTransactions.add(BillerTransactionModel.fromJson(r));
      }
      debugPrint("Customer biller transactions are $customerBillerTransactions");
    } catch(e){
      debugPrint("An error occurred updating bundles");
      debugPrint("$e");
    }
    notifyListeners();
  }

  updateAccountHistory(List<dynamic> a) {

    try{
      accountHistory.clear();
      for(dynamic r in a){
        accountHistory.add(AccountHistoryModel.fromJson(r));
      }
    } catch(e){
      debugPrint("An error occurred updating bundles");
      debugPrint("$e");
    }
    notifyListeners();
  }

  updateAccountStatement(List<dynamic> a) {

    try{
      accountStatement.clear();
      for(dynamic r in a){
        accountStatement.add(AccountStatementModel.fromJson(r));
      }
    } catch(e){
      debugPrint("An error occurred updating bundles");
      debugPrint("$e");
    }
    notifyListeners();
  }

  clearCustomerAccount(){
    customerAccounts.clear();
    notifyListeners();
  }

  updateCustomerAccounts(List<dynamic> a) {
    try{
      for(dynamic r in a){
        customerAccounts.add(CustomerAccountModel.fromJson(r));
      }
    } catch(e){
      debugPrint("An error occurred updating customer accounts");
      debugPrint("$e");
    }
    notifyListeners();
  }

  updateCustomerCorporatives(List<dynamic> a) {
    try{
      customerCorporatives.clear();
      for(dynamic r in a){
        customerCorporatives.add(CustomerCorporativeModel.fromJson(r));
      }
    } catch(e){
      debugPrint("An error occurred updating customer co-operative");
      debugPrint("$e");
    }
    notifyListeners();

    return customerCorporatives;
  }

  updateToken(String t) {
    token = t;
    notifyListeners();
  }

  updateRefreshToken(String t){
    refreshToken = t;
    notifyListeners();
  }

  updateUserLoggedInState(bool state) {
    userLoggedIn = state;
    notifyListeners();
  }

  updateCorporatives(List<dynamic> c) {
    try{
      corporatives.clear();

      for(dynamic r in c){
        debugPrint("Corporate status is ${r['Active']}");
        if(r['Active']==1) {
          debugPrint("Corporate is active");
          corporatives.add(CorporativeModel.fromJson(r));
        }
      }
    } catch(e){
      debugPrint("An error occurred updating bundles");
      debugPrint("$e");
    }
    notifyListeners();
  }

  // update customer
  // updateUser(dynamic user) {
  //   debugPrint("Updating $user");
  //   try {
  //     debugPrint("Try to update");
  //     userModel = UserModel.fromJson(user);
  //     debugPrint("User model is now ... ");
  //     debugPrint("$userModel");
  //     debugPrint(userModel.fullName);
  //   } catch (e){
  //     debugPrint("Error:::: $e");
  //   }
  //   debugPrint("About to notify listeners");
  //   notifyListeners();
  // }

  login(String username, String password) async {
    // await ApiFetcher.instance.login(phoneNumber: username, pin: password, clientId: "889901");
  }

  logout() {
    // ApiFetcher.instance.logout();
    resetUserBloc();
  }

  // reset user bloc
  resetUserBloc() async {
    // userModel = UserModel();
    firstNameController.text = "";
    lastNameController.text = "";
    dateController.text = "";
    token = "";
    userState = false;
    accountHistory.clear();
    corporatives.clear();
    customer = CustomerModel();
    userLoggedIn = false;
    customerAccounts.clear();
    customerBillerTransactions.clear();
    customerCorporatives.clear();
    accounts.clear();
    selectedAccount = CustomerAccountModel();
    notifyListeners();

    await initLocalStorage();
    localStorage.clear();
  }
}