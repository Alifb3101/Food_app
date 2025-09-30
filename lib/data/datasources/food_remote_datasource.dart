import 'dart:async';
import '../ models/ restaurant_model.dart';
import '../ models/menu_item_model.dart';

import '../../core/error/exceptions.dart';

abstract class FoodRemoteDataSource {
  Future<List<RestaurantModel>> fetchRestaurants();
  Future<List<MenuItemModel>> fetchMenu(String restaurantId);
  Future<void> sendOrder(List<MenuItemModel> items, double total);
}

class FoodRemoteDataSourceImpl implements FoodRemoteDataSource {
  // Simulates network with delays and error toggles
  final bool shouldFail;
  FoodRemoteDataSourceImpl({this.shouldFail = false});

  @override
  Future<List<RestaurantModel>> fetchRestaurants() async {
    await Future.delayed(Duration(milliseconds: 800));
    if (shouldFail) throw ServerException('Failed to load restaurants');

    final data = [
      {
        'id': 'r1',
        'name': 'Saffron Bites',
        'cuisine': 'Indian',
        'rating': 4.5,
        'image':
            'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ6aKh5QIqWEdB6Kdd7nZw0WWhnlQ3Sz7mQSw&s',
      },
      {
        'id': 'r2',
        'name': 'Pasta Palace',
        'cuisine': 'Italian',
        'rating': 4.2,
        'image':
            'https://img.cdn4dd.com/cdn-cgi/image/fit=contain,width=1200,height=672,format=auto/https://doordash-static.s3.amazonaws.com/media/restaurant/cover_square/3bf82ec6-d8ca-4ac3-b4c0-789eeea6c570.jpg',
      },
      {
        'id': 'r3',
        'name': 'Sushi Central',
        'cuisine': 'Japanese',
        'rating': 4.7,
        'image': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSbqkqnL_o592fmmJ8OhhZbd6ilesq3_V3Kwg&s',
      },

      {
        'id': 'r4',
        'name': 'Saffron Bites',
        'cuisine': 'Indian',
        'rating': 3.0,
        'image':
        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ6aKh5QIqWEdB6Kdd7nZw0WWhnlQ3Sz7mQSw&s',
      },
      {
        'id': 'r5',
        'name': 'Pasta Palace',
        'cuisine': 'Italian',
        'rating': 4.8,
        'image':
        'https://img.cdn4dd.com/cdn-cgi/image/fit=contain,width=1200,height=672,format=auto/https://doordash-static.s3.amazonaws.com/media/restaurant/cover_square/3bf82ec6-d8ca-4ac3-b4c0-789eeea6c570.jpg',
      },
      {
        'id': 'r6',
        'name': 'Sushi Central',
        'cuisine': 'Japanese',
        'rating': 4.9,
        'image': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSbqkqnL_o592fmmJ8OhhZbd6ilesq3_V3Kwg&s',
      },




    ];

    return data.map((e) => RestaurantModel.fromJson(e)).toList();
  }

