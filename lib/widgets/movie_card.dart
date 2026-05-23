import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../models/movie.dart';
import '../theme/app_theme.dart';
import '../routes/app_routes.dart';

class MovieCard extends StatelessWidget {
  final Movie movie;
  final double width;
  final double height;

  const MovieCard({
    super.key,
    required this.movie,
    this.width = 130,
    this.height = 195,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(
        context,
        AppRoutes.detail,
        arguments: movie,
      ),
      child: Container(
        width: width,
        height: height,
        margin: const EdgeInsets.only(right: 10),
        child: Card(
          clipBehavior: Clip.antiAlias,
          child: Stack(
            fit: StackFit.expand,
            children: [
              _buildImage(),
              _buildGradientOverlay(),
              _buildBadges(),
              _buildBottomInfo(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildImage() {
    // Imagen local si está disponible, de lo contrario usa la red (cloud)
    if (movie.localImagePath != null) {
      return Image.asset(
        movie.localImagePath!,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => _networkImage(),
      );
    }
    return _networkImage();
  }

  Widget _networkImage() {
    return CachedNetworkImage(
      imageUrl: movie.imageUrl,
      fit: BoxFit.cover,
      placeholder: (_, __) => Container(
        color: AppTheme.surfaceVariant,
        child: const Center(
          child: CircularProgressIndicator(
            color: AppTheme.primaryBlue,
            strokeWidth: 2,
          ),
        ),
      ),
      errorWidget: (_, __, ___) => Container(
        color: AppTheme.surfaceVariant,
        child: const Icon(Icons.broken_image, color: AppTheme.textMuted, size: 36),
      ),
    );
  }

  Widget _buildGradientOverlay() => Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            stops: const [0.5, 1.0],
            colors: [Colors.transparent, AppTheme.background.withAlpha(210)],
          ),
        ),
      );

  Widget _buildBadges() => Positioned(
        top: 8,
        left: 6,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (movie.isPrime)
              _badge('PRIME', AppTheme.primaryBlue),
            if (movie.isNew)
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: _badge('NUEVO', AppTheme.accentOrange),
              ),
          ],
        ),
      );

  Widget _badge(String label, Color color) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(3),
        ),
        child: Text(
          label,
          style: AppTheme.oswald(9, weight: FontWeight.w700, color: Colors.white),
        ),
      );

  Widget _buildBottomInfo() => Positioned(
        bottom: 8,
        left: 6,
        right: 6,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Icon(Icons.star_rounded, color: AppTheme.primeGold, size: 12),
                const SizedBox(width: 3),
                Text(
                  movie.ratingLabel,
                  style: AppTheme.oswald(10, color: AppTheme.primeGold),
                ),
              ],
            ),
            const SizedBox(height: 2),
            Text(
              movie.title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: AppTheme.montserrat(10, weight: FontWeight.w700),
            ),
          ],
        ),
      );
}

// ─── Tarjeta grande para el carrusel destacado ────────────────────────────────
class FeaturedMovieCard extends StatelessWidget {
  final Movie movie;

  const FeaturedMovieCard({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, AppRoutes.detail, arguments: movie),
      child: Stack(
        children: [
          SizedBox(
            width: size.width,
            height: 220,
            child: movie.localImagePath != null
                ? Image.asset(movie.localImagePath!, fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => _networkFeatured())
                : _networkFeatured(),
          ),
          // Degradado
          Container(
            width: size.width,
            height: 220,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.centerRight,
                end: Alignment.centerLeft,
                colors: [Colors.transparent, AppTheme.background.withAlpha(200)],
              ),
            ),
          ),
          Positioned(
            left: 16,
            bottom: 20,
            right: size.width * 0.4,
            child: _buildInfo(context),
          ),
        ],
      ),
    );
  }

  Widget _networkFeatured() => CachedNetworkImage(
        imageUrl: 'https://picsum.photos/seed/${movie.id}feature/800/400',
        fit: BoxFit.cover,
        placeholder: (_, __) =>
            Container(color: AppTheme.surfaceVariant),
        errorWidget: (_, __, ___) =>
            Container(color: AppTheme.surfaceVariant),
      );

  Widget _buildInfo(BuildContext context) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Chip(
            label: Text(movie.genre.toUpperCase()),
            backgroundColor: AppTheme.primaryBlue.withAlpha(200),
            labelStyle: AppTheme.oswald(10, color: Colors.white),
            padding: EdgeInsets.zero,
            visualDensity: VisualDensity.compact,
          ),
          const SizedBox(height: 6),
          Text(
            movie.title,
            style: AppTheme.montserrat(18, weight: FontWeight.w800),
            maxLines: 2,
          ),
          const SizedBox(height: 8),
          ElevatedButton.icon(
            onPressed: () =>
                Navigator.pushNamed(context, AppRoutes.detail, arguments: movie),
            icon: const Icon(Icons.play_arrow_rounded, size: 18),
            label: const Text('Ver ahora'),
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              minimumSize: Size.zero,
              textStyle: AppTheme.montserrat(12, weight: FontWeight.w700),
            ),
          ),
        ],
      );
}
