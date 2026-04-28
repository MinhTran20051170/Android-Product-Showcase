import 'package:flutter/material.dart';
import '../models/product.dart';
class CartScreen extends StatelessWidget {
  final List<Product> cart; // ds
  final Function(Product) removeFromCart; // xoá sp
  CartScreen({required this.cart, required this.removeFromCart});
  // ds, xóa sp
  @override
  // gd
  Widget build(BuildContext context) {
    return Scaffold(
      // khungcb
      appBar: AppBar(title: Text("Giỏ hàng")),
      // thanh
      body: ListView.builder(
        // ds
        itemCount: cart.length,
        //vị trí và sp
        itemBuilder: (context, index) {
          final p = cart[index];
          return ListTile(
            leading: Image.network(p.imageUrl, width: 50),
            title: Text(p.name),
            subtitle: Text("${p.price} VND"),
            // nút xóa
            trailing: IconButton(
              icon: Icon(Icons.delete),
              onPressed: () => removeFromCart(p),
            ),
          );
        },
      ),
    );
  }
}
