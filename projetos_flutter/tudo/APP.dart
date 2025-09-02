import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(title: 'Flutter', home: MyHomePage()));
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(title: const Text('APP'), backgroundColor: const Color.fromARGB(255, 139, 255, 44)), 
        body: Column(children: [
          Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
          rotulo('cadastro', const Color.fromARGB(255, 143, 22, 241)),
          rotulo('   ', const Color.fromARGB(255, 86, 244, 54)),
          rotulo('   ', const Color.fromARGB(255, 86, 244, 54)),
          ],),

          caixa(txtIdade, TextInputType.number, 'idade'),
          caixa(txtEmail, TextInputType.emailAddress, 'e-mail'),
          caixa(txtTelefone, TextInputType.phone, 'telefone'),

           Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
          botao('Incluir', Icons.add, incluir),
          botao('Excluir', Icons.delete, excluir),
          botao('Limpar', Icons.clear, limpar),
          ],),

        ]), backgroundColor: const Color.fromARGB(255, 6, 172, 223),);
  }
}

TextEditingController txtIdade = TextEditingController();
TextEditingController txtEmail = TextEditingController();
TextEditingController txtTelefone = TextEditingController();

rotulo(String conteudo, Color cor)
{
  return Text(conteudo, style: TextStyle(color:cor),);
}

caixa(TextEditingController controle, TextInputType teclado, String texto)
{
  return TextField(
    controller: controle,
    keyboardType: teclado, 
  decoration: InputDecoration(labelText: texto));
}

incluir(){

}
excluir(){

}
limpar(){

}

botao(String texto, IconData icone, Function funcao)
{
  return ElevatedButton.icon(
  onPressed: ()=> funcao(),
  label: Text(texto),
  icon: Icon(icone), );
}