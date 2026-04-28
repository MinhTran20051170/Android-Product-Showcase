import 'package:flutter/material.dart';
import 'models/product.dart';
import 'screens/product_screen.dart';
import 'screens/cart_screen.dart';
void main() {
  runApp(MyApp());
}
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // khung chính
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
      // màn hinh
    );
  }
}
class HomePage extends StatefulWidget {
  // qlgh
  // đhhmh
  @override
  _HomePageState createState() => _HomePageState();
}
class _HomePageState extends State<HomePage> {
  int currentIndex = 0; // 0:sp
  List<Product> cart = []; // 1: gh

  void addToCart(Product product) {
    setState(() {
      cart.add(product);
    });
  }
  void removeFromCart(Product product) {
    setState(() {
      cart.remove(product);
    });
  }
  @override
  Widget build(BuildContext context) {
    // cáu trúc chính
    // dsmh
    final screens = [
      ProductScreen(addToCart: addToCart),
      CartScreen(cart: cart, removeFromCart: removeFromCart),
    ];
    return Scaffold(
      body: screens[currentIndex],
      // hiển thị màn hình
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        // currentIndex
        onTap: (index) => setState(() => currentIndex = index),
        // click đổi mh
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.list), label: "Danh sách"),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: "Giỏ hàng"),
        ],
      ),
    );
  }
}