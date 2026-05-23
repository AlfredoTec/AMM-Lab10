import 'package:flutter/material.dart';
import '../screens/welcome_screen.dart';
import '../screens/home_screen.dart';
import '../screens/detail_screen.dart';
import '../screens/categories_screen.dart';
import '../models/movie.dart';

class AppRoutes {
  AppRoutes._();

  static const String welcome = '/';
  static const String home = '/home';
  static const String detail = '/detail';
  static const String categories = '/categories';

  static Map<String, WidgetBuilder> get routes => {
        welcome: (_) => const WelcomeScreen(),
        home: (_) => const HomeScreen(),
        categories: (_) => const CategoriesScreen(),
      };

  // onGenerateRoute para rutas con argumentos (DetailScreen necesita Movie)
  static Route<dynamic>? generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case welcome:
        return _slide(const WelcomeScreen());
      case home:
        return _slide(const HomeScreen());
      case categories:
        return _slide(const CategoriesScreen());
      case detail:
        final movie = settings.arguments as Movie?;
        if (movie == null) return _error('Película no encontrada');
        return _slide(DetailScreen(movie: movie));
      default:
        return _error('Ruta "${settings.name}" no existe');
    }
  }

  static PageRouteBuilder<dynamic> _slide(Widget page) =>
      PageRouteBuilder(
        pageBuilder: (_, __, ___) => page,
        transitionsBuilder: (_, animation, __, child) => SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(1.0, 0.0),
            end: Offset.zero,
          ).animate(CurvedAnimation(parent: animation, curve: Curves.easeOut)),
          child: child,
        ),
        transitionDuration: const Duration(milliseconds: 280),
      );

  static MaterialPageRoute<dynamic> _error(String msg) =>
      MaterialPageRoute(
        builder: (_) => Scaffold(
          backgroundColor: const Color(0xFF0F171E),
          body: Center(
            child: Text(msg, style: const TextStyle(color: Colors.white)),
          ),
        ),
      );
}
