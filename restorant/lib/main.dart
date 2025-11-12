import 'package:flutter/material.dart';
import 'views/home_view.dart';
import 'views/category_view.dart';
import 'views/dish_list_view.dart';

void main() => runApp(MenuApp());

class MenuApp extends StatelessWidget {
  const MenuApp({super.key});
  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Menú MVC',
      theme: ThemeData(primarySwatch: Colors.orange),
      initialRoute: '/',
      routes: {
        '/': (context) => HomeView(),
        '/categorias': (context) => CategoryView(),
        '/platos': (context) => DishListView(),
      },
    );
  }
}