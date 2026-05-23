import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class PrimeAppBar extends StatelessWidget implements PreferredSizeWidget {
  final bool showBack;
  final List<Widget>? actions;

  const PrimeAppBar({super.key, this.showBack = false, this.actions});

  @override
  Size get preferredSize => const Size.fromHeight(56);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppTheme.background,
      elevation: 0,
      leading: showBack
          ? IconButton(
              icon: const Icon(Icons.arrow_back_ios_new_rounded),
              onPressed: () => Navigator.pop(context),
            )
          : Padding(
              padding: const EdgeInsets.only(left: 16),
              child: _PrimeLogoWidget(),
            ),
      leadingWidth: showBack ? 48 : 140,
      actions: actions ??
          [
            IconButton(
              icon: const Icon(Icons.search_rounded),
              onPressed: () {},
            ),
            IconButton(
              icon: const Icon(Icons.account_circle_outlined),
              onPressed: () {},
            ),
            const SizedBox(width: 4),
          ],
    );
  }
}

class _PrimeLogoWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'prime',
          style: AppTheme.montserrat(
            17,
            weight: FontWeight.w800,
            color: AppTheme.primaryBlue,
            letterSpacing: -0.5,
          ),
        ),
        const SizedBox(width: 2),
        Text(
          'video',
          style: AppTheme.lato(
            13,
            weight: FontWeight.w400,
            color: AppTheme.textSecondary,
          ),
        ),
      ],
    );
  }
}

// ─── Barra de pestañas de categoría horizontal ────────────────────────────────
class CategoryTabBar extends StatefulWidget {
  final List<String> tabs;
  final ValueChanged<int> onTabSelected;

  const CategoryTabBar({
    super.key,
    required this.tabs,
    required this.onTabSelected,
  });

  @override
  State<CategoryTabBar> createState() => _CategoryTabBarState();
}

class _CategoryTabBarState extends State<CategoryTabBar> {
  int _selected = 0;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 38,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        itemCount: widget.tabs.length,
        itemBuilder: (_, i) {
          final active = i == _selected;
          return GestureDetector(
            onTap: () {
              setState(() => _selected = i);
              widget.onTabSelected(i);
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin: const EdgeInsets.only(right: 8),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              decoration: BoxDecoration(
                color: active ? AppTheme.primaryBlue : AppTheme.surfaceVariant,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                widget.tabs[i],
                style: AppTheme.oswald(
                  12,
                  color: active ? Colors.white : AppTheme.textSecondary,
                  weight: active ? FontWeight.w700 : FontWeight.w500,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
