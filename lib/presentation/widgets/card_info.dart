import 'package:flutter/material.dart';

class InfoCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final String content;
  final String? actionText;
  final VoidCallback? onActionTap;

  const InfoCard({
    required this.title,
    required this.icon,
    required this.content,
    this.actionText,
    this.onActionTap,
  });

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
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87),
                ),
                if (actionText != null && onActionTap != null)
                  TextButton(
                    onPressed: onActionTap,
                    child: Text(actionText!, style: TextStyle(color: Colors.deepOrange, fontWeight: FontWeight.bold)),
                  ),
              ],
            ),
            Divider(height: 10),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(icon, color: Colors.deepOrange, size: 24),
                SizedBox(width: 12),
                Expanded(
                  child: Text(
                    content,
                    style: TextStyle(fontSize: 16, color: Colors.grey[700]),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}