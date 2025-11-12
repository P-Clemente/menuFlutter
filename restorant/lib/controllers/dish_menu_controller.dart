import '../models/dish.dart';
//import '../imagenes/';

class DishMenuController {
  // Lista de todos los platos disponibles
  final List<Dish> allDishes = [
    Dish(
      name: 'Ensalada',
      description: 'Fresca y verde',
      price: 12000.0,
      category: 'Entradas',
      imageUrl: 'lib/imagenes/entradas/ensaladaVerde.jpeg',
    ),
    Dish(
      name: 'Empanadas de pollo',
      description: 'Frescas y rellenas',
      price: 3000.00,
      category: 'Entradas',
      imageUrl: 'lib/imagenes/entradas/empanada.jpeg',
    ),
    Dish(
      name: 'Bandeja Paisa',
      description: 'Plato típico colombiano',
      price: 25000.0,
      category: 'Platos Fuertes',
      imageUrl: 'lib/imagenes/platosFuertes/bandejaPaisa.jpeg',
    ),
    Dish(
      name: 'Ternera con fideos',
      description: 'Plato típico de China',
      price: 45000.0,
      category: 'Platos Fuertes',
      imageUrl: 'lib/imagenes/platosFuertes/terneraFideos.jpg',
    ),
    Dish(
      name: 'Pollo',
      description: 'Plato típico colombiano',
      price: 20000.0,
      category: 'Platos Fuertes',
      imageUrl: 'lib/imagenes/platosFuertes/pollo.jpeg',
    ),
    Dish(
      name: 'Bistec carne de res',
      description: 'Plato típico Francés',
      price: 45000.0,
      category: 'Platos Fuertes',
      imageUrl: 'lib/imagenes/platosFuertes/BistecCarneRes.webp',
    ),
    Dish(
      name: 'Costillas estofadas',
      description: 'Plato típico coreano',
      price: 45000.0,
      category: 'Platos Fuertes',
      imageUrl: 'lib/imagenes/platosFuertes/costillasEstofadas.jpg',
    ),
    Dish(
      name: 'Flan de coco',
      description: 'Postre dulce',
      price: 10000.0,
      category: 'Postres',
      imageUrl: 'lib/imagenes/postres/flanCoco.jpeg',
    ),
    Dish(
      name: 'Flan de café',
      description: 'Postre dulce',
      price: 8000.0,
      category: 'Postres',
      imageUrl: 'lib/imagenes/postres/flanCafe.webp',
    ),
    Dish(
      name: 'Arroz con leche',
      description: 'Postre dulce',
      price: 8000.0,
      category: 'Postres',
      imageUrl: 'lib/imagenes/postres/arrozConLeche.webp',
    ),
    Dish(
      name: 'Tarta de chocolate',
      description: 'Postre dulce',
      price: 10000.0,
      category: 'Postres',
      imageUrl: 'lib/imagenes/postres/tartaChocolate.jpg',
    ),
    Dish(
      name: 'Jugo de mango',
      description: 'Natural y frío',
      price: 6000.0,
      category: 'Bebidas',
      imageUrl: 'lib/imagenes/bebidas/mango.jpeg',
    ),
    Dish(
      name: 'Jugo de maracuyá',
      description: 'Natural y frío',
      price: 6000.0,
      category: 'Bebidas',
      imageUrl: 'lib/imagenes/bebidas/maracuya.jpeg',
    ),
    Dish(
      name: 'Jugo de mora',
      description: 'Natural y frío',
      price: 6000.0,
      category: 'Bebidas',
      imageUrl: 'lib/imagenes/bebidas/mora.jpeg',
    ),
    Dish(
      name: 'Jugo de lulo',
      description: 'Natural y frío',
      price: 6000.0,
      category: 'Bebidas',
      imageUrl: 'lib/imagenes/bebidas/lulo.jpeg',
    ),
  ];

  // Método para filtrar platos por categoría
  List<Dish> getDishesByCategory(String category) {
    return allDishes.where((dish) => dish.category == category).toList();
  }
}