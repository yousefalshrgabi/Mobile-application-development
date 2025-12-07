import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import 'package:intl/intl.dart';

const uuid = Uuid();

final dateTime = DateFormat.yMd();

enum Category { food, work, travel, other }

const categoryIcon = {
  Category.food: Icons.food_bank,
  Category.work: Icons.work,
  Category.travel: Icons.airplane_ticket,
  Category.other: Icons.other_houses
};

class Expenses {
  final String id;
  final String title;
  final double amount;
  final DateTime date;
  final Category category;

  String get dateFormat {
    return dateTime.format(date);
  }

  Expenses(
      {required this.title,
      required this.amount,
      required this.date,
      required this.category})
      : id = uuid.v4();
}

class  SumAmount {
  final List<Expenses> expenses;
  final Category category;

  SumAmount(this.category, this.expenses);
  SumAmount.sumOneCategory(this.category, List<Expenses> allExpenses)
      : expenses = allExpenses
            .where((element) => element.category == category)
            .toList();

  double get totalExpense {
    double sum = 0;

    for (var element in expenses) {
      sum = sum + element.amount;
    }

    return sum;
  }
}
