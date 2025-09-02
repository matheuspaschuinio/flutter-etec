import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(title: 'Flutter', home: MyHomePage()));
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}


  double orcamento = 0, total = 0;
class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(title: const Text('DS MOTORS'), backgroundColor: const Color.fromARGB(255, 30, 207, 198),), 
        body: Column(children: [

          
          chkalinhamento('Alinhamento 90,00'),
          chkbalanceamento('Balanceamento 60,00'),
          chkoleo('Troca de óleo 240,00'),
          chkfiltro('Troca de filtro 80,00'),
          chkpastilha('Pastilha de freios 200,00'),
          caixa('Outos gastos'),

          botao(calcular, 'Total'),

          Text('Total do orçamento: $orcamento'),

          botao(limpar, 'Novo Orçamento')

        ])
    );
  }

  TextEditingController outros = TextEditingController();

  caixa(String texto){
    return TextField(
      controller: outros,
    keyboardType: TextInputType.number,
    decoration: InputDecoration(labelText: texto)
    );
  }

  bool alinhamento = false;
  bool balanceamento = false;
  bool oleo = false;
  bool filtro = false;
  bool pastilha = false;

  chkalinhamento(String texto) {
  return CheckboxListTile(
    title: Text(texto),
    value: alinhamento,
     onChanged: ((value)=> setState(() => alinhamento = value!)));
  }
  chkbalanceamento(String texto) {
  return CheckboxListTile(
    title: Text(texto),
    value: balanceamento,
     onChanged: ((value)=> setState(() => balanceamento = value!)));
  }
  chkoleo(String texto) {
  return CheckboxListTile(
    title: Text(texto),
    value: oleo,
     onChanged: ((value)=> setState(() => oleo = value!)));
  }
  chkfiltro(String texto) {
  return CheckboxListTile(
    title: Text(texto),
    value: filtro,
     onChanged: ((value)=> setState(() => filtro = value!)));
  }

  chkpastilha(String texto) {
  return CheckboxListTile(
    title: Text(texto),
    value: pastilha,
     onChanged: ((value)=> setState(() => pastilha = value!)));
  }

  botao(Function funcao, String texto){
    return ElevatedButton(
  onPressed: ()=> setState(() =>funcao()),
  child: Text(texto),
  style: ElevatedButton.styleFrom(
  foregroundColor: Colors.white,
  backgroundColor: Colors.blue,
  ));
  }

  calcular(){
    if (alinhamento == true){orcamento += 90; }
    if (balanceamento == true) {orcamento += 60;}
    if (oleo == true) {orcamento += 240;}
    if (filtro == true) {orcamento += 80;}
    if (pastilha == true) {orcamento += 200;}

    if (outros.text == '') {
     orcamento += 0;
   }
    else {
      orcamento += double.parse(outros.text);
    }
   
  }


  limpar(){
    outros.clear();
    orcamento = 0;
    alinhamento = false;
    balanceamento = false;
    oleo = false;
    filtro = false;
    pastilha = false;
  }
}


