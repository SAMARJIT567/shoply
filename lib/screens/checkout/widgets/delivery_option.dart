// lib/screens/checkout/widgets/delivery_option.dart
import 'package:flutter/material.dart';

class DeliveryOption extends StatelessWidget {
  final String title;
  final String subtitle;
  final String price;
  final bool isSelected;
  
  const DeliveryOption({
    super.key,
    required this.title,
    required this.subtitle,
    required this.price,
    required this.isSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Radio(
          value: isSelected,
          groupValue: true,
          onChanged: (_) {},
          activeColor: Colors.blue,
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
              Text(subtitle, style: TextStyle(color: Colors.grey[600], fontSize: 12)),
            ],
          ),
        ),
        Text(price, style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
      ],
    );
  }
}