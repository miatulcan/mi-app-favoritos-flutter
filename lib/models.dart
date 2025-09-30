class ItemModel {
  final int id;
  final String title;
  final String imagePath;
  bool isFavorite;

  ItemModel({
    required this.id,
    required this.title,
    required this.imagePath,
    this.isFavorite = false,
  });
}