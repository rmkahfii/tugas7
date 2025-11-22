import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/cart_model.dart';
import 'cart_pages.dart';

class ProductPage extends StatelessWidget {
  const ProductPage({super.key});

  String formatRp(int number) {
    return number.toString().replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (Match m) => '${m[1]}.',
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<Product> products = [
      Product(
        name: 'Laptop',
        image: 'assets/images/laptop2.jpg',
        price: 10000000,
      ),
      Product(name: 'Mouse', image: 'assets/images/mouse.jpg', price: 200000),
      Product(
        name: 'Keyboard',
        image: 'assets/images/keyboard.jpg',
        price: 150000,
      ),
      Product(
        name: 'Tablet',
        image: 'assets/images/tablet.jpg',
        price: 5000000,
      ),
      Product(
        name: 'Jam Tangan',
        image: 'assets/images/watch5.jpg',
        price: 7000000,
      ),
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF2F5F8),
      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
        title: const Text(
          'Daftar Produk',
          style: TextStyle(color: Colors.white),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 20.0),
            child: Consumer<CartModel>(
              builder: (context, cart, child) {
                return Badge(
                  label: Text('${cart.totalItems}'),
                  isLabelVisible: cart.totalItems > 0,
                  child: IconButton(
                    icon: const Icon(Icons.shopping_cart, color: Colors.white),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const CartPage(),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),

      // BODY
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: products.length,
        itemBuilder: (context, index) {
          final product = products[index];

          return Container(
            margin: const EdgeInsets.only(bottom: 15),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.15),
                  blurRadius: 10,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.all(15),

              // GAMBAR PRODUK
              leading: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  product.image,
                  width: 70,
                  height: 70,
                  fit: BoxFit.cover,
                ),
              ),

              // NAMA & HARGA
              title: Text(
                product.name,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: Text(
                "Rp ${formatRp(product.price)}",
                style: const TextStyle(fontSize: 16, color: Colors.black87),
              ),

              // TOMBOL ICON KERANJANG (ASLINYA)
              trailing: IconButton(
                icon: const Icon(
                  Icons.add_shopping_cart,
                  size: 28,
                  color: Colors.blueAccent,
                ),
                onPressed: () {
                  Provider.of<CartModel>(context, listen: false).add(product);

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('${product.name} ditambahkan ke keranjang'),
                      duration: const Duration(seconds: 1),
                    ),
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }
}
