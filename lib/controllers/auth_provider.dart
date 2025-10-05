import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:social_media_app/repo/auth_repo.dart';
import 'package:social_media_app/utils/constants.dart';

class Authprovider extends ChangeNotifier{
  final _repos = AuthRepo();
  //for register
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Future<bool> registerUser(username, email, password) async{
    _isLoading = true;
    notifyListeners();
    final response = await _repos.register(username, email, password);
    if(response.statusCode == 201){
      _isLoading = false;
      notifyListeners();
      return true;
    }
    _isLoading = false;
    notifyListeners();
    return false;

  }
  //for login
}