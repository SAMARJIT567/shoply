import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shoply/screens/home/home_screen.dart';
import 'package:shoply/screens/categories/categories_screen.dart';
import 'package:shoply/screens/cart/cart_screen.dart';
import 'package:shoply/screens/wishlist/wishlist_screen.dart';
import 'package:shoply/screens/product/product_detail_screen.dart';
import 'package:shoply/screens/checkout/checkout_screen.dart';
import 'package:shoply/screens/orders/orders_screen.dart';
import 'package:shoply/screens/orders/order_complete_screen.dart';
import 'package:shoply/screens/account/account_screen.dart';
import 'package:shoply/screens/auth/login_screen.dart';
import 'package:shoply/screens/auth/signup_screen.dart';
import 'package:shoply/screens/main/main_screen.dart';

class AppRouter {
  static final _rootNavigatorKey = GlobalKey<NavigatorState>();
  static final _shellNavigatorKey = GlobalKey<NavigatorState>();

  static final router = GoRouter(
    initialLocation: '/',
    navigatorKey: _rootNavigatorKey,
    routes: [
      ShellRoute(
        navigatorKey: _shellNavigatorKey,
        builder: (context, state, child) {
          return MainScreen(child: child);
        },
        routes: [
          GoRoute(
            path: '/',
            name: 'home',
            builder: (context, state) => const HomeScreen(),
          ),
          GoRoute(
            path: '/categories',
            name: 'categories',
            builder: (context, state) => const CategoriesScreen(),
          ),
          GoRoute(
            path: '/wishlist',
            name: 'wishlist',
            builder: (context, state) => const WishlistScreen(),
          ),
          GoRoute(
            path: '/orders',
            name: 'orders',
            builder: (context, state) => const OrdersScreen(),
          ),
          GoRoute(
            path: '/account',
            name: 'account',
            builder: (context, state) => const AccountScreen(),
          ),
          GoRoute(
            path: '/cart',
            name: 'cart',
            builder: (context, state) => const CartScreen(),
          ),
          GoRoute(
            path: '/product/:id',
            name: 'product',
            builder: (context, state) {
              final id = state.pathParameters['id']!;
              return ProductDetailScreen(productId: id);
            },
          ),
          GoRoute(
            path: '/checkout',
            name: 'checkout',
            builder: (context, state) => const CheckoutScreen(),
          ),
          GoRoute(
            path: '/order-complete',
            name: 'order-complete',
            builder: (context, state) => const OrderCompleteScreen(),
          ),
        ],
      ),
      GoRoute(
        path: '/login',
        name: 'login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/signup',
        name: 'signup',
        builder: (context, state) => const SignupScreen(),
      ),
    ],
  );
}
