import 'package:flutter/material.dart';
import '../controllers/dish_menu_controller.dart';
import '../models/dish.dart';

class DishListView extends StatelessWidget {
   DishListView({super.key});

  //final MenuController controller = MenuController();
final DishMenuController controller = DishMenuController();

  @override
  Widget build(BuildContext context) {
    // Verificamos que haya argumentos
    final route = ModalRoute.of(context);
    final String category =
        route?.settings.arguments as String? ?? 'Sin categoría';

    // Obtenemos los platos por categoría
    final List<Dish> dishes = controller.getDishesByCategory(category);

    return Scaffold(
      appBar: AppBar(title: Text('Platos: $category')),
      backgroundColor: Color(0xFFF0FCFF),
      body: ListView.builder(
        itemCount: dishes.length,
        itemBuilder: (context, index) {
          final dish = dishes[index];
          return Card(
            margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            color: Color(0xFF278BF5),
            child: ListTile(
              title: Text(dish.name),
              subtitle: Text(dish.description),
              trailing: Text('\$${dish.price.toStringAsFixed(2)}'),
              leading: Image.asset(
                dish.imageUrl,
                width: 100,
                height: 200,
                fit: BoxFit.cover,
              ),
            ),
          );
        },
      ),
    );
  }
}
