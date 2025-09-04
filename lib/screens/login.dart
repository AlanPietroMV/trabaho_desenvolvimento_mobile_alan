import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../components/menu_components.dart';
import 'home.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key, required this.title});
  final String title;

  @override
  State<LoginPage> createState() => _LoginPage();
}

class _LoginPage extends State<LoginPage>{

  final _formKey = GlobalKey<FormState>();
  //Controllers para campos de entrada
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _senhaController = TextEditingController();

  //recebe valores
  final String? _outemail='admin';
  final String? _outsenha ='123';

  void _enviar(){
    if(_outemail==_emailController.text && _outsenha==_senhaController.text){
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => MyHomePage(title:'Home',)),
      );
      ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Login bem sucedido'))
      );
    }else{
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Login inválido'))
      );
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer:
      MenuComponent(),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(50.0),
        child: Column(
          children:  [
            //FOrmulario
            Form(
                key: _formKey ,
                child: Column(
                  children: [
                    TextFormField(
                      controller: _emailController,
                      decoration: InputDecoration(
                          labelText: 'email',
                          border: OutlineInputBorder(),
                          hintText: 'ex: usuario@dominio.com'
                      ),
                      keyboardType: TextInputType.emailAddress,
                      validator: (value){
                        if(value == null || value.trim().isEmpty){
                          return 'Informe email';
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 20,),
                    TextFormField(
                      controller: _senhaController,
                      decoration: InputDecoration(
                          labelText: 'Senha',
                          border: OutlineInputBorder()
                      ),
                      validator: (value){
                        if(value == null || value.isEmpty){
                          return 'Senha inválida';
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 10,),
                    ElevatedButton(
                        onPressed: (){
                          _enviar();
                        },
                        child: Text("Enviar")
                    )
                  ],
                )
            ),
            SizedBox(height: 20,),
          ],
        ),
      ),
    );
  }
}