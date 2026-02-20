import 'dart:math';

import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

// Stateless são widgets que não mudam, colocamos as infos do app
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: 'Appiadas', home: AppiadasHome());
  }
}

// Iremos criar a classe piada para definir o que será uma piada para nós
// Uma piada precisa ter uma pergunta e uma resposta
class Piada {
  final String pergunta;
  final String resposta;

  // Aqui definimos o construtor
  Piada({required this.pergunta, required this.resposta});
}

class AppiadasHome extends StatefulWidget {
  const AppiadasHome({super.key});

  @override
  State<AppiadasHome> createState() => _AppiadasScreenState();
}

// Aqui colocamos toda a estrutura do app
class _AppiadasScreenState extends State<AppiadasHome> {
  //Aqui criamos a lista de piadas e utilizamos o _ para indicar que é um vetor PRIVADO
  final List<Piada> _piadas = [
    Piada(
      pergunta: "Por que o programador foi ao médico?",
      resposta: "Porque ele estava com um bug :)",
    ),
    Piada(
      pergunta: "Por que a Karine comprou um óculos vermelho?",
      resposta: "Para Ver Melhor :)",
    ),
  ];

  Piada _piadaSelecionada = Piada(
    pergunta: "Aqui terá uma pergunta",
    resposta: "Aqui terá uma resposta",
  );

  // Método para trocar piada
  void _trocarPiada() {
    setState(() {
      var indice = Random().nextInt(_piadas.length);
      _piadaSelecionada = _piadas[indice];
    });
  }

  @override
  Widget build(BuildContext context) {
    // O Scaffold fornece uma estrutura de design básica do projeto
    return Scaffold(
      //appBar: AppBar(title: Text("Appiadas")),

      //Declaramos um container para agrupar os elementos
      body: Container(
        // O double.infinity faz com que ocupe a largura total do container
        width: double.infinity,
        // Para utilizar o padding, precisamos utilizar o objeto EdgeInsets
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("images/background_joker.png"),
            fit: BoxFit.cover,
          ),
        ),
        // Aqui definimos o primeiro "filho" no container (Para ficar um elemento abaixo do outro)
        child: Column(
          //O mainAxisAligment centraliza o elemento verticalmente no container
          mainAxisAlignment: MainAxisAlignment.center,
          //O mainAxisAligment centraliza o elemento horizontalmente no container
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              _piadaSelecionada.pergunta,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                fontStyle: FontStyle.italic,
                fontWeight: FontWeight.bold,
                color: Colors.deepOrange,
              ),
            ),

            //Esse SizedBox irá definir o espaço entre um texto e o outro
            SizedBox(height: 24),

            Text(
              _piadaSelecionada.resposta,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                fontStyle: FontStyle.italic,
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
            ),

            //Esse SizedBox irá definir o espaço entre o texto e o botão
            SizedBox(height: 24),
            
            // Esse SizedBox irá definir a largura do widget Button
            SizedBox(
              width: double.infinity,
              //Com esse botão, nós passamos como parâmetro a ação que queremos executar e o "filho", que pode ser o texto que irá aparecer no botão
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 24),
                ),
                onPressed: _trocarPiada,
                child: Text("Nova piada"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
