import 'package:flutter/material.dart';

class Soubha extends StatefulWidget {
  const Soubha({super.key});

  @override
  State<Soubha> createState() => _SoubhaState();
}

class _SoubhaState extends State<Soubha> {
  int counter1 = 0;
  int counter2 = 0;
  int counter3 = 0;

  void increase1() {
    counter1++;
  }

  void reset1() {
    counter1 = 0;
  }

  void increase2() {
    counter2++;
  }

  void reset2() {
    counter2 = 0;
  }

  void increase3() {
    counter3++;
  }

  void reset3() {
    counter3 = 0;
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.grey[300],
        appBar: AppBar(
          title: Center(
            child: Text(
              "سبحة",
              style: TextStyle(
                color: Colors.white,
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          backgroundColor: const Color.fromARGB(255, 73, 31, 173),
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              SizedBox(
                height: 20,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  TextButton(
                      onPressed: () {
                        setState(() {
                          increase1();
                        });
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: Color.fromARGB(255, 73, 31, 173),
                          borderRadius: BorderRadius.circular(15),
                        ),
                        width: 150,
                        height: 150,
                        child: Column(children: [
                          SizedBox(
                            height: 10,
                          ),
                          Text(
                            "$counter1",
                            style: TextStyle(fontSize: 50, color: Colors.white),
                          ),
                          Text(
                            "سبحان الله",
                            style: TextStyle(
                              fontSize: 30,
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          )
                        ]),
                      )),
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        reset1();
                      });
                    },
                    child: Text(
                      "تصفير العداد",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  )
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  TextButton(
                    onPressed: () {
                      setState(() {
                        increase2();
                      });
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: Color.fromARGB(255, 73, 31, 173),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      width: 150,
                      height: 150,
                      child: Column(children: [
                        SizedBox(
                          height: 10,
                        ),
                        Text(
                          "$counter2",
                          style: TextStyle(fontSize: 50, color: Colors.white),
                        ),
                        Text(
                          "الحمد الله",
                          style: TextStyle(
                            fontSize: 30,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        )
                      ]),
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        reset2();
                      });
                    },
                    child: Text(
                      "تصفير العداد",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  )
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  TextButton(
                    onPressed: () {
                      setState(() {
                        increase3();
                      });
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: Color.fromARGB(255, 73, 31, 173),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      width: 150,
                      height: 150,
                      child: Column(children: [
                        SizedBox(
                          height: 10,
                        ),
                        Text(
                          "$counter3",
                          style: TextStyle(fontSize: 50, color: Colors.white),
                        ),
                        Text(
                          "الله أكبر",
                          style: TextStyle(
                            fontSize: 30,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        )
                      ]),
                    ),
                  ),
                   ElevatedButton(
                    onPressed: () {
                      setState(() {
                        reset3();
                      });
                    },
                    child: Text(
                      "تصفير العداد",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  )
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
