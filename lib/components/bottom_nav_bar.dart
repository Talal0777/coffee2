import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';

class MybottomNavBar extends StatelessWidget{
  void Function(int)? onTabchange;
  MybottomNavBar({super.key, required this.onTabchange });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(30),
      child: GNav(
        onTabChange: (value) => onTabchange!(value),
      color: Colors.grey[900],
        mainAxisAlignment: MainAxisAlignment.center,
        activeColor: Colors.grey.shade900,
        tabBorderRadius: 40,
        tabActiveBorder: Border.all(color: Colors.black),
        tabs: [
          GButton(
              icon: Icons.home,
            text: 'Shop',
          ),
    GButton(
        icon: Icons.shopping_bag_outlined,
        text: 'Cart',
    ),
        ],
      ),
    );
  }
}