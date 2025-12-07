import 'package:flutter/material.dart';
import 'package:personal_expenses/module/chart.dart';
import 'package:personal_expenses/module/expenses.dart';
import 'package:personal_expenses/pages/add_expenses.dart';
import 'package:personal_expenses/pages/expenses_list.dart';
import 'package:personal_expenses/pages/settings.dart';

class Home extends StatefulWidget {
  const Home({super.key, required this.modeT, required this.mod });

  final void Function(ThemeMode mode1) modeT;
   final ThemeMode mod;
  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final List<Expenses> _list = [
    Expenses(
        title: 'Course flutter',
        amount: 29.9788,
        date: DateTime.now(),
        category: Category.work),
    Expenses(
        title: 'Travel to UK',
        amount: 80.5436,
        date: DateTime.now(),
        category: Category.travel),
    Expenses(
        title: 'Launch wtih yousef',
        amount: 15.3423,
        date: DateTime.now(),
        category: Category.food),
  ];

  void newExpense(Expenses expense) {
    setState(() {
      _list.add(expense);
    });
  }

  void removeExpense(Expenses expense) {
    setState(() {
      _list.remove(expense);
    });
  }

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        title: Directionality(
          textDirection: TextDirection.rtl,
          child: Row(
            children: [
              Text(
                "مصاريفي",
                style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
              ),
              Icon(Icons.attach_money),
              SizedBox(width: 1,),
             
            ],
          ),
        ),
        leading: IconButton(
            onPressed: () => showModalBottomSheet(
              useSafeArea: true,
              //isScrollControlled: true, //جعل البوتن شيت اخد طول الشاشة كامل 
                context: context,
                builder: (c) => AddExpenses(
                      newExpense: newExpense,
                    )),
            icon: Icon(Icons.add)),
      ),
      body: Center(
        child:width<665 ? Column(
          children: [
            Expanded(child: Chart(list: _list)),
            Expanded(
              child: Expenses_list(
                list: _list,
                removeExpense: removeExpense,
              ),
            ),
          ],
        ) : Row(
          children: [
            Expanded(child: Chart(list: _list)),
            Expanded(
              child: Expenses_list(
                list: _list,
                removeExpense: removeExpense,
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        
        items: [
        BottomNavigationBarItem(icon: Icon(Icons.home),label: "Home"),
        BottomNavigationBarItem(icon: Icon(Icons.settings),label: "Settings")
      ],
      onTap: (index){
        if(index == 1){
          Navigator.push(context, MaterialPageRoute(builder: (context)=>Settings(modeT: widget.modeT, mod: widget.mod)));
        }
      },
      ),
    );
  }
}
