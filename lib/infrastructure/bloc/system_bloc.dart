import 'dart:async';
import 'dart:convert';
import 'package:quiver/async.dart';
import 'package:flutter/material.dart';
import 'package:mobileapp_alert_app/index.dart';

class SystemBloc with ChangeNotifier {
  int logoutTimerValueInMins = 5;
  int sessionTimerValueInMins = 4;
  String username = "terminal";
  String password = "terminal";

  List<AnalysisModel> analysis = [];
  List<String> affiliateCodes = [];

  List<NotificationModel> notifications = [];

  String failureRate = "0%";
  String topFailedTransaction = "N/A";

  String selectedAffiliateCode = "ALL";

  CountdownTimer? countdownTimer;
  static Timer? timer;

  CountdownTimer? sessionCountdownTimer;
  static Timer? sessionTimer;

  void updateNotifications(dynamic notificationsModel){
    notifications.clear();
    affiliateCodes.clear();
    try{
      for(var notification_ in notificationsModel) {
        debugPrint("Notification is ${notification_}");
        notifications.add(NotificationModel.fromJson(notification_));
      }

      int i = 0;
      for(var a in notifications){
        // debugPrint("Analysis is ${a.toJson()}");
        if(i == 0){
          debugPrint("Analysis is ${a.toJson()}");
          affiliateCodes.add("ALL");
          i++;
        }
        if(a.affiliateCode != null && !affiliateCodes.contains(a.affiliateCode!)){
          affiliateCodes.add(a.affiliateCode!);
        }
      }
    } catch(e){
      debugPrint("An error occurred updating customer co-operative");
      notifications = [];
      debugPrint("$e");
    }

    notifyListeners();
  }

  void updateAnalysis(dynamic analysisModel){
    analysis.clear();
    affiliateCodes.clear();
    try{
      for(var analysis_ in analysisModel) {
        debugPrint("Analysis is ${analysis_}");
        analysis.add(AnalysisModel.fromJson(analysis_));
      }

      int i = 0;
      for(var a in analysis){
        // debugPrint("Analysis is ${a.toJson()}");
        if(i == 0){
          debugPrint("Analysis is ${a.toJson()}");
          affiliateCodes.add("ALL");
          i++;
        }
        if(a.affiliateCode != null && !affiliateCodes.contains(a.affiliateCode!)){
          affiliateCodes.add(a.affiliateCode!);
        }
      }
    } catch(e){
      debugPrint("An error occurred updating customer co-operative");
      analysis = [];
      debugPrint("$e");
    }

    notifyListeners();
  }

  updateSelectedAffiliateCode(String code){
    selectedAffiliateCode = code;

    notifyListeners();
  }

  updateUsername(String uName, String pName){
    username = uName;
    password = pName;

    notifyListeners();
  }

  startSessionTimer() {

    debugPrint("Session Timer then is ${sessionCountdownTimer?.remaining}");

    sessionTimer?.cancel();
    // sessionCountdownTimer = CountdownTimer(
    //   Duration(minutes: sessionTimerValueInMins), // make the app remain in the background for 5 minutes
    //   const Duration(seconds: 1),
    // );

    sessionTimer = Timer.periodic(Duration(minutes: sessionTimerValueInMins), (_) {
      stopSessionTimer();
    });

    notifyListeners();
  }

  void stopSessionTimer() async {
    debugPrint("Session timeout ended after 1 min");
    sessionCountdownTimer?.cancel();

    // await ApiFetcher.instance.login(phoneNumber: username, pin: password, clientId: "889901");
    debugPrint("Logged in again......proceeding to restart timer");
    startSessionTimer();

    notifyListeners();
  }

  void cancelSessionTimer(){
    countdownTimer!.cancel();

    notifyListeners();
  }

  void resetSystemBlock(){
    username = "terminal";
    password = "terminal";

    notifyListeners();
  }
}