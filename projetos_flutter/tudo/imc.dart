import 'dart:io';

import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(title: 'IMC', home: MyHomePage()));
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(title: const Text('IMC'), backgroundColor: Color.fromARGB(255, 8, 165, 113),), 
        body: Column(children: [

          caixaTexto(txtPeso, 'Digite seu peso'),
          caixaTexto(txtAltura, 'Digite sua altura'),

          botao('Calcular', calcular, icone: Icons.calculate),
          caixaTexto(txtResultado, 'Resultado', habilitado: false, teclado: TextInputType.none),
          caixaTexto(txtClassificacao, 'Classificação do paciente', habilitado: false, teclado: TextInputType.none),

          Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
          botao('Limpar', limpar),
          botao('Fechar', fechar, icone: Icons.exit_to_app),
          ],),
        ])
    );
  }
}

TextEditingController txtPeso = TextEditingController();
TextEditingController txtAltura = TextEditingController();
TextEditingController txtResultado = TextEditingController();
TextEditingController txtClassificacao = TextEditingController();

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

botao(String texto, Function funcao, {IconData icone = Icons.cancel})
{
  return ElevatedButton.icon(
    onPressed: ()=> funcao(),
     label: Text(texto),
     icon: Icon(icone),);

}

calcular()
{
  double altura = double.parse(txtAltura.text.replaceAll(',', '.'));
  double peso = double.parse(txtPeso.text.replaceAll(',', '.'));

  double resultado = peso / (altura * altura);

  txtResultado.text = resultado.toStringAsFixed(2).replaceAll('.', ',');

  

  classificacao(resultado);
}

limpar()
{
  txtAltura.clear();
  txtPeso.clear();
  txtResultado.clear();
  txtClassificacao.clear();
}

fechar()
{
  exit(0);
}

classificacao(double resultado)
{
  if (resultado <= 18.5)
  {
    txtClassificacao.text = 'Abaixo do peso';
  }

  else if (resultado <= 24.9)
  {
    txtClassificacao.text = 'Peso ideal (Parabens)';
  }

  else if (resultado <= 29.9)
  {
    txtClassificacao.text = 'Levemente acima do peso';
  }

  else if (resultado <= 34.9)
  {
    txtClassificacao.text = 'Obesidade grau |';
  }

  else if (resultado <= 39.9)
  {
    txtClassificacao.text = 'Obesidade grau || (Severa)';
  }

  else
  {
    txtClassificacao.text = 'Obesidade grau ||| (Morbida)';
  }
}