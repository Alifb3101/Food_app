import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../domain/ entities/cart_item.dart';
import '../../../domain/ entities/menu_item.dart';

part 'cart_event.dart';
part 'cart_state.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  CartBloc() : super(CartInitial([])) {
    on<AddItemEvent>((event, emit) {
      final items = List<CartItem>.from(state.items);
      final idx = items.indexWhere((c) => c.item.id == event.item.id);
      if (idx >= 0) {
        final existing = items[idx];
        items[idx] = existing.copyWith(quantity: existing.quantity + event.quantity);
      } else {
        items.add(CartItem(item: event.item, quantity: event.quantity));
      }
      emit(CartUpdated(items));
    });


    on<DecrementQuantity>((event, emit) {
      final items = List<CartItem>.from(state.items);
      final idx = items.indexWhere((c) => c.item.id == event.item.id);
        final existing = items[idx];
        items[idx] = existing.copyWith(quantity: existing.quantity - 1);

      emit(CartUpdated(items));
    });



    on<RemoveItemEvent>((event, emit) {
      final items = List<CartItem>.from(state.items);
      items.removeWhere((c) => c.item.id == event.itemId);
      emit(CartUpdated(items));
    });

    on<ClearCartEvent>((event, emit) {
      emit(CartInitial([]));
    });
  }
}
