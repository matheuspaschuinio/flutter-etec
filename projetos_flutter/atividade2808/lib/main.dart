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
          caixaTexto(txtN1, 'Primeiro valor'),
          caixaTexto(txtN2, 'Segundo valor'),

          botao('Somar', somar),
          caixaTexto(txtResultado, 'Resultado', habilitado: false, teclado: TextInputType.none),

          botao('Limpar', limpar),
        ])
    );
  }
}

TextEditingController txtN1 = TextEditingController();
TextEditingController txtN2 = TextEditingController();
TextEditingController txtResultado = TextEditingController();

caixaTexto(TextEditingController controle, String texto,
{bool habilitado = true, TextInputType teclado = TextInputType.number})
{
  return TextField(
    controller: controle,
    enabled: habilitado,
    keyboardType: teclado,
    decoration: InputDecoration(labelText: texto),
  );
}

botao(String texto, Function funcao)
{
  return ElevatedButton(
  onPressed: ()=> funcao(),
   child: Text(texto));
}

somar()
{
  int n1 = int.parse(txtN1.text);
  int n2 = int.parse(txtN2.text);

  int resultado = n1 + n2;

  txtResultado.text = '$resultado';
}

limpar()
{
  txtN1.clear();
  txtN2.clear();
  txtResultado.clear();
}