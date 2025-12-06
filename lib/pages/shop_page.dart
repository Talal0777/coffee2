import 'package:flutter/material.dart';
import 'package:coffee2/const.dart';
import 'package:coffee2/models/coffee_shop.dart';
import '../models/coffee.dart';
import 'coffee_detail_page.dart';

class ShopPage extends StatelessWidget {
  final CoffeeShop coffeeShop;
  final void Function(Coffee) onAddToCart;

  const ShopPage({
    super.key,
    required this.coffeeShop,
    required this.onAddToCart,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: Stack(
        children: [
          // Coffee pattern background
          Positioned.fill(
            child: Opacity(
              opacity: 0.20,
              child: GridView.builder(
                physics: const NeverScrollableScrollPhysics(),
                padding: const EdgeInsets.all(20),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 5,
                  mainAxisSpacing: 20,
                  crossAxisSpacing: 30,
                ),
                itemCount: 50,
                itemBuilder: (context, index) {
                  return Transform.rotate(
                    angle: (index * 0.9),
                    child: const Text(
                      '☕',
                      style: TextStyle(fontSize: 25, color: primaryBrown),
                    ),
                  );
                },
              ),
            ),
          ),

          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header with menu and search
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        onPressed: () {
                          Scaffold.of(context).openDrawer();
                        },
                        icon: const Icon(
                          Icons.menu,
                          color: primaryBrown,
                          size: 28,
                        ),
                      ),
                      IconButton(
                        onPressed: () {},
                        icon: const Icon(
                          Icons.search,
                          color: primaryBrown,
                          size: 30,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 30),

                  // Title
                  RichText(
                    text: const TextSpan(
                      style: TextStyle(
                        fontSize: 35,
                        fontWeight: FontWeight.bold,
                        height: 1.5,
                      ),
                      children: [
                        TextSpan(
                          text: "It's Great ",
                          style: TextStyle(color: textDark),
                        ),
                        TextSpan(
                          text: "Day for\nCoffee.",
                          style: TextStyle(color: lightBrown),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 30),

                  // Coffee menu list
                  Expanded(
                    child: ListView.builder(
                      itemCount: coffeeShop.coffeeShop.length,
                      itemBuilder: (context, index) {
                        Coffee coffee = coffeeShop.coffeeShop[index];
                        return GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => CoffeeDetailPage(
                                  coffee: coffee,
                                  onAddToCart: onAddToCart,
                                  coffeeShop: coffeeShop,
                                ),
                              ),
                            );
                          },
                          child: Container(
                            margin: const EdgeInsets.only(bottom: 15),
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: cardBackground,
                              borderRadius: BorderRadius.circular(20),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.grey.withOpacity(0.1),
                                  blurRadius: 10,
                                  offset: const Offset(0, 5),
                                ),
                              ],
                            ),
                            child: Row(
                              children: [
                                // Coffee image icon
                                Container(
                                  width: 65,
                                  height: 65,
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFFAF3E0),
                                    borderRadius: BorderRadius.circular(15),
                                  ),
                                  padding: const EdgeInsets.all(6),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(10),
                                    child: Image.asset(
                                      coffee.imagePath,
                                      width: 38,
                                      height: 38,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),

                                const SizedBox(width: 15),

                                // Coffee name
                                Expanded(
                                  child: Text(
                                    coffee.name,
                                    style: const TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.w500,
                                      color: textDark,
                                    ),
                                  ),
                                ),

                                // Arrow icon
                                const Icon(
                                  Icons.chevron_right,
                                  color: accentOrange,
                                  size: 40,
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}