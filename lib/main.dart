import 'package:flutter/material.dart';

void main() {
  
  runApp(MyApp());

}

// Stateless são widgets que não mudam, colocamos as infos do app
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Appiadas',
      home:  AppiadasHome(),
    );
  }
}

class AppiadasHome extends StatefulWidget {
  const AppiadasHome({super.key});

  @override
  State<AppiadasHome> createState() => _AppiadasScreenState();
}

// Aqui colocamos toda a estrutura do app
class _AppiadasScreenState extends State<AppiadasHome> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //appBar: AppBar(title: Text("Appiadas")),
      //Declaramos um container para agrupar os elementos
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(image : AssetImage("images/background_joker.png"),
          fit: BoxFit.cover
          ),
        ),
        // Aqui definimos o primeiro "filho" no container (Para ficar um elemento abaixo do outro)
        child: Column(
          //O mainAxisAligment centraliza o elemento verticalmente no container
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text('Aqui terá uma piada',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 24,
              fontStyle: FontStyle.italic,
              fontWeight: FontWeight.bold,
              color: Colors.deepOrange
            ),
            )
            
          ],
        ),
      ),
    );
  }
}