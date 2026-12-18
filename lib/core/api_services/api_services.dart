import 'package:mobileapp_alert_app/index.dart';
import 'package:flutter/material.dart';
import 'package:localstorage/localstorage.dart';

class ApiServices {

  static Future<dynamic> getAnalysis({
    required String phoneNumber,
    required String network,
  }) async {
    await initLocalStorage();
    var token = localStorage.getItem('token') ?? '0';
    var headers = {
      "PhoneNumber": phoneNumber,
      "Network": network,
      "SourceSystem": "WEB",
      "Authorization": "Bearer $token"
    };


    debugPrint("Token is $token");
    try {
      dynamic resp = await ApisCaller.instance.postData(
          path: ApiPaths.getAnalysis,
          builder: (data) {
            debugPrint("Data $data");
            return data;
          },
          headers: headers
      );
      debugPrint("RESPONSE::: $resp");
      return resp;
    } catch(e){
      debugPrint("An error occurred $e");
      return false;
    }
  }

  static Future<dynamic> getNotifications({
    required String phoneNumber,
    required String network,
  }) async {
    await initLocalStorage();
    var token = localStorage.getItem('token') ?? '0';
    var headers = {
      "PhoneNumber": phoneNumber,
      "Network": network,
      "SourceSystem": "WEB",
      "Authorization": "Bearer $token"
    };


    debugPrint("Token is $token");
    try {
      dynamic resp = await ApisCaller.instance.getData(
          path: ApiPaths.getNotifications,
          builder: (data) {
            debugPrint("Data $data");
            return data;
          },
          headers: headers
      );
      debugPrint("RESPONSE::: $resp");
      return resp;
    } catch(e){
      debugPrint("An error occurred $e");
      return false;
    }
  }

  static Future<dynamic> sendChatMessage({
    required String userId,
    required List<Map<String, String>> messages,
    String? sessionId,
  }) async {
    await initLocalStorage();
    var token = localStorage.getItem('token') ?? '0';
    var headers = {
      "Content-Type": "application/json",
      "SourceSystem": "WEB",
      "Authorization": "Bearer $token"
    };

    var body = {
      "user_id": userId,
      "message": messages,
      if (sessionId != null && sessionId.isNotEmpty) "session_id": sessionId,
    };

    debugPrint("Chat request body is $body");
    try {
      dynamic resp = await ApisCaller.instance.postData(
          path: ApiPaths.chatUrl,
          builder: (data) {
            debugPrint("Data $data");
            return data;
          },
          body: body,
          headers: headers
      );
      debugPrint("RESPONSE::: $resp");
      return resp;
    } catch(e){
      debugPrint("An error occurred $e");
      return false;
    }
  }
}