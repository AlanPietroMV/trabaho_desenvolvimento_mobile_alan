
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../components/elevate_button_component.dart';
import '../components/menu_components.dart';

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key, required this.title});
  final String title;
  @override
  State<CalculatorPage> createState() => _CalculatorPage();
}

class _CalculatorPage extends State<CalculatorPage> {
  final TextEditingController _controller1= TextEditingController();
  final TextEditingController _controller2= TextEditingController();


  double _resultado = 0;

  void _mais(){
    setState(() {
      double num1 = double.tryParse(_controller1.text) ?? 0.0;
      double num2 = double.tryParse(_controller2.text) ?? 0.0;
      _resultado = (num1 + num2);
    });
  }
  void _menos(){
    setState(() {
      double num1 = double.tryParse(_controller1.text) ?? 0.0;
      double num2 = double.tryParse(_controller2.text) ?? 0.0;
      _resultado = (num1 - num2);
    });
  }
  void _multi(){
    setState(() {
      double num1 = double.tryParse(_controller1.text) ?? 0.0;
      double num2 = double.tryParse(_controller2.text) ?? 0.0;
      _resultado = (num1 * num2);
    });
  }
  void _divid(){
    setState(() {
      double num1 = double.tryParse(_controller1.text) ?? 0.0;
      double num2 = double.tryParse(_controller2.text) ?? 0.0;
      _resultado = (num1 / num2);
    });
  }
  void _clear(){
    setState(() {
      _controller1.text = '0';
      _controller2.text = '0';
      _resultado = 0;
    });
  }
  @override

  Widget _buildOperationButton(String label, VoidCallback onPressed, {bool isClear = false}) {
    return SizedBox(
      width: 70,
      height: 60,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: isClear ? Colors.grey : Colors.deepPurple,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
        onPressed: onPressed,
        child: Text(
          label,
          style: TextStyle(fontSize: 24, color: Colors.white),
        ),
      ),
    );
  }

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      drawer:
      MenuComponent(),
        body:
        Container(
          color: Colors.white, // Fundo branco
          padding: EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              SizedBox(height: 10),

              // Inputs de valor
              TextField(
                controller: _controller1,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: "valor 1",
                  filled: true,
                  fillColor: Colors.grey[200],
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                ),
              ),
              SizedBox(height: 10),
              TextField(
                controller: _controller2,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: "valor 2",
                  filled: true,
                  fillColor: Colors.grey[200],
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                ),
              ),
              SizedBox(height: 20),

              // Grid de botões com operações roxas
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  _buildOperationButton("+", _mais),
                  _buildOperationButton("-", _menos),
                  _buildOperationButton("x", _multi),
                  _buildOperationButton("/", _divid),
                  _buildOperationButton("C", _clear, isClear: true),
                ],
              ),


              SizedBox(height: 30),
              Text(
                '$_resultado',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(color: Colors.black),
              ),
            ],
          ),
        ),
    );
  }
}
