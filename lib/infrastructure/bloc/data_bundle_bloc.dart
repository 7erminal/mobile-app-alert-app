import 'package:mobileapp_alert_app/index.dart';
import 'package:flutter/material.dart';

class BundlesBloc with ChangeNotifier {
  List<BundleObjModel> bundles = [];

  updateBundles(List<dynamic> result) {
    try{
      bundles.clear();
      for(dynamic r in result){
        bundles.add(BundleObjModel.fromJson(r));
      }

      notifyListeners();
    } catch(e){
      debugPrint("An error occurred updating bundles");
      debugPrint("$e");
    }
  }
}