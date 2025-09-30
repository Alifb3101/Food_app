import '../ entities/ restaurant.dart';
import '../../core/usecase.dart';
import '../repositories/ food_repository.dart';

class GetRestaurants implements UseCase<List<Restaurant>, NoParams> {
  final FoodRepository repository;
  GetRestaurants(this.repository);

  @override
  Future<List<Restaurant>> call(NoParams params) async {
    return await repository.getRestaurants();
  }
}
