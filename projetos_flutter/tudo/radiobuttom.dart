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
        appBar: AppBar(title: const Text('Flutter')), 
        body: Column(children: [
          rdbDS(),
          rdbADM(),
          rdbNUT(),
          rdbMEC(),
          Text('seu curso e: $curso')
        ])
    );
  }

  String curso = '';

  List<String> listagem = [
    'desenvilvimento de sistemas',
    'administração',
    'nutrição',
    'mecanica'
  ];
  rdbDS() {
    return RadioListTile(
      title: Text(listagem[0]),
      value: listagem[0],
      groupValue: curso,
      onChanged: ((value) => setState(() => curso = value!)));
  }
  rdbADM() {
    return RadioListTile(
      title: Text(listagem[1]),
      value: listagem[1],
      groupValue: curso,
      onChanged: ((value) => setState(() => curso = value!)));
  }
  rdbNUT() {
    return RadioListTile(
      title: Text(listagem[2]),
      value: listagem[2],
      groupValue: curso,
      onChanged: ((value) => setState(() => curso = value!)));
  }
  rdbMEC() {
    return RadioListTile(
      title: Text(listagem[3]),
      value: listagem[3],
      groupValue: curso,
      onChanged: ((value) => setState(() => curso = value!)));
  }
}