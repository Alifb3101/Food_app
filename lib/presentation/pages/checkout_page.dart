import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/ entities/cart_item.dart';
import '../blocs/cart/cart_bloc.dart';
import '../../data/datasources/food_remote_datasource.dart';
import '../widgets/card_info.dart';
import '../widgets/final_checkout.dart';
import '../widgets/payment_method.dart';
class CheckoutPage extends StatefulWidget {
  final double total;
  CheckoutPage({required this.total});

  @override
  _CheckoutPageState createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  String? _selectedPaymentMethod = 'Credit Card';

  @override
  Widget build(BuildContext context) {
    final items = context.read<CartBloc>().state.items;

    // Hardcoded fees for a detailed breakdown
    const double deliveryFee = 5.00;
    const double serviceTax = 1.50;
    final double subtotal = widget.total;
    final double grandTotal = subtotal + deliveryFee + serviceTax;

    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: Text(
          'Complete Order',
          style: TextStyle(fontWeight: FontWeight.w900, color: Colors.black87, fontSize: 22),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 1, // Subtle lift
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: EdgeInsets.all(16),
              children: [
                InfoCard(
                  title: 'Delivery Address',
                  icon: Icons.location_on_outlined,
                  content: '2nd floor rising glory apartment Ahmedabad - 382210',
                  actionText: 'Change',
                  onActionTap: () {},
                ),
                SizedBox(height: 16),
                PaymentMethodSelector(
                  selectedMethod: _selectedPaymentMethod,
                  onChanged: (value) {
                    setState(() {
                      _selectedPaymentMethod = value;
                    });
                  },
                ),
                SizedBox(height: 16),

                _ItemsSummary(items: items),
              ],
            ),
          ),

          FinalCheckoutSummary(
            subtotal: subtotal,
            deliveryFee: deliveryFee,
            serviceTax: serviceTax,
            grandTotal: grandTotal,
            paymentMethod: _selectedPaymentMethod!,
            onPlaceOrder: () => _placeOrder(context, grandTotal),
          ),
        ],
      ),
    );
  }
  Future<void> _placeOrder(BuildContext context, double finalTotal) async {
    final remote = FoodRemoteDataSourceImpl(shouldFail: false);

    // Show loading indicator
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => Center(child: CircularProgressIndicator(color: Colors.deepOrange)),
    );

    try {
      await remote.sendOrder([], finalTotal);
      Navigator.pop(context);

      context.read<CartBloc>().add(ClearCartEvent());
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: Text('Order Placed!', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.green)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.check_circle_outline, color: Colors.green, size: 80),
              SizedBox(height: 20),
              Text(
                'Your order has been confirmed and is being prepared. Thank you!',
                textAlign: TextAlign.center,
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).popUntil((route) => route.isFirst),
              child: Text('Track Order', style: TextStyle(color: Colors.deepOrange, fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      );
    } catch (e) {
      Navigator.pop(context);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Payment failed. Please check your details.'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }
}

class _ItemsSummary extends StatelessWidget {
  final List<CartItem> items;

  const _ItemsSummary({required this.items});

  @override
  Widget build(BuildContext context) {
    return ExpansionTile(
      initiallyExpanded: false,
      tilePadding: EdgeInsets.zero,
      title: Text(
        'Order Summary (${items.length} items)',
        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87),
      ),
      children: items.map((c) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 4.0, horizontal: 16.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('${c.item.name} (x${c.quantity})', style: TextStyle(color: Colors.grey[700])),
            Text('\$${c.total.toStringAsFixed(2)}', style: TextStyle(fontWeight: FontWeight.w600)),
          ],
        ),
      )).toList(),
    );
  }
}


