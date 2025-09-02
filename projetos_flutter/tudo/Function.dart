import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(title: 'Flutter', home: MyHomePage()));
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}
  
double livia = 0;

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(title: const Text('Flutter')), 
        body: Column(children: [

          jeniffer(n1, 'Primeiro valor'),
          jeniffer(n2, 'Segundo valor'),

          marcela(calcular),
          
          Text("$livia"),

          //marcelo(limpa)
          marcela(limpa),


        ])
    );
  }

  TextEditingController n1 = TextEditingController();
  TextEditingController n2 = TextEditingController();

  


  marcela(Function funcao){
    return ElevatedButton.icon(
  onPressed: ()=> setState(() =>funcao()),
  label: const Text('Calcular'),
  icon: const Icon(Icons.calculate), );
  }

  /*marcelo(Function funcao){
  return ElevatedButton.icon(
  onPressed: ()=> setState(() => funcao),
  label: const Text('Limpar'),
  icon: const Icon(Icons.clear), );*/


calcular()
{
  double fabio = double.parse(n1.text);
  double silvana = double.parse(n2.text);
  livia = fabio + silvana;
}

limpa(){
  n1.clear();
  n2.clear();
  livia = 0;
}



jeniffer(TextEditingController robson, String claudio){
  return TextField(
    controller: robson,
    keyboardType: TextInputType.number,
    decoration: InputDecoration(labelText: claudio)
  );
}
}