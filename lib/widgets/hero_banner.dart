import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../models/movie.dart';
import '../theme/app_theme.dart';
import '../routes/app_routes.dart';

class HeroBanner extends StatefulWidget {
  final List<Movie> movies;

  const HeroBanner({super.key, required this.movies});

  @override
  State<HeroBanner> createState() => _HeroBannerState();
}

class _HeroBannerState extends State<HeroBanner> {
  final PageController _controller = PageController();
  int _currentPage = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.movies.isEmpty) return const SizedBox.shrink();
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          height: 260,
          child: PageView.builder(
            controller: _controller,
            itemCount: widget.movies.length,
            onPageChanged: (i) => setState(() => _currentPage = i),
            itemBuilder: (_, i) => _HeroBannerPage(movie: widget.movies[i]),
          ),
        ),
        const SizedBox(height: 12),
        _buildDots(),
        const SizedBox(height: 8),
      ],
    );
  }

  Widget _buildDots() => Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(
          widget.movies.length,
          (i) => AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            margin: const EdgeInsets.symmetric(horizontal: 3),
            width: i == _currentPage ? 20 : 6,
            height: 6,
            decoration: BoxDecoration(
              color: i == _currentPage
                  ? AppTheme.primaryBlue
                  : AppTheme.textMuted,
              borderRadius: BorderRadius.circular(3),
            ),
          ),
        ),
      );
}

class _HeroBannerPage extends StatelessWidget {
  final Movie movie;

  const _HeroBannerPage({required this.movie});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () =>
          Navigator.pushNamed(context, AppRoutes.detail, arguments: movie),
      child: Stack(
        fit: StackFit.expand,
        children: [
          _buildBackgroundImage(),
          _buildGradient(),
          _buildContent(context),
        ],
      ),
    );
  }

  Widget _buildBackgroundImage() {
    // Imagen local para los 2 primeros destacados, nube para el resto
    if (movie.localImagePath != null) {
      return Image.asset(
        movie.localImagePath!,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => _cloudImage(),
      );
    }
    return _cloudImage();
  }

  Widget _cloudImage() => CachedNetworkImage(
        imageUrl: 'https://picsum.photos/seed/${movie.id}banner/900/500',
        fit: BoxFit.cover,
        placeholder: (_, __) => Container(color: AppTheme.surfaceVariant),
        errorWidget: (_, __, ___) => Container(color: AppTheme.surfaceVariant),
      );

  Widget _buildGradient() => Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            stops: const [0.0, 0.4, 1.0],
            colors: [
              AppTheme.background.withAlpha(100),
              Colors.transparent,
              AppTheme.background,
            ],
          ),
        ),
      );

  Widget _buildContent(BuildContext context) => Positioned(
        bottom: 20,
        left: 16,
        right: 16,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (movie.isPrime)
                    Row(
                      children: [
                        Icon(Icons.star, color: AppTheme.primaryBlue, size: 14),
                        const SizedBox(width: 4),
                        Text('PRIME',
                            style: AppTheme.oswald(11,
                                color: AppTheme.primaryBlue,
                                weight: FontWeight.w700)),
                      ],
                    ),
                  const SizedBox(height: 4),
                  Text(
                    movie.title,
                    style: AppTheme.montserrat(22, weight: FontWeight.w800),
                    maxLines: 2,
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(Icons.star_rounded,
                          color: AppTheme.primeGold, size: 14),
                      const SizedBox(width: 3),
                      Text(movie.ratingLabel,
                          style: AppTheme.oswald(12, color: AppTheme.primeGold)),
                      const SizedBox(width: 8),
                      Text('${movie.year}',
                          style: AppTheme.oswald(12)),
                      const SizedBox(width: 8),
                      Text(movie.duration,
                          style: AppTheme.oswald(12)),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ElevatedButton.icon(
                  onPressed: () => Navigator.pushNamed(
                    context,
                    AppRoutes.detail,
                    arguments: movie,
                  ),
                  icon: const Icon(Icons.play_arrow_rounded, size: 18),
                  label: const Text('Ver'),
                  style: ElevatedButton.styleFrom(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    minimumSize: Size.zero,
                    textStyle: AppTheme.montserrat(13, weight: FontWeight.w700),
                  ),
                ),
                const SizedBox(height: 8),
                OutlinedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.add, size: 16),
                  label: const Text('Mi lista'),
                  style: OutlinedButton.styleFrom(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    minimumSize: Size.zero,
                    textStyle: AppTheme.montserrat(12, weight: FontWeight.w600),
                  ),
                ),
              ],
            ),
          ],
        ),
      );
}
