import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(title: 'Flutter', home: MyHomePage()));
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(title: const Text('Aula de Flutter')), 
        body: Column(children: [

          const Text('primeiro texto'),

          rotulo1(),

          rotulo2(),

          caixa1(),

          botao(),

          botao2(),


          botao3(),



        ])
    );
  }
}


rotulo1(){
  return const Text('txt');
}

rotulo2(){
  return const Text('outro txt');
}

caixa1(){
  return const TextField(
    keyboardType: TextInputType.number,
    obscureText: true,
  );
}

botao(){
  return TextButton(onPressed: (){},
   child: const Text('Clique Aqui'));
}


botao2(){
  return ElevatedButton(onPressed: (){},
   child: const Text('botão'));
}

botao3(){
  return OutlinedButton(onPressed: (){},
   child: const Text('Não clique!'));
}