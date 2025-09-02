import 'dart:io';

import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(title: 'Flutter', home: MyHomePage()));
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(title: const Text('Flutter')), 
        body: Column(children: [
          const Text('Número 1'),
          txtnumero1(),
          const Text('Número 2'),
          txtnumero2(),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
                children: [
          btnsomar(),
          const SizedBox(width: 16),
          btnsubtrair(),
          ]
          ),
          Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                btnmultplicar(),
                const SizedBox(width: 16),
                btndividir(),
                ]
          ),
                const SizedBox(height: 30),
                const Text("resultado"),
                txtresultado(),
                btnlimpar(),
                const SizedBox(height: 30),
          btnfechar(),
        ])
    );
  }
}

TextEditingController txtn1 = TextEditingController();
TextEditingController txtn2 = TextEditingController();
TextEditingController txtresul = TextEditingController();


txtnumero1(){
return TextField(
  controller: txtn1,
  keyboardType: TextInputType.number,);
}

txtnumero2(){
return TextField(
  controller: txtn2,
  keyboardType: TextInputType.number,);
}

txtresultado(){
return TextField(
  controller: txtresul,
  enabled: false);
}

btnsomar(){
return ElevatedButton(onPressed: ()=> somar(),
child: const Text("somar"));
}

btnsubtrair(){
return ElevatedButton(onPressed: ()=> subtrair(),
child: const Text("subtrair"));
}

btnmultplicar(){
return ElevatedButton(onPressed: ()=> multiplicar(),
child: const Text("multiplicar"));
}

btndividir(){
return ElevatedButton(onPressed: ()=> dividir(),
child: const Text("dividir"));
}

btnlimpar(){
  return ElevatedButton(onPressed: ()=> limpar(),
child: const Text("limpar"));
}

btnfechar(){
return TextButton(onPressed: (){exit(0);},
   child: const Text("fechar"));
   }

somar()
{
  int n1 = int.parse(txtn1.text);
  int n2 = int.parse(txtn2.text);

  int resultado = n1 + n2;

  txtresul.text = resultado.toString();
}

subtrair()
{
  int n1 = int.parse(txtn1.text);
  int n2 = int.parse(txtn2.text);

  int resultado = n1 - n2;

  txtresul.text = resultado.toString();
}

multiplicar()
{
  int n1 = int.parse(txtn1.text);
  int n2 = int.parse(txtn2.text);

  int resultado = n1 * n2;

  txtresul.text = resultado.toString();
}

dividir()
{
  int n1 = int.parse(txtn1.text);
  int n2 = int.parse(txtn2.text);

  double resultado = n1 / n2;

  txtresul.text = resultado.toString();
}

limpar()
{
  txtn1.clear();
  txtn2.clear();
  txtresul.clear();
}