import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Material App',
      home: Inicio(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class Inicio extends StatelessWidget {
  const Inicio({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('App Login', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.black,
      ),
      body: Cuerpo(),
    );
  }
}

class Cuerpo extends StatelessWidget {
  const Cuerpo({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: NetworkImage('https://upload.wikimedia.org/wikipedia/commons/thumb/9/98/Andromeda_Galaxy_%28with_h-alpha%29.jpg/500px-Andromeda_Galaxy_%28with_h-alpha%29.jpg'),
          fit: BoxFit.cover,
        ),
      ),
      child: Column(
        children: [
          Titulo(),
          CampoUser(),
          CampoPassword(),
          BotonLogin(),
        ],
      ),
    );
  }
}

  Widget Titulo() {
    return Center(
      child: Text("Login",
          style: TextStyle(
            fontSize: 40,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        )
      );
  }

  Widget CampoUser() {
    return Center(
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 40.0, vertical: 30.0),
        child: TextField(
          decoration: InputDecoration(
            hintText: 'Ingrese usuario:',
            filled: true,
            fillColor: Colors.white.withOpacity(0.8),
            border: OutlineInputBorder(),
          )
        )
      )
    );
  }

  Widget CampoPassword() {
    return Center(
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 40.0, vertical: 10.0),
        child: TextField(
          decoration: InputDecoration(
            hintText: 'Ingrese su contraseña:',
            filled: true,
            fillColor: Colors.white.withOpacity(0.8),
            border: OutlineInputBorder(),
          )
        )
      )
    );
  }

  Widget BotonLogin() {
    return Center(
      child: ElevatedButton(
        onPressed: () {},
        child: Text('Login', style: TextStyle(fontSize: 20, color: Colors.blueAccent),),
      ),
    );
  }
