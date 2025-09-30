import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../blocs/cart/cart_bloc.dart';
import '../widgets/cartsummary.dart';
import '../widgets/steppercard.dart';

class CartPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          'Your Order',
          style: TextStyle(fontWeight: FontWeight.w900, color: Colors.black87, fontSize: 24),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 1,
        actions: [
          IconButton(
            icon: Icon(Icons.delete_sweep_outlined, color: Colors.redAccent),
            onPressed: () {
              context.read<CartBloc>().add(ClearCartEvent());
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Cart cleared!'), duration: Duration(seconds: 1)),
              );
            },
          ),
        ],
      ),
      body: BlocBuilder<CartBloc, CartState>(
        builder: (context, state) {
          final items = state.items;
          if (items.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.shopping_bag_outlined, size: 80, color: Colors.grey[400]),
                  SizedBox(height: 16),
                  Text(
                    'Your cart is empty. Time to indulge!',
                    style: TextStyle(fontSize: 18, color: Colors.grey[600], fontWeight: FontWeight.w600),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            );
          }
          final total = items.fold<double>(0, (t, c) => t + c.total);

          return Column(
            children: [
              Expanded(
                child: ListView.separated(
                  padding: EdgeInsets.fromLTRB(16, 16, 16, 0),
                  itemCount: items.length,
                  separatorBuilder: (_, __) => SizedBox(height: 16),
                  itemBuilder: (context, i) {
                    final c = items[i];
                    return CartItemStepperCard(cartItem: c);
                  },
                ),
              ),
              CartSummary(total: total),
            ],
          );
        },
      ),
    );
  }
}

