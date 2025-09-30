part of 'cart_bloc.dart';

abstract class CartEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class AddItemEvent extends CartEvent {
  final MenuItem item;
  final int quantity;
  AddItemEvent(this.item, {this.quantity = 1});
  @override
  List<Object?> get props => [item, quantity];
}



class DecrementQuantity extends CartEvent {
  final MenuItem item;
  DecrementQuantity(this.item);
  @override
  List<Object?> get props => [item];
}

class RemoveItemEvent extends CartEvent {
  final String itemId;
  RemoveItemEvent(this.itemId);
  @override
  List<Object?> get props => [itemId];
}

class ClearCartEvent extends CartEvent {}