  @override
  Future<List<MenuItemModel>> fetchMenu(String restaurantId) async {
    await Future.delayed(Duration(milliseconds: 700));
    if (shouldFail && restaurantId == 'r2')
      throw ServerException('Failed to load menu');

    final menus = {
      'r1': [
        {
          'id': 'm1',
          'restaurantId': 'r1',
          'name': 'Royal Butter Chicken Masala',
          'description': 'Tender chicken simmered in a rich, smoky tomato and cashew cream gravy, delicately spiced with cardamon and fenugreek.',
          'price': 16.99,
          'imageUrl': 'https://www.licious.in/blog/wp-content/uploads/2020/10/butter-chicken--600x600.jpg',
          'category': 'Main Courses',
          'isSpicy': true,
        },
        {
          'id': 'm2',
          'restaurantId': 'r1',
          'name': 'Garlic & Cilantro Naan',
          'description': 'Soft, pillowy flatbread baked in a tandoor, brushed with fresh garlic and cilantro butter.',
          'price': 3.49,
          'imageUrl': 'https://i0.wp.com/kennascooks.com/wp-content/uploads/2024/04/img_6240.jpg?w=1080&ssl=1',
          'category': 'Breads',
          'isSpicy': false,
        },
        {
          'id': 'm7',
          'restaurantId': 'r1',
          'name': 'Samosa Chaat',
          'description': 'Crispy samosas crushed and topped with tangy tamarind, yogurt, mint chutney, and sev.',
          'price': 7.99,
          'imageUrl': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRP3tEJ1sDyxjZnEG0RyaQSlnvDTuJq8d2q1A&s',
          'category': 'Appetizers',
          'isSpicy': true,
        },
      ],
      'r2': [
        {
          'id': 'm3',
          'restaurantId': 'r2',
          'name': 'Authentic Carbonara Romana',
          'description': 'Classic pasta dish tossed with fresh egg yolk, Pecorino Romano cheese, cured Guanciale, and black pepper.',
          'price': 19.50,
          'imageUrl': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQEWaEIC3oqQE9-6dIVP2PPlCSCNyJlQnOhlg&s',
          'category': 'Pasta',
          'isSpicy': false,
        },
        {
          'id': 'm4',
          'restaurantId': 'r2',
          'name': 'Truffle & Parmesan Garlic Bread',
          'description': 'Rustic ciabatta slices, baked golden and topped with white truffle oil and shavings of aged Parmesan.',
          'price': 6.50,
          'imageUrl': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQo2wOIWWDdi3Q-72Y9Yqia29KjwbQ1Jp6VPQ&s',
          'category': 'Sides',
          'isSpicy': false,
        },
        {
          'id': 'm8',
          'restaurantId': 'r2',
          'name': 'Tiramisu Classico',
          'description': 'Layers of espresso-soaked ladyfingers, rich Mascarpone cream, and a dusting of cocoa.',
          'price': 8.99,
          'imageUrl': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTOPNMuUtYfcpLrZmVXcoEXghLMW2P-ShZNBQ&s',
          'category': 'Desserts',
          'isSpicy': false,
        },
      ],
      'r3': [
        {
          'id': 'm5',
          'restaurantId': 'r3',
          'name': 'Premium Ora King Salmon Nigiri',
          'description': 'Two pieces of sustainably farmed, melt-in-your-mouth salmon, served over seasoned sushi rice.',
          'price': 7.50,
          'imageUrl': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQWfXc4HX-eSaAIu1pLzUMHhJf96kMIbfrYUg&s',
          'category': 'Sushi & Sashimi',
          'isSpicy': false,
        },
        {
          'id': 'm6',
          'restaurantId': 'r3',
          'name': 'Traditional Awase Miso Soup',
          'description': 'A delicate blend of white and red miso paste with silken tofu, wakame seaweed, and spring onions.',
          'price': 3.50,
          'imageUrl': 'https://sudachirecipes.com/wp-content/uploads/2021/11/homemade-miso-soup-thumb.png',
          'category': 'Soups',
          'isSpicy': false,
        },
        {
          'id': 'm9',
          'restaurantId': 'r3',
          'name': 'Dragon Roll',
          'description': 'Eel, cucumber, and avocado, draped with thinly sliced avocado, drizzled with sweet unagi sauce.',
          'price': 14.99,
          'imageUrl': 'https://cdn.shopify.com/s/files/1/0353/5621/files/Dragon_Rolls_1024x1024.jpg?v=1627460696',
          'category': 'Signature Rolls',
          'isSpicy': false,
        },
      ],  'r1': [
        {
          'id': 'm1',
          'restaurantId': 'r1',
          'name': 'Royal Butter Chicken Masala',
          'description': 'Tender chicken simmered in a rich, smoky tomato and cashew cream gravy, delicately spiced with cardamon and fenugreek.',
          'price': 16.99,
          'imageUrl': 'https://thekitchenpaper.com/wp-content/uploads/2018/01/indian-butter-chicken-recipe-1.jpg',
          'category': 'Main Courses',
          'isSpicy': true,
        },
        {
          'id': 'm2',
          'restaurantId': 'r1',
          'name': 'Garlic & Cilantro Naan',
          'description': 'Soft, pillowy flatbread baked in a tandoor, brushed with fresh garlic and cilantro butter.',
          'price': 3.49,
          'imageUrl': 'https://i0.wp.com/kennascooks.com/wp-content/uploads/2024/04/img_6240.jpg?w=1080&ssl=1',
          'category': 'Breads',
          'isSpicy': false,
        },
        {
          'id': 'm7',
          'restaurantId': 'r1',
          'name': 'Samosa Chaat',
          'description': 'Crispy samosas crushed and topped with tangy tamarind, yogurt, mint chutney, and sev.',
          'price': 7.99,
          'imageUrl': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRP3tEJ1sDyxjZnEG0RyaQSlnvDTuJq8d2q1A&s',
          'category': 'Appetizers',
          'isSpicy': true,
        },
      ],
      'r2': [
        {
          'id': 'm3',
          'restaurantId': 'r2',
          'name': 'Authentic Carbonara Romana',
          'description': 'Classic pasta dish tossed with fresh egg yolk, Pecorino Romano cheese, cured Guanciale, and black pepper.',
          'price': 19.50,
          'imageUrl': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQEWaEIC3oqQE9-6dIVP2PPlCSCNyJlQnOhlg&s',
          'category': 'Pasta',
          'isSpicy': false,
        },
        {
          'id': 'm4',
          'restaurantId': 'r2',
          'name': 'Truffle & Parmesan Garlic Bread',
          'description': 'Rustic ciabatta slices, baked golden and topped with white truffle oil and shavings of aged Parmesan.',
          'price': 6.50,
          'imageUrl': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQo2wOIWWDdi3Q-72Y9Yqia29KjwbQ1Jp6VPQ&s',
          'category': 'Sides',
          'isSpicy': false,
        },
        {
          'id': 'm8',
          'restaurantId': 'r2',
          'name': 'Tiramisu Classico',
          'description': 'Layers of espresso-soaked ladyfingers, rich Mascarpone cream, and a dusting of cocoa.',
          'price': 8.99,
          'imageUrl': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTOPNMuUtYfcpLrZmVXcoEXghLMW2P-ShZNBQ&s',
          'category': 'Desserts',
          'isSpicy': false,
        },
      ],
      'r3': [
        {
          'id': 'm5',
          'restaurantId': 'r3',
          'name': 'Premium Ora King Salmon Nigiri',
          'description': 'Two pieces of sustainably farmed, melt-in-your-mouth salmon, served over seasoned sushi rice.',
          'price': 7.50,
          'imageUrl': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQWfXc4HX-eSaAIu1pLzUMHhJf96kMIbfrYUg&s',
          'category': 'Sushi & Sashimi',
          'isSpicy': false,
        },
        {
          'id': 'm6',
          'restaurantId': 'r3',
          'name': 'Traditional Awase Miso Soup',
          'description': 'A delicate blend of white and red miso paste with silken tofu, wakame seaweed, and spring onions.',
          'price': 3.50,
          'imageUrl': 'https://sudachirecipes.com/wp-content/uploads/2021/11/homemade-miso-soup-thumb.png',
          'category': 'Soups',
          'isSpicy': false,
        },
        {
          'id': 'm9',
          'restaurantId': 'r3',
          'name': 'Dragon Roll',
          'description': 'Eel, cucumber, and avocado, draped with thinly sliced avocado, drizzled with sweet unagi sauce.',
          'price': 14.99,
          'imageUrl': 'https://cdn.shopify.com/s/files/1/0353/5621/files/Dragon_Rolls_1024x1024.jpg?v=1627460696',
          'category': 'Signature Rolls',
          'isSpicy': false,
        },
      ],











      'r4': [
        {
          'id': 'm1',
          'restaurantId': 'r1',
          'name': 'Royal Butter Chicken Masala',
          'description': 'Tender chicken simmered in a rich, smoky tomato and cashew cream gravy, delicately spiced with cardamon and fenugreek.',
          'price': 16.99,
          'imageUrl': 'https://www.licious.in/blog/wp-content/uploads/2020/10/butter-chicken--600x600.jpg',
          'category': 'Main Courses',
          'isSpicy': true,
        },
        {
          'id': 'm2',
          'restaurantId': 'r1',
          'name': 'Garlic & Cilantro Naan',
          'description': 'Soft, pillowy flatbread baked in a tandoor, brushed with fresh garlic and cilantro butter.',
          'price': 3.49,
          'imageUrl': 'https://i0.wp.com/kennascooks.com/wp-content/uploads/2024/04/img_6240.jpg?w=1080&ssl=1',
          'category': 'Breads',
          'isSpicy': false,
        },
        {
          'id': 'm7',
          'restaurantId': 'r1',
          'name': 'Samosa Chaat',
          'description': 'Crispy samosas crushed and topped with tangy tamarind, yogurt, mint chutney, and sev.',
          'price': 7.99,
          'imageUrl': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRP3tEJ1sDyxjZnEG0RyaQSlnvDTuJq8d2q1A&s',
          'category': 'Appetizers',
          'isSpicy': true,
        },
      ],
      'r5': [
        {
          'id': 'm3',
          'restaurantId': 'r2',
          'name': 'Authentic Carbonara Romana',
          'description': 'Classic pasta dish tossed with fresh egg yolk, Pecorino Romano cheese, cured Guanciale, and black pepper.',
          'price': 19.50,
          'imageUrl': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQEWaEIC3oqQE9-6dIVP2PPlCSCNyJlQnOhlg&s',
          'category': 'Pasta',
          'isSpicy': false,
        },
        {
          'id': 'm4',
          'restaurantId': 'r2',
          'name': 'Truffle & Parmesan Garlic Bread',
          'description': 'Rustic ciabatta slices, baked golden and topped with white truffle oil and shavings of aged Parmesan.',
          'price': 6.50,
          'imageUrl': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQo2wOIWWDdi3Q-72Y9Yqia29KjwbQ1Jp6VPQ&s',
          'category': 'Sides',
          'isSpicy': false,
        },
        {
          'id': 'm8',
          'restaurantId': 'r2',
          'name': 'Tiramisu Classico',
          'description': 'Layers of espresso-soaked ladyfingers, rich Mascarpone cream, and a dusting of cocoa.',
          'price': 8.99,
          'imageUrl': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTOPNMuUtYfcpLrZmVXcoEXghLMW2P-ShZNBQ&s',
          'category': 'Desserts',
          'isSpicy': false,
        },
      ],
      'r6': [
        {
          'id': 'm5',
          'restaurantId': 'r3',
          'name': 'Premium Ora King Salmon Nigiri',
          'description': 'Two pieces of sustainably farmed, melt-in-your-mouth salmon, served over seasoned sushi rice.',
          'price': 7.50,
          'imageUrl': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQWfXc4HX-eSaAIu1pLzUMHhJf96kMIbfrYUg&s',
          'category': 'Sushi & Sashimi',
          'isSpicy': false,
        },
        {
          'id': 'm6',
          'restaurantId': 'r3',
          'name': 'Traditional Awase Miso Soup',
          'description': 'A delicate blend of white and red miso paste with silken tofu, wakame seaweed, and spring onions.',
          'price': 3.50,
          'imageUrl': 'https://sudachirecipes.com/wp-content/uploads/2021/11/homemade-miso-soup-thumb.png',
          'category': 'Soups',
          'isSpicy': false,
        },
        {
          'id': 'm9',
          'restaurantId': 'r3',
          'name': 'Dragon Roll',
          'description': 'Eel, cucumber, and avocado, draped with thinly sliced avocado, drizzled with sweet unagi sauce.',
          'price': 14.99,
          'imageUrl': 'https://cdn.shopify.com/s/files/1/0353/5621/files/Dragon_Rolls_1024x1024.jpg?v=1627460696',
          'category': 'Signature Rolls',
          'isSpicy': false,
        },
      ],


    };

    final list = menus[restaurantId] ?? [];
    return list.map((e) => MenuItemModel.fromJson(e)).toList();
  }

  @override
  Future<void> sendOrder(List<MenuItemModel> items, double total) async {
    await Future.delayed(Duration(milliseconds: 500));
    if (shouldFail && total > 100) throw ServerException('Order failed');
  }
}
