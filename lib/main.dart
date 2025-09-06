import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'pages/home_page.dart';
import 'pages/search_page.dart';
import 'pages/cart_page.dart';
import 'pages/favorites_page.dart';
import 'pages/profile_page.dart';
import 'pages/login_page.dart';
import 'providers/cart_provider.dart';
import 'providers/wishlist_provider.dart';
import 'providers/order_provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CartProvider()),
        ChangeNotifierProvider(create: (_) => WishlistProvider()),
        ChangeNotifierProvider(create: (_) => OrderProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Shopee-ish',
        theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.orange),
        home: const LoginPage(),
      ),
    );
  }
}

class MainPage extends StatefulWidget {
  const MainPage({super.key});
  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int idx = 0;
  final pages = const [
    HomePage(),
    SearchPage(),
    CartPage(),
    FavoritesPage(),
    ProfilePage(),
  ];

  @override
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[idx],

      // Tombol tengah (cart)
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.deepOrange,
        shape: const CircleBorder(),
        onPressed: () => setState(() => idx = 2), // buka cart
        child: const Icon(Icons.shopping_bag_outlined, color: Colors.white),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,

      // Bottom Bar
      bottomNavigationBar: BottomAppBar(
        shape: const CircularNotchedRectangle(),
        notchMargin: 8.0,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            IconButton(
              icon: Icon(idx == 0 ? Icons.home : Icons.home_outlined),
              onPressed: () => setState(() => idx = 0),
            ),
            IconButton(
              icon: Icon(idx == 1 ? Icons.search : Icons.search_outlined),
              onPressed: () => setState(() => idx = 1),
            ),
            const SizedBox(width: 48), // ruang untuk FAB di tengah
            IconButton(
              icon: Icon(idx == 3 ? Icons.favorite : Icons.favorite_outline),
              onPressed: () => setState(() => idx = 3),
            ),
            IconButton(
              icon: Icon(idx == 4 ? Icons.person : Icons.person_outline),
              onPressed: () => setState(() => idx = 4),
            ),
          ],
        ),
      ),
    );
  }
}
