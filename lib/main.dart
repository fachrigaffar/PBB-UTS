import 'package:flutter/material.dart';
import 'package:uts_mobile/models/product_model.dart';
import 'package:uts_mobile/screens/call_center_screen.dart';
import 'package:uts_mobile/screens/dashboard_screen.dart';
import 'package:uts_mobile/screens/login_screen.dart';
import 'package:uts_mobile/screens/maps_screen.dart';
import 'package:uts_mobile/screens/product_detail_screen.dart';
import 'package:uts_mobile/screens/sms_center_screen.dart';
import 'package:uts_mobile/screens/update_user_screen.dart';
import 'screens/splash_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Blangkis Shop',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: const Color(0xFF8B4513), // Sogan
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF8B4513),
          primary: const Color(0xFF8B4513),
          secondary: const Color(0xFF800000), // Marun
          surface: const Color(0xFFF5DEB3),     // Krem batik
          background: const Color(0xFFF5DEB3),
          onPrimary: Colors.white,
          onSurface: Colors.black87,
        ),
        scaffoldBackgroundColor: const Color(0xFFF5DEB3),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF8B4513),
          foregroundColor: Colors.white,
          titleTextStyle: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF800000), // Marun
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
        ),
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            side: const BorderSide(color: Color(0xFF8B4513)),
            foregroundColor: const Color(0xFF8B4513),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
        ),
        fontFamily: 'Roboto', 
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/login': (context) => const LoginScreen(),
        '/dashboard': (context) => const DashboardScreen(),
        '/product': (context) => ProductDetailScreen(
              product: Product(
                id: 0,
                name: '',
                description: '',
                price: 0,
                image: 'placeholder.jpg',
              ),
            ),
        '/call': (context) => const CallCenterScreen(),
        '/sms': (context) => SmsCenterScreen(),
        '/maps': (context) =>  MapsScreen(),
        '/update': (context) =>  UpdateUserScreen(),
      },
    );
  }
}
