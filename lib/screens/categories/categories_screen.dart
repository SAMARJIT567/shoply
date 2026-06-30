import 'package:flutter/material.dart';

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});

  final List<Map<String, dynamic>> categories = const [
    {'name': 'Electronics', 'items': '458 Items', 'icon': Icons.headphones_outlined, 'color': Colors.purple},
    {'name': 'Fashion', 'items': '672 Items', 'icon': Icons.checkroom_outlined, 'color': Colors.green},
    {'name': 'Home & Living', 'items': '358 Items', 'icon': Icons.weekend_outlined, 'color': Colors.orange},
    {'name': 'Beauty', 'items': '245 Items', 'icon': Icons.spa_outlined, 'color': Colors.pink},
    {'name': 'Sports & Outdoors', 'items': '189 Items', 'icon': Icons.sports_soccer_outlined, 'color': Colors.blue},
    {'name': 'Toys & Games', 'items': '206 Items', 'icon': Icons.toys_outlined, 'color': Colors.orangeAccent},
    {'name': 'Books & Stationery', 'items': '322 Items', 'icon': Icons.menu_book_outlined, 'color': Colors.blueAccent},
    {'name': 'Automotive', 'items': '154 Items', 'icon': Icons.directions_car_outlined, 'color': Colors.deepPurpleAccent},
    {'name': 'Grocery & Essentials', 'items': '532 Items', 'icon': Icons.shopping_basket_outlined, 'color': Colors.teal},
    {'name': 'Jewelry & Watches', 'items': '129 Items', 'icon': Icons.diamond_outlined, 'color': Colors.pinkAccent},
    {'name': 'Health & Wellness', 'items': '218 Items', 'icon': Icons.health_and_safety_outlined, 'color': Colors.redAccent},
    {'name': 'Baby & Kids', 'items': '267 Items', 'icon': Icons.child_care_outlined, 'color': Colors.lightBlue},
    {'name': 'Furniture', 'items': '145 Items', 'icon': Icons.chair_outlined, 'color': Colors.orange},
    {'name': 'Pet Supplies', 'items': '178 Items', 'icon': Icons.pets_outlined, 'color': Colors.deepPurple},
    {'name': 'Appliances', 'items': '212 Items', 'icon': Icons.local_laundry_service_outlined, 'color': Colors.tealAccent},
    {'name': 'Garden & Outdoor', 'items': '98 Items', 'icon': Icons.yard_outlined, 'color': Colors.orangeAccent},
    {'name': 'Office Supplies', 'items': '167 Items', 'icon': Icons.work_outline, 'color': Colors.blue},
    {'name': 'Musical Instruments', 'items': '64 Items', 'icon': Icons.music_note_outlined, 'color': Colors.pink},
    {'name': 'Travel & Luggage', 'items': '93 Items', 'icon': Icons.luggage_outlined, 'color': Colors.purpleAccent},
    {'name': 'Food & Beverages', 'items': '243 Items', 'icon': Icons.local_drink_outlined, 'color': Colors.greenAccent},
  ];

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    height: 50,
                    decoration: BoxDecoration(
                      color: Colors.grey[100],
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: const TextField(
                      decoration: InputDecoration(
                        hintText: 'Search for products, brands and more',
                        hintStyle: TextStyle(color: Colors.grey, fontSize: 14),
                        prefixIcon: Icon(Icons.search, color: Colors.grey),
                        border: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(vertical: 15),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                const Icon(Icons.tune_outlined, color: Colors.grey),
              ],
            ),
          ),

          const Padding(
            padding: EdgeInsets.fromLTRB(16, 16, 16, 4),
            child: Text(
              'All Categories',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black),
            ),
          ),
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: Text(
              'Browse all product categories',
              style: TextStyle(fontSize: 14, color: Colors.grey),
            ),
          ),

          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
                crossAxisSpacing: 4,
                mainAxisSpacing: 16,
                childAspectRatio: 0.75,
              ),
              itemCount: categories.length,
              itemBuilder: (context, index) {
                final category = categories[index];
                final Color iconColor = (category['color'] as Color?) ?? Colors.blue;
                final IconData iconData = (category['icon'] as IconData?) ?? Icons.category_outlined;
                
                return InkWell(
                  onTap: () {},
                  child: Column(
                    children: [
                      Container(
                        width: 60,
                        height: 60,
                        decoration: BoxDecoration(
                          color: iconColor.withValues(alpha: 0.05),
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: Icon(
                            iconData,
                            color: iconColor,
                            size: 28,
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4),
                        child: Text(
                          (category['name'] as String?) ?? 'Category',
                          textAlign: TextAlign.center,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 11,
                            color: Colors.black87,
                          ),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        (category['items'] as String?) ?? '0 Items',
                        style: TextStyle(
                          color: Colors.grey[500],
                          fontSize: 10,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
