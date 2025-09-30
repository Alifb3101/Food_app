part of 'menu_bloc.dart';

abstract class MenuEvent extends Equatable { @override List<Object?> get props => []; }

class LoadMenuEvent extends MenuEvent { final String restaurantId; LoadMenuEvent(this.restaurantId); @override List<Object?> get props => [restaurantId]; }
