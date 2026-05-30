import 'package:flutter/material.dart';

import '../models/expense_model.dart';
import '../services/api_service.dart';

class EditExpenseScreen extends StatefulWidget {
  final Expense expense;

   EditExpenseScreen({
    super.key,
    required this.expense,
  });


  @override
  State<EditExpenseScreen> createState() => _EditExpenseScreenState();
}

class _EditExpenseScreenState extends State<EditExpenseScreen> {
  final titleController = TextEditingController();

  final amountController = TextEditingController();

  @override
  void initState() {

    super.initState();

    titleController.text =
        widget.expense.title;

    amountController.text =
        widget.expense.amount
            .toString();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Edit Expense'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: titleController,
              decoration: InputDecoration(
                labelText: 'Title',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),
            TextField(
              controller: amountController,
              decoration: InputDecoration(
                labelText: 'Amount',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () async{
                  await ApiService.updateExpense(
                    widget.expense.id,
                    titleController.text,
                    double.parse(
                      amountController.text,
                    ),
                  );

                  Navigator.pop(context, true);
                },
                child:
                Text('Update Expense'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}