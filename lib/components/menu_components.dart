import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../screens/about.dart';
import '../screens/home.dart';
import '../screens/login.dart';
import '../screens/calculator.dart';

class MenuComponent extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return
      Drawer(
        child: ListView(
          children: [
            DrawerHeader(
                child: Text("Menu",
                  style: TextStyle(color: Colors.pink, fontSize: 20),
                )
            ),
            ListTile(
              title: Text("login"),
              onTap: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (context)=>
                        LoginPage(title: '',)));
              },
            ),
            ListTile(
              title: Text("Home"),
              onTap: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (context)=>
                        MyHomePage(title:"Home")));
              },
            ),
            ListTile(
              title: Text("Calculadora"),
              onTap: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (context)=>
                        CalculatorPage(title: 'Calculadora',)));
              },
            ),
            ListTile(
              title: Text("Sobre"),
              onTap: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (context)=>
                        AboutPage(title:'Sobre',)));
              },
            ),
          ],
        ),
      );
  }
}