import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(title: 'Flutter', home: MyHomePage()));
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}


  double salario = 0, total = 0;
class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(title: const Text('Flutter')), 
        body: Column(children: [

          caixa(),
          
          chkplano('Plano de Saúde - 200,00'),
          chkvale('Vale Alimentação - 150,00'),
          chkcontribuicao('Contribuição Sindical - 60,00'),
          chkclube('Clube Social - 50,00'),

          botao(calcular, 'Calcular'),

          Text(salario.toString()),

          botao(limpar, 'Nova Simulação')

        ])
    );
  }

  TextEditingController sal = TextEditingController();

  caixa(){
    return TextField(
      controller: sal,
    keyboardType: TextInputType.number,
    decoration: const InputDecoration(labelText: 'Salário Bruto')
    );
  }

  bool plano = false;
  bool vale = false;
  bool contribuicao = false;
  bool clube = false;

  chkplano(String texto) {
  return CheckboxListTile(
    title: Text(texto),
    value: plano,
     onChanged: ((value)=> setState(() => plano = value!)));
  }
  chkvale(String texto) {
  return CheckboxListTile(
    title: Text(texto),
    value: vale,
     onChanged: ((value)=> setState(() => vale = value!)));
  }
  chkcontribuicao(String texto) {
  return CheckboxListTile(
    title: Text(texto),
    value: contribuicao,
     onChanged: ((value)=> setState(() => contribuicao = value!)));
  }
  chkclube(String texto) {
  return CheckboxListTile(
    title: Text(texto),
    value: clube,
     onChanged: ((value)=> setState(() => clube = value!)));
  }

  botao(Function funcao, String texto){
    return ElevatedButton(
  onPressed: ()=> setState(() =>funcao()),
  child: Text(texto),);
  }

  calcular(){

    salario = double.parse(sal.text);

    if (plano == true){salario -= 200; }
    if (vale == true) {salario -= 150;}
    if (contribuicao == true) {salario -= 60;}
    if (clube == true) {salario -= 50;}
   

  }


  limpar(){
    sal.clear();
    salario = 0;
    plano = false;
    vale = false;
    contribuicao = false;
    clube = false;
  }
}


