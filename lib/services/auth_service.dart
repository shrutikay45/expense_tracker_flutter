import 'dart:convert';

import 'package:http/http.dart'
as http;

import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  static const String
  baseUrl = 'http://192.168.1.186:3000/api/auth';

  Future<Map<String,dynamic>>
  signup({


    required String name,
    required String email,
    required String password,
  })
  async {
    final response = await http.post(
        Uri.parse('$baseUrl/signup',),
      headers: {
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        'name': name,
        'email': email,
        'password': password,
      }),
    );
    
        final data =jsonDecode(response.body);
    if(response.statusCode == 201){

      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('token', data['token'],);
    }
    return data;

  }



  // login

  Future<Map<String,dynamic>>
  login({
    required String email,
    required String password,

  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/login',),
      headers: {
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        'email': email,
        'password': password,
      }),
    );
    print("STATUS CODE:");
    print(response.statusCode);

    print("RESPONSE BODY:");
    print(response.body);

    final data = jsonDecode(response.body);
    if(response.statusCode == 200){
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('token', data['token'],);
      print("TOKEN SAVED:");
      print(data['token']);

      final savedToken = prefs.getString('token');

      print("FROM PREFS:");
      print(savedToken);

    }
    return data;
  }


}