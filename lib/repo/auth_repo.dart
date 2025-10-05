import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../utils/constants.dart';

class AuthRepo{
  String registerUrl = "/auth/register";

  Future register(username, email, password) async{
    dynamic body = {
      "username":username,
      "email":email,
      "password":password,
    };
    final response = await http.post(
      Uri.parse("$apiUrl$registerUrl"),
      body: jsonEncode(body),
      headers: {
        'Content-type': 'application/json',
        'Accept': 'application/json',
      },
    );
    return response;

  }
}