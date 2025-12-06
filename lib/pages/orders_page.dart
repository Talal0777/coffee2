import 'package:flutter/material.dart';
import 'package:coffee2/const.dart';
import 'package:coffee2/models/coffee_shop.dart';
import 'package:intl/intl.dart';

class OrdersPage extends StatelessWidget {
  final CoffeeShop coffeeShop;

  const OrdersPage({super.key, required this.coffeeShop});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        title: const Text('My Orders'),
        backgroundColor: primaryBrown,
      ),
      body: coffeeShop.orders.isEmpty
          ? const Center(
              child: Text(
                'You have no orders yet.',
                style: TextStyle(fontSize: 18, color: textDark),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16.0),
              itemCount: coffeeShop.orders.length,
              itemBuilder: (context, index) {
                final order = coffeeShop.orders[index];
                return Card(
                  color: cardBackground,
                  margin: const EdgeInsets.only(bottom: 16.0),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15.0),
                  ),
                  elevation: 3,
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Order #${index + 1}',
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: primaryBrown,
                              ),
                            ),
                            Text(
                              DateFormat.yMMMd().format(order.date),
                              style: const TextStyle(
                                fontSize: 14,
                                color: textLight,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        ...order.items.map((coffee) => Padding(
                          padding: const EdgeInsets.symmetric(vertical: 4.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(coffee.name, style: const TextStyle(fontSize: 16, color: textDark)),
                              Text('\$${coffee.price}', style: const TextStyle(fontSize: 16, color: textDark)),
                            ],
                          ),
                        )),
                        const Divider(height: 20, thickness: 1, color: Colors.brown),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            const Text(
                              'Total: ',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: textDark,
                              ),
                            ),
                            Text(
                              '\$${order.total.toStringAsFixed(2)}',
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: accentOrange,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
