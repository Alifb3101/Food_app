part of 'cart_bloc.dart';

abstract class CartState extends Equatable { final List<CartItem> items; CartState(this.items); @override List<Object?> get props => [items]; }
class CartInitial extends CartState { CartInitial(List<CartItem> items) : super(items); }
class CartUpdated extends CartState { CartUpdated(List<CartItem> items) : super(items); }
