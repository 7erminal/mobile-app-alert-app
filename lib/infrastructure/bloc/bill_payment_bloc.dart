import 'package:mobileapp_alert_app/index.dart';
import 'package:flutter/material.dart';

class BillPaymentBloc with ChangeNotifier {
  AccountQueryModel accountQueryResult = AccountQueryModel();
  List<AccountQueryModel> ecgAccountQueryResult = [];

  updateAccountQueryResult(dynamic result) {
    try{
      accountQueryResult = AccountQueryModel.fromJson(result);

      notifyListeners();
    } catch(e){
      debugPrint("An error occurred updating account query result");
      debugPrint("$e");
    }
  }

  clearECGAccountQueryResult(){
    ecgAccountQueryResult.clear();

    notifyListeners();
  }

  updateECGAccountQueryResult(dynamic result) {
    try{
      var aqr = AccountQueryModel.fromJson(result);

      ecgAccountQueryResult.add(aqr);

      notifyListeners();
    } catch(e){
      debugPrint("An error occurred updating account query result");
      debugPrint("$e");
    }
  }

  clearAccountQueryResult(){
    accountQueryResult = AccountQueryModel();
    ecgAccountQueryResult.clear();

    notifyListeners();
  }
}