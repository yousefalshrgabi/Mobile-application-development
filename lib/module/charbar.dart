import 'package:flutter/material.dart';
import 'package:personal_expenses/main.dart';

class Chartbar extends StatelessWidget {
  const Chartbar({super.key, required this.fill});
  final double fill;
  @override
  Widget build(BuildContext context) {
    //bool isDarkMode = MediaQuery.of(context).platformBrightness == Brightness.dark;
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 5),
        child: FractionallySizedBox(
          heightFactor: fill,
          child: DecoratedBox(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.vertical(top:Radius.circular(10)),
              color: myColorScheme.primary,
            ),
          ),
        ),
      ),
    );
  }
}
