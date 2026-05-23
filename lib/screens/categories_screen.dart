import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../routes/app_routes.dart';
import '../data/content_data.dart';
import '../models/movie.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key});

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  String? _selectedGenre;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        backgroundColor: AppTheme.background,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text('Explorar', style: AppTheme.montserrat(18, weight: FontWeight.w700)),
        actions: [
          IconButton(icon: const Icon(Icons.search_rounded), onPressed: () {}),
        ],
      ),
      body: Row(
        children: [
          _buildGenreSidebar(),
          const VerticalDivider(width: 1, color: AppTheme.surfaceVariant),
          Expanded(child: _buildMovieGrid()),
        ],
      ),
    );
  }

  // ─── Sidebar de géneros como ListView con ListTiles ───────────────────────
  Widget _buildGenreSidebar() {
    final genres = ['Todos', ...allGenres];
    return SizedBox(
      width: 110,
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(vertical: 8),
        itemCount: genres.length,
        itemBuilder: (_, i) {
          final genre = genres[i];
          final isSelected =
              genre == 'Todos' ? _selectedGenre == null : _selectedGenre == genre;

          return ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
            dense: true,
            selected: isSelected,
            selectedTileColor: AppTheme.primaryBlue.withAlpha(30),
            selectedColor: AppTheme.primaryBlue,
            onTap: () => setState(() {
              _selectedGenre = genre == 'Todos' ? null : genre;
            }),
            title: Text(
              genre,
              style: AppTheme.oswald(
                12,
                color: isSelected ? AppTheme.primaryBlue : AppTheme.textSecondary,
                weight: isSelected ? FontWeight.w700 : FontWeight.w500,
              ),
            ),
            trailing: isSelected
                ? const Icon(Icons.arrow_forward_ios_rounded,
                    size: 10, color: AppTheme.primaryBlue)
                : null,
          );
        },
      ),
    );
  }

  // ─── Grid de películas por género ─────────────────────────────────────────
  Widget _buildMovieGrid() {
    final filtered = _selectedGenre == null
        ? allMovies
        : moviesByGenre(_selectedGenre!);

    if (filtered.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.movie_filter_rounded,
                color: AppTheme.textMuted, size: 48),
            const SizedBox(height: 12),
            Text('Sin resultados',
                style: AppTheme.lato(14, color: AppTheme.textSecondary)),
          ],
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Contador con Oswald
        Padding(
          padding: const EdgeInsets.fromLTRB(12, 12, 12, 8),
          child: Text(
            '${filtered.length} título${filtered.length != 1 ? 's' : ''}',
            style: AppTheme.oswald(12, color: AppTheme.textSecondary),
          ),
        ),
        Expanded(
          child: GridView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
              childAspectRatio: 0.65,
            ),
            itemCount: filtered.length,
            itemBuilder: (_, i) => _GridMovieItem(movie: filtered[i]),
          ),
        ),
      ],
    );
  }
}

class _GridMovieItem extends StatelessWidget {
  final Movie movie;

  const _GridMovieItem({required this.movie});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () =>
          Navigator.pushNamed(context, AppRoutes.detail, arguments: movie),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Card(
              clipBehavior: Clip.antiAlias,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  movie.localImagePath != null
                      ? Image.asset(movie.localImagePath!, fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => _networkImg())
                      : _networkImg(),
                  if (movie.isNew)
                    Positioned(
                      top: 6,
                      left: 4,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 4, vertical: 2),
                        color: AppTheme.accentOrange,
                        child: Text('NUEVO',
                            style: AppTheme.oswald(7,
                                color: Colors.white,
                                weight: FontWeight.w700)),
                      ),
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            movie.title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTheme.lato(10, weight: FontWeight.w600),
          ),
          Text(
            movie.genre,
            style: AppTheme.oswald(9, color: AppTheme.textMuted),
          ),
        ],
      ),
    );
  }

  Widget _networkImg() => Image.network(
        movie.imageUrl,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) =>
            Container(color: AppTheme.surfaceVariant),
      );
}
