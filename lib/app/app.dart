import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shoply/providers/theme_provider.dart';
import 'package:shoply/providers/cart_provider.dart';
import 'package:shoply/providers/wishlist_provider.dart';
import 'package:shoply/providers/auth_provider.dart';
import 'package:shoply/app/theme/app_theme.dart';
import 'package:shoply/app/router/app_router.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(create: (_) => CartProvider()),
        ChangeNotifierProvider(create: (_) => WishlistProvider()),
        ChangeNotifierProvider(create: (_) => AuthProvider()),
      ],
      child: Consumer<ThemeProvider>(
        builder: (context, themeProvider, child) {
          return MaterialApp.router(
            title: 'Shoply',
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: themeProvider.themeMode,
            routerConfig: AppRouter.router,
            debugShowCheckedModeBanner: false,
          );
        },
      ),
    );
  }
}