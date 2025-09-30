
import '../ entities/ restaurant.dart';
import '../ entities/menu_item.dart';

abstract class FoodRepository {
Future<List<Restaurant>> getRestaurants();
Future<List<MenuItem>> getMenu(String restaurantId);
Future<void> placeOrder(List<MenuItem> items, double total);
}