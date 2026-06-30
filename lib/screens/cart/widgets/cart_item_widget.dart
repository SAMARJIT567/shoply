// lib/screens/cart/widgets/cart_item_widget.dart
import 'package:flutter/material.dart';

class CartItemWidget extends StatelessWidget {
  const CartItemWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: Colors.grey[100],
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(Icons.headphones, color: Colors.grey),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('boAt', style: TextStyle(color: Colors.grey[600], fontSize: 12)),
                const Text(
                  'boAt Airdopes 141',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const Text('Color: Cool White', style: TextStyle(fontSize: 12, color: Colors.grey)),
                Row(
                  children: [
                    const Text('₹1,499', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.green)),
                    const SizedBox(width: 8),
                    Text('₹1,999', style: TextStyle(decoration: TextDecoration.lineThrough, color: Colors.grey)),
                    const SizedBox(width: 8),
                    const Text('-25%', style: TextStyle(color: Colors.red)),
                  ],
                ),
              ],
            ),
          ),
          Row(
            children: [
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.remove, size: 18),
              ),
              const Text('1'),
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.add, size: 18),
              ),
            ],
          ),
        ],
      ),
    );
  }
}