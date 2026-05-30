// import 'package:expense_tracker/expense.dart';
import 'package:expense_tracker/screens/addExpense_screen.dart';
import 'package:expense_tracker/services/api_service.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/expense_model.dart';
import 'package:intl/intl.dart';

import 'edit_expense_screen.dart';
import 'package:fl_chart/fl_chart.dart';

import 'login_screen.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();


}

class _HomeScreenState extends State<HomeScreen> {
  double totalExpense = 0;
  List<Expense> expenses = [];
  String selectedFilter = 'All';
  Map<String, double> categoryTotals = {};

  Future<void> getExpenses() async {

    expenses = await ApiService.fetchExpenses();
    print(expenses.length);
    totalExpense = 0;
    categoryTotals = {};
    for(var expense in expenses){
      if (categoryTotals.containsKey(expense.category)) {
        categoryTotals[expense.category] = categoryTotals[expense.category]! + expense.amount;
      } else {
        categoryTotals[expense.category] = expense.amount;
      }
      totalExpense +=expense.amount;
      setState(() {
      });
    }

    }

  @override
  void initState() {
    super.initState();
    getExpenses();
  }

  @override
  Widget build(BuildContext context) {
    final filteredExpenses = selectedFilter == 'All'
        ? expenses
        : expenses.where((expense) {
      return expense.category == selectedFilter;
    }).toList();
    return Scaffold(
      appBar: AppBar(
        title: Text('Expense Tracker',),
        actions: [
          IconButton(onPressed: () async{
            final prefs = await SharedPreferences.getInstance();
            await prefs.remove('token',);
            Navigator.pushReplacement(context, MaterialPageRoute(builder: (_)=> LoginScreen(),),

            );
          }, icon: Icon(Icons.logout))
        ],

      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius:
                BorderRadius.circular(12),
              ),
              child: Text('Total Expense : ₹$totalExpense',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),),
            ),
          ),
          DropdownButtonFormField(
              value: selectedFilter,
              items: [ 'All', 'Food', 'Travel',].map((filter) {
                return DropdownMenuItem(
                    value: filter,
                    child: Text(filter));
                
              },).toList(),
              onChanged: (value) {
                setState(() {
                });
                selectedFilter = value!;
              },),



          Expanded(
            child: expenses.isEmpty?
            Center(
                child: Text('no expense yett',
                  style: TextStyle(
                  fontSize: 18,
                ),))
            // pie chart

            : Column(
              children: [
                Container(
                  height: 220,
                  padding: EdgeInsets.all(16),
                  child: PieChart(
                    PieChartData(
                      sections: categoryTotals.entries.map((entry) {
                        return PieChartSectionData(
                          value: entry.value,
                          title: entry.key,
                          radius: 60,
                          color: Colors.primaries[
                          categoryTotals.keys.toList().indexOf(entry.key)% Colors.primaries.length
                          ],
                        );
                      }).toList(),
                    ),
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    // itemCount: expenses.length,
                    itemCount: filteredExpenses.length,
                    itemBuilder: (context, index) {
                        // final filteredExpenses = selectedFilter == 'All'
                        //     ? expenses
                        //     : expenses.where((expense) {
                        //   return expense.category == selectedFilter;
                        // }).toList();
                        final expense = filteredExpenses[index];
                        return Card(
                          elevation: 4,
                          shape: RoundedRectangleBorder(
                  
                            borderRadius:
                            BorderRadius.circular(16),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: ListTile(
                              // subtitle: Text(expense.id),
                              subtitle: Column(
                                crossAxisAlignment:
                                CrossAxisAlignment.start,
                                children: [
                                  Container(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 10,
                                        vertical: 4,
                                      ),
                                      decoration: BoxDecoration(
                                        color: Colors.blue.shade100,
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                      child: Text(expense.category,
                                        style: TextStyle(
                                        fontWeight:
                                        FontWeight.w600,
                                      ),)),
                                  Text(
                  
                                    DateFormat('dd MMM yyyy').format(
                                      DateTime.parse(
                                        expense.date,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              title: Text(
                                  expense.title,
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              // trailing: Text('₹${expense.amount}'),
                              trailing: SizedBox(
                                width: 170,
                                child: Row(
                                  mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                                  children: [
                                  Text('₹${expense.amount}',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  IconButton(onPressed: () async{
                                    final result = await Navigator.push(context, MaterialPageRoute(builder: (context) => EditExpenseScreen(
                                      expense:expense
                                    ),));
                                    if(result == true){
                                      getExpenses();
                                    }
                                  }, icon: Icon(Icons.edit)),
                  
                  
                                  IconButton(
                                      onPressed: () async{
                                        await ApiService.deleteExpense(expense.id);
                                        getExpenses();
                  
                                      },
                                      icon:Icon(Icons.delete) )
                  
                                ],),
                              ),
                  
                            ),
                          ),
                        );
                      },),
                ),
              ],
            ),
          ),
        ],
      ),


      floatingActionButton: FloatingActionButton(
        onPressed: () async{
       final result = await Navigator.push(context, MaterialPageRoute(builder: (context) => AddExpenseScreen(),),
        );
        if(result!=null){
          setState(() {
            // expenses.add(result);
            getExpenses();
          });
        }
      },
        child: Icon(Icons.add),),
    );
  }
}
