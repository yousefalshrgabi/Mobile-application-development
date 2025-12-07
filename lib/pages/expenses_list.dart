import 'package:flutter/material.dart';
import 'package:personal_expenses/module/expenses.dart';
import 'package:personal_expenses/pages/expense_item.dart';

class Expenses_list extends StatelessWidget {
  const Expenses_list(
      {super.key, required this.list, required this.removeExpense});

  final List<Expenses> list;
  final void Function(Expenses expense) removeExpense;
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemBuilder: (context, index) => Dismissible(
        background: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(colors: [
              Theme.of(context).colorScheme.primaryContainer.withOpacity(0.3),
              Theme.of(context).colorScheme.primaryContainer
            ], begin: Alignment.centerLeft),
          ),
          margin: EdgeInsets.symmetric(
              horizontal: Theme.of(context).cardTheme.margin!.horizontal),
          child: Row(
            children: [
              SizedBox(
                width: 20,
              ),
              Text(
                "Delete",
                style: TextStyle(fontSize: 50),
              ),
              Icon(
                Icons.delete,
                size: 50,
              )
            ],
          ),
        ),
        key: ValueKey(list[index]),
        child: ExpenseItem(
          expense: list[index],
        ),
        onDismissed: (direction) {
          removeExpense(list[index]);
          showDialog(
            context: context,
            builder: (contextShowDialog3) => AlertDialog(
              title: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [Text("Delete Expense"), Icon(Icons.delete)],
              ),
              content: Text("Deleted is done seccessful."),
              actions: [
                TextButton(
                    onPressed: () {
                      Navigator.pop(contextShowDialog3);
                    },
                    child: Text("Ok"))
              ],
            ),
          );
        },
      ),
      itemCount: list.length,
    );
  }
}
