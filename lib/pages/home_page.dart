import 'package:coffee2/components/bottom_nav_bar.dart';
import 'package:coffee2/const.dart';
import 'package:flutter/material.dart';
import 'package:coffee2/models/coffee_shop.dart';
import 'package:coffee2/models/coffee.dart';
import 'cart_page.dart';
import 'shop_page.dart';
import 'favorites_page.dart';
import 'orders_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  final CoffeeShop coffeeShop = CoffeeShop();

  void navigateBottomBar(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  void addToCart(Coffee coffee) {
    setState(() {
      coffeeShop.addItemToCart(coffee);
    });
  }

  void removeFromCart(Coffee coffee) {
    setState(() {
      coffeeShop.removeItemFromCart(coffee);
    });
  }

  // NEW METHODS
  void addToFavorites(Coffee coffee) {
    setState(() {
      coffeeShop.addToFavorites(coffee);
    });
  }

  void removeFromFavorites(Coffee coffee) {
    setState(() {
      coffeeShop.removeFromFavorites(coffee);
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      ShopPage(
        coffeeShop: coffeeShop,
        onAddToCart: addToCart,
        //coffeeShop: coffeeShop, // Pass coffeeShop for favorites check
      ),
      CartPage(
        coffeeShop: coffeeShop,
        onRemoveFromCart: removeFromCart,
      ),
    ];

    return Scaffold(
      backgroundColor: backgroundColor,
      drawer: Drawer(
        backgroundColor: backgroundColor,
        child: Column(
          children: [
            // Drawer header
            DrawerHeader(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFFFAF3E0), Color(0xFFF5E6D3)],
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    'lib/images/coffeeicon.png',
                    height: 60,
                    width: 60,
                  ),
                  const SizedBox(height: 5),
                  const Text(
                    'COFFEE HUB',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: primaryBrown,
                      letterSpacing: 2,
                    ),
                  ),
                ],
              ),
            ),

            // Favorites option
            ListTile(
              leading: Icon(
                Icons.favorite,
                color: coffeeShop.favorites.isNotEmpty
                    ? Colors.red
                    : primaryBrown,
              ),
              title: const Text(
                'My Favorites',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: textDark,
                ),
              ),
              trailing: coffeeShop.favorites.isNotEmpty
                  ? Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  '${coffeeShop.favorites.length}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              )
                  : null,
              onTap: () {
                Navigator.pop(context); // Close drawer
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        FavoritesPage(
                          coffeeShop: coffeeShop,
                          onAddToCart: addToCart,
                          onRemoveFromFavorites: removeFromFavorites,
                        ),
                  ),
                );
              },
            ),

            //const Divider(),

            // Shop option
            ListTile(
              leading: const Icon(Icons.shopping_bag, color: primaryBrown),
              title: const Text(
                'Shop',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: textDark,
                ),
              ),
              onTap: () {
                Navigator.pop(context);
                setState(() {
                  _selectedIndex = 0;
                });
              },
            ),

            // My Orders option
            ListTile(
              leading: const Icon(Icons.receipt_long, color: primaryBrown),
              title: const Text(
                'My Orders',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: textDark,
                ),
              ),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => OrdersPage(coffeeShop: coffeeShop),
                  ),
                );
              },
            ),
          ],
        ),
      ),
      bottomNavigationBar: MybottomNavBar(
        onTabchange: (index) => navigateBottomBar(index),
      ),
      body: pages[_selectedIndex],
    );
  }
}
