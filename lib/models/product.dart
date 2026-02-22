class Product {
  final String name;
  final double price;
  final String description;
  final String imagePath;

  // Le constructeur avec 'required' pour forcer la saisie de toutes les infos
  Product({
    required this.name,
    required this.price,
    required this.description,
    required this.imagePath,
  });
}