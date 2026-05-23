import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../routes/app_routes.dart';
import '../data/content_data.dart';
import '../widgets/movie_card.dart';

// Íconos para las cards de beneficios (en el mismo orden que primeBenefits)
const List<IconData> _benefitIcons = [
  Icons.tv_rounded,
  Icons.block_rounded,
  Icons.download_rounded,
  Icons.cancel_outlined,
];

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: CustomScrollView(
        slivers: [
          _buildSliverAppBar(context),
          SliverToBoxAdapter(child: _buildHeroSection(context)),
          SliverToBoxAdapter(child: _buildBenefitsSection()),
          SliverToBoxAdapter(child: _buildPreviewSection(context)),
          SliverToBoxAdapter(child: _buildFaqSection()),
          SliverToBoxAdapter(child: _buildFooter(context)),
        ],
      ),
    );
  }

  // ─── App Bar con logo ─────────────────────────────────────────────────────
  Widget _buildSliverAppBar(BuildContext context) => SliverAppBar(
        backgroundColor: AppTheme.background,
        floating: true,
        snap: true,
        elevation: 0,
        title: Row(
          children: [
            Text(
              'prime',
              style: AppTheme.montserrat(20,
                  weight: FontWeight.w800, color: AppTheme.primaryBlue),
            ),
            const SizedBox(width: 3),
            Text(
              'video',
              style: AppTheme.lato(14, color: AppTheme.textSecondary),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () =>
                Navigator.pushReplacementNamed(context, AppRoutes.home),
            child: Text('Iniciar sesión',
                style: AppTheme.lato(13,
                    color: AppTheme.textPrimary, weight: FontWeight.w600)),
          ),
          const SizedBox(width: 8),
        ],
      );

  // ─── Hero principal (imagen local) ────────────────────────────────────────
  Widget _buildHeroSection(BuildContext context) {
    return Stack(
      children: [
        // Imagen LOCAL del hero banner
        SizedBox(
          width: double.infinity,
          height: 420,
          child: Image.asset(
            'assets/images/hero_banner.jpg',
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => Container(
              color: AppTheme.surfaceVariant,
              child:
                  const Center(child: Icon(Icons.image, color: AppTheme.textMuted, size: 60)),
            ),
          ),
        ),
        // Degradado oscuro de abajo
        Container(
          height: 420,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              stops: const [0.0, 0.45, 1.0],
              colors: [
                AppTheme.background.withAlpha(180),
                Colors.transparent,
                AppTheme.background,
              ],
            ),
          ),
        ),
        // Contenido sobre la imagen
        Positioned(
          bottom: 32,
          left: 24,
          right: 24,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                'Entretenimiento ilimitado',
                textAlign: TextAlign.center,
                style: AppTheme.montserrat(28,
                    weight: FontWeight.w800, height: 1.2),
              ),
              const SizedBox(height: 10),
              Text(
                'Películas, series, deportes en vivo y más.\nCancela cuando quieras.',
                textAlign: TextAlign.center,
                style: AppTheme.lato(15,
                    color: AppTheme.textSecondary, height: 1.5),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () =>
                      Navigator.pushReplacementNamed(context, AppRoutes.home),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    backgroundColor: AppTheme.accentOrange,
                    foregroundColor: AppTheme.background,
                    textStyle:
                        AppTheme.montserrat(15, weight: FontWeight.w800),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(6)),
                  ),
                  child: const Text('Prueba Prime Gratis'),
                ),
              ),
              const SizedBox(height: 10),
              Text(
                'Solo \$8.99/mes después del periodo de prueba',
                style: AppTheme.lato(12, color: AppTheme.textMuted),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ─── Cards de beneficios ──────────────────────────────────────────────────
  Widget _buildBenefitsSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 8),
          Text('¿Por qué Prime Video?',
              style: AppTheme.montserrat(18, weight: FontWeight.w700)),
          const SizedBox(height: 16),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.5,
            ),
            itemCount: primeBenefits.length,
            itemBuilder: (_, i) {
              final benefit = primeBenefits[i];
              return Card(
                color: AppTheme.surface,
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        _benefitIcons[i],
                        color: AppTheme.primaryBlue,
                        size: 28,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        benefit['title'] as String,
                        style: AppTheme.montserrat(12, weight: FontWeight.w700),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 3),
                      Text(
                        benefit['subtitle'] as String,
                        style: AppTheme.lato(10, color: AppTheme.textSecondary),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  // ─── Vista previa de contenido ────────────────────────────────────────────
  Widget _buildPreviewSection(BuildContext context) {
    final previewMovies = allMovies.take(6).toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 24),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            'Contenido incluido en tu suscripción',
            style: AppTheme.montserrat(16, weight: FontWeight.w700),
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 195,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: previewMovies.length,
            itemBuilder: (_, i) => MovieCard(movie: previewMovies[i]),
          ),
        ),
        const SizedBox(height: 24),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: () =>
                  Navigator.pushReplacementNamed(context, AppRoutes.home),
              child: const Text('Explorar todo el catálogo'),
            ),
          ),
        ),
      ],
    );
  }

  // ─── FAQ con ExpansionTile ────────────────────────────────────────────────
  Widget _buildFaqSection() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 16),
          Text('Preguntas frecuentes',
              style: AppTheme.montserrat(18, weight: FontWeight.w700)),
          const SizedBox(height: 12),
          ...faqItems.map(
            (faq) => Container(
              margin: const EdgeInsets.only(bottom: 8),
              decoration: BoxDecoration(
                color: AppTheme.surface,
                borderRadius: BorderRadius.circular(8),
              ),
              child: ExpansionTile(
                tilePadding: const EdgeInsets.symmetric(horizontal: 16),
                iconColor: AppTheme.primaryBlue,
                collapsedIconColor: AppTheme.textSecondary,
                title: Text(
                  faq['question']!,
                  style: AppTheme.lato(14, weight: FontWeight.w600),
                ),
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                    child: Text(
                      faq['answer']!,
                      style: AppTheme.lato(13, color: AppTheme.textSecondary,
                          height: 1.5),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ─── Footer ───────────────────────────────────────────────────────────────
  Widget _buildFooter(BuildContext context) {
    return Container(
      color: AppTheme.surface,
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('prime',
                  style: AppTheme.montserrat(16,
                      weight: FontWeight.w800, color: AppTheme.primaryBlue)),
              const SizedBox(width: 3),
              Text('video',
                  style: AppTheme.lato(12, color: AppTheme.textSecondary)),
            ],
          ),
          const SizedBox(height: 16),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 16,
            runSpacing: 8,
            children: ['Privacidad', 'Términos', 'Cookies', 'Ayuda', 'Contacto']
                .map((t) => Text(t,
                    style: AppTheme.lato(12, color: AppTheme.textMuted)))
                .toList(),
          ),
          const SizedBox(height: 12),
          Text(
            '© 2024 Amazon.com, Inc. o sus filiales',
            style: AppTheme.lato(11, color: AppTheme.textMuted),
          ),
        ],
      ),
    );
  }
}
