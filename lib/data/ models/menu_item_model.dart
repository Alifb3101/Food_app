
import '../../domain/ entities/menu_item.dart';

class MenuItemModel extends MenuItem {
  MenuItemModel({
    required String id,
    required String restaurantId,
    required String name,
    required String description,
    required double price,
    required String imageUrl,
    required String category,
  }) : super(
    id: id,
    restaurantId: restaurantId,
    name: name,
    description: description,
    price: price,
    imageUrl: imageUrl,
    category: category,
  );

  factory MenuItemModel.fromJson(Map<String, dynamic> json) {
    return MenuItemModel(
      id: json['id'],
      restaurantId: json['restaurantId'],
      name: json['name'],
      description: json['description'],
      price: (json['price'] as num).toDouble(),

      // ⭐️ ADDED: Safely extract new fields from JSON
      imageUrl: json['imageUrl'] as String? ?? 'https://via.placeholder.com/150',
      category: json['category'] as String? ?? 'Uncategorized',
    );
  }
}