class Product {
  int id;
  String title;
  double price;
  String image;
  String category;

  Product({required this.id, required this.title, required this.price, required this.image, required this.category});

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      title: json['title'],
      price: (json['price'] as num).toDouble(),
      image: json['image'],
      category: json['category'],
    );
  }
}