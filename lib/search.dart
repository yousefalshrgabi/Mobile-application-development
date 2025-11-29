import 'package:flutter/material.dart';

class Search extends StatelessWidget {
  const Search({super.key});

  @override
  Widget build(BuildContext context) {
    List<Map> l =[
      {
      "name":"mhommed",
      "mess":"bye",
      "time":"2:00"
     },

     {
      "name":"yousef",
      "mess":"Hi",
      "time":"1:00"
     },

     {
      "name":"saleh",
      "mess":"see you",
      "time":"3:00"
     },
     
    ];

    return ListView.builder(
      itemCount:  l.length,
      itemBuilder: (context , index)=>ListTile(
     title:Text(l[index]["name"]),
     subtitle: Text(l[index]["mess"]),
     trailing: Text(l[index]["time"]),
     leading: Icon(Icons.account_circle,size: 30,),
      ));
  }
}