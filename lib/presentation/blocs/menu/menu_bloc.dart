import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../domain/ entities/menu_item.dart';
import '../../../domain/usecases/get_menu.dart';

part 'menu_event.dart';
part 'menu_state.dart';

class MenuBloc extends Bloc<MenuEvent, MenuState> {
  final GetMenu getMenu;
  MenuBloc({required this.getMenu}) : super(MenuInitial()) {
    on<LoadMenuEvent>((event, emit) async {
      emit(MenuLoading());
      try {
        final items = await getMenu(event.restaurantId);
        emit(MenuLoaded(items));
      } catch (e) {
        emit(MenuError('Failed to load menu'));
      }
    });
  }
}
