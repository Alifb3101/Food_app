import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'data/datasources/food_remote_datasource.dart';
import 'data/repositories/food_repository_impl.dart';
import 'domain/usecases/ get_restaurants.dart';
import 'domain/usecases/get_menu.dart';
import 'presentation/blocs/restaurant/restaurant_bloc.dart';
import 'presentation/blocs/menu/menu_bloc.dart';
import 'presentation/blocs/cart/cart_bloc.dart';
import 'presentation/pages/restaurants_page.dart';
import 'presentation/pages/cart_page.dart';

void main() {
  final remote = FoodRemoteDataSourceImpl(shouldFail: false);
  final repo = FoodRepositoryImpl(remote);

  runApp(MyApp(repo: repo));
}

class MyApp extends StatelessWidget {
  final FoodRepositoryImpl repo;
  MyApp({required this.repo});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
        providers: [
          BlocProvider(create: (_) => RestaurantBloc(getRestaurants: GetRestaurants(repo))..add(LoadRestaurantsEvent())),
          BlocProvider(create: (_) => MenuBloc(getMenu: GetMenu(repo))),
          BlocProvider(create: (_) => CartBloc()),
        ],
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Food Order (Clean)',
          theme: ThemeData(primarySwatch: Colors.deepOrange, useMaterial3: true),
          routes: {'/cart': (_) => CartPage()},
          home: RestaurantsPage(),
        ),
    );
  }
}
