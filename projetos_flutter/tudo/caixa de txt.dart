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
        appBar: AppBar(title: const Text('Caixa de mensagem'),backgroundColor: const Color.fromARGB(66, 42, 170, 221),), 
        body: Column(children: [
          botao(' mensagem ', mensagem1),
          botao('mensagem 2', mensagem2),
          botao('texto', texto1),
          botao('texto2', texto2),
          botao(texto, funcao)
          ]));
  }

  botao(String texto, Function funcao){
  return ElevatedButton(
  onPressed: ()=> funcao(),
   child: Text(texto));
  }

mensagem1(){
    return showDialog(
      context: context,
      builder: (context) => AlertDialog(
          title: const Text('Título'),
          content: const Text('Conteúdo'),
          actions: [botaoTexto('ok')]));
   }

mensagem2(){
    return showDialog(
      context: context,
      builder: (context) => AlertDialog(
          title: const Text('Título'),
          content: const Text('Conteúdo'),
          actions: [botaoTexto('sim'), botaoTexto('não')]));
   }

   texto1(){
    return showDialog(
      context: context,
      builder: (context) => AlertDialog(
          title: const Text('Título'),
          content: const TextField(),
          actions: [botaoTexto('ok')]));
   }

   texto2(){
    return showDialog(
      context: context,
      builder: (context) => AlertDialog(
          title: const Text('Título'),
          content: const TextField(
            decoration: InputDecoration(labelText: 'Digite o conteúdo'),),
          actions: [botaoTexto('ok')]));
   }

   botaoTexto(String nome){
    return ElevatedButton(
      onPressed: () => Navigator.pop(context), child: Text(nome));
   }
}