
import '../ entities/menu_item.dart';
import '../../core/usecase.dart';
import '../repositories/ food_repository.dart';


class PlaceOrderParams {
final List<MenuItem> items;
final double total;
PlaceOrderParams(this.items, this.total);
}


class PlaceOrder implements UseCase<void, PlaceOrderParams> {
final FoodRepository repository;
PlaceOrder(this.repository);


@override
Future<void> call(PlaceOrderParams params) async {
await repository.placeOrder(params.items, params.total);
}
}