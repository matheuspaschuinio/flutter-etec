import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(title: 'Flutter', home: MyHomePage()));
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(title: const Text('Orcamento')), 
        body: Column(children: [
          caixa(),
          rdbres(),
          rdbcom(),
          swtIncendio(),
          swtDesaNatu(),
          swtFranqRedu(),
          botao(calcular, 'Calcular Seguro'),
          Text('Valor do Seguro: $orcamento'),
          botao(limpar, 'novo calculo'),
        ])
    );
  }

  double orcamento = 0;

TextEditingController valor = TextEditingController();
  caixa(){
  return TextField(
    controller: valor,
    decoration: const InputDecoration(helperText: "Digite o seu nome",
    suffixIcon: Icon(Icons.add_home)),
  );
}

  bool res = true;

  rdbres() {
    return RadioListTile(
      title: const Text('Residencial - 1%'),
      value: true,
      groupValue: res,
      onChanged: ((value) => setState(() => res = value!)));
  }
  rdbcom() {
    return RadioListTile(
      title: const Text('Comercial - 2%'),
      value: false,
      groupValue: res,
      onChanged: ((value) => setState(() => res = value!)));
  }
  bool ince = false;
  bool desas = false;
  bool franq = false;
  swtIncendio() {
    return SwitchListTile(
      title: const Text('Incendio -200,00'),
      value: ince,
      onChanged: ((value) => setState(() => ince = value)));
    }
  swtDesaNatu() {
    return SwitchListTile(
      title: const Text('Desastres Naturais -100,00'),
      value: desas,
      onChanged: ((value) => setState(() => desas = value)));
  }
  swtFranqRedu() {
    return SwitchListTile(
      title: const Text('franquia reduzida - 300,00'),
      value: franq,
      onChanged: ((value) => setState(() => franq = value)));
  }

  botao(Function funcao, String texto){
    return ElevatedButton(
  onPressed: ()=> setState(() =>funcao()),
  style: ElevatedButton.styleFrom(
  foregroundColor: Colors.white,
  backgroundColor: Colors.blue,
  ),
  child: Text(texto));
  }
  calcular(){
    if (valor.text != ''){
    orcamento = double.parse(valor.text);
    }
    if (res == true){orcamento -= orcamento*0.01;}
    else {orcamento -= orcamento*0.02;}
    if (ince == true){orcamento -= 200; }
    if (desas == true){orcamento -= 100; }
    if (franq == true) {orcamento -= 300;}
  }
  limpar(){
    valor.clear();
    orcamento = 0;
    ince = false;
    desas = false;
    
  }
}