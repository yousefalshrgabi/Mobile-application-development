import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import '../module/expenses.dart';

class AddExpenses extends StatefulWidget {
  const AddExpenses({super.key, required this.newExpense});
  final void Function(Expenses expense) newExpense;
  @override
  State<AddExpenses> createState() => _AddExpensesState();
}

class _AddExpensesState extends State<AddExpenses> {
  final _title = TextEditingController();
  final _amount = TextEditingController();
  Category _category = Category.food;
  DateTime? selectedDate;
  final formater = DateFormat.yMd(); //انشاء كائن لتنسيق شكل التاريخ

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    _title.dispose();
    _amount.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: double.infinity,
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            children: [
              TextField(
                maxLength: 50, //يحدد كم المقدار الذي يمكن الكتابة فيه داخل التكست فيلد
                decoration: InputDecoration(
                  label: Text("Title"),
                  labelStyle: TextStyle(
                    color: Colors.green[800],
                    fontWeight: FontWeight.bold,
                  ),
                  hintText: "Write name expense",
                ),
                controller: _title,
              ),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _amount,
                      maxLength: 5,
                      keyboardType: TextInputType
                          .number, //يحدد نوع الكيبورد الذي يفتح عند الضغط على التكست فيلد هذا وفي هذه الحالة يفتح ارقام بس
                      decoration: InputDecoration(
                        label: Text("Amount"),
                        labelStyle: TextStyle(
                          color: Colors.green[800],
                          fontWeight: FontWeight.bold,
                        ),
                        hintText: "Write amount expense",
                        prefixText: "\$ ",
                      ),
                    ),
                  ),
                  Expanded(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(
                          selectedDate == null
                              ? "No Date Selected"
                              : formater.format(selectedDate!),
                          style: TextStyle(color: Colors.green[800]),
                        ),
                        IconButton(
                          onPressed: () async {
                            final now = DateTime.now();
                            final firstDate =
                                DateTime(now.year - 90, now.month, now.day);
                            final DateTime? pickedDate = await showDatePicker(
                              //ال اويت تستخدم للانتظار حتى تعيين الفيمة في الفيوتشر وتستخدم فقط في الدوال اسينس
                              context: context,
                              firstDate: firstDate,
                              lastDate: now,
                            );
                            setState(() {
                              selectedDate = pickedDate;
                            });
                          },
                          icon: Icon(Icons.calendar_month),
                        ),
                      ],
                    ),
                  )
                ],
              ),
              SizedBox(
                height: 20,
              ),
              Row(
                children: [
                  DropdownButton(
                      style: TextStyle(color: Colors.green[800]),
                      value: _category, //القيمة الأبتدائية التي تظهر
                      items: Category.values
                          .map(
                            (e) => DropdownMenuItem(
                              value: e,
                              child: Text(e.name.toUpperCase()),
                            ),
                          )
                          .toList(),
                      onChanged: (selectCat) {
                        if (selectCat == null) {
                          return;
                        }
                        setState(() {
                          _category = selectCat;
                        });
                      }),
                  Spacer(),
                  ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: Text("Cancel")),
                  SizedBox(
                    width: 15,
                  ),
                  ElevatedButton(
                      onPressed: () {
                        final double? enteredAmount =
                            double.tryParse(_amount.text);
                        final bool amountisInVaild =
                            enteredAmount == null || enteredAmount <= 0;

                        if (amountisInVaild ||
                            _title.text.trim().isEmpty ||
                            selectedDate == null) {
                          showDialog(
                            context: context,
                            builder: (contxtShowDialog) => AlertDialog(
                              title: Text("Erorr"),
                              content: Text("Check of data was entered."),
                              actions: [
                                TextButton(
                                    onPressed: () {
                                      Navigator.pop(contxtShowDialog);
                                    },
                                    child: Text("OK")),
                              ],
                            ),
                          );
                        } else {
                          widget.newExpense(Expenses(
                              title: _title.text,
                              amount: enteredAmount,
                              date: selectedDate!,
                              category: _category));
                          showDialog(
                              context: context,
                              builder: (contxtShowDialog2) => AlertDialog(
                                    title: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text("Add Expense"),
                                        Icon(
                                          Icons.done,
                                          size: 25,
                                          color: Colors.green,
                                        )
                                      ],
                                    ),
                                    content: Text("Added expense successful."),
                                    actions: [
                                      TextButton(
                                          onPressed: () {
                                            Navigator.pop(contxtShowDialog2);
                                            Navigator.pop(context);
                                          },
                                          child: Text("OK"))
                                    ],
                                  ));
                        }
                      },
                      child: Text("Add Expense"))
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
