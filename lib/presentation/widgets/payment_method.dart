import 'package:flutter/material.dart';

class PaymentMethodSelector extends StatelessWidget {
  final String? selectedMethod;
  final ValueChanged<String?> onChanged;

  const PaymentMethodSelector({required this.selectedMethod, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Payment Method',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87),
            ),
            Divider(height: 20),
            _PaymentTile(
              title: 'Credit Card',
              icon: Icons.credit_card,
              value: 'Credit Card',
              groupValue: selectedMethod,
              onChanged: onChanged,
            ),
            _PaymentTile(
              title: 'Cash on Delivery',
              icon: Icons.money_outlined,
              value: 'Cash on Delivery',
              groupValue: selectedMethod,
              onChanged: onChanged,
            ),
          ],
        ),
      ),
    );
  }
}

class _PaymentTile extends StatelessWidget {
  final String title;
  final IconData icon;
  final String value;
  final String? groupValue;
  final ValueChanged<String?> onChanged;

  const _PaymentTile({
    required this.title,
    required this.icon,
    required this.value,
    required this.groupValue,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return RadioListTile<String>(
      title: Text(title, style: TextStyle(fontWeight: FontWeight.w600)),
      secondary: Icon(icon, color: Colors.deepOrange),
      value: value,
      groupValue: groupValue,
      onChanged: onChanged,
      activeColor: Colors.deepOrange,
      contentPadding: EdgeInsets.zero,
    );
  }
}