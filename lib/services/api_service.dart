import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/expense_model.dart';

class ApiService {
  static const String baseUrl = 'http://192.168.1.186:3000';


  //post -> send data
  static Future<void> addExpense(
      String title,
      double amount,
      String category,
      ) async {

    final url = Uri.parse('$baseUrl/api/expenses/add');
    print("SENDING:");
    print(title);
    print(amount);
    print(category);

    final response = await http.post(
      url,
      headers: {
        'Content-Type': 'application/json',
      },

      body: jsonEncode({
        'title': title,
        'amount': amount,
        'category': category,
      }),
    );
    print(response.statusCode);
    print(response.body);
  }

  //get -> fetch data
  static Future<List<Expense>> fetchExpenses() async {

    final response = await http.get(
      Uri.parse('$baseUrl/api/expenses'),
    );

    final data = jsonDecode(response.body);
    print(data);
    print("LOGIN RESPONSE:");
    print(response.statusCode);
    print(data);
    return data.map<Expense>(
          (json) {
        return Expense.fromJson(json);
      },
    ).toList();
  }

 // delete expense
  static Future<void> deleteExpense(
      String id,
      ) async {

    await http.delete(

      Uri.parse(
        '$baseUrl/api/expense/$id',
      ),
    );
  }


  // update expense

  static Future<void> updateExpense(

      String id,
      String title,
      double amount,

      ) async {

    await http.put(

      Uri.parse(
        '$baseUrl/api/expense/$id',
      ),

      headers: {

        'Content-Type':
        'application/json',
      },

      body: jsonEncode({

        'title': title,

        'amount': amount,
      }),
    );
  }
}

