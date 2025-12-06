import 'package:coffee2/models/coffee.dart';

class Order {
  final List<Coffee> items;
  final DateTime date;
  final double total;

  Order({required this.items,
    required this.date,
    required this.total
  });
}
