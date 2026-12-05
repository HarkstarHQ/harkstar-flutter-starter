import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:harkstar_flutter/harkstar_flutter.dart';

import 'analytics.dart';
import 'cart.dart';
import 'deeplinks.dart';
import 'screens/account_screen.dart';
import 'screens/cart_screen.dart';
import 'screens/product_screen.dart';
import 'screens/shop_screen.dart';

const brand = Color(0xFFB45309);
const page = Color(0xFFF9F9F7);

final router = GoRouter(
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, shell) => _Tabs(shell: shell),
      branches: [
        StatefulShellBranch(routes: [
          GoRoute(
            path: '/',
            builder: (context, state) => const ShopScreen(),
            routes: [
              GoRoute(
                path: 'product/:id',
                builder: (context, state) => ProductScreen(id: state.pathParameters['id']),
              ),
            ],
          ),
        ]),
        StatefulShellBranch(routes: [GoRoute(path: '/cart', builder: (context, state) => const CartScreen())]),
        StatefulShellBranch(routes: [GoRoute(path: '/account', builder: (context, state) => const AccountScreen())]),
      ],
    ),
  ],
);

class ShopApp extends StatefulWidget {
  const ShopApp({super.key});

  @override
  State<ShopApp> createState() => _ShopAppState();
}

class _ShopAppState extends State<ShopApp> {
  StreamSubscription<Uri>? _deeplinks;

  @override
  void initState() {
    super.initState();
    // A tapped notification's link, routed by the app. The tap that launched the app is held until
    // something listens, so it isn't lost while the app starts. Listen for the app's whole life.
    _deeplinks = Harkstar.deeplinks.listen((link) {
      final route = routeForDeeplink(link);
      if (route != null) router.go(route);
    });

    // Every screen someone sees, by its route.
    router.routeInformationProvider.addListener(_trackScreen);
    _trackScreen();
  }

  void _trackScreen() => Analytics.screen(router.routeInformationProvider.value.uri.path);

  @override
  void dispose() {
    _deeplinks?.cancel();
    router.routeInformationProvider.removeListener(_trackScreen);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Harkstar Shop',
      debugShowCheckedModeBanner: false,
      routerConfig: router,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: brand, primary: brand, surface: page),
        scaffoldBackgroundColor: page,
        appBarTheme: const AppBarTheme(backgroundColor: page, surfaceTintColor: Colors.transparent),
        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
            backgroundColor: brand,
            minimumSize: const Size.fromHeight(52),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
        ),
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            foregroundColor: Colors.black,
            minimumSize: const Size.fromHeight(52),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
        ),
      ),
    );
  }
}

class _Tabs extends StatelessWidget {
  const _Tabs({required this.shell});

  final StatefulNavigationShell shell;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: shell,
      bottomNavigationBar: ListenableBuilder(
        listenable: cart,
        builder: (context, _) => NavigationBar(
          selectedIndex: shell.currentIndex,
          onDestinationSelected: (index) => shell.goBranch(index, initialLocation: index == shell.currentIndex),
          destinations: [
            const NavigationDestination(icon: Icon(Icons.storefront_outlined), label: 'Shop'),
            NavigationDestination(
              icon: Badge(
                isLabelVisible: cart.count > 0,
                label: Text('${cart.count}'),
                child: const Icon(Icons.shopping_cart_outlined),
              ),
              label: 'Cart',
            ),
            const NavigationDestination(icon: Icon(Icons.person_outline), label: 'Account'),
          ],
        ),
      ),
    );
  }
}
