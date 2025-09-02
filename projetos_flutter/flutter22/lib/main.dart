import 'dart:html';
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
        appBar: AppBar(title: const Text('Área Trapézio'), backgroundColor: const Color.fromARGB(255, 139, 255, 44)), 
        body: Column(children: [
         
          caixa(txtBase1, 'Base 1'),
          caixa(txtBase2, 'Base 2'),
          caixa(txtAltura, 'Altura'),


          Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
          botao('Calcular', Icons.calculate, calcular),
          botao('Limpar', Icons.clear, limpar),
          botao('Sair', Icons.clear, sair),
          ],),

          caixa(txtArea, 'Área')
        ]), backgroundColor: const Color.fromARGB(255, 143, 242, 255),);
  }
}

TextEditingController txtBase1 = TextEditingController();
TextEditingController txtBase2 = TextEditingController();
TextEditingController txtAltura = TextEditingController();
TextEditingController txtArea = TextEditingController();

caixa(TextEditingController controle, String texto)
{
  return TextField(
    controller: controle,
    keyboardType: TextInputType.number, 
  decoration: InputDecoration(labelText: texto));
}

calcular(){
double base1, base2, altura, area;
base1 = double.parse(txtBase1.text);
base2 = double.parse(txtBase2.text);
altura = double.parse(txtAltura.text);
area = (base1 + base2) * altura / 2;
txtArea.text = area.toString();
}
sair(){
}
limpar(){
txtBase1.clear();
txtBase2.clear();
txtAltura.clear();
txtArea.clear();
}

botao(String texto, IconData icone, Function funcao)
{
  return ElevatedButton.icon(
  onPressed: ()=> funcao(),
  label: Text(texto),
  icon: Icon(icone), );
}