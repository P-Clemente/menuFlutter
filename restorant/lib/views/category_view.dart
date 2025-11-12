import 'package:flutter/material.dart';


class CategoryView extends StatelessWidget {
  CategoryView({super.key});

  final List<String> categories = ['Entradas', 'Platos Fuertes', 'Postres', 'Bebidas'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Categorías')),
      backgroundColor: Color(0xFFF0FCFF),
      body: ListView.builder(
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final category = categories[index];
          return Container(
            margin: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: ListTile(
              title: Text(category, style: TextStyle(color: Colors.white)),
              trailing: Icon(Icons.arrow_forward, color: Colors.white),
              tileColor: Colors.blueAccent, // color de fondo de cada ListTile
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              onTap: () {
                Navigator.pushNamed(context, '/platos', arguments: category);
              },
            ),
          );
        },
      ),
    );
  }
}