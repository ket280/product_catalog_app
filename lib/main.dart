import 'package:flutter/material.dart';
import 'pages/login_page.dart';
import 'pages/home_page.dart';
import 'pages/catalog_page.dart';
import 'pages/add_product_page.dart';
import 'pages/cart_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Luxe Catalog',
      theme: ThemeData(
        // Koulè prensipal yo
        primaryColor: const Color(0xFFD4AF37), // Koulè Lò (Gold)
        scaffoldBackgroundColor: const Color.fromARGB(255, 176, 201, 169), // Fond nwa pou tout paj
        
        // Estil pou AppBar
        appBarTheme: const AppBarTheme(
          backgroundColor: Color.fromARGB(255, 0, 0, 0),
          foregroundColor: Color(0xFFD4AF37), // Tèks lò
          elevation: 0,
        ),

        // Estil pou bouton yo
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFD4AF37),
            foregroundColor: const Color.fromARGB(255, 255, 255, 255),
            textStyle: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ),

        // Estil pou tèks yo
        textTheme: const TextTheme(
          bodyLarge: TextStyle(color: Colors.white),
          bodyMedium: TextStyle(color: Color.fromARGB(179, 0, 0, 0)),
        ),
      ),
      home: const LoginPage(),
    );
  }
}

// Sa a se klas ki gen bouton ou yo
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  // Lis paj bouton yo ap kontwole
  final List<Widget> _pages = [
    const HomePage(),
    const CatalogPage(),
    const CartPage(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Kòd sa a ap chanje paj la selon bouton ou klike a
      body: _pages[_selectedIndex], 
      bottomNavigationBar: BottomNavigationBar(
  backgroundColor: const Color.fromARGB(255, 0, 0, 0),
  selectedItemColor: const Color(0xFFD4AF37), // Lò lè w klike l
  unselectedItemColor: const Color.fromARGB(136, 255, 255, 255),
  type: BottomNavigationBarType.fixed,
  currentIndex: _selectedIndex,
  onTap: _onItemTapped,
  items: const [
    BottomNavigationBarItem(icon: Icon(Icons.home), label: "Accueil"),
    BottomNavigationBarItem(icon: Icon(Icons.list), label: "catalogue"),
    BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: "Panier"),
  ],
),
    );
  }
}