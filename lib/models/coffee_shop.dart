import 'coffee.dart';
import 'order.dart';

class CoffeeShop {
  final List<Coffee> _shop = [
    Coffee(
      name: 'Espresso',
      price: '15',
      imagePath: 'lib/images/espresso.png',
      description: 'Bold shot of pure coffee. Quick energy boost.',
      rating: '4.9',
    ),
    Coffee(
      name: 'Cappuccino',
      price: '18',
      imagePath: 'lib/images/cappuccino.png',
      description: 'Perfect balance of espresso, milk, and foam.',
      rating: '4.8',
    ),
    Coffee(
      name: 'Macchiato',
      price: '21',
      imagePath: 'lib/images/macchiato.png',
      description: 'Espresso with frothy milk. Bold yet delicate.',
      rating: '4.7',
    ),
    Coffee(
      name: 'Mocha',
      price: '22',
      imagePath: 'lib/images/mocha.png',
      description: 'Espresso, chocolate, and steamed milk blend.',
      rating: '4.6',
    ),
    Coffee(
      name: 'Latte',
      price: '20',
      imagePath: 'lib/images/latte.png',
      description: 'Creamy with silky steamed milk. Comfort in a cup.',
      rating: '4.5',
    ),
  ];

  final List<Coffee> _userCart = [];
  final List<Coffee> _favorites = [];
  final List<Order> _orders = [];

  List<Coffee> get coffeeShop => _shop;

  List<Coffee> get userCart => _userCart;

  List<Coffee> get favorites => _favorites;

  List<Order> get orders => _orders;

  void addItemToCart(Coffee coffee) {
    _userCart.add(coffee);
  }

  void removeItemFromCart(Coffee coffee) {
    _userCart.remove(coffee);
  }

  void addToFavorites(Coffee coffee) {
    if (!_favorites.contains(coffee)) {
      _favorites.add(coffee);
    }
  }

  void removeFromFavorites(Coffee coffee) {
    _favorites.remove(coffee);
  }

  bool isFavorite(Coffee coffee) {
    return _favorites.contains(coffee);
  }

  void placeOrder() {
    double total = 0;
    for (var coffee in _userCart) {
      total += double.parse(coffee.price);
    }
    _orders.add(Order(items: List.from(_userCart), date: DateTime.now(), total: total));
    _userCart.clear();
  }
}