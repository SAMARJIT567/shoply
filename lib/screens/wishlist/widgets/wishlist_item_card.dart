// lib/screens/wishlist/widgets/wishlist_item_card.dart
import 'package:flutter/material.dart';

class WishlistItemCard extends StatelessWidget {
  final String name;
  final String brand;
  final String price;
  final String originalPrice;
  final String discount;
  final String rating;
  final String reviews;
  final IconData icon;
  final VoidCallback onAddToCart;
  final VoidCallback onBuyNow;
  
  const WishlistItemCard({
    super.key,
    required this.name,
    required this.brand,
    required this.price,
    required this.originalPrice,
    required this.discount,
    required this.rating,
    required this.reviews,
    required this.icon,
    required this.onAddToCart,
    required this.onBuyNow,
  });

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
            child: Icon(icon, color: Colors.grey[400]),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(brand, style: TextStyle(color: Colors.grey[600], fontSize: 12)),
                Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
                Row(
                  children: [
                    const Icon(Icons.star, color: Colors.amber, size: 14),
                    Text(rating),
                    const SizedBox(width: 4),
                    Text(reviews, style: TextStyle(color: Colors.grey[600], fontSize: 12)),
                  ],
                ),
                Row(
                  children: [
                    Text(price, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.green)),
                    const SizedBox(width: 8),
                    Text(originalPrice, style: TextStyle(decoration: TextDecoration.lineThrough, color: Colors.grey[600])),
                    const SizedBox(width: 8),
                    Text(discount, style: const TextStyle(color: Colors.red)),
                  ],
                ),
              ],
            ),
          ),
          Column(
            children: [
              ElevatedButton(
                onPressed: onAddToCart,
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(80, 28),
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                ),
                child: const Text('Add to Cart', style: TextStyle(fontSize: 11)),
              ),
              const SizedBox(height: 4),
              OutlinedButton(
                onPressed: onBuyNow,
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size(80, 28),
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                ),
                child: const Text('Buy Now', style: TextStyle(fontSize: 11)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}