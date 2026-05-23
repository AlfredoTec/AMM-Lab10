import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../models/movie.dart';
import '../theme/app_theme.dart';
import '../data/content_data.dart';
import '../widgets/movie_card.dart';

class DetailScreen extends StatelessWidget {
  final Movie movie;

  const DetailScreen({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: CustomScrollView(
        slivers: [
          _buildSliverHeader(context),
          SliverToBoxAdapter(child: _buildInfoSection(context)),
          SliverToBoxAdapter(child: _buildMetaListTiles()),
          SliverToBoxAdapter(child: _buildTagsSection()),
          SliverToBoxAdapter(child: _buildRelatedSection(context)),
          const SliverToBoxAdapter(child: SizedBox(height: 32)),
        ],
      ),
    );
  }

  // ─── Header con imagen expandible ────────────────────────────────────────
  SliverAppBar _buildSliverHeader(BuildContext context) => SliverAppBar(
        expandedHeight: 280,
        pinned: true,
        backgroundColor: AppTheme.background,
        leading: IconButton(
          icon: Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: AppTheme.background.withAlpha(180),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.arrow_back_ios_new_rounded, size: 18),
          ),
          onPressed: () => Navigator.pop(context),
        ),
        flexibleSpace: FlexibleSpaceBar(
          background: Stack(
            fit: StackFit.expand,
            children: [
              _buildHeroImage(),
              // Degradado bottom
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    stops: const [0.5, 1.0],
                    colors: [Colors.transparent, AppTheme.background],
                  ),
                ),
              ),
            ],
          ),
        ),
      );

  Widget _buildHeroImage() {
    if (movie.localImagePath != null) {
      return Image.asset(
        movie.localImagePath!,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => _networkHeroImage(),
      );
    }
    return _networkHeroImage();
  }

  Widget _networkHeroImage() => CachedNetworkImage(
        imageUrl: 'https://picsum.photos/seed/${movie.id}detail/900/500',
        fit: BoxFit.cover,
        placeholder: (_, __) => Container(color: AppTheme.surfaceVariant),
        errorWidget: (_, __, ___) => Container(color: AppTheme.surfaceVariant),
      );

  // ─── Sección de info principal ────────────────────────────────────────────
  Widget _buildInfoSection(BuildContext context) => Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Badge Prime
            if (movie.isPrime)
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: AppTheme.primaryBlue,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.star, color: Colors.white, size: 12),
                    const SizedBox(width: 4),
                    Text('PRIME VIDEO',
                        style: AppTheme.oswald(10,
                            color: Colors.white, weight: FontWeight.w700)),
                  ],
                ),
              ),
            const SizedBox(height: 10),
            // Título con Montserrat
            Text(
              movie.title,
              style: AppTheme.montserrat(24, weight: FontWeight.w800, height: 1.2),
            ),
            const SizedBox(height: 16),
            // Botones de acción
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.play_arrow_rounded, size: 22),
                    label: const Text('Reproducir'),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      textStyle: AppTheme.montserrat(14, weight: FontWeight.w700),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                _iconAction(Icons.add, 'Mi lista'),
                const SizedBox(width: 8),
                _iconAction(Icons.download_rounded, 'Descargar'),
                const SizedBox(width: 8),
                _iconAction(Icons.share_rounded, 'Compartir'),
              ],
            ),
            const SizedBox(height: 20),
            // Descripción con Lato
            Text('Sinopsis',
                style: AppTheme.montserrat(14, weight: FontWeight.w700,
                    color: AppTheme.textSecondary)),
            const SizedBox(height: 6),
            Text(
              movie.description,
              style: AppTheme.lato(14, color: AppTheme.textSecondary, height: 1.6),
            ),
          ],
        ),
      );

  Widget _iconAction(IconData icon, String label) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: AppTheme.surface,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: AppTheme.textPrimary, size: 22),
          ),
          const SizedBox(height: 4),
          Text(label,
              style: AppTheme.oswald(9, color: AppTheme.textSecondary)),
        ],
      );

  // ─── Metadatos como ListTiles (usa ListTile) ──────────────────────────────
  Widget _buildMetaListTiles() => Column(
        children: [
          const Divider(height: 32, indent: 16, endIndent: 16),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.star_rounded,
                      color: AppTheme.primeGold, size: 22),
                  title: Text('Calificación',
                      style: AppTheme.lato(13, color: AppTheme.textSecondary)),
                  trailing: Text(
                    '${movie.ratingLabel} / 10',
                    style: AppTheme.oswald(15,
                        color: AppTheme.primeGold, weight: FontWeight.w700),
                  ),
                ),
                ListTile(
                  leading: const Icon(Icons.calendar_today_rounded,
                      color: AppTheme.textSecondary, size: 20),
                  title: Text('Año de estreno',
                      style: AppTheme.lato(13, color: AppTheme.textSecondary)),
                  trailing: Text(
                    '${movie.year}',
                    style: AppTheme.oswald(15, color: AppTheme.textPrimary),
                  ),
                ),
                ListTile(
                  leading: const Icon(Icons.access_time_rounded,
                      color: AppTheme.textSecondary, size: 20),
                  title: Text('Duración',
                      style: AppTheme.lato(13, color: AppTheme.textSecondary)),
                  trailing: Text(
                    movie.duration,
                    style: AppTheme.oswald(15, color: AppTheme.textPrimary),
                  ),
                ),
                ListTile(
                  leading: const Icon(Icons.category_rounded,
                      color: AppTheme.textSecondary, size: 20),
                  title: Text('Género',
                      style: AppTheme.lato(13, color: AppTheme.textSecondary)),
                  trailing: Text(
                    movie.genre,
                    style: AppTheme.oswald(15, color: AppTheme.textPrimary),
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 8, indent: 16, endIndent: 16),
        ],
      );

  // ─── Etiquetas / Tags ─────────────────────────────────────────────────────
  Widget _buildTagsSection() {
    if (movie.tags.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Etiquetas',
              style: AppTheme.montserrat(13,
                  color: AppTheme.textSecondary, weight: FontWeight.w600)),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: movie.tags
                .map((tag) => Chip(
                      label: Text(tag.toUpperCase()),
                    ))
                .toList(),
          ),
        ],
      ),
    );
  }

  // ─── Relacionados del mismo género ────────────────────────────────────────
  Widget _buildRelatedSection(BuildContext context) {
    final related = allMovies
        .where((m) => m.genre == movie.genre && m.id != movie.id)
        .take(6)
        .toList();

    if (related.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 24),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            'Más en ${movie.genre}',
            style: AppTheme.montserrat(16, weight: FontWeight.w700),
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 195,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: related.length,
            itemBuilder: (_, i) => MovieCard(movie: related[i]),
          ),
        ),
      ],
    );
  }
}
