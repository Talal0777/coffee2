import 'package:flutter/material.dart';
import 'package:coffee2/const.dart';
import '../models/coffee.dart';
import '../models/coffee_shop.dart';

class CoffeeDetailPage extends StatefulWidget {
  final Coffee coffee;
  final void Function(Coffee) onAddToCart;
  final CoffeeShop coffeeShop;


  const CoffeeDetailPage({
    super.key,
    required this.coffee,
    required this.onAddToCart,
    required this.coffeeShop,
  });

  @override
  State<CoffeeDetailPage> createState() => _CoffeeDetailPageState();
}

class _CoffeeDetailPageState extends State<CoffeeDetailPage> {
  String selectedSize = 'medium';
  int selectedSugar = 2;

  @override
  void initState() {
    super.initState();
  }

  bool get isFavorite => widget.coffeeShop.isFavorite(widget.coffee);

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
            child: Column(
              children: [
                // Header
                Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: const Icon(
                          Icons.chevron_left,
                          color: primaryBrown,
                          size: 40,
                        ),
                      ),
                      Text(
                        widget.coffee.name,
                        style: const TextStyle(
                          fontSize: 25,
                          fontWeight: FontWeight.bold,
                          color: textDark,
                        ),
                      ),
                      const SizedBox(width: 48),
                    ],
                  ),
                ),

                // Coffee image
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 30),
                  padding: const EdgeInsets.all(60),
                  decoration: BoxDecoration(
                    color: cardBackground,
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.08),
                        blurRadius: 15,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Center(
                    child: Image.asset(
                      widget.coffee.imagePath,
                      width: 120,
                      height: 120,
                      errorBuilder: (context, error, stackTrace) {
                        return const Text(
                          '🥤',
                          style: TextStyle(fontSize: 100),
                        );
                      },
                    ),
                  ),
                ),

                const SizedBox(height: 25),

                // Order details card
                Expanded(
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 20),
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: cardBackground,
                      borderRadius: BorderRadius.circular(30),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.08),
                          blurRadius: 15,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Coffee name and favorite icon
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      widget.coffee.name,
                                      style: const TextStyle(
                                        fontSize: 22,
                                        fontWeight: FontWeight.bold,
                                        color: textDark,
                                      ),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    const SizedBox(height: 5),
                                    Text(
                                      '\$${widget.coffee.price}',
                                      style: const TextStyle(
                                        fontSize: 22,
                                        fontWeight: FontWeight.w800,
                                        color: accentOrange,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              // Favorite icon and rating
                              Column(
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(right: 8.0),
                                    child: IconButton(
                                      icon: Icon(
                                        isFavorite ? Icons.favorite : Icons.favorite_border,
                                        color: isFavorite ? Colors.red : accentOrange,
                                        size: 30,
                                      ),
                                      onPressed: () {
                                        setState(() {
                                          if (isFavorite) {
                                            widget.coffeeShop.removeFromFavorites(widget.coffee);
                                          } else {
                                            widget.coffeeShop.addToFavorites(widget.coffee);
                                          }
                                        });
                                      },
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Row(
                                    children: [
                                      const Icon(
                                        Icons.star,
                                        color: Colors.amber,
                                        size: 20,
                                      ),
                                      const SizedBox(width: 4),
                                      Text(
                                        widget.coffee.rating,
                                        style: const TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                          color: textDark,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ],
                          ),

                          const SizedBox(height: 30),

                          // Size selection
                          const Text(
                            'Size',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: textDark,
                            ),
                          ),
                          const SizedBox(height: 15),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              _buildSizeOption('small', 40),
                              const SizedBox(width: 20),
                              _buildSizeOption('medium', 55),
                              const SizedBox(width: 20),
                              _buildSizeOption('large', 65),
                            ],
                          ),

                          const SizedBox(height: 30),

                          // Sugar selection
                          Row(
                            children: [
                              const Text(
                                'Sugar ',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                  color: textDark,
                                ),
                              ),
                              Text(
                                '(In Cubes)',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w400,
                                  color: textLight,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 15),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              _buildSugarOption(0),
                              const SizedBox(width: 12),
                              _buildSugarOption(1),
                              const SizedBox(width: 12),
                              _buildSugarOption(2),
                              const SizedBox(width: 12),
                              _buildSugarOption(3),
                              const SizedBox(width: 12),
                              _buildSugarOption(4),
                            ],
                          ),

                          const SizedBox(height: 35),

                          // Add to cart button
                          Center(
                            child: SizedBox(
                              width: MediaQuery.of(context).size.width * 0.6,
                              child: ElevatedButton(
                                onPressed: () {
                                  widget.onAddToCart(widget.coffee);
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: const Text(
                                        'Added to cart!',
                                        style: TextStyle(color: Colors.white),
                                      ),
                                      backgroundColor: primaryBrown,
                                      behavior: SnackBarBehavior.floating,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      duration: const Duration(seconds: 2),
                                    ),
                                  );
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: accentOrange,
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 16,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(25),
                                  ),
                                  elevation: 2,
                                ),
                                child: const Text(
                                  'BREW',
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w900,
                                    color: Colors.white,
                                    letterSpacing: 2,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSizeOption(String size, double cupSize) {
    bool isSelected = selectedSize == size;
    Color cupColor = isSelected ? primaryBrown : textLight.withOpacity(0.4);

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedSize = size;
        });
      },
      child: Container(
        width: 70,
        height: 70,
        decoration: BoxDecoration(
          color: isSelected ? accentOrange.withOpacity(0.1) : Colors.transparent,
          border: Border.all(
            color: isSelected ? accentOrange : Colors.grey.shade300,
            width: 2,
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Center(
          child: Icon(
            Icons.coffee,
            size: cupSize,
            color: cupColor,
          ),
        ),
      ),
    );
  }

  Widget _buildSugarOption(int level) {
    bool isSelected = selectedSugar == level;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedSugar = level;
        });
      },
      child: Container(
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          color: isSelected ? primaryBrown : Colors.transparent,
          border: Border.all(
            color: isSelected ? primaryBrown : Colors.grey.shade300,
            width: 2,
          ),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Center(
          child: _buildSugarCubes(level, isSelected),
        ),
      ),
    );
  }

  Widget _buildSugarCubes(int level, bool isSelected) {
    if (level == 0) {
      return Icon(
        Icons.block,
        size: 20,
        color: isSelected ? Colors.white : Colors.grey.shade400,
      );
    }

    return Text(
      level.toString(),
      style: TextStyle(
        color: isSelected ? Colors.white : primaryBrown,
        fontSize: 18,
        fontWeight: FontWeight.bold,
      ),
    );
  }
}
