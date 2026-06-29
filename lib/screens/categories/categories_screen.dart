// screens/categories/categories_screen.dart
import 'package:flutter/material.dart';
import '../../core/widgets/custom_bottom_nav.dart';
import '../../core/widgets/custom_app_bar.dart';
import '../../core/theme/colors.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key});

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  int _selectedIndex = 1;
  final TextEditingController _searchController = TextEditingController();

  final List<Map<String, dynamic>> categories = [
    {'name': 'Electronics', 'items': '458 Items', 'icon': Icons.devices},
    {'name': 'Fashion', 'items': '672 Items', 'icon': Icons.face},
    {'name': 'Home & Living', 'items': '358 Items', 'icon': Icons.home},
    {'name': 'Beauty', 'items': '245 Items', 'icon': Icons.spa},
    {'name': 'Sports & Outdoors', 'items': '189 Items', 'icon': Icons.sports},
    {'name': 'Toys & Games', 'items': '206 Items', 'icon': Icons.toys},
    {'name': 'Books & Stationery', 'items': '322 Items', 'icon': Icons.book},
    {'name': 'Automotive', 'items': '154 Items', 'icon': Icons.car_repair},
    {
      'name': 'Grocery & Essentials',
      'items': '532 Items',
      'icon': Icons.local_grocery_store,
    },
    {'name': 'Jewelry & Watches', 'items': '129 Items', 'icon': Icons.watch},
    {
      'name': 'Health & Wellness',
      'items': '218 Items',
      'icon': Icons.health_and_safety,
    },
    {'name': 'Baby & Kids', 'items': '267 Items', 'icon': Icons.child_care},
    {'name': 'Furniture', 'items': '145 Items', 'icon': Icons.chair},
    {'name': 'Pet Supplies', 'items': '178 Items', 'icon': Icons.pets},
    {'name': 'Appliances', 'items': '212 Items', 'icon': Icons.kitchen},
    {'name': 'Garden & Outdoor', 'items': '98 Items', 'icon': Icons.grass},
    {'name': 'Office Supplies', 'items': '167 Items', 'icon': Icons.work},
    {
      'name': 'Musical Instruments',
      'items': '64 Items',
      'icon': Icons.music_note,
    },
    {'name': 'Travel & Luggage', 'items': '93 Items', 'icon': Icons.luggage},
    {'name': 'Food & Beverages', 'items': '243 Items', 'icon': Icons.fastfood},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Shopping',
        showBackButton: false,
        actions: [IconButton(icon: const Icon(Icons.search), onPressed: () {})],
      ),
      body: Column(
        children: [
          // Search bar
          Container(
            padding: const EdgeInsets.all(16),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey[200]!),
              ),
              child: Row(
                children: [
                  Icon(Icons.search, color: Colors.grey[400]),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextField(
                      controller: _searchController,
                      decoration: InputDecoration(
                        hintText: 'Search for products, brands and more',
                        hintStyle: TextStyle(color: Colors.grey[400]),
                        border: InputBorder.none,
                        isDense: true,
                        contentPadding: const EdgeInsets.symmetric(
                          vertical: 12,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Categories title
          const Padding(
            padding: EdgeInsets.all(16),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'All Categories',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
            ),
          ),

          // Categories grid
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 2.5,
                ),
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  final category = categories[index];
                  return Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: AppColors.cardShadow,
                    ),
                    child: Row(
                      children: [
                        Icon(
                          category['icon'] as IconData,
                          color: AppColors.primary,
                          size: 24,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                category['name'] as String,
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Text(
                                category['items'] as String,
                                style: const TextStyle(
                                  fontSize: 11,
                                  color: AppColors.textLight,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Icon(
                          Icons.arrow_forward_ios,
                          size: 14,
                          color: AppColors.textLight,
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: CustomBottomNav(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
      ),
    );
  }
}
