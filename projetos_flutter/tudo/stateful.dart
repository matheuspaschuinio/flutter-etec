import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(title: 'stateless vs stateful', home: MyHomePage(),));
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

int cont = 10;

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(title: const Text('stateless vs stateful'), backgroundColor: const Color.fromARGB(255, 9, 177, 177),), 
        body: Column(children: [
          Text("$cont"),
          botao(),
          butao(),
          
        ])
    );
  }
  botao()
  {
    return ElevatedButton(
      onPressed: () => setState(() => cont++),
    child: const Text('incrementar'));
  }

  butao()
  {
    return ElevatedButton(
      onPressed: () => setState(() => cont--),
    child: const Text('diminuir'));
  }
 
}