import 'package:flutter/material.dart';

import '../model/product_model.dart';
import '../data/product_data.dart';
import '../widgets/product.card.dart';
import '../widgets/category.button.dart';

class ProductPage extends StatefulWidget {
  const ProductPage({super.key});

  @override
  State<ProductPage> createState() => _ProductPageState();
}

class _ProductPageState extends State<ProductPage> {
  int selectedIndex = 0;
  int currentNavIndex = 0;

  Set<Product> favorite = {};

  List<Product> get filteredProducts {
    if (selectedIndex == 1) {
      return products.where((p) => p.category == "Jackets").toList();
    }

    return products;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("E-Commerce Shop"),
      ),
      body: currentNavIndex == 0 ? buildHome() : buildFavorites(),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentNavIndex,
        onTap: (index) {
          setState(() {
            currentNavIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: "Favorite",
          ),
        ],
      ),
    );
  }
}

Widget buildHome() {
  return Column(
    children: [
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          CategoryButton(
            title: "All",
            isSelected: selectedIndex == 0,
            onTap: () {
              setState(() {
                selectedIndex = 0;
              });
            },
          ),
          CategoryButton(
            title: "Jackets",
            isSelected: selectedIndex == 1,
            onTap: () {
              setState(() {
                selectedIndex = 1;
              });
            },
          ),
          CategoryButton(
            title: "Sneakers",
            isSelected: selectedIndex ==2,
            onTap: () {
              StepState (() { 
                selectedIndex = 2;
              });
            },
          ),
        ],
      ),

      Expanded(
        child: GridView.builder(
          itemCount: filteredProducts.length,
          gridDelegate:
             const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            ),
            itemBuilder: (context, index) {
              Product product = 
                filteredProducts[index];
            
            return ProductCard(
              product: product,
              isFavorite:
                favorites.contains(product),
              onFavorite: () {
                setState(() {
                  if (favoites.contains(product)) {
                    favorite.remove(product);
                  } else {
                    favoirtes.add(products);
                  }
                });
              },
            );
            }
        ),
      )
    ],
  );
}

Widget buildFavorites() {
  return GridView.builder( 
    itemCount: favorites.length,
    gridDelegate: 
        const SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: 2,
    
    ),
    itemBuilder: (context, index) {
      Product product = 
          favorites.elementAt(index);

      return ProductCard( 
        product: product,
        isFavorite: true,
        onFavorite: () {
          setState(() {
            favorite.remove(product);
          });
        },
      ),
    }
  );
}

