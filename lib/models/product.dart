class Product {
  const Product({
    required this.id,
    required this.name,
    required this.category,
    required this.image,
    required this.price,
    required this.mrp,
    required this.description,
    required this.material,
    required this.weight,
    required this.stock,
    this.featured = false,
  });

  final String id;
  final String name;
  final String category;
  final String image;
  final double price;
  final double mrp;
  final String description;
  final String material;
  final String weight;
  final int stock;
  final bool featured;

  int get discountPercent => mrp <= 0 ? 0 : ((mrp - price) * 100 / mrp).round();
}
