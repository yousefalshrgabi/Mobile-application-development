import 'package:flutter/material.dart';
import 'package:personal_expenses/pages/home.dart';

class Settings extends StatefulWidget {
  const Settings({super.key, required this.modeT, required this.mod });
final void Function(ThemeMode mode1) modeT;
   final ThemeMode mod;
  @override
  State<Settings> createState() => _SettingsState();
}

class _SettingsState extends State<Settings> {
  int index_nav_curren = 1;
  @override
  Widget build(BuildContext context) {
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
              SizedBox(
                width: 1,
              ),
            ],
          ),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
              SizedBox(
                    width: 100,
                    child: FloatingActionButton(
                      onPressed: () {
                      widget.modeT(widget.mod);
                      },
                      child: Text("Switch mode"),
                    )),
          ],
        ),
      ),
          bottomNavigationBar: BottomNavigationBar(
        currentIndex: index_nav_curren,
        items: [
        BottomNavigationBarItem(icon: Icon(Icons.home),label: "Home"),
        BottomNavigationBarItem(icon: Icon(Icons.settings),label: "Settings")
      ],
      onTap: (index){
        if(index == 0){
          Navigator.push(context, MaterialPageRoute(builder: (context)=>Home(modeT: widget.modeT, mod: widget.mod)));
        }
      },
      ),
    );
  }
}
