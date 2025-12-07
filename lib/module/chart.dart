import 'package:flutter/material.dart';
import 'package:personal_expenses/module/charbar.dart';
import 'package:personal_expenses/module/expenses.dart';

class Chart extends StatelessWidget {
  const Chart({super.key, required this.list});
  final List<Expenses> list;

// void allExpenses(SumAmount obsum , final List<Expenses> listfood, final List<Expenses> listwork , final List<Expenses> listtravel, final List<Expenses> listother){
//   for (var element in list) {
//     if(element.category == Category.food){
//       listfood.add(element);
//     }else if(element.category == Category.work)
//     {
//       listwork.add(element);
//     }else if(element.category == Category.travel)
//     {
//       listtravel.add(element);
//     }else{
//       listother.add(element);
//     }

//   }
// }

  List<SumAmount> get buket {
    return [
      SumAmount.sumOneCategory(Category.food, list),
      SumAmount.sumOneCategory(Category.other, list),
      SumAmount.sumOneCategory(Category.travel, list),
      SumAmount.sumOneCategory(Category.work, list)
    ];
  }

  double get maxExpense {
    double maxExpense = 0;

    for (var element in buket) {
      if (element.totalExpense > maxExpense) {
        maxExpense = element.totalExpense;
      }
    }
    return maxExpense;
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return Container(
        margin: EdgeInsets.all(15),
        padding: EdgeInsets.symmetric(horizontal: 9, vertical: 15),
        width: double.infinity,
        height: constraints.maxHeight,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(9),
          gradient: LinearGradient(
            colors: [
              Theme.of(context).colorScheme.primary.withOpacity(0.3),
              Theme.of(context).colorScheme.primary.withOpacity(0.0)
            ],
            begin: Alignment.bottomCenter,
            end: Alignment.topCenter,
          ),
        ),
        child: Column(
          children: [
            Expanded(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  for (final element in buket)
                    Chartbar(
                      fill: element.totalExpense == 0
                          ? 0
                          : element.totalExpense / maxExpense,
                    ),
                ],
              ),
            ),
            constraints.maxHeight<200 ? Container() : SizedBox(
              height: 11,
            ),
            constraints.maxHeight<200? Container() : Row(
              children: buket
                  .map(
                    (e) => Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 5),
                        child: Icon(categoryIcon[e.category]),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ],
        ),
      );
      },

    );
  }
}
