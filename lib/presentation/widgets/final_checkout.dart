import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class FinalCheckoutSummary extends StatelessWidget {
  final double subtotal;
  final double deliveryFee;
  final double serviceTax;
  final double grandTotal;
  final String paymentMethod;
  final VoidCallback onPlaceOrder;

  const FinalCheckoutSummary({
    required this.subtotal,
    required this.deliveryFee,
    required this.serviceTax,
    required this.grandTotal,
    required this.paymentMethod,
    required this.onPlaceOrder,
  });

  Widget _buildPriceRow(String label, double amount, {bool isTotal = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: isTotal ? 22 : 16,
              fontWeight: isTotal ? FontWeight.w900 : FontWeight.w500,
              color: isTotal ? Colors.black : Colors.grey[700],
            ),
          ),
          Text(
            '\$${amount.toStringAsFixed(2)}',
            style: TextStyle(
              fontSize: isTotal ? 22 : 16,
              fontWeight: isTotal ? FontWeight.w900 : FontWeight.w600,
              color: isTotal ? Colors.deepOrange : Colors.black87,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.15), blurRadius: 20, offset: Offset(0, -8)),
        ],
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)), // More aggressive curve
      ),
      padding: EdgeInsets.symmetric(horizontal: 24, vertical: 25),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Price Breakdown
          Text('Price Details:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          SizedBox(height: 10),
          _buildPriceRow('Subtotal', subtotal),
          _buildPriceRow('Delivery Fee', deliveryFee),
          _buildPriceRow('Service Tax', serviceTax),
          Divider(height: 25, thickness: 1.5),

          // Grand Total
          _buildPriceRow('Total Payable', grandTotal, isTotal: true),
          SizedBox(height: 20),

          // Place Order Button
          ElevatedButton(
            onPressed: onPlaceOrder,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.deepOrange,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              minimumSize: Size(double.infinity, 60),
              elevation: 8,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.lock_outline_rounded, color: Colors.white, size: 24),
                SizedBox(width: 10),
                Text(
                  'Place Order - Pay \$${grandTotal.toStringAsFixed(2)}',
                  style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
          SizedBox(height: 5),
          Center(
            child: Text(
              'Payment via $paymentMethod',
              style: TextStyle(fontSize: 12, color: Colors.grey[500]),
            ),
          )
        ],
      ),
    );
  }
}