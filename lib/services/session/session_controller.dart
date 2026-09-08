import 'dart:convert';

import 'package:bloc_architecture/model/user/user_model.dart';
import 'package:bloc_architecture/services/storage/local_storage.dart';
import 'package:flutter/material.dart';

class SessionController {
  static final SessionController _session = SessionController._internal();
  final LocalStorage storage = LocalStorage();
  UserModel userModel = UserModel();
  bool? isLogin;

  SessionController._internal();

  factory SessionController() => _session;

  Future<void> saveUserInPreference(dynamic user) async {
    await storage.setValue('token', jsonEncode(user));

    await storage.setValue('isLogin', 'true');
  }

  Future<void> getUserFromPreference() async {
    try {
      var userData = await storage.readValue('token');
      var isLogin = await storage.readValue('isLogin');

      if (userData.isNotEmpty) {
        SessionController().userModel = UserModel.fromJson(
          jsonDecode(userData),
        );
      }

      SessionController().isLogin = isLogin == 'true' ? true : false;
    } catch (e) {
      debugPrint(e.toString());
    }
  }
}
