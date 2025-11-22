import 'package:flutter/material.dart';
import 'package:yousef_alshrgabi_hw3/account.dart';
import 'package:yousef_alshrgabi_hw3/home.dart';
import 'package:yousef_alshrgabi_hw3/search.dart';
import 'package:yousef_alshrgabi_hw3/settings.dart';

class Bottomnav extends StatefulWidget {
  const Bottomnav({super.key});

  @override
  State<Bottomnav> createState() => _BottomnavState();
}

class _BottomnavState extends State<Bottomnav> {
  int botNav = 0;
  List<Widget> screen = [Home(), Search(), Settings(), Account()];

  String get_app_bar(int index) {
    switch (index) {
      case 0:
        return "HomePage";
      case 1:
        return "Search";
      case 2:
        return "Settings";
      case 3:
        return "Account";

      default:
        return "No Page";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          get_app_bar(botNav),
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.black,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IndexedStack(
              index: botNav,
              children: screen,
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: botNav,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: "Search"),
          BottomNavigationBarItem(
              icon: Icon(Icons.settings), label: "Settings"),
          BottomNavigationBarItem(
              icon: Icon(Icons.account_circle), label: "Account"),
        ],
        onTap: (index) {
          setState(() {
            botNav = index;
            get_app_bar(index);
          });
        },
        selectedItemColor: const Color.fromARGB(255, 0, 0, 0),
        unselectedItemColor: Colors.grey,
      ),
    );
  }
}
