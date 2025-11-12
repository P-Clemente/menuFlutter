import 'package:flutter/material.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Restaurante')),
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('lib/imagenes/generales/restaurante.jpeg'),
            fit: BoxFit.cover,
          ),
        ),
        child: Center(
          child: ElevatedButton(
            child: Text('Ver Categorías'),
            onPressed: () => Navigator.pushNamed(context, '/categorias'),
          ),
        ),
      ),
    );
  }
}
