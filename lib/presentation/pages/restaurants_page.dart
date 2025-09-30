import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../blocs/restaurant/restaurant_bloc.dart';
import '../widgets/food_card.dart';
import 'cart_page.dart';
import 'menu_page.dart';

class RestaurantsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: BlocBuilder<RestaurantBloc, RestaurantState>(
        builder: (context, state) {
          if (state is RestaurantLoading) {
            return Center(child: CircularProgressIndicator(color: Colors.deepOrange, strokeWidth: 4));
          }
          if (state is RestaurantError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(32.0),
                child: Text(
                  'Server down for a snack! Please try again later. 😟',
                  style: TextStyle(color: Colors.red, fontSize: 18, fontWeight: FontWeight.w600),
                  textAlign: TextAlign.center,
                ),
              ),
            );
          }
          if (state is RestaurantLoaded) {
            return CustomScrollView(
              physics: BouncingScrollPhysics(),
              slivers: [
                SliverAppBar(
                  expandedHeight: 80.0,
                  floating: true,
                  pinned: false,
                  elevation: 0,
                  backgroundColor: Colors.white,
                  automaticallyImplyLeading: false,
                  flexibleSpace: FlexibleSpaceBar(
                    centerTitle: false,
                    titlePadding: EdgeInsets.only(left: 20, bottom: 0, top: 20),
                    title: Text(
                      'Culinary Explorations',
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 20,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                  actions: [
                    IconButton(
                      icon: Icon(Icons.tune_rounded, color: Colors.black87, size: 28),
                      onPressed: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context) => CartPage(),));
                      },
                    ),
                    SizedBox(width: 10),
                  ],
                ),

                SliverPersistentHeader(
                  pinned: true,
                  delegate: _SearchHeaderDelegate(
                    minHeight: 80.0,
                    maxHeight: 80.0,
                  ),
                ),
                SliverPadding(
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  sliver: SliverList(
                    delegate: SliverChildBuilderDelegate(
                          (context, i) {
                        final resto = state.restaurants[i];
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 25.0),
                          child: FoodCard(
                            image: resto.image,
                            title: resto.name,
                            cuisine: resto.cuisine,
                            rating: resto.rating,
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(builder: (_) => MenuPage(restaurant: resto)),
                            ),
                          ),
                        );
                      },
                      childCount: state.restaurants.length,
                    ),
                  ),
                ),
              ],
            );
          }
          return SizedBox.shrink();
        },
      ),
    );
  }
}
class _SearchHeaderDelegate extends SliverPersistentHeaderDelegate {
  final double minHeight;
  final double maxHeight;

  _SearchHeaderDelegate({required this.minHeight, required this.maxHeight});

  @override
  double get minExtent => minHeight;

  @override
  double get maxExtent => maxHeight;

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
      child: Center(
        child: TextField(
          onChanged: (query) {
            print('Search Query: $query');
          },
          decoration: InputDecoration(
            hintText: 'Search by restaurant or cuisine...',
            prefixIcon: Icon(Icons.search, color: Colors.deepOrange, size: 24),
            suffixIcon: Icon(Icons.mic_none, color: Colors.grey, size: 24),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(30),
              borderSide: BorderSide.none,
            ),
            filled: true,
            fillColor: Colors.grey[100],
            contentPadding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
            isDense: true,
          ),
          style: TextStyle(fontSize: 16),
        ),
      ),
    );
  }

  @override
  bool shouldRebuild(_SearchHeaderDelegate oldDelegate) {
    return maxHeight != oldDelegate.maxHeight || minHeight != oldDelegate.minHeight;
  }
}