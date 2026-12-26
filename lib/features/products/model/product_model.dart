class ProductColor {
  String name;
  int hex;

  ProductColor(this.name, this.hex);
}

class Product {
  final int id;
  final String name;
  final String category;
  final double price;
  final String image;
  final List<ProductColor> colors;
  final List<String> sizes;

  const Product({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.image,
    required this.colors,
    required this.sizes,
  });
}
