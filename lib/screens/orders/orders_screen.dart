import 'package:flutter/material.dart';
import 'widgets/order_card.dart';

class OrdersScreen extends StatefulWidget {
  const OrdersScreen({super.key});

  @override
  State<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen> {
  int _selectedTabIndex = 0;
  final List<String> _tabs = ['All', 'On the Way', 'Delivered', 'Cancelled'];

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Sticky Search Bar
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
                        hintText: 'Search your orders...',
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
                const Icon(Icons.filter_list_outlined, color: Colors.grey),
              ],
            ),
          ),

          // Scrollable Section
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                // Header & Summary
                const Padding(
                  padding: EdgeInsets.fromLTRB(16, 16, 16, 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'My Orders',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                      const Text(
                        'Total 24 orders placed',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),

                // Status Tabs (Filter)
                Container(
                  height: 60,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    itemCount: _tabs.length,
                    itemBuilder: (context, index) {
                      final bool isSelected = _selectedTabIndex == index;
                      return Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Material(
                          color: isSelected ? Colors.blue : Colors.blue[50]?.withValues(alpha: 0.5),
                          borderRadius: BorderRadius.circular(20),
                          clipBehavior: Clip.antiAlias,
                          child: InkWell(
                            onTap: () {
                              setState(() {
                                _selectedTabIndex = index;
                              });
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 20),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                  color: isSelected ? Colors.blue : Colors.blue[100]!,
                                ),
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                _tabs[index],
                                style: TextStyle(
                                  color: isSelected ? Colors.white : Colors.blue,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13,
                                ),
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),

                const SizedBox(height: 8),

                // Order List
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    children: const [
                      OrderCard(
                        orderId: 'SHPLY-982341',
                        items: 'boAt Airdopes 141 True Wireless Earbuds and 1 other item',
                        date: '28 May 2025, 02:30 PM',
                        total: '₹2,499',
                        status: 'Processing',
                        statusColor: Colors.blue,
                        imageUrl: 'https://m.media-amazon.com/images/I/510+S978mXL._SL1500_.jpg',
                      ),
                      OrderCard(
                        orderId: 'SHPLY-971203',
                        items: 'Noise ColorFit Pro 4 Smartwatch - Charcoal Black',
                        date: '25 May 2025, 11:15 AM',
                        total: '₹2,799',
                        status: 'Delivered',
                        statusColor: Colors.green,
                        imageUrl: 'https://m.media-amazon.com/images/I/61S9aVnRZDL._SL1500_.jpg',
                      ),
                      OrderCard(
                        orderId: 'SHPLY-960192',
                        items: 'Safari Venture 35L Water Resistant Backpack',
                        date: '20 May 2025, 09:45 AM',
                        total: '₹1,599',
                        status: 'Delivered',
                        statusColor: Colors.green,
                        imageUrl: 'https://m.media-amazon.com/images/I/81L9fW46VVL._SL1500_.jpg',
                      ),
                      OrderCard(
                        orderId: 'SHPLY-952310',
                        items: 'Campus Oxyfit Men\'s Running Shoes - White',
                        date: '15 May 2025, 04:20 PM',
                        total: '₹1,699',
                        status: 'Cancelled',
                        statusColor: Colors.red,
                        imageUrl: 'https://m.media-amazon.com/images/I/71ZDY6S3sGL._SL1500_.jpg',
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 30),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
