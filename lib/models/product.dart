class Product {
  // gán một lần
String name;
  final double price;
  final double rate;
  final String imageUrl;
  //final
  Product({
    required this.name,
    required this.price,
    required this.rate,
    required this.imageUrl,
  });
  // dùng cho json vì json ko dùng được list, chuyển dữ liệu sang product object
   factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      name: json['name'],
      price: json['price'].toDouble(),
      rate: json['rate'].toDouble(),
      imageUrl: json['imageUrl'],
    );
  }
}
