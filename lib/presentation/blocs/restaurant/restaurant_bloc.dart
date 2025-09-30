import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../core/usecase.dart';
import '../../../domain/ entities/ restaurant.dart';
import '../../../domain/usecases/ get_restaurants.dart';

part 'restaurant_event.dart';
part 'restaurant_state.dart';

class RestaurantBloc extends Bloc<RestaurantEvent, RestaurantState> {
  final GetRestaurants getRestaurants;
  RestaurantBloc({required this.getRestaurants}) : super(RestaurantInitial()) {
    on<LoadRestaurantsEvent>((event, emit) async {
      emit(RestaurantLoading());
      try {
        final res = await getRestaurants(NoParams());
        emit(RestaurantLoaded(res));
      } catch (e) {
        emit(RestaurantError('Failed to load restaurants'));
      }
    });
  }
}
