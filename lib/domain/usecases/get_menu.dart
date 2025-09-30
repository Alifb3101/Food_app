
import '../ entities/menu_item.dart';
import '../../core/usecase.dart';
import '../repositories/ food_repository.dart';


class GetMenu implements UseCase<List<MenuItem>, String> {
final FoodRepository repository;
GetMenu(this.repository);


@override
Future<List<MenuItem>> call(String restaurantId) async {
return await repository.getMenu(restaurantId);
}
}