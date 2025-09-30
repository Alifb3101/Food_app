import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/ entities/ restaurant.dart';
import '../../domain/ entities/menu_item.dart';
import '../blocs/menu/menu_bloc.dart';
import '../widgets/menucard.dart';

class MenuPage extends StatefulWidget {
  final Restaurant restaurant;
  MenuPage({required this.restaurant});

  @override
  _MenuPageState createState() => _MenuPageState();
}
class _MenuPageState extends State<MenuPage> with TickerProviderStateMixin {
  late TabController _tabController;
  String _selectedCategory = 'Featured 🔥';

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 1, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }
  List<MenuItem> _filterItems(List<MenuItem> allItems, String category) {
    if (category == 'Featured 🔥') {
      return allItems.take(3).toList();
    }

    return allItems.where((item) => item.category == category).toList();
  }

  @override
  Widget build(BuildContext context) {
    context.read<MenuBloc>().add(LoadMenuEvent(widget.restaurant.id));

    return Scaffold(
      backgroundColor: Colors.white,
      body: BlocBuilder<MenuBloc, MenuState>(builder: (context, state) {
        if (state is MenuLoading) {
          return Center(child: CircularProgressIndicator(color: Colors.deepOrange));
        }
        if (state is MenuError) {
          return Center(child: Text('Failed to load menu: ${state.message}'));
        }

        if (state is MenuLoaded) {
          final allCategories = {
            'Featured 🔥',
            ...state.items.map((m) => m.category).toSet()
          }.toList();

          // CRITICAL: Update TabController safely if the categories list size changes
          if (_tabController.length != allCategories.length) {
            _tabController.dispose(); // Dispose old controller before creating a new one
            _tabController = TabController(length: allCategories.length, vsync: this);
            _tabController.addListener(() {
              if (!_tabController.indexIsChanging) {
                setState(() {
                  _selectedCategory = allCategories[_tabController.index];
                });
              }
            });
            _selectedCategory = allCategories.first;
          }

          final itemsToShow = _filterItems(state.items, _selectedCategory);

          return CustomScrollView(
            physics: const BouncingScrollPhysics(),
            slivers: [
              _RestaurantSliverHeader(restaurant: widget.restaurant),
              SliverPersistentHeader(
                pinned: true,
                delegate: _SliverAppBarDelegate(
                  TabBar(
                    controller: _tabController,
                    isScrollable: true,
                    indicatorColor: Colors.deepOrange,
                    labelColor: Colors.black,
                    unselectedLabelColor: Colors.grey[600],
                    labelStyle: TextStyle(fontWeight: FontWeight.bold),
                    tabs: allCategories.map((c) => Tab(text: c)).toList(),
                  ),
                ),
              ),
              SliverList(
                delegate: SliverChildBuilderDelegate(
                      (context, i) {
                    final m = itemsToShow[i];
                    return Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
                      child: MenuCard(menuItem: m),
                    );
                  },
                  childCount: itemsToShow.length,
                ),
              ),

              SliverToBoxAdapter(child: SizedBox(height: 80)),
            ],
          );
        }
        return SizedBox.shrink();
      }),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Navigator.pushNamed(context, '/cart'),
        label: Text('View Cart'),
        icon: Icon(Icons.shopping_cart_outlined),
        backgroundColor: Colors.deepOrange,
      ),
    );
  }
}
class _RestaurantSliverHeader extends StatelessWidget {
  final Restaurant restaurant;
  const _RestaurantSliverHeader({required this.restaurant});

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      expandedHeight: 250.0,
      pinned: true,
      backgroundColor: Colors.white,
      leading: IconButton(
        icon: Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white),
        onPressed: () => Navigator.pop(context),
      ),
      actions: [
        IconButton(
          icon: Icon(Icons.favorite_border, color: Colors.white),
          onPressed: () {},
        ),
      ],
      flexibleSpace: FlexibleSpaceBar(
        titlePadding: EdgeInsets.only(left: 20, bottom: 16),
        centerTitle: false,
        title: Text(
          restaurant.name,
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        background: Stack(
          fit: StackFit.expand,
          children: [
            Image.network(
              restaurant.image,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Container(color: Colors.grey[800]),
            ),
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.transparent, Colors.black87],
                  stops: [0.6, 1.0],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SliverAppBarDelegate extends SliverPersistentHeaderDelegate {
  _SliverAppBarDelegate(this._tabBar);

  final TabBar _tabBar;

  @override
  double get minExtent => _tabBar.preferredSize.height;
  @override
  double get maxExtent => _tabBar.preferredSize.height;

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    return Container(
      child: _tabBar,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(bottom: BorderSide(color: Colors.grey.shade200, width: 1.0)),
      ),
    );
  }

  @override
  bool shouldRebuild(_SliverAppBarDelegate oldDelegate) {
    return false;
  }
}
