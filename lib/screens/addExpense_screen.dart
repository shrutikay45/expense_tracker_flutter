// import 'package:expense_tracker/expense.dart';
import 'package:flutter/material.dart';

import '../models/expense_model.dart';
import '../services/api_service.dart';

class AddExpenseScreen extends StatefulWidget {
  const AddExpenseScreen({super.key});

  @override
  State<AddExpenseScreen> createState() => _AddExpenseScreenState();
}

class _AddExpenseScreenState extends State<AddExpenseScreen> {

  final titlecontroller = TextEditingController();
  final amountcontroller = TextEditingController();

  String selectedCategory = 'Food';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Add Expense'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(

          children: [
            TextField(
              controller: titlecontroller,
              decoration: InputDecoration(
                labelText: 'Expense Title',

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: amountcontroller,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Amount',

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            SizedBox(height: 20),

            DropdownButtonFormField(
              value: selectedCategory,
              items: ['Food', 'Travel', 'Shopping', 'Bills', 'Entertainment',
              ].map((category) {
                return DropdownMenuItem(
                  value: category,
                  child: Text(category),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  selectedCategory = value!;
                });
              },
              decoration: InputDecoration(
                labelText: 'Category',
                border:
                OutlineInputBorder(),
              ),
            ),




            ElevatedButton(onPressed: () async{
              final expense = Expense(
                id:'',
                title: titlecontroller.text,
                amount: double.parse(amountcontroller.text),
                category: selectedCategory,
                date : '',
              );

              await ApiService.addExpense(
                titlecontroller.text,
                double.parse(amountcontroller.text),
                selectedCategory,

              );
               Navigator.pop(context,expense);

            }, child: Text('save'))
          ],
        ),
      ),


    );
  }
}
