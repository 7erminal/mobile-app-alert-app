import 'dart:math';

import 'package:flutter/material.dart';
import 'package:localstorage/localstorage.dart';
import 'package:mobileapp_alert_app/index.dart';

class ApiFetcher {
  ApiFetcher._();

  static final ApiFetcher _instance = ApiFetcher._();
  static ApiFetcher get instance => _instance;

  Future<dynamic> getAnalysis({
    required String phoneNumber,
    required String network,
  }) async {
    try {
      var response = await ApiServices.getAnalysis(
          phoneNumber: phoneNumber, network: network);

      debugPrint("Func get analysis::: ");
      debugPrint("$response");
      if(response["statusCode"] == "200"){
        debugPrint("About to go update analysis");
        systemBloc.updateAnalysis(response['result']);
      }

      return response;
    } catch(e){
      debugPrint("An error occurred in the api fetcher: $e");
      return null;
    }
  }

  Future<dynamic> getNotifications({
    required String phoneNumber,
    required String network,
  }) async {
    try {
      var response = await ApiServices.getNotifications(
          phoneNumber: phoneNumber, network: network);

      debugPrint("Func get payment methods::: ");
      debugPrint("$response");
      if(response["statusCode"] == "200"){
        debugPrint("About to go update analysis");
        systemBloc.updateNotifications(response['result']);
      }

      return response;
    } catch(e){
      debugPrint("An error occurred in the api fetcher: $e");
      return null;
    }
  }

  Future<dynamic> sendChatMessage({
    required String userId,
    required List<Map<String, String>> messages,
    String? sessionId,
  }) async {
    try {
      var response = await ApiServices.sendChatMessage(
          userId: userId, messages: messages, sessionId: sessionId);

      debugPrint("Func send chat message::: ");
      debugPrint("$response");
      return response;
    } catch(e){
      debugPrint("An error occurred in the api fetcher: $e");
      return null;
    }
  }
}
