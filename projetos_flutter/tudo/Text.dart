import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(title: 'Flutter', home: MyHomePage()));
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(title: const Text('Widget')), 
        body: Column(children: [
          texto(),
          
          textotwo(),

          boxTexto(),
          
          btnsomar(),

        ])
    );
  }
}

texto(){
  // ignore: prefer_const_constructors
  return  Text('Widget Test',
  style: estilotxt(),
  );
}
textotwo(){
  return  Text('Text dois',
  style: estilotxt(),
  );
}
estilotxt(){
  return const TextStyle(
    backgroundColor: Color.fromARGB(96, 60, 255, 0),
    color: Color.fromARGB(255, 148, 9, 167),
    fontSize: 20,
    fontWeight: FontWeight.bold,
  );
}
boxTexto(){
  return  const TextField(
    keyboardType: TextInputType.multiline,
    maxLength: 40,
    maxLines: 3,
    textAlign: TextAlign.right,
    decoration: InputDecoration(prefixtext: 'Antes do verbo: '),);
}
btnsomar(){
return ElevatedButton(onPressed: (){},
style: ElevatedButton.styleFrom(
    padding: const EdgeInsets.symmetric(horizontal: 90, vertical: 20),
),

child: const Text("somar"));
}