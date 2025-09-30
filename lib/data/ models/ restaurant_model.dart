import '../../domain/ entities/ restaurant.dart';

class RestaurantModel extends Restaurant {
  RestaurantModel({
    required String id,
    required String name,
    required String cuisine,
    required double rating,
    required String image,
  }) : super(id: id, name: name, cuisine: cuisine, rating: rating, image: image);

  factory RestaurantModel.fromJson(Map<String, dynamic> json) {
    return RestaurantModel(
      id: json['id'],
      name: json['name'],
      cuisine: json['cuisine'],
      rating: (json['rating'] as num).toDouble(),
      image: json['image'],
    );
  }
}
