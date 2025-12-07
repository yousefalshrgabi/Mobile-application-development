import 'package:flutter/material.dart';
import 'package:personal_expenses/module/expenses.dart';

class ExpenseItem extends StatelessWidget {
  const ExpenseItem({super.key, required this.expense});
  final Expenses expense;
  @override
  Widget build(BuildContext context) {
    return Card(
        child: Padding(
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      child: Column(
        children: [
          Text(expense.title),
          SizedBox(
            height: 5,
          ),
          Row(
            children: [
              Text(
                  "amount:\$${expense.amount.toStringAsFixed(2)}"), //كم ديجت يظهره بعد الفاصلة العشرية مع التحويل لنص
             Spacer(),
              Row(
                children: [
                  Icon(categoryIcon[expense.category]),
                  SizedBox(
                    width: 10,
                  ),
                  Text(expense.dateFormat),
                  
                ],
              )
            ],
          ),
        ],
      ),
    ));
  }
}
