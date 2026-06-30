// lib/screens/checkout/widgets/payment_method.dart
import 'package:flutter/material.dart';

class PaymentMethod extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final bool isSelected;
  
  const PaymentMethod({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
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
        Icon(icon, color: Colors.blue),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title),
              if (subtitle.isNotEmpty)
                Text(subtitle, style: TextStyle(color: Colors.grey[600], fontSize: 12)),
            ],
          ),
        ),
        if (isSelected)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            color: Colors.green,
            child: const Text('Recommended', style: TextStyle(color: Colors.white, fontSize: 10)),
          ),
      ],
    );
  }
}