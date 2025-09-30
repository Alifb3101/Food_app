import '../../domain/ entities/ restaurant.dart';
import '../../domain/ entities/menu_item.dart';
import '../../domain/repositories/ food_repository.dart';
import '../datasources/food_remote_datasource.dart';
import '../../core/error/exceptions.dart';


class FoodRepositoryImpl implements FoodRepository {
  final FoodRemoteDataSource remote;
  FoodRepositoryImpl(this.remote);

  @override
  Future<List<Restaurant>> getRestaurants() async {
    try {
      return await remote.fetchRestaurants();
    } on ServerException catch (e) {
      throw e;
    }
  }

  @override
  Future<List<MenuItem>> getMenu(String restaurantId) async {
    try {
      return await remote.fetchMenu(restaurantId);
    } on ServerException catch (e) {
      throw e;
    }
  }

  @override
  Future<void> placeOrder(List<MenuItem> items, double total) async {
    try {
      final models = items.map((m) => m).toList();
      await remote.sendOrder([], total);
    } on ServerException catch (e) {
      throw e;
    }
  }
}
