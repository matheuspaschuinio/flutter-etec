import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(title: 'Flutter', home: MyHomePage()));
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}
String nome = '';
TextEditingController txtNome = TextEditingController();

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(title: const Text('Caixa de mensagem'),backgroundColor: const Color.fromARGB(66, 42, 170, 221),), 
        body: Column(children: [
          botao('cadastro', mensagem),
          Text('o nome digitado foi: $nome'),
          ]));
  }

  botao(String texto, Function funcao){
  return ElevatedButton(
  onPressed: ()=> funcao(),
  child: Text(texto));
  }

  mensagem(){
    return showDialog(
      context: context,
      builder: (context) => AlertDialog(
          title: const Text('Título'),
          content: TextField(
            controller: txtNome,
            decoration: const InputDecoration(labelText: 'Digite seu nome:'),),
          actions: [botaoTexto('ok')]));
}

botaoTexto(String tex){
    return ElevatedButton(
      onPressed:() {
        setState(()=> nome = txtNome.text);
        Navigator.pop(context);
      },
      child: Text(tex));
}
}