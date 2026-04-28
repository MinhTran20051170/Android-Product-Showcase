import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/product.dart';
class ProductScreen extends StatefulWidget {
  // truyền và thêm sp vào giỏ
  final Function(Product) addToCart;
  ProductScreen({required this.addToCart});
  @override
  _ProductScreenState createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {
  List<Product> products = [];
  String search = "";
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadProducts();
  }
//
  Future<void> loadProducts() async {
    final String response =
    await rootBundle.loadString('assets/data/products.json');

    final data = json.decode(response);
// chuyển json qua list
    setState(() {
      //Convert → object Product
      products = data.map<Product>((e) => Product.fromJson(e)).toList();
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    // lọc sp search
    var filtered = products
        .where((p) => p.name.toLowerCase().contains(search.toLowerCase()))
        .toList();

    return Scaffold(
      appBar: AppBar(title: Text("Sản phẩm")),
      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : Column(
        children: [
          Padding(
            padding: EdgeInsets.all(8),
            child: TextField(
              // ô tìm kiếm
              decoration: InputDecoration(
                hintText: "Tìm kiếm...",
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onChanged: (value) {
                setState(() => search = value);
              },
            ),
          ),
          Expanded(
            child: GridView.count(
              // hiển thị sp
              crossAxisCount: 2,
              children: filtered.map((p) {
                return GestureDetector(
                  onTap: () => showAddDialog(p),
                  // goi thêm vào giỏ
                  child: Card(
                    child: Column(
                      children: [
                        Expanded(
                          child: Image.network(
                            // ảnh thêm vào giỏ
                            p.imageUrl,
                            fit: BoxFit.cover,
                          ),
                        ),
                        Text(p.name, maxLines: 1),
                        Text("${p.price} VND"),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: List.generate(5, (index) {
                            // đánh giá sao
                            return Icon(
                              index < p.rate.floor()
                                  ? Icons.star
                                  : Icons.star_border,
                              color: Colors.orange,
                              size: 16,
                            );
                          }),
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
  void showAddDialog(Product product) {
    // thêm vào giỏ
    //popup
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text("Thêm vào giỏ hàng"),
        content: Text(
            "Bạn có chắc chắn muốn thêm ${product.name} vào giỏ hàng không?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("Hủy"),
          ),
          TextButton(
            onPressed: () {
              widget.addToCart(product);
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("Đã thêm vào giỏ hàng")),
              );
            },
            child: Text("Thêm"),
          ),
        ],
      ),
    );
  }
}