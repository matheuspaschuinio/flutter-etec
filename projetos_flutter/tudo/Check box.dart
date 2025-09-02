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
        appBar: AppBar(title: const Text('Check box'), backgroundColor: const Color.fromARGB(31, 22, 234, 206),), 
        body: Column(children: [

          chkModelo()

        ]), backgroundColor: Color.fromARGB(255, 3, 83, 93),
    );
  }


bool status = false;

chkModelo() {
  return CheckboxListTile(
    title: const Text('Status da CheckBox'),
    value: status,
     onChanged: ((value)=> setState(() => status = value!)));
}

}