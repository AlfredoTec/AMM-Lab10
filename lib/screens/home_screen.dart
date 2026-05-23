import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../routes/app_routes.dart';
import '../data/content_data.dart';
import '../widgets/hero_banner.dart';
import '../widgets/category_section.dart';
import '../widgets/custom_app_bar.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _bottomIndex = 0;
  final List<String> _tabs = ['Inicio', 'Películas', 'Series', 'Deportes'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: PrimeAppBar(
        actions: [
          IconButton(icon: const Icon(Icons.search_rounded), onPressed: () {}),
          IconButton(
              icon: const Icon(Icons.notifications_none_rounded),
              onPressed: () {}),
          const SizedBox(width: 4),
        ],
      ),
      body: _buildBody(),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  // ─── Cuerpo principal ─────────────────────────────────────────────────────
  Widget _buildBody() {
    return _bottomIndex == 0
        ? _buildHomeContent()
        : _buildPlaceholderContent();
  }

  Widget _buildHomeContent() {
    final cats = categorizedMovies;

    return ListView(
      children: [
        // Tabs de categoría
        const SizedBox(height: 8),
        CategoryTabBar(
          tabs: _tabs,
          onTabSelected: (_) {},
        ),
        const SizedBox(height: 4),

        // Hero Banner (PageView con películas destacadas)
        HeroBanner(movies: featuredMovies),

        // Secciones de categorías dinámicas desde el Map
        ...cats.entries.map(
          (entry) => CategorySection(
            title: entry.key,
            movies: entry.value,
            onSeeAll: () =>
                Navigator.pushNamed(context, AppRoutes.categories),
          ),
        ),

        const SizedBox(height: 16),
      ],
    );
  }

  Widget _buildPlaceholderContent() {
    final labels = ['', 'Películas', 'Series', 'Deportes'];
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.construction_rounded,
              size: 64, color: AppTheme.textMuted),
          const SizedBox(height: 16),
          Text(
            labels[_bottomIndex],
            style: AppTheme.montserrat(22, weight: FontWeight.w700),
          ),
          const SizedBox(height: 8),
          Text(
            'Próximamente en esta sección',
            style: AppTheme.lato(14, color: AppTheme.textSecondary),
          ),
        ],
      ),
    );
  }

  // ─── Bottom Navigation Bar ────────────────────────────────────────────────
  Widget _buildBottomNav() => BottomNavigationBar(
        currentIndex: _bottomIndex,
        onTap: (i) => setState(() => _bottomIndex = i),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_rounded),
            label: 'Inicio',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search_rounded),
            label: 'Buscar',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.download_rounded),
            label: 'Descargas',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.account_circle_outlined),
            label: 'Mi cuenta',
          ),
        ],
      );
}
