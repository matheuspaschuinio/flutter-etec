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

          const Text('Nome'),
          nome(),
          const Text('Phone'),
          fone(),
          const Text('Idade'),
          idade(),
          const Text('E-mail'),
          email(),
          btncadas(),
          btncancel(),
          btnfecha(),



        ])
    );
  }
}

nome(){
  return const TextField();
}

fone(){
  return const TextField(keyboardType: TextInputType.phone,);
}

idade(){
  return const TextField(keyboardType: TextInputType.number,);
}

email(){
  return const TextField(keyboardType: TextInputType.emailAddress,);
}

btncadas(){
  return ElevatedButton(onPressed: (){},
   child: const Text('Cadastrar'));
}

btncancel(){
  return ElevatedButton(onPressed: (){},
   child: const Text('Cancelar'));
}

btnfecha(){
  return TextButton(onPressed: (){},
   child: const Text('Fechar'));
}