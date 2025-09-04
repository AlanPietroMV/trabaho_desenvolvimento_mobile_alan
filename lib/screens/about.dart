import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../components/menu_components.dart';

class AboutPage extends StatefulWidget {
  const AboutPage({super.key, required this.title});
  final String title;

  @override
  State<AboutPage> createState() => _AboutPage();
}

class _AboutPage extends State<AboutPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      drawer:
      MenuComponent(),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('asset/images/images.png'),
            Text("Aplicativo desenvolvido para avaliação de Flutter"),
            Text("Aluno: Alan Pietro Massi Valentim")
          ],
        ),
      ),
    );
  }
}