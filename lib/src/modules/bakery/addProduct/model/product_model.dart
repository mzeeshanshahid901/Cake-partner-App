class ProductModel {
  String name;
  String category;
  String description;
  double price;
  List<String> sizes; // e.g., ["01", "02", "03", "04"]
  List<String> flavors;
  int totalItems;
  int orders;
  int itemsLeft;
  List<String> imagePaths; // for carousel or thumbnail display
  String mainImage;
  int quantity;

  ProductModel({
    this.name = '',
    this.category = '',
    this.description = '',
    this.price = 0.0,
    this.sizes = const [],
    this.flavors = const [],
    this.totalItems = 0,
    this.orders = 0,
    this.itemsLeft = 0,
    this.imagePaths = const [],
    this.mainImage = '',
    this.quantity = 1,
  });
}
