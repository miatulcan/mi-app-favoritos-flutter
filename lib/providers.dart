import 'package:flutter/material.dart';
import 'models.dart';

class ItemsProvider extends ChangeNotifier {
  List<ItemModel> _items = [];

  List<ItemModel> get items => _items;

  List<ItemModel> get favoriteItems => 
      _items.where((item) => item.isFavorite).toList();

  ItemsProvider() {
    _initializeItems();
  }

  void _initializeItems() {
    _items = List.generate(10, (index) => 
      ItemModel(
        id: index,
        title: 'Elemento $index',
        imagePath: 'assets/images/monito.jpeg',
      )
    );
  }

  void toggleFavorite(int id) {
    final item = _items.firstWhere((item) => item.id == id);
    item.isFavorite = !item.isFavorite;
    notifyListeners();
  }
}