import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:tugas7/models/cart_model.dart';
import 'package:tugas7/pages/product_pages.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => CartModel(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'VapeVerse Store',
        theme: ThemeData(
          primarySwatch: Colors.deepPurple,
          scaffoldBackgroundColor: const Color(0xFFF3EFFE),
        ),
        home: const ProductPage(),
      ),
    );
  }
}
