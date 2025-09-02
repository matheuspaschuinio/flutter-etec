import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(title: 'Flutter', home: MyHomePage()));
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(title: const Text('Nubank 2'),backgroundColor: Color.fromARGB(255, 104, 67, 189),), 
        body: Column(children: [
          rotulo('100%'),
          rotulo('Confiável'),
          caixaTexto(),
          caixaTexto2(),
          caixaTexto3(),
          caixaTexto4(),
          caixaTexto5(),
          botao(),
          botaoBunito(),
          ]), backgroundColor: Color.fromARGB(255, 160, 247, 247),
    );
  }
}

rotulo(String conteudo)
{
  return Text(conteudo);

}

botao()
{
  return
  TextButton(onPressed: () {},
   child: const Text('Clique Aqui'));
}

botaoBunito()
{
  return
  ElevatedButton.icon(
    onPressed: () {},
    icon: const Icon(Icons.play_circle_fill_sharp),
    label: const Text('Danger'),);
}


caixaTexto()
{
  return const TextField(
    decoration: InputDecoration(helperText: "Digite o seu nome", suffixIcon: Icon(Icons.sim_card_rounded), filled: true),
  );
}

caixaTexto2()
{
  return const TextField(
    decoration: InputDecoration(errorText: "Erro", suffixIcon: Icon(Icons.star)),
  );
}

caixaTexto3()
{
  return const TextField(
    decoration: InputDecoration(hintText: "Insira seu CPF", suffixIcon: Icon(Icons.account_circle_rounded), border: OutlineInputBorder() ),
  );
}

caixaTexto4()
{
  return const TextField(
    decoration: InputDecoration(labelText: "Insira nº, senha, data e código de segurança do cartâo", suffixIcon: Icon(Icons.sports_golf)),
  );
}

caixaTexto5()
{
  return const TextField(
    decoration: InputDecoration(
      border: OutlineInputBorder(),
      hintText: 'Digite seu login',
      prefixIcon: Icon(Icons.login),
      filled: true,
    ),
  );
}