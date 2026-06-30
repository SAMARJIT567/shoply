import 'package:flutter/material.dart';
import 'package:shoply/app/theme/colors.dart';

class BestSellingProducts extends StatelessWidget {
  const BestSellingProducts({super.key});

  final List<Map<String, dynamic>> products = const [
    {
      'name': 'Latest Smartphones',
      'sub': 'Up to 40% Off',
      'icon': Icons.phone_android,
      'color': Color(0xFFE3F2FD),
    },
    {
      'name': 'Stylish Handbags',
      'sub': 'Up to 30% Off',
      'icon': Icons.shopping_bag,
      'color': Color(0xFFFCE4EC),
    },
    {
      'name': 'Fashion Watches',
      'sub': 'Up to 35% Off',
      'icon': Icons.watch,
      'color': Color(0xFFE8F5E9),
    },
    {
      'name': 'Sports Shoes',
      'sub': 'Up to 25% Off',
      'icon': Icons.sports,
      'color': Color(0xFFFFF3E0),
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Best Selling Products',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              TextButton(onPressed: () {}, child: const Text('View All')),
            ],
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 180,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: products.length,
            itemBuilder: (context, index) {
              final product = products[index];
              return Container(
                width: 160,
                margin: const EdgeInsets.only(right: 12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: AppColors.cardShadow,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 64,
                      height: 64,
                      decoration: BoxDecoration(
                        color: (product['color'] as Color),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        product['icon'] as IconData,
                        size: 32,
                        color: AppColors.primary,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      product['name'] as String,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      product['sub'] as String,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.green,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
